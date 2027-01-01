// SPDX-License-Identifier: AGPL-3.0-or-later

use crate::audio::enhanced::NoiseControl;
use crate::audio::io::{EchoCanceller, INPUT_GAIN_MAX, input_gain_q12_from_volume};
use crate::audio::reference::{CaptureInput, stamp_from_pts_us};
use fluxer_voice_client_core::dsp::{
    ApmConfig, CaptureChain, CaptureConfig, FRAME_SAMPLES, Frame10ms, NsMode, VadThresholds,
};

use super::hub::AudioHub;
use super::muted_speech::QuietGate;
use crate::command::{ConnectionHandle, MicrophoneSettings, NoiseSuppression};
use crate::host::audio::{AudioProcessing, DEVICE_FRAMES_PER_TICK_MAX};
use crate::host::capture::{CaptureControl, CaptureThread, DeviceFrame, FrameWaker};

pub const CHANNELS_MAX: u16 = 2;

const DEVICE_FRAME_SAMPLES: u64 = 2 * FRAME_SAMPLES as u64;
const MUTED_BACKLOG_SAMPLES_MAX: u64 = 48_000;
const THRESHOLD_MAX: f32 = 100.0;
const THRESHOLD_DEFAULT: f32 = 50.0;
const PROBABILITY_PER_STEP: f32 = 0.005;

pub struct Capture {
    connection: ConnectionHandle,
    thread: CaptureThread,
    settings: MicrophoneSettings,
    canceller: EchoCanceller,
    frame: Box<DeviceFrame>,
    muted_until: Option<u64>,
    quiet: QuietGate,
}

impl Capture {
    pub fn open(
        settings: MicrophoneSettings,
        connection: ConnectionHandle,
        hub: &AudioHub,
        waker: FrameWaker,
    ) -> Option<Self> {
        let canceller = EchoCanceller::default();
        let channels = channels(&settings);
        let mut chain = CaptureChain::new(CaptureConfig {
            channels,
            apm: apm(&settings, canceller),
            vad: vad(&settings),
        })
        .ok()?;
        CaptureInput::prepare(&mut chain).ok()?;
        let mut noise = NoiseControl;
        noise
            .apply(&mut chain, noise_mode(&settings, canceller))
            .ok()?;
        let thread = CaptureThread::spawn(1, chain, noise, Some(waker)).ok()?;
        #[cfg(target_os = "android")]
        crate::android::set_direct_input(settings.music);
        hub.set_processing(processing(&settings));
        hub.set_input_gain_q12(gain_q12(settings.gain));
        hub.start_capture(connection, channels);
        hub.set_muted(settings.muted);
        Some(Self {
            connection,
            thread,
            settings,
            canceller,
            frame: Box::new(DeviceFrame::new()),
            muted_until: None,
            quiet: QuietGate::default(),
        })
    }

    pub fn close(self, hub: &AudioHub) {
        hub.stop_capture(self.connection);
        self.thread.stop();
    }

    pub fn settings(&self) -> &MicrophoneSettings {
        &self.settings
    }

    pub fn channels(&self) -> u16 {
        channels(&self.settings)
    }

    pub fn fits(&self, settings: &MicrophoneSettings) -> bool {
        channels(settings) == self.channels()
            && (cfg!(not(target_os = "android")) || settings.music == self.settings.music)
    }

    pub fn configure(&mut self, settings: MicrophoneSettings, hub: &AudioHub) {
        let previous = std::mem::replace(&mut self.settings, settings);
        if previous.muted && !settings.muted {
            self.discard_captured(hub);
        }
        if processing(&previous) != processing(&settings) {
            hub.set_processing(processing(&settings));
        }
        let filters = apm(&settings, self.canceller);
        if apm(&previous, self.canceller) != filters {
            self.thread.control(CaptureControl::Apm(filters));
        }
        if previous.activity_threshold != settings.activity_threshold {
            self.thread.control(CaptureControl::Vad(vad(&settings)));
        }
        let noise = noise_mode(&settings, self.canceller);
        if noise_mode(&previous, self.canceller) != noise {
            self.thread.control(CaptureControl::Noise(noise));
        }
        if previous.gain != settings.gain {
            hub.set_input_gain_q12(gain_q12(settings.gain));
        }
        if settings.muted != previous.muted {
            hub.set_muted(settings.muted);
        }
    }

    fn discard_captured(&mut self, hub: &AudioHub) {
        while hub.drain_capture(self.connection, &mut self.frame) {}
        while self.thread.take_frame().is_some() {}
    }

    pub fn set_canceller(&mut self, canceller: EchoCanceller) {
        if self.canceller == canceller {
            return;
        }
        let previous = std::mem::replace(&mut self.canceller, canceller);
        self.thread
            .control(CaptureControl::Apm(apm(&self.settings, canceller)));
        let noise = noise_mode(&self.settings, canceller);
        if noise_mode(&self.settings, previous) != noise {
            self.thread.control(CaptureControl::Noise(noise));
        }
    }

