// SPDX-License-Identifier: AGPL-3.0-or-later

use fluxer_voice_client_core::{CpuPressure, Micros};

use super::upstream::pressure::{PRESSURE_SAMPLE_INTERVAL_US, PressureProbe, send_pressure_steps};

#[cfg(not(any(test, target_os = "android", target_os = "ios")))]
use super::upstream::pressure::OsPressure as SystemPressure;

#[cfg(test)]
#[derive(Default)]
struct SystemPressure;

#[cfg(test)]
impl PressureProbe for SystemPressure {
    fn sample(&mut self) -> Option<CpuPressure> {
        Some(CpuPressure::Nominal)
    }
}

#[cfg(target_os = "ios")]
#[derive(Default)]
struct SystemPressure;

#[cfg(target_os = "ios")]
impl PressureProbe for SystemPressure {
    fn sample(&mut self) -> Option<CpuPressure> {
        let state = objc2_foundation::NSProcessInfo::processInfo().thermalState();
        Some(super::upstream::pressure::pressure_from_thermal_state(
            state.0,
        ))
    }

    fn power_saving(&mut self) -> bool {
        objc2_foundation::NSProcessInfo::processInfo().isLowPowerModeEnabled()
    }
}

#[cfg(target_os = "android")]
#[derive(Default)]
struct SystemPressure;

#[cfg(target_os = "android")]
impl PressureProbe for SystemPressure {
    fn sample(&mut self) -> Option<CpuPressure> {
        crate::android::thermal_status().map(pressure_from_thermal_status)
    }

    fn power_saving(&mut self) -> bool {
        crate::android::power_saving()
    }
}

#[cfg(any(target_os = "android", test))]
fn pressure_from_thermal_status(status: i32) -> CpuPressure {
    match status {
        i32::MIN..=0 => CpuPressure::Nominal,
        1 => CpuPressure::Fair,
        2 => CpuPressure::Serious,
        _ => CpuPressure::Critical,
    }
}

const INTERVAL_US: u64 = if cfg!(any(target_os = "android", target_os = "ios")) {
    PRESSURE_SAMPLE_INTERVAL_US * 5
} else {
    PRESSURE_SAMPLE_INTERVAL_US
};

#[derive(Default)]
pub struct Pressure {
    probe: SystemPressure,
    due: Micros,
    level: Option<CpuPressure>,
}

pub struct Sample {
    pub changed: Option<CpuPressure>,
    pub camera_steps: u8,
    pub screen_steps: u8,
}

impl Pressure {
    pub fn poll(&mut self, now: Micros) -> Option<Sample> {
        if now < self.due {
            return None;
        }
        self.due = Micros(now.0.saturating_add(INTERVAL_US));
        let level = self.probe.sample().or(self.level)?;
        let changed = self.level.replace(level) != Some(level);
        Some(Sample {
            changed: changed.then_some(level),
            camera_steps: send_pressure_steps(level, false),
            screen_steps: send_pressure_steps(level, self.probe.power_saving()),
        })
    }

    pub fn restart(&mut self) {
        *self = Self::default();
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn android_heat_becomes_pressure() {
        assert_eq!(pressure_from_thermal_status(0), CpuPressure::Nominal);
        assert_eq!(pressure_from_thermal_status(1), CpuPressure::Fair);
        assert_eq!(pressure_from_thermal_status(2), CpuPressure::Serious);
        assert_eq!(pressure_from_thermal_status(4), CpuPressure::Critical);
    }

    #[test]
    fn pressure_is_sampled_once_per_interval() {
        let mut pressure = Pressure::default();
        let _ = pressure.poll(Micros(0));
        assert!(pressure.poll(Micros(INTERVAL_US - 1)).is_none());
    }
}
