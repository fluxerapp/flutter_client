// SPDX-License-Identifier: AGPL-3.0-or-later

use parking_lot::Mutex;

use crate::event::{Event, EventSink};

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

    #[cfg_attr(not(any(target_os = "ios", target_os = "macos")), allow(dead_code))]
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
