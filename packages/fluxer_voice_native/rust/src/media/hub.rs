// SPDX-License-Identifier: AGPL-3.0-or-later

use std::collections::{BTreeSet, HashMap};
use std::sync::Arc;
use std::sync::atomic::{AtomicBool, Ordering};
use std::thread;
use std::time::{Duration, Instant};

use crate::audio::io::playout_pull::RemotePlayoutStats;
use crate::audio::io::{
    DeviceDirection, EchoCanceller, InputChannels, RemotePacket, list_devices, resolve_device,
};
use cpal::traits::DeviceTrait;
use fluxer_voice_client_core::playout::PlayoutStreamConfig;
use fluxer_voice_client_core::qoe::AudioPlayoutStats;
use parking_lot::Mutex;

#[cfg(target_os = "macos")]
use super::input_device::InputDevice;
use super::input_meter::InputMeter;
use super::muted_speech::SpeechReport;
use super::playout::RemoteKey;
use crate::command::ConnectionHandle;
use crate::event::{AudioFault, Event, EventSink};
use crate::host::audio::{
    AudioDevices, AudioFailure, AudioProcessing, DeviceChoice, NativeAudio, StreamsChoice,
};
use crate::host::capture::DeviceFrame;
use crate::sound::{Clip, Mixer, SAMPLE_RATE, SoundId};

const SOUND_BLOCK_FRAMES: usize = SAMPLE_RATE as usize / 100;
const SOUND_LEAD: Duration = Duration::from_millis(60);
const SOUND_POLL: Duration = Duration::from_millis(5);

pub struct AudioHub {
    state: Mutex<HubState>,
    muted_speech: Arc<SpeechReport>,
    input_meter: Arc<InputMeter>,
    share_audio_muted: AtomicBool,
    deafened: AtomicBool,
    #[cfg(target_os = "macos")]
    input_device: InputDevice,
    events: EventSink,
}

pub struct PlayoutTiming {
    pub target: Duration,
    pub delay: Duration,
}

pub struct PlayoutQuality {
    pub stats: AudioPlayoutStats,
    pub latency: Duration,
}

struct HubState {
    audio: NativeAudio,
    users: BTreeSet<ConnectionHandle>,
    owners: HashMap<u32, (ConnectionHandle, RemoteKey)>,
    speaking: HashMap<ConnectionHandle, Vec<(RemoteKey, bool)>>,
    played: HashMap<u32, RemotePlayoutStats>,
    edges: Vec<fluxer_voice_client_core::playout::SpeakingEdge>,
    stats: Vec<RemotePlayoutStats>,
    next_stream: u32,
    capturer: Option<ConnectionHandle>,
    capture_channels: u16,
    system_processing: bool,
    system_effects: bool,
    system_noise_reduction: bool,
    suspended: bool,
    sounds: Mixer,
    sounds_running: bool,
    #[cfg(test)]
    levels: HashMap<RemoteKey, (f32, f32)>,
}

impl AudioHub {
    pub fn new(events: EventSink) -> Arc<Self> {
        let muted_speech = Arc::new(SpeechReport::new(events.clone()));
        #[cfg(target_os = "ios")]
        cpal::voice::on_muted_speech({
            let report = Arc::clone(&muted_speech);
            move |speaking| report.set_speaking(speaking)
        });
        Arc::new(Self {
            state: Mutex::new(HubState {
                audio: NativeAudio::new(),
                users: BTreeSet::new(),
                owners: HashMap::new(),
                speaking: HashMap::new(),
                played: HashMap::new(),
                edges: Vec::new(),
                stats: Vec::new(),
                next_stream: 0,
                capturer: None,
                capture_channels: 1,
                system_processing: false,
                system_effects: false,
                system_noise_reduction: false,
                suspended: false,
                sounds: Mixer::default(),
                sounds_running: false,
                #[cfg(test)]
                levels: HashMap::new(),
            }),
            #[cfg(target_os = "macos")]
            input_device: InputDevice::new(Arc::clone(&muted_speech)),
            muted_speech,
            input_meter: Arc::new(InputMeter::new(events.clone())),
            share_audio_muted: AtomicBool::new(false),
            deafened: AtomicBool::new(false),
            events,
        })
    }

