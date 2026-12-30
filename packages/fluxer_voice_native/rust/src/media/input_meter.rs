// SPDX-License-Identifier: AGPL-3.0-or-later

use std::sync::Arc;
use std::sync::atomic::{AtomicBool, Ordering};

use crate::event::{Event, EventSink};

const WINDOW_SAMPLES: usize = 48_000 / 20;
const FLOOR_DB: f64 = -60.0;

pub struct InputMeter {
    enabled: AtomicBool,
    events: EventSink,
}

impl InputMeter {
    pub fn new(events: EventSink) -> Self {
        Self {
            enabled: AtomicBool::new(false),
            events,
        }
    }

    pub fn set_enabled(&self, enabled: bool) {
        self.enabled.store(enabled, Ordering::Release);
    }

    fn is_enabled(&self) -> bool {
        self.enabled.load(Ordering::Acquire)
    }
}

pub struct InputLevel {
    meter: Arc<InputMeter>,
    energy: f64,
    samples: usize,
    shown: f32,
}

impl InputLevel {
    pub fn new(meter: Arc<InputMeter>) -> Self {
        Self {
            meter,
            energy: 0.0,
            samples: 0,
            shown: 0.0,
        }
    }

    pub fn measure(&mut self, pcm: &[f32]) {
        if !self.meter.is_enabled() {
            self.clear();
            self.shown = 0.0;
            return;
        }
        self.energy += pcm
            .iter()
            .map(|sample| f64::from(*sample))
            .filter(|sample| sample.is_finite())
            .map(|sample| sample * sample)
            .sum::<f64>();
        self.samples += pcm.len();
        if self.samples >= WINDOW_SAMPLES {
            let level = level_of(self.energy / self.samples as f64);
            self.clear();
            self.show(level);
        }
    }

    pub fn silence(&mut self) {
        self.clear();
        self.show(0.0);
    }

    fn clear(&mut self) {
        self.energy = 0.0;
        self.samples = 0;
    }

    fn show(&mut self, level: f32) {
        if self.shown.to_bits() != level.to_bits() {
            self.shown = level;
            self.meter.events.post(Event::InputLevel { level });
        }
    }
}

fn level_of(power: f64) -> f32 {
    let decibels = 10.0 * power.max(1e-20).log10();
    ((decibels - FLOOR_DB) / -FLOOR_DB).clamp(0.0, 1.0) as f32
}

#[cfg(test)]
mod tests {
    use super::*;

    fn levels(events: &EventSink) -> Vec<f32> {
        events
            .drain()
            .into_iter()
            .filter_map(|event| match event {
                Event::InputLevel { level } => Some(level),
                _ => None,
            })
            .collect()
    }

    #[test]
    fn the_level_follows_decibels_above_the_floor() {
        assert!((level_of(1.0) - 1.0).abs() < 1e-6);
        assert!((level_of(1e-3) - 0.5).abs() < 1e-6);
        assert!(level_of(1e-6).abs() < 1e-6);
        assert!(level_of(0.0).abs() < 1e-6);
    }

    #[test]
    fn nothing_is_reported_until_someone_looks() {
        let events = EventSink::new(None);
        let meter = Arc::new(InputMeter::new(events.clone()));
        let mut level = InputLevel::new(Arc::clone(&meter));
        level.measure(&[0.5; WINDOW_SAMPLES]);
        assert!(levels(&events).is_empty());
        meter.set_enabled(true);
        level.measure(&[0.5; WINDOW_SAMPLES / 2]);
        assert!(levels(&events).is_empty());
        level.measure(&[0.5; WINDOW_SAMPLES / 2]);
        assert_eq!(levels(&events).len(), 1);
        level.silence();
        level.silence();
        assert_eq!(levels(&events), [0.0]);
    }
}
