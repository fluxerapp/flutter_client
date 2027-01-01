// SPDX-License-Identifier: AGPL-3.0-or-later

use super::SAMPLE_RATE;

const NANOS_PER_SECOND: i128 = 1_000_000_000;
const DRIFT_MAX_NANOS: u64 = 1_000_000_000;

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct Anchor {
    pub frame: i64,
    pub nanos: i64,
}

#[derive(Default)]
pub struct Clock {
    anchor: Option<Anchor>,
}

impl Clock {
    pub fn set(&mut self, anchor: Option<Anchor>) {
        self.anchor = anchor.filter(|anchor| anchor.nanos > 0);
    }

    pub fn time_of(&self, frame: i64, expected: u64) -> u64 {
        let Some(anchor) = self.anchor else {
            return expected;
        };
        let offset = i128::from(frame - anchor.frame) * NANOS_PER_SECOND / i128::from(SAMPLE_RATE);
        let time = u64::try_from(i128::from(anchor.nanos) + offset).unwrap_or(expected);
        if time.abs_diff(expected) <= DRIFT_MAX_NANOS {
            time
        } else {
            expected
        }
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    const NOW: u64 = 10_000_000_000;

    fn clock(frame: i64, nanos: i64) -> Clock {
        let mut clock = Clock::default();
        clock.set(Some(Anchor { frame, nanos }));
        clock
    }

    #[test]
    fn frames_are_timed_from_the_last_known_position() {
        let clock = clock(480, NOW as i64);
        assert_eq!(clock.time_of(480, NOW), NOW);
        assert_eq!(clock.time_of(960, NOW), NOW + 10_000_000);
        assert_eq!(clock.time_of(0, NOW), NOW - 10_000_000);
    }

    #[test]
    fn an_unknown_or_impossible_position_falls_back() {
        assert_eq!(Clock::default().time_of(480, NOW), NOW);
        assert_eq!(clock(0, 0).time_of(480, NOW), NOW);
        assert_eq!(clock(0, NOW as i64).time_of(480_000, NOW), NOW);
    }
}
