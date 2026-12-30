// SPDX-License-Identifier: AGPL-3.0-or-later

use std::sync::Arc;

use crate::audio::enhanced::NoiseControl;
use crate::audio::io::{EchoCanceller, INPUT_GAIN_MAX, input_gain_q12_from_volume};
use crate::audio::reference::CaptureInput;
use fluxer_voice_client_core::dsp::{
    ApmConfig, CaptureChain, CaptureConfig, FRAME_SAMPLES, Frame10ms, NsMode, VadThresholds,
};
use fluxer_voice_client_core::voice::{
    GateMode, MicGate, OpusSettings, VoiceEncoder, VoiceEncoderConfig, audio_level_dbov,
};
use fluxer_voice_client_core::{AudioSource, ClientSession, MediaSession, Micros, VoiceFrame};

use super::hub::AudioHub;
use super::input_meter::InputLevel;
#[cfg(target_os = "android")]
use crate::android::microphone_held as is_held;
use crate::command::{ConnectionHandle, MicrophoneSettings, NoiseSuppression};
use crate::host::audio::DEVICE_FRAMES_PER_TICK_MAX;
use crate::host::capture::{CaptureControl, CaptureThread, DeviceFrame, FrameWaker};

const CHANNELS: u16 = 1;
const COMPLEXITY_MAX: u8 = if cfg!(any(target_os = "android", target_os = "ios")) {
    5
} else {
    10
};

const THRESHOLD_MAX: f32 = 100.0;
const THRESHOLD_DEFAULT: f32 = 50.0;
const PROBABILITY_PER_STEP: f32 = 0.005;

pub struct Microphone {
    connection: ConnectionHandle,
    capture: CaptureThread,
    encoder: VoiceEncoder,
    gate: MicGate,
    settings: MicrophoneSettings,
    canceller: EchoCanceller,
    opus: OpusSettings,
    dtx: bool,
    target_bitrate: Option<u32>,
    ceiling: Option<u32>,
    frame: Box<DeviceFrame>,
    pcm: [f32; FRAME_SAMPLES * CHANNELS as usize],
    second_half: bool,
    live: bool,
    resumed: bool,
    speaking: bool,
    input_level: InputLevel,
    level_sum: f64,
    level_samples: usize,
}

impl Microphone {
    pub fn open(
        settings: MicrophoneSettings,
        connection: ConnectionHandle,
        hub: &AudioHub,
        waker: FrameWaker,
    ) -> Option<Self> {
        let canceller = EchoCanceller::default();
        let mut chain = CaptureChain::new(CaptureConfig {
            channels: CHANNELS,
            apm: apm(&settings, canceller),
            vad: vad(&settings),
        })
        .ok()?;
        CaptureInput::prepare(&mut chain).ok()?;
        let mut noise = NoiseControl;
        noise
            .apply(&mut chain, noise_mode(&settings, canceller))
            .ok()?;
        let capture = CaptureThread::spawn(1, chain, noise, Some(waker)).ok()?;
        let encoder = encoder(&settings)?;
        hub.set_processing(settings.echo_cancellation, settings.auto_gain);
        hub.set_input_gain_q12(gain_q12(settings.gain));
        hub.start_capture(connection, CHANNELS);
        hub.set_muted(settings.muted);
        let mut microphone = Self {
            connection,
            capture,
            encoder,
            gate: MicGate::new(gate_mode(&settings)),
            settings,
            canceller,
            opus: limited(OpusSettings::default()),
            dtx: false,
            target_bitrate: None,
            ceiling: None,
            frame: Box::new(DeviceFrame::new()),
            pcm: [0.0; FRAME_SAMPLES * CHANNELS as usize],
            second_half: false,
            live: false,
            resumed: false,
            speaking: false,
            input_level: InputLevel::new(Arc::clone(hub.input_meter())),
            level_sum: 0.0,
            level_samples: 0,
        };
        microphone.sync_gate();
        Some(microphone)
    }

    pub fn close(mut self, hub: &AudioHub) {
        self.input_level.silence();
        hub.stop_capture(self.connection);
        self.capture.stop();
    }

    pub fn configure(&mut self, settings: MicrophoneSettings, hub: &AudioHub) {
        let previous = std::mem::replace(&mut self.settings, settings);
        if (previous.echo_cancellation, previous.auto_gain)
            != (settings.echo_cancellation, settings.auto_gain)
        {
            hub.set_processing(settings.echo_cancellation, settings.auto_gain);
        }
        let filters = apm(&settings, self.canceller);
        if apm(&previous, self.canceller) != filters {
            self.capture.control(CaptureControl::Apm(filters));
        }
        if previous.activity_threshold != settings.activity_threshold {
            self.capture.control(CaptureControl::Vad(vad(&settings)));
        }
        let noise = noise_mode(&settings, self.canceller);
        if noise_mode(&previous, self.canceller) != noise {
            self.capture.control(CaptureControl::Noise(noise));
        }
        if previous.gain != settings.gain {
            hub.set_input_gain_q12(gain_q12(settings.gain));
        }
        if previous.music != settings.music {
            if let Some(encoder) = encoder(&settings) {
                self.encoder = encoder;
                let _ = self.encoder.apply(self.opus);
            }
            self.halt();
        }
        if settings.muted && !previous.muted {
            self.halt();
            self.second_half = false;
            self.input_level.silence();
        }
        if settings.muted != previous.muted {
            hub.set_muted(settings.muted);
            self.resumed = false;
        }
        self.sync_bitrate();
        self.sync_gate();
    }

