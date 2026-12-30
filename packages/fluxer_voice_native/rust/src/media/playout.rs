// SPDX-License-Identifier: AGPL-3.0-or-later

use std::collections::{HashMap, HashSet, VecDeque};
use std::sync::Arc;
use std::time::Duration;

use crate::audio::io::{REMOTE_PLAYOUT_STREAMS_MAX, RemotePacket};
use fluxer_voice_client_core::playout::{DECODER_COMPLEXITY_DESKTOP, PlayoutStreamConfig};
use fluxer_voice_client_core::{
    AudioSource, ClientSession, MediaSession, Micros, PeerConnection, PlayoutStream,
};

use super::hub::AudioHub;
use crate::command::ConnectionHandle;

const PENDING_FRAMES_MAX: usize = 16;
const OPUS_STEREO_FLAG: u8 = 0x04;
const SPENT_FRAMES_MAX: usize = 16;

pub type RemoteKey = (PeerConnection, AudioSource);

pub struct AudioFrame {
    pub timestamp: u32,
    pub marker: bool,
    pub voice_activity: Option<bool>,
    pub arrival: Micros,
    pub opus: Vec<u8>,
}

struct Remote {
    ssrc: u32,
    stream: Option<u32>,
    channels: u16,
    last_arrival: Micros,
    minimum_delay: Duration,
    pending: VecDeque<AudioFrame>,
}

impl Default for Remote {
    fn default() -> Self {
        Self {
            ssrc: 0,
            stream: None,
            channels: 0,
            last_arrival: Micros::ZERO,
            minimum_delay: Duration::ZERO,
            pending: VecDeque::new(),
        }
    }
}

pub struct Playout {
    hub: Arc<AudioHub>,
    connection: ConnectionHandle,
    remotes: HashMap<RemoteKey, Remote>,
    members: HashSet<PeerConnection>,
    gains: HashMap<(u64, AudioSource), f32>,
    floor: Duration,
    spent: Vec<Vec<u8>>,
}

impl Playout {
    pub fn new(hub: Arc<AudioHub>, connection: ConnectionHandle) -> Self {
        Self {
            hub,
            connection,
            remotes: HashMap::new(),
            members: HashSet::new(),
            gains: HashMap::new(),
            floor: Duration::ZERO,
            spent: Vec::with_capacity(SPENT_FRAMES_MAX),
        }
    }

    pub fn join(&mut self, peer: PeerConnection) {
        self.members.insert(peer);
    }

    pub fn member(&self, session: &str) -> Option<PeerConnection> {
        self.members
            .iter()
            .find(|member| member.session_id.as_str() == session)
            .copied()
    }

    pub fn leave(&mut self, peer: PeerConnection) {
        self.members.remove(&peer);
        for source in [AudioSource::Microphone, AudioSource::ScreenAudio] {
            if let Some(remote) = self.remotes.remove(&(peer, source))
                && let Some(stream) = remote.stream
            {
                self.hub.remove_stream(stream);
            }
        }
    }

    pub fn clear(&mut self) -> Vec<RemoteKey> {
        self.members.clear();
        self.floor = Duration::ZERO;
        let mut playing = Vec::new();
        for (key, remote) in self.remotes.drain() {
            if let Some(stream) = remote.stream {
                self.hub.remove_stream(stream);
                playing.push(key);
            }
        }
        playing
    }

    pub fn set_ssrc(&mut self, key: RemoteKey, ssrc: u32) -> bool {
        let remote = self.remotes.entry(key).or_default();
        let known = std::mem::replace(&mut remote.ssrc, ssrc);
        if known == 0 || known == ssrc {
            return false;
        }
        remote.pending.clear();
        remote.channels = 0;
        match remote.stream.take() {
            Some(stream) => {
                self.hub.remove_stream(stream);
                true
            }
            None => false,
        }
    }

    pub fn set_gain(&mut self, user_id: u64, source: AudioSource, gain: f32) {
        self.gains.insert((user_id, source), gain);
        for ((peer, remote_source), remote) in &self.remotes {
            if peer.user_id == user_id
                && *remote_source == source
                && let Some(stream) = remote.stream
            {
                self.hub.set_gain(stream, gain);
            }
        }
    }

    pub fn set_floor(&mut self, floor: Duration) {
        self.floor = floor;
        for remote in self.remotes.values() {
            if let Some(stream) = remote.stream {
                self.hub
                    .set_minimum_delay(stream, remote.minimum_delay.max(floor));
            }
        }
    }

    pub fn set_lip_sync(&mut self, key: RemoteKey, delay: Duration) {
        if let Some(remote) = self.remotes.get_mut(&key) {
            remote.minimum_delay = delay;
            if let Some(stream) = remote.stream {
                self.hub.set_minimum_delay(stream, delay.max(self.floor));
            }
        }
    }

