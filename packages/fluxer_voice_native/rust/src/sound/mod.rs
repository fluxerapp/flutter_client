// SPDX-License-Identifier: AGPL-3.0-or-later

mod decode;
mod encode;
mod mixer;

pub use decode::decode;
pub use encode::encode;
pub use mixer::{Mixer, SoundId};

pub const SAMPLE_RATE: u32 = 48_000;

#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct Clip {
    pub channels: usize,
    pub samples: Vec<i16>,
}

impl Clip {
    pub fn new(channels: usize, samples: Vec<i16>) -> Option<Self> {
        let valid = (1..=2).contains(&channels)
            && !samples.is_empty()
            && samples.len().is_multiple_of(channels);
        valid.then_some(Self { channels, samples })
    }

    pub fn frames(&self) -> usize {
        self.samples.len() / self.channels
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    const SECONDS_MAX: u32 = 60;

    fn tone(rate: u32, seconds: f32) -> Vec<i16> {
        (0..(rate as f32 * seconds) as usize)
            .map(|index| {
                let turn = index as f32 / rate as f32 * 440.0 * std::f32::consts::TAU;
                (turn.sin() * 12_000.0) as i16
            })
            .collect()
    }

    fn wav(rate: u32, channels: u16, samples: &[i16]) -> Vec<u8> {
        let size = samples.len() as u32 * 2;
        let mut wav = b"RIFF".to_vec();
        wav.extend_from_slice(&(36 + size).to_le_bytes());
        wav.extend_from_slice(b"WAVEfmt ");
        wav.extend_from_slice(&16_u32.to_le_bytes());
        wav.extend_from_slice(&1_u16.to_le_bytes());
        wav.extend_from_slice(&channels.to_le_bytes());
        wav.extend_from_slice(&rate.to_le_bytes());
        wav.extend_from_slice(&(rate * u32::from(channels) * 2).to_le_bytes());
        wav.extend_from_slice(&(channels * 2).to_le_bytes());
        wav.extend_from_slice(&16_u16.to_le_bytes());
        wav.extend_from_slice(b"data");
        wav.extend_from_slice(&size.to_le_bytes());
        wav.extend(samples.iter().flat_map(|sample| sample.to_le_bytes()));
        wav
    }

    fn crossings(samples: impl Iterator<Item = i16>) -> usize {
        let samples: Vec<i16> = samples.collect();
        samples
            .windows(2)
            .filter(|pair| pair[0] < 0 && pair[1] >= 0)
            .count()
    }

    #[test]
    fn an_uploaded_sound_keeps_its_length_and_pitch() {
        let clip = Clip::new(1, tone(SAMPLE_RATE, 1.5)).expect("a clip");
        let encoded = encode(&clip).expect("an encoded sound");
        assert!(encoded.starts_with(b"OggS"));
        assert!(encoded.len() < 40_000);
        let decoded = decode(encoded, SECONDS_MAX, 2).expect("a decoded sound");
        assert_eq!(decoded.channels, 1);
        assert_eq!(decoded.frames(), clip.frames());
        let pitch = crossings(decoded.samples.iter().copied());
        assert!((655..=665).contains(&pitch), "{pitch}");
        let loudest = decoded.samples.iter().map(|sample| sample.abs()).max();
        assert!(loudest > Some(10_000));
    }

    #[test]
    fn other_sample_rates_are_converted() {
        let stereo: Vec<i16> = tone(44_100, 1.0)
            .into_iter()
            .flat_map(|sample| [sample, 0])
            .collect();
        let clip = decode(wav(44_100, 2, &stereo), SECONDS_MAX, 2).expect("a decoded sound");
        assert_eq!(clip.channels, 2);
        assert!(clip.frames().abs_diff(48_000) <= 1, "{}", clip.frames());
        let left = crossings(clip.samples.iter().step_by(2).copied());
        assert!((435..=442).contains(&left), "{left}");
        assert!(
            clip.samples
                .iter()
                .skip(1)
                .step_by(2)
                .all(|right| right.abs() < 50)
        );
    }

    #[test]
    fn a_stereo_sound_can_be_read_as_mono() {
        let stereo: Vec<i16> = [8_000, 4_000].repeat(4_800);
        let clip = decode(wav(SAMPLE_RATE, 2, &stereo), SECONDS_MAX, 1).expect("a decoded sound");
        assert_eq!((clip.channels, clip.frames()), (1, 4_800));
        assert!(clip.samples.iter().all(|sample| sample.abs_diff(6_000) < 2));
    }

    #[test]
    fn refuses_what_it_cannot_use() {
        assert_eq!(decode(b"not a sound".to_vec(), SECONDS_MAX, 2), None);
        assert_eq!(decode(Vec::new(), SECONDS_MAX, 2), None);
        assert_eq!(decode(wav(8_000, 1, &tone(8_000, 3.0)), 2, 2), None);
        assert_eq!(Clip::new(3, vec![0; 3]), None);
        assert_eq!(Clip::new(2, vec![0; 3]), None);
    }
}