    pub fn reconnect(&mut self) {
        self.resumed = false;
        self.halt();
        self.input_level.silence();
    }

    pub fn set_canceller(&mut self, canceller: EchoCanceller) {
        if self.canceller == canceller {
            return;
        }
        let previous = std::mem::replace(&mut self.canceller, canceller);
        self.capture
            .control(CaptureControl::Apm(apm(&self.settings, canceller)));
        let noise = noise_mode(&self.settings, canceller);
        if noise_mode(&self.settings, previous) != noise {
            self.capture.control(CaptureControl::Noise(noise));
        }
    }

    pub fn set_target_bitrate(&mut self, bps: Option<u32>) {
        self.target_bitrate = bps;
        self.sync_bitrate();
    }

    pub fn set_ceiling(&mut self, bps: Option<u32>) {
        self.ceiling = bps;
        self.sync_bitrate();
    }

    pub fn apply_opus(&mut self, settings: OpusSettings) {
        self.opus = limited(settings);
        let _ = self.encoder.apply(self.opus);
    }

    pub fn set_dtx(&mut self, dtx: bool) {
        self.dtx = dtx;
        self.sync_gate();
    }

    pub fn dtx_allowed(&self) -> bool {
        !self.settings.music
    }

    pub fn speaking(&self) -> bool {
        self.live && self.speaking
    }

    pub fn has_priority(&self) -> bool {
        self.settings.priority
    }

    pub fn is_muted(&self) -> bool {
        self.settings.muted
    }

    pub fn pull(&mut self, hub: &AudioHub) -> bool {
        self.resumed &= hub.is_active();
        let mut captured = false;
        for _ in 0..DEVICE_FRAMES_PER_TICK_MAX {
            if !hub.drain_capture(self.connection, &mut self.frame) {
                break;
            }
            captured = true;
            if !self.settings.muted && self.frame.channels() == CHANNELS {
                self.capture.shared().push_device(&self.frame);
            }
        }
        captured
    }

    pub fn send(&mut self, session: &mut ClientSession, now: Micros) {
        while let Some(captured) = self.capture.take_frame() {
            if !self.resumed {
                self.resumed = true;
                let _ = session.resume_audio(AudioSource::Microphone, now);
            }
            let frame = &captured.frame;
            self.speaking = frame.speaking();
            if !self.settings.muted {
                self.input_level.measure(frame.pcm());
            }
            let first_half = !self.second_half;
            self.second_half = first_half;
            let blocked = self.settings.muted
                || is_held()
                || (self.settings.push_to_talk && !self.settings.push_to_talk_held);
            if blocked && self.live {
                self.halt();
            }
            if !blocked && !self.live && first_half {
                self.live = true;
            }
            if self.live {
                self.encode(frame, session, now);
            } else if !first_half {
                let _ = session.skip_audio(AudioSource::Microphone, now);
            }
        }
    }

    fn encode(&mut self, frame: &Frame10ms, session: &mut ClientSession, now: Micros) {
        self.pcm.copy_from_slice(frame.pcm());
        let gate = self
            .gate
            .process(&mut self.pcm, frame.channels(), frame.speaking());
        self.level_sum += self
            .pcm
            .iter()
            .map(|sample| f64::from(sample.clamp(-1.0, 1.0)))
            .filter(|sample| !sample.is_nan())
            .map(|sample| sample * sample)
            .sum::<f64>();
        self.level_samples += self.pcm.len();
        let encoded = self.encoder.push_10ms(&self.pcm);
        let Some(gate) = gate else {
            return;
        };
        let level = audio_level_dbov(self.level_sum, self.level_samples);
        self.level_sum = 0.0;
        self.level_samples = 0;
        let Some(opus) = encoded.ok().flatten().filter(|packet| !packet.is_empty()) else {
            let _ = session.skip_audio(AudioSource::Microphone, now);
            return;
        };
        let _ = session.push_voice_frame(
            VoiceFrame {
                opus,
                level_dbov: level,
                gate,
            },
            now,
        );
    }

    fn halt(&mut self) {
        self.live = false;
        self.gate.reset();
        self.level_sum = 0.0;
        self.level_samples = 0;
        let _ = self.encoder.reset();
    }

    fn sync_gate(&mut self) {
        self.gate.set_mode(gate_mode(&self.settings));
        self.gate.set_dtx(self.dtx && !self.settings.music);
    }