    pub fn input_meter(&self) -> &Arc<InputMeter> {
        &self.input_meter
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
            self.report_fault(fault);
        }
        let canceller = state.echo_canceller();
        let system = canceller == EchoCanceller::AppleVoiceProcessing && state.capturer.is_some();
        if state.system_processing != system {
            state.system_processing = system;
            self.events.post(Event::SystemProcessing { active: system });
        }
        let reduces_noise = state.system_effects && state.capturer.is_some() && {
            let effects = state.audio.capture_processing().os_effects;
            effects.noise_suppression || effects.deep_noise_suppression
        };
        if state.system_noise_reduction != reduces_noise {
            state.system_noise_reduction = reduces_noise;
            self.events.post(Event::SystemNoiseReduction {
                active: reduces_noise,
            });
        }
        canceller
    }

    pub fn report_fault(&self, fault: AudioFault) {
        self.events.post(Event::AudioFault { fault });
    }

    pub fn play_monitor(&self, connection: ConnectionHandle, channels: u8, samples: &[i16]) {
        let mut state = self.state.lock();
        if state.capturer == Some(connection) {
            state.audio.push_local(channels, samples);
        }
    }

    pub fn play_sound(self: &Arc<Self>, id: SoundId, clip: Clip, gain: f32) -> bool {
        let mut state = self.state.lock();
        if !state.can_play() {
            return false;
        }
        if !state.sounds_running {
            let hub = Arc::clone(self);
            let feeder = thread::Builder::new()
                .name("fluxer-voice-sounds".to_owned())
                .spawn(move || hub.feed_sounds());
            if feeder.is_err() {
                return false;
            }
            state.sounds_running = true;
        }
        state.sounds.play(id, clip, gain);
        true
    }

    pub fn set_sound_gain(&self, id: SoundId, gain: f32) {
        self.state.lock().sounds.set_gain(id, gain);
    }

    pub fn stop_sound(&self, id: SoundId) {
        self.state.lock().sounds.stop(id);
    }

    fn feed_sounds(&self) {
        let mut clock = SoundClock::start();
        let mut running = true;
        while running {
            self.poll();
            let ended = {
                let mut state = self.state.lock();
                running = state.feed_sounds(&mut clock);
                state.sounds.take_ended()
            };
            for sound in ended {
                self.events.post(Event::SoundEnded { sound });
            }
            if running {
                thread::sleep(SOUND_POLL);
            }
        }
    }

    pub fn drain_capture(&self, connection: ConnectionHandle, frame: &mut DeviceFrame) -> bool {
        let mut state = self.state.lock();
        state.capturer == Some(connection) && state.audio.drain_capture(frame)
    }

    pub fn start_capture(&self, connection: ConnectionHandle, channels: u16) {
        let mut state = self.state.lock();
        #[cfg(target_os = "macos")]
        self.input_device.set_open(true);
        state.capturer = Some(connection);
        state.capture_channels = channels;
        state.system_processing = false;
        state.audio.set_capture(Some(channels));
    }

    pub fn restart_capture(&self) {
        let mut state = self.state.lock();
        if state.capturer.is_some() {
            let channels = state.capture_channels;
            state.audio.set_capture(None);
            state.audio.set_capture(Some(channels));
        }
    }

    pub fn stop_capture(&self, connection: ConnectionHandle) {
        let mut state = self.state.lock();
        if state.capturer == Some(connection) {
            state.capturer = None;
            state.audio.set_capture(None);
            #[cfg(target_os = "android")]
            crate::android::microphone_closed();
            #[cfg(target_os = "macos")]
            self.input_device.set_open(false);
            self.set_muted(false);
        }
    }

    pub fn set_muted(&self, muted: bool) {
        self.muted_speech.set_muted(muted);
        #[cfg(target_os = "ios")]
        cpal::voice::set_muted(muted);
    }

    pub fn report_muted_speech(&self, speaking: bool) {
        self.muted_speech.set_speaking(speaking);
    }

    pub fn set_processing(&self, processing: AudioProcessing) {
        #[cfg(target_os = "ios")]
        cpal::voice::set_processing(processing.echo_reference, processing.auto_gain);
        #[cfg(target_os = "android")]
        crate::android::set_echo_cancellation(processing.echo_reference);
        let mut state = self.state.lock();
        state.system_effects = processing.os_effects;
        state.audio.set_processing(processing);
    }

    pub fn set_input_gain_q12(&self, gain: u32) {
        self.state.lock().audio.set_input_gain_q12(gain);
    }

    pub fn set_input_device(&self, device: Option<String>, channels: InputChannels) {
        let choice = device_choice(device);
        #[cfg(target_os = "macos")]
        self.input_device.select(&choice);
        self.state.lock().audio.set_input_device(choice, channels);
    }

    pub fn count_input_channels(&self, device: Option<String>) {
        let channels = input_channels(device.clone());
        self.events.post(Event::InputChannels { device, channels });
    }

    pub fn set_stream_output(&self, same_as_voice: bool, device: Option<String>) {
        let choice = match device {
            _ if same_as_voice => StreamsChoice::SameAsVoice,
            Some(label) => StreamsChoice::Device(DeviceChoice::Label(label)),
            None => StreamsChoice::SystemDefault,
        };
        self.state.lock().audio.set_streams_output(choice);
    }

    pub fn set_output_device(&self, device: Option<String>) {
        self.state
            .lock()
            .audio
            .set_output_device(device_choice(device));
    }

    pub fn set_share_audio_muted(&self, muted: bool) {
        self.share_audio_muted.store(muted, Ordering::Relaxed);
    }

    pub fn is_share_audio_muted(&self) -> bool {
        self.share_audio_muted.load(Ordering::Relaxed)
    }

    pub fn is_deafened(&self) -> bool {
        self.deafened.load(Ordering::Relaxed)
    }

    pub fn set_deafened(&self, deafened: bool) {
        self.deafened.store(deafened, Ordering::Relaxed);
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

    pub fn set_level(&self, stream: u32, gain: f32, balance: f32) {
        let mut state = self.state.lock();
        #[cfg(test)]
        if let Some((_, key)) = state.owners.get(&stream).copied() {
            state.levels.insert(key, (gain, balance));
        }
        state.audio.set_remote_gain(stream, gain, balance);
    }

    #[cfg(test)]
    pub fn level_of(&self, key: RemoteKey) -> Option<(f32, f32)> {
        self.state.lock().levels.get(&key).copied()
    }

    pub fn set_minimum_delay(&self, stream: u32, delay: Duration) {
        self.state
            .lock()
            .audio
            .set_remote_minimum_delay(stream, delay);
    }

    pub fn take_speaking(&self, connection: ConnectionHandle) -> Vec<(RemoteKey, bool)> {
        let mut state = self.state.lock();
        state.collect();
        state
            .speaking
            .get_mut(&connection)
            .map(std::mem::take)
            .unwrap_or_default()
    }

    pub fn playout_timing(&self, stream: u32) -> Option<PlayoutTiming> {
        let mut state = self.state.lock();
        let target = state.played.get(&stream)?.target;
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

    pub fn playout_quality(&self, stream: u32) -> Option<PlayoutQuality> {
        let mut state = self.state.lock();
        let stats = state.played.get(&stream)?.stats;
        let latency = state
            .audio
            .playout_device_for(stream)
            .map_or(Duration::ZERO, |device| {
                Duration::from_micros(device.output_latency_micros.max(device.period_micros))
            });
        Some(PlayoutQuality { stats, latency })
    }
}

struct SoundClock {
    started: Instant,
    pushed: Duration,
    block: Option<Vec<i16>>,
}

impl SoundClock {
    fn start() -> Self {
        Self {
            started: Instant::now(),
            pushed: Duration::ZERO,
            block: None,
        }
    }
}

impl HubState {
    fn echo_canceller(&self) -> EchoCanceller {
        #[cfg(target_os = "ios")]
        if cpal::voice::is_active() {
            return EchoCanceller::AppleVoiceProcessing;
        }
        self.audio.echo_canceller()
    }

    fn can_play(&self) -> bool {
        !self.suspended && !self.users.is_empty()
    }

    fn feed_sounds(&mut self, clock: &mut SoundClock) -> bool {
        if !self.can_play() {
            self.sounds.clear();
        }
        let elapsed = clock.started.elapsed();
        clock.pushed = clock.pushed.max(elapsed);
        while clock.pushed < elapsed + SOUND_LEAD {
            let block = match clock.block.take() {
                Some(block) => block,
                None if self.sounds.is_idle() => break,
                None => {
                    let mut block = vec![0; SOUND_BLOCK_FRAMES * 2];
                    self.sounds.render(&mut block);
                    block
                }
            };
            if !self.audio.push_local(2, &block) {
                clock.block = Some(block);
                break;
            }
            clock.pushed += Duration::from_millis(10);
        }
        self.sounds_running = self.can_play() && (clock.block.is_some() || !self.sounds.is_idle());
        self.sounds_running
    }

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
                self.played.insert(update.stream, *update);
            }
        }
    }

    fn silence(&mut self) {
        for (owner, key) in self.owners.drain().map(|(_, owner)| owner) {
            self.speaking.entry(owner).or_default().push((key, false));
        }
        self.played.clear();
    }

    fn release(&mut self, stream: u32) {
        if self.owners.remove(&stream).is_some() {
            self.played.remove(&stream);
            self.audio.remove_remote(stream);
        }
    }
}

fn device_choice(device: Option<String>) -> DeviceChoice {
    device.map_or(DeviceChoice::Default, DeviceChoice::Label)
}

fn input_channels(device: Option<String>) -> Option<u16> {
    let id = match device_choice(device) {
        DeviceChoice::Default => None,
        choice => Some(choice.resolve(&list_devices(DeviceDirection::Input).ok()?)?),
    };
    resolve_device(DeviceDirection::Input, id.as_deref())
        .ok()?
        .supported_input_configs()
        .ok()?
        .map(|range| range.channels())
        .max()
}