    pub fn accept(&mut self, key: RemoteKey, frame: AudioFrame) {
        if !self.members.contains(&key.0) {
            return;
        }
        let remote = self.remotes.entry(key).or_default();
        if remote.pending.len() == PENDING_FRAMES_MAX {
            remote.pending.pop_front();
        }
        remote.pending.push_back(frame);
        self.flush(key);
    }

    pub fn flush_all(&mut self) {
        let waiting: Vec<RemoteKey> = self
            .remotes
            .iter()
            .filter_map(|(key, remote)| (!remote.pending.is_empty()).then_some(*key))
            .collect();
        for key in waiting {
            self.flush(key);
        }
    }

    fn flush(&mut self, key: RemoteKey) {
        while let Some(frame) = self
            .remotes
            .get_mut(&key)
            .and_then(|remote| remote.pending.pop_front())
        {
            if !self.play(key, &frame) {
                if let Some(remote) = self.remotes.get_mut(&key) {
                    remote.pending.push_front(frame);
                }
                return;
            }
            if self.spent.len() < SPENT_FRAMES_MAX {
                self.spent.push(frame.opus);
            }
        }
    }

    fn play(&mut self, key: RemoteKey, frame: &AudioFrame) -> bool {
        let Some(first) = frame.opus.first() else {
            return true;
        };
        let channels = if first & OPUS_STEREO_FLAG == 0 { 1 } else { 2 };
        let held = &self.remotes[&key];
        if held.stream.is_none() || channels > held.channels {
            if let Some(stale) = held.stream {
                self.hub.remove_stream(stale);
            }
            if !self.open(key, channels) {
                return false;
            }
        }
        let Some(remote) = self.remotes.get_mut(&key) else {
            return false;
        };
        remote.last_arrival = frame.arrival;
        let Some(stream) = remote.stream else {
            return false;
        };
        let held = self.hub.push(
            stream,
            RemotePacket {
                timestamp: frame.timestamp,
                marker: frame.marker,
                voice_activity: frame.voice_activity,
                opus: &frame.opus,
            },
        );
        if !held {
            remote.stream = None;
        }
        true
    }

    fn open(&mut self, key: RemoteKey, channels: u16) -> bool {
        let minimum_delay = self.remotes[&key].minimum_delay.max(self.floor);
        let config = PlayoutStreamConfig {
            channels,
            music: key.1 == AudioSource::ScreenAudio,
            decoder_complexity: DECODER_COMPLEXITY_DESKTOP,
            minimum_delay,
        };
        let stream = self
            .hub
            .add_stream(self.connection, key, config)
            .or_else(|| {
                self.evict(key);
                self.hub.add_stream(self.connection, key, config)
            });
        let Some(remote) = self.remotes.get_mut(&key) else {
            return false;
        };
        remote.stream = stream;
        let Some(stream) = stream else {
            remote.channels = 0;
            return false;
        };
        remote.channels = channels;
        if let Some(gain) = self.gains.get(&(key.0.user_id, key.1)) {
            self.hub.set_gain(stream, *gain);
        }
        true
    }

    fn evict(&mut self, wanted: RemoteKey) {
        let open = self
            .remotes
            .values()
            .filter(|remote| remote.stream.is_some());
        if open.count() < REMOTE_PLAYOUT_STREAMS_MAX {
            return;
        }
        let oldest = self
            .remotes
            .iter()
            .filter(|(key, remote)| **key != wanted && remote.stream.is_some())
            .min_by_key(|(_, remote)| remote.last_arrival)
            .map(|(key, _)| *key);
        if let Some(remote) = oldest.and_then(|key| self.remotes.get_mut(&key))
            && let Some(stream) = remote.stream.take()
        {
            remote.channels = 0;
            self.hub.remove_stream(stream);
        }
    }

    pub fn take_speaking(&self) -> Vec<(RemoteKey, bool)> {
        self.hub.take_speaking(self.connection)
    }

    pub fn recycle(&mut self, session: &mut ClientSession) {
        for frame in self.spent.drain(..) {
            session.recycle_frame(frame);
        }
    }

    pub fn report(&self, session: &mut ClientSession, now: Micros) {
        for ((peer, source), remote) in &self.remotes {
            let timing = remote
                .stream
                .and_then(|stream| self.hub.playout_timing(stream));
            if let Some(timing) = timing {
                session.report_audio_playout_target(*peer, *source, timing.target, now);
                session.report_playout_delay(*peer, PlayoutStream::Audio(*source), timing.delay);
            }
        }
    }
}
