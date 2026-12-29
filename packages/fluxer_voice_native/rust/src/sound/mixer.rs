// SPDX-License-Identifier: AGPL-3.0-or-later

use super::{Clip, SAMPLE_RATE};

pub type SoundId = u32;

const RAMP_FRAMES: f32 = SAMPLE_RATE as f32 / 100.0;
const OUTPUT_CHANNELS: usize = 2;

struct Playing {
    id: SoundId,
    clip: Clip,
    frame: usize,
    gain: f32,
    target: f32,
    stopping: bool,
}

impl Playing {
    fn is_over(&self) -> bool {
        self.frame >= self.clip.frames() || self.stopping && self.gain <= 0.0
    }

    fn next_frame(&mut self) -> [f32; OUTPUT_CHANNELS] {
        let start = self.frame * self.clip.channels;
        let left = f32::from(self.clip.samples[start]);
        let right = f32::from(self.clip.samples[start + self.clip.channels - 1]);
        self.frame += 1;
        self.gain += (self.target - self.gain).clamp(-1.0 / RAMP_FRAMES, 1.0 / RAMP_FRAMES);
        [left * self.gain, right * self.gain]
    }
}

#[derive(Default)]
pub struct Mixer {
    playing: Vec<Playing>,
    ended: Vec<SoundId>,
}

impl Mixer {
    pub fn play(&mut self, id: SoundId, clip: Clip, gain: f32) {
        self.playing.push(Playing {
            id,
            clip,
            frame: 0,
            gain,
            target: gain,
            stopping: false,
        });
    }

    pub fn set_gain(&mut self, id: SoundId, gain: f32) {
        for sound in &mut self.playing {
            if sound.id == id && !sound.stopping {
                sound.target = gain;
            }
        }
    }

    pub fn stop(&mut self, id: SoundId) {
        for sound in &mut self.playing {
            if sound.id == id {
                sound.target = 0.0;
                sound.stopping = true;
            }
        }
    }

    pub fn clear(&mut self) {
        self.ended
            .extend(self.playing.drain(..).map(|sound| sound.id));
    }

    pub fn is_idle(&self) -> bool {
        self.playing.is_empty()
    }

    pub fn take_ended(&mut self) -> Vec<SoundId> {
        std::mem::take(&mut self.ended)
    }

    pub fn render(&mut self, out: &mut [i16]) {
        for frame in out.as_chunks_mut::<OUTPUT_CHANNELS>().0 {
            let mut mixed = [0.0; OUTPUT_CHANNELS];
            for sound in self.playing.iter_mut().filter(|sound| !sound.is_over()) {
                for (mixed, sample) in mixed.iter_mut().zip(sound.next_frame()) {
                    *mixed += sample;
                }
            }
            for (out, mixed) in frame.iter_mut().zip(mixed) {
                *out = mixed.clamp(f32::from(i16::MIN), f32::from(i16::MAX)) as i16;
            }
        }
        let ended = &mut self.ended;
        self.playing.retain(|sound| {
            let over = sound.is_over();
            if over {
                ended.push(sound.id);
            }
            !over
        });
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn clip(channels: usize, frames: usize, value: i16) -> Clip {
        Clip::new(channels, vec![value; frames * channels]).expect("a clip")
    }

    #[test]
    fn mixes_sounds_and_reports_the_end() {
        let mut mixer = Mixer::default();
        mixer.play(1, clip(1, 4, 1_000), 1.0);
        mixer.play(2, clip(2, 2, 500), 2.0);
        let mut out = [0; 8];
        mixer.render(&mut out);
        assert_eq!(
            out,
            [2_000, 2_000, 2_000, 2_000, 1_000, 1_000, 1_000, 1_000]
        );
        assert_eq!(mixer.take_ended(), [1, 2]);
        assert!(mixer.is_idle());
    }

    #[test]
    fn a_loud_mix_is_limited() {
        let mut mixer = Mixer::default();
        mixer.play(1, clip(1, 1, i16::MAX), 3.0);
        let mut out = [0; 2];
        mixer.render(&mut out);
        assert_eq!(out, [i16::MAX; 2]);
    }

    #[test]
    fn stopping_fades_out() {
        let mut mixer = Mixer::default();
        mixer.play(1, clip(1, 48_000, 10_000), 1.0);
        mixer.stop(1);
        let mut out = vec![0; RAMP_FRAMES as usize * 2 + 8];
        mixer.render(&mut out);
        assert!(out[0] > 9_900);
        assert!(out[RAMP_FRAMES as usize] > 4_000 && out[RAMP_FRAMES as usize] < 6_000);
        assert_eq!(mixer.take_ended(), [1]);
    }

    #[test]
    fn a_new_gain_is_reached_gradually() {
        let mut mixer = Mixer::default();
        mixer.play(1, clip(1, 48_000, 10_000), 1.0);
        mixer.set_gain(1, 0.5);
        let mut out = vec![0; 4_800];
        mixer.render(&mut out);
        assert!(out[0] > 9_900);
        assert_eq!(out[4_799], 5_000);
        assert!(!mixer.is_idle());
    }
}