    pub fn detects_muted_speech(&self, hub: &AudioHub) -> bool {
        self.settings.muted
            && self.settings.detects_muted_speech
            && !hub.is_deafened()
            && hub.is_active()
    }

    pub fn pull(&mut self, hub: &AudioHub) -> bool {
        let muted = self.settings.muted;
        let wanted = !muted || self.detects_muted_speech(hub);
        let mut captured = false;
        for _ in 0..DEVICE_FRAMES_PER_TICK_MAX {
            if !hub.drain_capture(self.connection, &mut self.frame) {
                break;
            }
            captured = true;
            if wanted
                && self.frame.channels() == self.channels()
                && (!muted || self.quiet.lets_through(self.frame.pcm()))
            {
                self.thread.shared().push_device(&self.frame);
                if muted {
                    self.muted_until =
                        Some(stamp_from_pts_us(self.frame.pts_us) + DEVICE_FRAME_SAMPLES);
                }
            }
        }
        captured
    }

    pub fn take_frame(&mut self) -> Option<Frame10ms> {
        loop {
            let frame = self.thread.take_frame()?.frame;
            if self.settings.muted || !self.was_muted(frame.stamp()) {
                return Some(frame);
            }
        }
    }

    fn was_muted(&mut self, stamp: u64) -> bool {
        let muted = is_backlog(stamp, self.muted_until);
        if !muted {
            self.muted_until = None;
        }
        muted
    }
}

fn is_backlog(stamp: u64, muted_until: Option<u64>) -> bool {
    muted_until
        .and_then(|end| end.checked_sub(stamp))
        .is_some_and(|behind| (1..=MUTED_BACKLOG_SAMPLES_MAX).contains(&behind))
}

fn channels(settings: &MicrophoneSettings) -> u16 {
    if settings.stereo && !settings.echo_cancellation && !settings.auto_gain {
        CHANNELS_MAX
    } else {
        1
    }
}

fn processing(settings: &MicrophoneSettings) -> AudioProcessing {
    AudioProcessing {
        echo_reference: settings.echo_cancellation,
        auto_gain: settings.auto_gain,
        os_effects: settings.system_effects,
    }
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
    if channels(settings) != 1 {
        return NsMode::Off;
    }
    match settings.noise_suppression {
        NoiseSuppression::Off => NsMode::Off,
        NoiseSuppression::System if canceller == EchoCanceller::AppleVoiceProcessing => NsMode::Off,
        NoiseSuppression::System | NoiseSuppression::Rnnoise => NsMode::Rnnoise,
    }
}

fn gain_q12(gain: f32) -> u32 {
    let gain = if gain.is_finite() { gain } else { 1.0 };
    input_gain_q12_from_volume(gain.clamp(0.0, INPUT_GAIN_MAX))
}

#[cfg(test)]
mod tests {
    use super::*;

    const DIRECT: MicrophoneSettings = MicrophoneSettings {
        music: true,
        echo_cancellation: false,
        auto_gain: false,
        noise_suppression: NoiseSuppression::Off,
        ..MicrophoneSettings::DEFAULT
    };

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
        let canceller = EchoCanceller::default();
        assert_eq!(apm(&DIRECT, canceller), ApmConfig::OFF);
        assert_eq!(noise_mode(&DIRECT, canceller), NsMode::Off);
        assert!(apm(&MicrophoneSettings::default(), canceller).high_pass_enabled);
    }

    #[test]
    fn stereo_needs_every_filter_out_of_the_way() {
        let stereo = MicrophoneSettings {
            stereo: true,
            ..DIRECT
        };
        assert_eq!(channels(&stereo), 2);
        for blocked in [
            MicrophoneSettings {
                echo_cancellation: true,
                ..stereo
            },
            MicrophoneSettings {
                auto_gain: true,
                ..stereo
            },
            DIRECT,
        ] {
            assert_eq!(channels(&blocked), 1);
        }
        let filtered = MicrophoneSettings {
            noise_suppression: NoiseSuppression::Rnnoise,
            ..stereo
        };
        assert_eq!(channels(&filtered), 2);
        assert_eq!(noise_mode(&filtered, EchoCanceller::default()), NsMode::Off);
    }

    #[test]
    fn only_frames_from_before_the_unmute_are_left_out() {
        let end = 960_000;
        assert!(!is_backlog(end, None));
        assert!(is_backlog(end - 480, Some(end)));
        assert!(!is_backlog(end, Some(end)));
        assert!(!is_backlog(end + 480, Some(end)));
        assert!(!is_backlog(0, Some(end)));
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
