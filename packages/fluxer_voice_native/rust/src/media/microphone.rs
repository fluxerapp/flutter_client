// SPDX-License-Identifier: AGPL-3.0-or-later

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
use crate::command::{ConnectionHandle, MicrophoneSettings, NoiseSuppression};
use crate::host::audio::DEVICE_FRAMES_PER_TICK_MAX;
use crate::host::capture::{CaptureControl, CaptureThread, DeviceFrame, FrameWaker};

const CHANNELS: u16 = 1;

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
            vad: VadThresholds::default(),
        })
        .ok()?;
        CaptureInput::prepare(&mut chain).ok()?;
        let mut noise = NoiseControl;
        noise.apply(&mut chain, noise_mode(&settings)).ok()?;
        let capture = CaptureThread::spawn(1, chain, noise, Some(waker)).ok()?;
        let encoder = encoder(&settings)?;
        hub.set_processing(settings.echo_cancellation, settings.auto_gain);
        hub.set_input_gain_q12(gain_q12(settings.gain));
        hub.start_capture(connection, CHANNELS);
        let mut microphone = Self {
            connection,
            capture,
            encoder,
            gate: MicGate::new(gate_mode(&settings)),
            settings,
            canceller,
            opus: OpusSettings::default(),
            dtx: false,
            target_bitrate: None,
            ceiling: None,
            frame: Box::new(DeviceFrame::new()),
            pcm: [0.0; FRAME_SAMPLES * CHANNELS as usize],
            second_half: false,
            live: false,
            resumed: false,
            speaking: false,
            level_sum: 0.0,
            level_samples: 0,
        };
        microphone.sync_gate();
        Some(microphone)
    }

    pub fn close(self, hub: &AudioHub) {
        hub.stop_capture(self.connection);
        self.capture.stop();
    }

    pub fn configure(&mut self, settings: MicrophoneSettings, hub: &AudioHub) {
        let previous = std::mem::replace(&mut self.settings, settings);
        if (previous.echo_cancellation, previous.auto_gain)
            != (settings.echo_cancellation, settings.auto_gain)
        {
            hub.set_processing(settings.echo_cancellation, settings.auto_gain);
            self.capture
                .control(CaptureControl::Apm(apm(&settings, self.canceller)));
        }
        if noise_mode(&previous) != noise_mode(&settings) {
            self.capture
                .control(CaptureControl::Noise(noise_mode(&settings)));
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
        }
        if settings.muted != previous.muted {
            self.resumed = false;
        }
        self.sync_bitrate();
        self.sync_gate();
    }

    pub fn set_canceller(&mut self, canceller: EchoCanceller) {
        if self.canceller != canceller {
            self.canceller = canceller;
            self.capture
                .control(CaptureControl::Apm(apm(&self.settings, canceller)));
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
        self.opus = settings;
        let _ = self.encoder.apply(settings);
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

    pub fn pull(&mut self, hub: &AudioHub) {
        self.resumed &= hub.is_active();
        for _ in 0..DEVICE_FRAMES_PER_TICK_MAX {
            if !hub.drain_capture(self.connection, &mut self.frame) {
                return;
            }
            if !self.settings.muted && self.frame.channels() == CHANNELS {
                self.capture.shared().push_device(&self.frame);
            }
        }
    }

    pub fn send(&mut self, session: &mut ClientSession, now: Micros) -> bool {
        let mut sent = false;
        while let Some(captured) = self.capture.take_frame() {
            if !self.resumed {
                self.resumed = true;
                let _ = session.resume_audio(AudioSource::Microphone, now);
            }
            let frame = &captured.frame;
            self.speaking = frame.speaking();
            let first_half = !self.second_half;
            self.second_half = first_half;
            let blocked = self.settings.muted
                || (self.settings.push_to_talk && !self.settings.push_to_talk_held);
            if blocked && self.live {
                self.halt();
            }
            if !blocked && !self.live && first_half {
                self.live = true;
            }
            if self.live {
                sent |= self.encode(frame, session, now);
            } else if !first_half {
                let _ = session.skip_audio(AudioSource::Microphone, now);
            }
        }
        sent
    }

    fn encode(&mut self, frame: &Frame10ms, session: &mut ClientSession, now: Micros) -> bool {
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
            return false;
        };
        let level = audio_level_dbov(self.level_sum, self.level_samples);
        self.level_sum = 0.0;
        self.level_samples = 0;
        let Some(opus) = encoded.ok().flatten().filter(|packet| !packet.is_empty()) else {
            let _ = session.skip_audio(AudioSource::Microphone, now);
            return false;
        };
        session
            .push_voice_frame(
                VoiceFrame {
                    opus,
                    level_dbov: level,
                    gate,
                },
                now,
            )
            .is_ok()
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
        ..ApmConfig::default()
    }
}

fn noise_mode(settings: &MicrophoneSettings) -> NsMode {
    match settings.noise_suppression {
        NoiseSuppression::Off => NsMode::Off,
        NoiseSuppression::Rnnoise => NsMode::Rnnoise,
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
