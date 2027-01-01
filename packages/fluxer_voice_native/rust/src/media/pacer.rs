// SPDX-License-Identifier: AGPL-3.0-or-later

use std::time::Duration;

use fluxer_voice_client_core::Micros;

const FRAME_US: u64 = 20_000;
const EARLY_US: u64 = 1_000;
const RETRY_US: u64 = 3_000;
const MISSES_MAX: u32 = 10;

#[derive(Default)]
pub struct CapturePacer {
    expected: Option<Micros>,
    armed: Option<Micros>,
    misses: u32,
}

impl CapturePacer {
    pub fn next(&mut self, captured: bool, now: Micros) -> Option<Duration> {
        if captured {
            self.misses = 0;
            self.expected = Some(Micros(now.0 + FRAME_US - EARLY_US));
        } else if self.expected.is_some_and(|expected| now >= expected) {
            self.misses += 1;
            self.expected = (self.misses <= MISSES_MAX).then_some(Micros(now.0 + RETRY_US));
        }
        let expected = self.expected?;
        if self.armed.is_some_and(|armed| armed > now) {
            return None;
        }
        self.armed = Some(expected);
        Some(Duration::from_micros(expected.0.saturating_sub(now.0)))
    }

    pub fn restart(&mut self) {
        *self = Self::default();
    }

    pub fn stop(&mut self) {
        self.expected = None;
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn wakes(frames: impl Fn(u64) -> bool, until_us: u64) -> (u32, u64) {
        let mut pacer = CapturePacer::default();
        let mut now = 0;
        let mut taken = 0;
        let mut wakes = 0;
        let mut latency = 0;
        let mut armed = pacer.next(true, Micros(now));
        while let Some(delay) = armed {
            now += delay.as_micros() as u64;
            if now > until_us {
                break;
            }
            wakes += 1;
            let ready = (taken + 1) * FRAME_US + 500;
            let captured = now >= ready && frames(taken);
            if captured {
                taken += 1;
                latency = latency.max(now - ready);
            }
            armed = pacer.next(captured, Micros(now));
        }
        (wakes, latency)
    }

    #[test]
    fn a_microphone_is_read_soon_after_each_frame_without_polling() {
        let (wakes, latency) = wakes(|_| true, 1_000_000);
        assert!((50..=80).contains(&wakes), "{wakes} wake-ups a second");
        assert!(latency <= RETRY_US, "{latency} us late");
    }

    #[test]
    fn a_silent_device_is_left_to_the_idle_poll() {
        let (wakes, _) = wakes(|_| false, 1_000_000);
        assert_eq!(wakes, MISSES_MAX + 1);
    }

    #[test]
    fn one_wake_up_is_armed_at_a_time() {
        let mut pacer = CapturePacer::default();
        assert!(pacer.next(false, Micros(0)).is_none());
        assert!(pacer.next(true, Micros(0)).is_some());
        assert!(pacer.next(false, Micros(5_000)).is_none());
        assert!(pacer.next(true, Micros(10_000)).is_none());
        assert_eq!(
            pacer.next(false, Micros(19_000)),
            Some(Duration::from_micros(10_000))
        );
        pacer.stop();
        assert!(pacer.next(false, Micros(40_000)).is_none());
    }

    #[test]
    fn a_new_connection_starts_a_new_clock() {
        let mut pacer = CapturePacer::default();
        assert!(pacer.next(true, Micros(600_000_000)).is_some());
        assert!(pacer.next(true, Micros(0)).is_none());
        pacer.restart();
        assert!(pacer.next(true, Micros(0)).is_some());
    }
}
