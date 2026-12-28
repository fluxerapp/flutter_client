// SPDX-License-Identifier: AGPL-3.0-or-later

use std::collections::{BTreeSet, HashMap};
use std::sync::Arc;
use std::time::Duration;

use crate::audio::io::{EchoCanceller, InputChannels, RemotePacket};
use fluxer_voice_client_core::playout::PlayoutStreamConfig;
use parking_lot::Mutex;

use super::playout::RemoteKey;
use crate::command::ConnectionHandle;
use crate::event::{AudioFault, Event, EventSink};
use crate::host::audio::{AudioDevices, AudioFailure, AudioProcessing, DeviceChoice, NativeAudio};
use crate::host::capture::DeviceFrame;

pub struct AudioHub {
    state: Mutex<HubState>,
    events: EventSink,
}

pub struct PlayoutTiming {
    pub target: Duration,
    pub delay: Duration,
}

struct HubState {
    audio: NativeAudio,
    users: BTreeSet<ConnectionHandle>,
    owners: HashMap<u32, (ConnectionHandle, RemoteKey)>,
    speaking: HashMap<ConnectionHandle, Vec<(RemoteKey, bool)>>,
    delays: HashMap<u32, Duration>,
    edges: Vec<fluxer_voice_client_core::playout::SpeakingEdge>,
    stats: Vec<crate::audio::io::playout_pull::RemotePlayoutStats>,
    next_stream: u32,
    capturer: Option<ConnectionHandle>,
    suspended: bool,
}

impl AudioHub {
    pub fn new(events: EventSink) -> Arc<Self> {
        Arc::new(Self {
            state: Mutex::new(HubState {
                audio: NativeAudio::new(),
                users: BTreeSet::new(),
                owners: HashMap::new(),
                speaking: HashMap::new(),
                delays: HashMap::new(),
                edges: Vec::new(),
                stats: Vec::new(),
                next_stream: 0,
                capturer: None,
                suspended: false,
            }),
            events,
        })
    }

    pub fn attach(&self, connection: ConnectionHandle) {
        let mut state = self.state.lock();
        state.users.insert(connection);
        if !state.suspended {
            state.audio.start();
        }
    }

    pub fn is_active(&self) -> bool {
        !self.state.lock().suspended
    }

    pub fn set_active(&self, active: bool) {
        let mut state = self.state.lock();
        let running = !state.suspended && state.audio.playout_device().is_some();
        if active && running {
            return;
        }
        state.silence();
        state.audio.stop();
        state.suspended = !active;
        if active && !state.users.is_empty() {
            state.audio.start();
        }
    }

    pub fn detach(&self, connection: ConnectionHandle) {
        let mut state = self.state.lock();
        if !state.users.remove(&connection) {
            return;
        }
        state.speaking.remove(&connection);
        let streams: Vec<u32> = state
            .owners
            .iter()
            .filter_map(|(stream, (owner, _))| (*owner == connection).then_some(*stream))
            .collect();
        for stream in streams {
            state.release(stream);
        }
        if state.users.is_empty() {
            state.audio.stop();
        }
    }

    pub fn poll(&self) -> EchoCanceller {
        let mut state = self.state.lock();
        let mut fault = None;
        state.audio.poll(&mut |failure| {
            let next = match failure {
                AudioFailure::Microphone => AudioFault::Microphone,
                AudioFailure::MicrophonePermission => AudioFault::MicrophonePermission,
                AudioFailure::Playout => AudioFault::Playout,
            };
            if fault != Some(AudioFault::MicrophonePermission) {
                fault = Some(next);
            }
        });
        if let Some(fault) = fault {
            self.events.post(Event::AudioFault { fault });
        }
        state.audio.echo_canceller()
    }

    pub fn drain_capture(&self, connection: ConnectionHandle, frame: &mut DeviceFrame) -> bool {
        let mut state = self.state.lock();
        state.capturer == Some(connection) && state.audio.drain_capture(frame)
    }

    pub fn start_capture(&self, connection: ConnectionHandle, channels: u16) {
        let mut state = self.state.lock();
        state.capturer = Some(connection);
        state.audio.set_capture(Some(channels));
    }

