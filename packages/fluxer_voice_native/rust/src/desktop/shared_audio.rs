// SPDX-License-Identifier: AGPL-3.0-or-later

use crate::audio::io::RateConverter;
use crate::screen_audio::{SCREEN_AUDIO_CHANNELS_MAX, SCREEN_AUDIO_SAMPLE_RATE_HZ, ScreenAudioPcm};

const SAMPLE_SCALE: f32 = 32_768.0;

#[derive(Default)]
pub struct SharedAudio {
    converters: Vec<RateConverter>,
    input: Vec<i16>,
    output: Vec<i16>,
}

impl SharedAudio {
    pub fn convert(
        &mut self,
        samples: &[i16],
        channels: usize,
        sample_rate: u32,
    ) -> Option<ScreenAudioPcm> {
        if channels == 0 || samples.is_empty() {
            return None;
        }
        let kept = channels.min(SCREEN_AUDIO_CHANNELS_MAX as usize);
        if self.converters.len() != kept
            || self
                .converters
                .iter()
                .any(|converter| converter.source_rate_hz() != sample_rate)
        {
            self.converters = (0..kept)
                .map(|_| RateConverter::new(sample_rate, SCREEN_AUDIO_SAMPLE_RATE_HZ).ok())
                .collect::<Option<_>>()?;
        }
        let mut mixed = Vec::new();
        for (channel, converter) in self.converters.iter_mut().enumerate() {
            self.input.clear();
            self.input
                .extend(samples.iter().skip(channel).step_by(channels));
            self.output
                .reserve(converter.output_frames_max(self.input.len()));
            converter.process(&self.input, &mut self.output);
            mixed.resize(self.output.len() * kept, 0.0);
            for (frame, sample) in self.output.iter().enumerate() {
                mixed[frame * kept + channel] = f32::from(*sample) / SAMPLE_SCALE;
            }
        }
        ScreenAudioPcm::new(mixed, SCREEN_AUDIO_SAMPLE_RATE_HZ, kept as u32)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn audio_at_another_rate_keeps_its_length() {
        let mut audio = SharedAudio::default();
        let second: usize = (0..100)
            .filter_map(|_| audio.convert(&[1_000; 882], 2, 44_100))
            .map(|pcm| pcm.frames())
            .sum();
        assert!((46_000..=48_000).contains(&second), "{second} frames");
    }

    #[test]
    fn surround_sound_keeps_its_front_channels() {
        let mut audio = SharedAudio::default();
        let samples: Vec<i16> = (0..480)
            .flat_map(|_| [16_384, -16_384, 1, 2, 3, 4])
            .collect();
        let pcm = audio.convert(&samples, 6, 48_000);
        let expected = ScreenAudioPcm::new([0.5, -0.5].repeat(480), 48_000, 2);
        assert_eq!(pcm, expected);
        assert_eq!(audio.convert(&[], 2, 48_000), None);
    }
}
