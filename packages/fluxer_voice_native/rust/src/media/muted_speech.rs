// SPDX-License-Identifier: AGPL-3.0-or-later

use parking_lot::Mutex;

use crate::event::{Event, EventSink};

const WINDOW_FRAMES: u32 = 50;
const START_FRAMES: u32 = 30;
const END_FRAMES: u32 = 100;
const QUIET_PEAK: u16 = 150;
const QUIET_DEVICE_FRAMES: u32 = END_FRAMES;

#[derive(Default)]
pub struct QuietGate {
    quiet: u32,
}

impl QuietGate {
    pub fn lets_through(&mut self, pcm: &[i16]) -> bool {
        if pcm.iter().any(|sample| sample.unsigned_abs() > QUIET_PEAK) {
            self.quiet = 0;
        } else {
            self.quiet = self.quiet.saturating_add(1);
        }
        self.quiet <= QUIET_DEVICE_FRAMES
    }
}

#[derive(Default)]
pub struct SpeechHold {
    recent: u64,
    quiet: u32,
    speaking: bool,
}

impl SpeechHold {
    pub fn observe(&mut self, speech: bool) -> bool {
        self.recent = (self.recent << 1 | u64::from(speech)) & ((1 << WINDOW_FRAMES) - 1);
        self.quiet = if speech {
            0
        } else {
            self.quiet.saturating_add(1)
        };
        self.speaking = if self.speaking {
            self.quiet < END_FRAMES
        } else {
            self.recent.count_ones() >= START_FRAMES
        };
        self.speaking
    }

    pub fn stop(&mut self) -> bool {
        std::mem::take(self).speaking
    }
}

#[derive(Default)]
struct State {
    muted: bool,
    speaking: bool,
}

pub struct SpeechReport {
    state: Mutex<State>,
    events: EventSink,
}

impl SpeechReport {
    pub fn new(events: EventSink) -> Self {
        Self {
            state: Mutex::default(),
            events,
        }
    }

    pub fn set_muted(&self, muted: bool) {
        self.update(|state| {
            state.muted = muted;
            state.speaking &= muted;
        });
    }

    pub fn set_speaking(&self, speaking: bool) {
        self.update(|state| state.speaking = speaking && state.muted);
    }

    fn update(&self, change: impl FnOnce(&mut State)) {
        let mut state = self.state.lock();
        let previous = state.speaking;
        change(&mut state);
        if state.speaking != previous {
            self.events.post(Event::MutedSpeech {
                speaking: state.speaking,
            });
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn speech(events: &EventSink) -> Vec<bool> {
        events
            .drain()
            .into_iter()
            .filter_map(|event| match event {
                Event::MutedSpeech { speaking } => Some(speaking),
                _ => None,
            })
            .collect()
    }

    fn observe(hold: &mut SpeechHold, speech: bool, frames: u32) -> bool {
        (0..frames).fold(false, |_, _| hold.observe(speech))
    }

    #[test]
    fn speech_starts_once_it_fills_most_of_the_window() {
        let mut hold = SpeechHold::default();
        assert!(!observe(&mut hold, true, START_FRAMES - 1));
        assert!(!observe(&mut hold, false, WINDOW_FRAMES - START_FRAMES));
        assert!(hold.observe(true));
    }

    #[test]
    fn short_sounds_far_apart_are_no_speech() {
        let mut hold = SpeechHold::default();
        for _ in 0..20 {
            assert!(!observe(&mut hold, true, 10));
            assert!(!observe(&mut hold, false, 20));
        }
    }

    #[test]
    fn speech_ends_after_a_second_of_silence() {
        let mut hold = SpeechHold::default();
        assert!(observe(&mut hold, true, START_FRAMES));
        assert!(observe(&mut hold, false, END_FRAMES - 1));
        assert!(hold.observe(true));
        assert!(!observe(&mut hold, false, END_FRAMES));
        assert!(!hold.observe(true));
    }

    #[test]
    fn a_stopped_hold_starts_over() {
        let mut hold = SpeechHold::default();
        observe(&mut hold, true, START_FRAMES);
        assert!(hold.stop());
        assert!(!hold.stop());
        assert!(!hold.observe(true));
    }

    #[test]
    fn a_quiet_room_is_skipped_until_there_is_sound_again() {
        let mut gate = QuietGate::default();
        let (quiet, loud) = ([20i16; 960], [2_000i16; 960]);
        assert!((0..QUIET_DEVICE_FRAMES).all(|_| gate.lets_through(&quiet)));
        assert!(!gate.lets_through(&quiet));
        assert!(gate.lets_through(&loud));
        assert!(gate.lets_through(&quiet));
    }

    #[test]
    fn speech_is_reported_only_while_muted() {
        let events = EventSink::new(None);
        let report = SpeechReport::new(events.clone());
        report.set_speaking(true);
        assert!(speech(&events).is_empty());
        report.set_muted(true);
        report.set_speaking(true);
        report.set_speaking(true);
        assert_eq!(speech(&events), [true]);
        report.set_speaking(false);
        assert_eq!(speech(&events), [false]);
    }

    #[test]
    fn unmuting_ends_the_speech() {
        let events = EventSink::new(None);
        let report = SpeechReport::new(events.clone());
        report.set_muted(true);
        report.set_speaking(true);
        report.set_muted(false);
        report.set_speaking(false);
        assert_eq!(speech(&events), [true, false]);
    }
}
