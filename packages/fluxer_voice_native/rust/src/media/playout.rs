// SPDX-License-Identifier: AGPL-3.0-or-later

use std::collections::{HashMap, HashSet, VecDeque};
use std::sync::Arc;
use std::time::Duration;

use crate::audio::io::{REMOTE_PLAYOUT_STREAMS_MAX, RemotePacket};
use fluxer_voice_client_core::playout::{DECODER_COMPLEXITY_DESKTOP, PlayoutStreamConfig};
use fluxer_voice_client_core::{
    AudioSource, ClientSession, MediaSession, Micros, PeerConnection, PlayoutStream,
};

use super::call_stats::PlayingStream;
use super::hub::AudioHub;
use crate::command::ConnectionHandle;

const PRIORITY_ATTENUATION: f32 = 0.25;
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
    session_gains: HashMap<RemoteKey, f32>,
    balances: HashMap<u64, f32>,
    prioritized: HashSet<PeerConnection>,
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
            session_gains: HashMap::new(),
            balances: HashMap::new(),
            prioritized: HashSet::new(),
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
        self.set_priority(peer, false);
        for source in [AudioSource::Microphone, AudioSource::ScreenAudio] {
            self.session_gains.remove(&(peer, source));
            if let Some(remote) = self.remotes.remove(&(peer, source))
                && let Some(stream) = remote.stream
            {
                self.hub.remove_stream(stream);
            }
        }
    }

    pub fn clear(&mut self) -> Vec<RemoteKey> {
        self.members.clear();
        self.prioritized.clear();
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
        self.apply_levels(|(peer, kind)| peer.user_id == user_id && kind == source);
    }

    pub fn set_session_gain(&mut self, key: RemoteKey, gain: f32) {
        self.session_gains.insert(key, gain);
        self.apply_levels(|remote| remote == key);
    }

    pub fn set_balance(&mut self, user_id: u64, balance: f32) {
        self.balances.insert(user_id, balance);
        self.apply_levels(|(peer, _)| peer.user_id == user_id);
    }

    pub fn set_priority(&mut self, peer: PeerConnection, priority: bool) -> bool {
        let changed = if priority {
            self.members.contains(&peer) && self.prioritized.insert(peer)
        } else {
            self.prioritized.remove(&peer)
        };
        if changed {
            self.apply_levels(|(_, source)| source == AudioSource::Microphone);
        }
        changed
    }

    fn apply_levels(&self, concerns: impl Fn(RemoteKey) -> bool) {
        for (key, remote) in &self.remotes {
            if concerns(*key)
                && let Some(stream) = remote.stream
            {
                self.set_level(stream, *key);
            }
        }
    }

    fn set_level(&self, stream: u32, key: RemoteKey) {
        let balance = self.balances.get(&key.0.user_id).copied();
        self.hub
            .set_level(stream, self.gain_of(key), balance.unwrap_or(0.0));
    }

    fn gain_of(&self, key: RemoteKey) -> f32 {
        let (peer, source) = key;
        let chosen = self
            .session_gains
            .get(&key)
            .or_else(|| self.gains.get(&(peer.user_id, source)))
            .copied()
            .unwrap_or(1.0);
        let yields = source == AudioSource::Microphone
            && !self.prioritized.is_empty()
            && !self.prioritized.contains(&peer);
        if yields {
            chosen * PRIORITY_ATTENUATION
        } else {
            chosen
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
        self.set_level(stream, key);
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

    pub fn playing(&self) -> Vec<PlayingStream> {
        self.remotes
            .iter()
            .filter_map(|(key, remote)| {
                let id = remote.stream?;
                let quality = self.hub.playout_quality(id)?;
                Some(PlayingStream {
                    id,
                    key: *key,
                    stats: quality.stats,
                    latency: quality.latency,
                })
            })
            .collect()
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

#[cfg(test)]
mod tests {
    use super::*;
    use crate::event::EventSink;
    use crate::signalling::peer;

    fn playout() -> Playout {
        Playout::new(AudioHub::new(EventSink::new(None)), 1)
    }

    fn microphone(user: &str, session: &str) -> RemoteKey {
        (
            peer(user, session).expect("a peer"),
            AudioSource::Microphone,
        )
    }

    #[test]
    fn one_device_can_be_quieter_than_the_others() {
        let mut playout = playout();
        let (phone, laptop) = (microphone("7", "phone"), microphone("7", "laptop"));
        playout.set_gain(7, AudioSource::Microphone, 0.5);
        playout.set_session_gain(phone, 0.1);
        assert_eq!(
            (playout.gain_of(phone), playout.gain_of(laptop)),
            (0.1, 0.5)
        );
        playout.leave(phone.0);
        assert_eq!(playout.gain_of(phone), 0.5);
    }

    #[test]
    fn everyone_else_is_quieter_under_a_priority_speaker() {
        let mut playout = playout();
        let (leader, other) = (microphone("7", "a"), microphone("8", "b"));
        let screen = (other.0, AudioSource::ScreenAudio);
        assert!(!playout.set_priority(leader.0, true));
        assert_eq!(playout.gain_of(other), 1.0);
        playout.join(leader.0);
        playout.join(other.0);
        assert!(playout.set_priority(leader.0, true));
        assert!(!playout.set_priority(leader.0, true));
        assert_eq!(playout.gain_of(leader), 1.0);
        assert_eq!(playout.gain_of(other), PRIORITY_ATTENUATION);
        assert_eq!(playout.gain_of(screen), 1.0);
        playout.leave(leader.0);
        assert_eq!(playout.gain_of(other), 1.0);
    }
}
