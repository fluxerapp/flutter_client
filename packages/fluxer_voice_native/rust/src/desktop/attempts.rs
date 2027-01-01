// SPDX-License-Identifier: AGPL-3.0-or-later

use fluxer_voice_client_core::VideoRtpCodec;

const ATTEMPTS: u32 = 2;
const HEALTHY_FRAMES: u32 = 600;

pub struct HardwareAttempts {
    left: [u32; VideoRtpCodec::COUNT],
    healthy: u32,
}

impl Default for HardwareAttempts {
    fn default() -> Self {
        Self {
            left: [ATTEMPTS; VideoRtpCodec::COUNT],
            healthy: 0,
        }
    }
}

impl HardwareAttempts {
    pub fn allow(&self, codec: VideoRtpCodec) -> bool {
        self.left[codec.index()] > 0
    }

    pub fn succeeded(&mut self, codec: VideoRtpCodec) {
        self.healthy = self.healthy.saturating_add(1);
        if self.healthy >= HEALTHY_FRAMES {
            self.left[codec.index()] = ATTEMPTS;
        }
    }

    pub fn failed(&mut self, codec: VideoRtpCodec) {
        self.healthy = 0;
        let left = &mut self.left[codec.index()];
        *left = left.saturating_sub(1);
    }

    pub fn refuse(&mut self, codec: VideoRtpCodec) {
        self.left[codec.index()] = 0;
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn hardware_is_given_up_after_two_failures_unless_it_worked_for_long() {
        let codec = VideoRtpCodec::H265;
        let mut attempts = HardwareAttempts::default();
        attempts.failed(codec);
        assert!(attempts.allow(codec));
        for _ in 0..HEALTHY_FRAMES {
            attempts.succeeded(codec);
        }
        attempts.failed(codec);
        assert!(attempts.allow(codec));
        attempts.failed(codec);
        assert!(!attempts.allow(codec));
        assert!(attempts.allow(VideoRtpCodec::H264));
        attempts.refuse(VideoRtpCodec::H264);
        assert!(!attempts.allow(VideoRtpCodec::H264));
    }
}