    fn sync_bitrate(&mut self) {
        let limit = self.ceiling.map_or(self.settings.bitrate, |ceiling| {
            ceiling.min(self.settings.bitrate)
        });
        let bps = self
            .target_bitrate
            .map_or(limit, |target| target.min(limit));
        let _ = self.encoder.set_bitrate(bps);
    }
}

#[cfg(not(target_os = "android"))]
fn is_held() -> bool {
    false
}

fn limited(settings: OpusSettings) -> OpusSettings {
    OpusSettings {
        complexity: settings.complexity.min(COMPLEXITY_MAX),
        ..settings
    }
}

fn encoder(settings: &MicrophoneSettings) -> Option<VoiceEncoder> {
    VoiceEncoder::new(VoiceEncoderConfig {
        channels: CHANNELS,
        bitrate_bps: settings.bitrate,
        music: settings.music,
    })
    .ok()
}

fn apm(settings: &MicrophoneSettings, canceller: EchoCanceller) -> ApmConfig {
    let system = canceller == EchoCanceller::AppleVoiceProcessing;
    ApmConfig {
        aec_enabled: settings.echo_cancellation && !system,
        agc_enabled: settings.auto_gain && !system,
        high_pass_enabled: !settings.music,
    }
}

fn vad(settings: &MicrophoneSettings) -> VadThresholds {
    let defaults = VadThresholds::default();
    let Some(threshold) = settings
        .activity_threshold
        .filter(|value| value.is_finite())
    else {
        return defaults;
    };
    let shift = (threshold.clamp(0.0, THRESHOLD_MAX) - THRESHOLD_DEFAULT) * PROBABILITY_PER_STEP;
    VadThresholds {
        on: defaults.on + shift,
        off: defaults.off + shift,
    }
}

fn noise_mode(settings: &MicrophoneSettings, canceller: EchoCanceller) -> NsMode {
    match settings.noise_suppression {
        NoiseSuppression::Off => NsMode::Off,
        NoiseSuppression::System if canceller == EchoCanceller::AppleVoiceProcessing => NsMode::Off,
        NoiseSuppression::System | NoiseSuppression::Rnnoise => NsMode::Rnnoise,
    }
}

fn gate_mode(settings: &MicrophoneSettings) -> GateMode {
    if settings.music {
        GateMode::Open
    } else if settings.push_to_talk {
        GateMode::PushToTalk
    } else {
        GateMode::VoiceActivity
    }
}

fn gain_q12(gain: f32) -> u32 {
    let gain = if gain.is_finite() { gain } else { 1.0 };
    input_gain_q12_from_volume(gain.clamp(0.0, INPUT_GAIN_MAX))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn the_system_replaces_the_software_filters_only_while_it_runs() {
        let settings = MicrophoneSettings {
            noise_suppression: NoiseSuppression::System,
            ..MicrophoneSettings::default()
        };
        let system = EchoCanceller::AppleVoiceProcessing;
        assert_eq!(noise_mode(&settings, system), NsMode::Off);
        assert!(!apm(&settings, system).aec_enabled);
        assert!(!apm(&settings, system).agc_enabled);
        let software = EchoCanceller::default();
        assert_eq!(noise_mode(&settings, software), NsMode::Rnnoise);
        assert!(apm(&settings, software).aec_enabled);
        assert!(apm(&settings, software).agc_enabled);
    }

    #[test]
    fn direct_input_is_left_untouched() {
        let settings = MicrophoneSettings {
            music: true,
            echo_cancellation: false,
            auto_gain: false,
            noise_suppression: NoiseSuppression::Off,
            ..MicrophoneSettings::default()
        };
        let canceller = EchoCanceller::default();
        assert_eq!(apm(&settings, canceller), ApmConfig::OFF);
        assert_eq!(noise_mode(&settings, canceller), NsMode::Off);
        assert!(apm(&MicrophoneSettings::default(), canceller).high_pass_enabled);
    }

    #[test]
    fn a_higher_threshold_needs_clearer_speech() {
        let at = |activity_threshold| {
            vad(&MicrophoneSettings {
                activity_threshold,
                ..MicrophoneSettings::default()
            })
        };
        assert_eq!(at(None), VadThresholds::default());
        assert_eq!(at(Some(50.0)), VadThresholds::default());
        assert_eq!(at(Some(f32::NAN)), VadThresholds::default());
        assert!(at(Some(80.0)).on > at(None).on);
        assert!(at(Some(20.0)).on < at(None).on);
        for edge in [-10.0, 0.0, 100.0, 300.0] {
            assert!(at(Some(edge)).is_valid());
        }
    }

    #[test]
    fn a_chosen_software_filter_stays_on_with_the_system() {
        let settings = MicrophoneSettings::default();
        let system = EchoCanceller::AppleVoiceProcessing;
        assert_eq!(noise_mode(&settings, system), NsMode::Rnnoise);
    }
}
