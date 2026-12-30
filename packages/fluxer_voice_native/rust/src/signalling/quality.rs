// SPDX-License-Identifier: AGPL-3.0-or-later

use std::collections::BTreeSet;

use fluxer_voice_protocol::qos::{MediaLimits, QosMode, QosReason};
use fluxer_voice_protocol::signalling::VoiceMediaSource;

use crate::event::QualityNotice;

#[derive(Debug, Clone, Copy, Default, PartialEq, Eq)]
struct Allowed {
    active: bool,
    bitrate: u64,
    framerate: u32,
    pixels: u64,
    long_edge: u32,
}

impl Allowed {
    fn of(limits: &MediaLimits, source: VoiceMediaSource) -> Option<Self> {
        let limit = limits.sources.iter().find(|limit| limit.source == source)?;
        let mut allowed = Self::default();
        for layer in limit.layers.iter().filter(|layer| layer.active) {
            allowed.active = limit.active;
            allowed.bitrate = allowed.bitrate.max(layer.max_bitrate);
            allowed.framerate = allowed.framerate.max(layer.max_framerate);
            allowed.pixels = allowed.pixels.max(layer.max_pixels);
            allowed.long_edge = allowed.long_edge.max(layer.max_resolution.width());
        }
        Some(allowed)
    }

    fn is_below(self, other: Self) -> bool {
        other.active && !self.active
            || self.bitrate < other.bitrate
            || self.framerate < other.framerate
            || self.pixels < other.pixels
            || self.long_edge < other.long_edge
    }
}

#[derive(Debug, Clone)]
struct Limits {
    revision: u64,
    mode: QosMode,
    videos: [Option<Allowed>; 2],
    audio: [u32; 2],
}

impl Limits {
    fn of(limits: &MediaLimits) -> Self {
        let ceiling = |bitrate: u32| if bitrate == 0 { u32::MAX } else { bitrate };
        Self {
            revision: limits.revision,
            mode: limits.mode,
            videos: [VoiceMediaSource::Camera, VoiceMediaSource::Screen]
                .map(|source| Allowed::of(limits, source)),
            audio: [
                ceiling(limits.audio.mic_max_bitrate),
                ceiling(limits.audio.screen_audio_max_bitrate),
            ],
        }
    }

    fn is_below(&self, other: &Self) -> bool {
        let video = self
            .videos
            .iter()
            .zip(&other.videos)
            .any(|(after, before)| {
                after
                    .zip(*before)
                    .is_some_and(|(after, before)| after.is_below(before))
            });
        let audio = self
            .audio
            .iter()
            .zip(&other.audio)
            .any(|(after, before)| after < before);
        video || audio
    }
}

#[derive(Default)]
pub struct Quality {
    baseline: Option<Limits>,
    previous: Option<Limits>,
    shown: BTreeSet<QualityNotice>,
    lowered: bool,
}

impl Quality {
    pub fn restart(&mut self) {
        *self = Self::default();
    }

    pub fn observe(&mut self, limits: &MediaLimits) -> Option<QualityNotice> {
        let next = Limits::of(limits);
        let previous = self.previous.replace(next.clone());
        let (Some(previous), Some(baseline)) = (previous, &self.baseline) else {
            self.baseline = Some(next);
            return None;
        };
        if previous.revision == next.revision {
            return None;
        }
        if self.lowered && (limits.reason == QosReason::Restored || !next.is_below(baseline)) {
            self.lowered = false;
            return Some(QualityNotice::Restored);
        }
        if next.revision < previous.revision || next.mode != previous.mode {
            if !self.lowered {
                self.baseline = Some(next);
            }
            return None;
        }
        let notice = notice_for(limits.reason).filter(|_| next.is_below(&previous))?;
        self.lowered = true;
        self.shown.insert(notice).then_some(notice)
    }
}

fn notice_for(reason: QosReason) -> Option<QualityNotice> {
    match reason {
        QosReason::Entitlement => Some(QualityNotice::Entitlement),
        QosReason::Channel => Some(QualityNotice::Channel),
        QosReason::Community => Some(QualityNotice::Community),
        QosReason::Staff => Some(QualityNotice::Staff),
        QosReason::NodeBusy => Some(QualityNotice::NodeBusy),
        QosReason::OverLimit => Some(QualityNotice::OverLimit),
        QosReason::Network | QosReason::Restored => None,
    }
}

#[cfg(test)]
mod tests {
    use serde_json::json;

    use super::*;

    fn limits(revision: u64, reason: &str, bitrate: u64) -> MediaLimits {
        MediaLimits::from_value(&json!({
            "revision": revision,
            "reason": reason,
            "mode": "enforce",
            "grace_ms": 0,
            "sources": [{
                "source": "camera",
                "ssrc": 2,
                "degradation": "maintain_framerate",
                "active": true,
                "layers": [{
                    "rid": "f",
                    "ssrc": 2,
                    "max_bitrate": bitrate,
                    "max_framerate": 30,
                    "max_pixels": 921_600,
                    "max_resolution": {"type": "fixed", "width": 1_280, "height": 720},
                    "active": true,
                }],
            }],
            "audio": {"mic_max_bitrate": 64_000, "screen_audio_max_bitrate": 0},
        }))
        .expect("valid limits")
    }

    #[test]
    fn a_reason_is_shown_once_and_its_end_is_announced() {
        let mut quality = Quality::default();
        assert_eq!(quality.observe(&limits(1, "entitlement", 2_500_000)), None);
        assert_eq!(
            quality.observe(&limits(2, "node_busy", 1_000_000)),
            Some(QualityNotice::NodeBusy)
        );
        assert_eq!(quality.observe(&limits(2, "node_busy", 500_000)), None);
        assert_eq!(quality.observe(&limits(3, "node_busy", 400_000)), None);
        assert_eq!(
            quality.observe(&limits(4, "node_busy", 2_500_000)),
            Some(QualityNotice::Restored)
        );
        assert_eq!(quality.observe(&limits(5, "node_busy", 400_000)), None);
        assert_eq!(
            quality.observe(&limits(6, "restored", 1_000_000)),
            Some(QualityNotice::Restored)
        );
    }

    #[test]
    fn the_network_and_better_limits_need_no_notice() {
        let mut quality = Quality::default();
        quality.observe(&limits(1, "entitlement", 1_000_000));
        assert_eq!(quality.observe(&limits(2, "network", 500_000)), None);
        assert_eq!(quality.observe(&limits(3, "channel", 2_000_000)), None);
        assert_eq!(
            quality.observe(&limits(4, "channel", 900_000)),
            Some(QualityNotice::Channel)
        );
    }
}
