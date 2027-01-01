// SPDX-License-Identifier: AGPL-3.0-or-later

use std::sync::Arc;

use crate::audio::io::EchoCanceller;
use fluxer_voice_client_core::dsp::{FRAME_SAMPLES, Frame10ms};
use fluxer_voice_client_core::voice::{
    GateMode, MicGate, OpusSettings, VoiceEncoder, VoiceEncoderConfig, audio_level_dbov,
};
use fluxer_voice_client_core::{AudioSource, ClientSession, MediaSession, Micros, VoiceFrame};

use super::capture::{CHANNELS_MAX, Capture};
use super::hub::AudioHub;
use super::input_meter::InputLevel;
use super::muted_speech::SpeechHold;
#[cfg(target_os = "android")]
use crate::android::microphone_held as is_held;
use crate::command::{ConnectionHandle, MicrophoneSettings};
use crate::host::capture::FrameWaker;

const COMPLEXITY_MAX: u8 = if cfg!(any(target_os = "android", target_os = "ios")) {
    5
} else {
    10
};

pub struct Microphone {
    capture: Capture,
    encoder: VoiceEncoder,
    gate: MicGate,
    opus: OpusSettings,
    dtx: bool,
    target_bitrate: Option<u32>,
    ceiling: Option<u32>,
    pcm: [f32; FRAME_SAMPLES * CHANNELS_MAX as usize],
    second_half: bool,
    live: bool,
    resumed: bool,
    speaking: bool,
    input_level: InputLevel,
    muted_speech: SpeechHold,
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
        let capture = Capture::open(settings, connection, hub, waker)?;
        let encoder = match encoder(&settings, capture.channels()) {
            Some(encoder) => encoder,
            None => {
                capture.close(hub);
                return None;
            }
        };
        let mut microphone = Self {
            capture,
            encoder,
            gate: MicGate::new(gate_mode(&settings)),
            opus: limited(OpusSettings::default()),
            dtx: false,
            target_bitrate: None,
            ceiling: None,
            pcm: [0.0; FRAME_SAMPLES * CHANNELS_MAX as usize],
            second_half: false,
            live: false,
            resumed: false,
            speaking: false,
            input_level: InputLevel::new(Arc::clone(hub.input_meter())),
            muted_speech: SpeechHold::default(),
            level_sum: 0.0,
            level_samples: 0,
        };
        microphone.sync_gate();
        Some(microphone)
    }

    pub fn close(mut self, hub: &AudioHub) {
        self.input_level.silence();
        self.capture.close(hub);
    }

    pub fn fits(&self, settings: &MicrophoneSettings) -> bool {
        self.capture.fits(settings)
    }

    pub fn configure(&mut self, settings: MicrophoneSettings, hub: &AudioHub) {
        let previous = *self.capture.settings();
        self.capture.configure(settings, hub);
        if previous.music != settings.music {
            if let Some(encoder) = encoder(&settings, self.capture.channels()) {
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
        self.capture.set_canceller(canceller);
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
        !self.capture.settings().music
    }

    pub fn speaking(&self) -> bool {
        self.live && self.speaking
    }

    pub fn has_priority(&self) -> bool {
        self.capture.settings().priority
    }

    pub fn wants_frames(&self, hub: &AudioHub) -> bool {
        !self.capture.settings().muted || self.capture.detects_muted_speech(hub)
    }

    pub fn pull(&mut self, hub: &AudioHub) -> bool {
        self.resumed &= hub.is_active();
        if !self.capture.detects_muted_speech(hub) && self.muted_speech.stop() {
            hub.report_muted_speech(false);
        }
        self.capture.pull(hub)
    }

    pub fn send(&mut self, session: &mut ClientSession, hub: &AudioHub, now: Micros) {
        let settings = *self.capture.settings();
        let detects = self.capture.detects_muted_speech(hub);
        while let Some(frame) = self.capture.take_frame() {
            if settings.muted {
                if detects {
                    let speaking = self.muted_speech.observe(frame.speaking() && !is_held());
                    hub.report_muted_speech(speaking);
                }
                continue;
            }
            if !self.resumed {
                self.resumed = true;
                let _ = session.resume_audio(AudioSource::Microphone, now);
            }
            self.speaking = frame.speaking();
            self.input_level.measure(frame.pcm());
            let first_half = !self.second_half;
            self.second_half = first_half;
            let blocked = is_held() || (settings.push_to_talk && !settings.push_to_talk_held);
            if blocked && self.live {
                self.halt();
            }
            if !blocked && !self.live && first_half {
                self.live = true;
            }
            if self.live {
                self.encode(&frame, session, now);
            } else if !first_half {
                let _ = session.skip_audio(AudioSource::Microphone, now);
            }
        }
    }

    fn encode(&mut self, frame: &Frame10ms, session: &mut ClientSession, now: Micros) {
        let pcm = &mut self.pcm[..frame.pcm().len()];
        pcm.copy_from_slice(frame.pcm());
        let gate = self.gate.process(pcm, frame.channels(), frame.speaking());
        self.level_sum += pcm
            .iter()
            .map(|sample| f64::from(sample.clamp(-1.0, 1.0)))
            .filter(|sample| !sample.is_nan())
            .map(|sample| sample * sample)
            .sum::<f64>();
        self.level_samples += pcm.len();
        let encoded = self.encoder.push_10ms(pcm);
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
        self.gate.set_mode(gate_mode(self.capture.settings()));
        self.gate
            .set_dtx(self.dtx && !self.capture.settings().music);
    }

    fn sync_bitrate(&mut self) {
        let limit = self
            .ceiling
            .map_or(self.capture.settings().bitrate, |ceiling| {
                ceiling.min(self.capture.settings().bitrate)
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

fn encoder(settings: &MicrophoneSettings, channels: u16) -> Option<VoiceEncoder> {
    VoiceEncoder::new(VoiceEncoderConfig {
        channels,
        bitrate_bps: settings.bitrate,
        music: settings.music,
    })
    .ok()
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