    pub fn stop_capture(&self, connection: ConnectionHandle) {
        let mut state = self.state.lock();
        if state.capturer == Some(connection) {
            state.capturer = None;
            state.audio.set_capture(None);
        }
    }

    pub fn set_processing(&self, echo_cancellation: bool, auto_gain: bool) {
        self.state.lock().audio.set_processing(AudioProcessing {
            echo_reference: echo_cancellation,
            auto_gain,
            os_effects: false,
        });
    }

    pub fn set_input_gain_q12(&self, gain: u32) {
        self.state.lock().audio.set_input_gain_q12(gain);
    }

    pub fn set_input_device(&self, device: Option<String>) {
        self.state
            .lock()
            .audio
            .set_input_device(device_choice(device), InputChannels::default());
    }

    pub fn set_output_device(&self, device: Option<String>) {
        self.state
            .lock()
            .audio
            .set_output_device(device_choice(device));
    }

    pub fn set_deafened(&self, deafened: bool) {
        self.state.lock().audio.set_deafened(deafened);
    }

    pub fn add_stream(
        &self,
        connection: ConnectionHandle,
        key: RemoteKey,
        config: PlayoutStreamConfig,
    ) -> Option<u32> {
        let mut state = self.state.lock();
        if !state.audio.ready() {
            return None;
        }
        loop {
            state.next_stream = state.next_stream.wrapping_add(1).max(1);
            if !state.owners.contains_key(&state.next_stream) {
                break;
            }
        }
        let stream = state.next_stream;
        if !state.audio.add_remote(stream, config) {
            return None;
        }
        state.owners.insert(stream, (connection, key));
        Some(stream)
    }

    pub fn remove_stream(&self, stream: u32) {
        self.state.lock().release(stream);
    }

    pub fn push(&self, stream: u32, packet: RemotePacket<'_>) -> bool {
        let mut state = self.state.lock();
        let held = state.owners.contains_key(&stream);
        if held {
            state.audio.push_remote(stream, packet);
        }
        held
    }

    pub fn set_gain(&self, stream: u32, gain: f32) {
        self.state.lock().audio.set_remote_gain(stream, gain, 0.0);
    }

    pub fn set_minimum_delay(&self, stream: u32, delay: Duration) {
        self.state
            .lock()
            .audio
            .set_remote_minimum_delay(stream, delay);
    }

    pub fn take_speaking(&self, connection: ConnectionHandle, out: &mut Vec<(RemoteKey, bool)>) {
        out.clear();
        let mut state = self.state.lock();
        state.collect();
        if let Some(edges) = state.speaking.get_mut(&connection) {
            std::mem::swap(edges, out);
        }
    }

    pub fn playout_timing(&self, stream: u32) -> Option<PlayoutTiming> {
        let mut state = self.state.lock();
        let target = state.delays.get(&stream).copied()?;
        let latency = state
            .audio
            .playout_device_for(stream)
            .map_or(Duration::ZERO, |device| {
                Duration::from_micros(device.output_latency_micros)
            });
        Some(PlayoutTiming {
            target,
            delay: target + latency,
        })
    }
}

impl HubState {
    fn collect(&mut self) {
        self.edges.clear();
        self.stats.clear();
        self.audio
            .take_remote_events(&mut self.edges, &mut self.stats);
        for edge in &self.edges {
            if let Some((owner, key)) = self.owners.get(&edge.stream) {
                self.speaking
                    .entry(*owner)
                    .or_default()
                    .push((*key, edge.speaking));
            }
        }
        for update in &self.stats {
            if self.owners.contains_key(&update.stream) {
                self.delays.insert(update.stream, update.target);
            }
        }
    }

    fn silence(&mut self) {
        for (owner, key) in self.owners.drain().map(|(_, owner)| owner) {
            self.speaking.entry(owner).or_default().push((key, false));
        }
        self.delays.clear();
    }

    fn release(&mut self, stream: u32) {
        if self.owners.remove(&stream).is_some() {
            self.delays.remove(&stream);
            self.audio.remove_remote(stream);
        }
    }
}

fn device_choice(device: Option<String>) -> DeviceChoice {
    device.map_or(DeviceChoice::Default, DeviceChoice::Label)
}
