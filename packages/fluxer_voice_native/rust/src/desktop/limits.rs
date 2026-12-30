// SPDX-License-Identifier: AGPL-3.0-or-later

use fluxer_voice_client_core::VideoRtpCodec;

use super::encoder::Path;
use crate::video::LayerControl;
use crate::video::upstream::codec::{EncodePath, VideoSource, frame_rate_cap};

const SIZE_MIN: u32 = 16;
const SCALE_FULL: u32 = 1_000;
const FRAMERATE_DEFAULT: u32 = 30;

#[repr(C)]
#[derive(Debug, Clone, Copy, Default, PartialEq, Eq)]
pub struct EncoderLimits {
    pub max_long_edge: u32,
    pub max_pixels: u64,
    pub max_framerate: u32,
    pub bitrate: u32,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Format {
    pub width: u32,
    pub height: u32,
    pub framerate: u32,
}

impl EncoderLimits {
    pub fn granted(control: &LayerControl) -> Self {
        Self {
            max_long_edge: control.max_long_edge,
            max_pixels: control.max_pixels,
            max_framerate: control.max_framerate,
            bitrate: control.bitrate_bps,
        }
    }

    pub fn limited_by(&self, granted: &Self) -> Self {
        Self {
            max_long_edge: lower(self.max_long_edge, granted.max_long_edge),
            max_pixels: lower(self.max_pixels, granted.max_pixels),
            max_framerate: lower(self.max_framerate, granted.max_framerate),
            bitrate: lower(self.bitrate, granted.bitrate),
        }
    }

    pub fn size_for(
        &self,
        width: u32,
        height: u32,
        max_short_edge: u32,
        scale_permille: u32,
    ) -> (u32, u32) {
        let edges = (f64::from(width.max(height)), f64::from(width.min(height)));
        let pixels = f64::from(width) * f64::from(height);
        let limit = |max: u32, edge: f64| match max {
            0 => 1.0,
            max => f64::from(max) / edge,
        };
        let pixel_scale = match self.max_pixels {
            0 => 1.0,
            max => (max as f64 / pixels).sqrt(),
        };
        let scale = limit(self.max_long_edge, edges.0)
            .min(limit(max_short_edge, edges.1))
            .min(pixel_scale)
            .min(1.0)
            * f64::from(scale_permille)
            / f64::from(SCALE_FULL);
        let even = |value: u32| ((f64::from(value) * scale) as u32 / 2 * 2).max(SIZE_MIN);
        (even(width), even(height))
    }

    pub fn format_for(
        &self,
        control: &LayerControl,
        (width, height): (u32, u32),
        screen: bool,
        path: Path,
    ) -> Format {
        let (width, height) = self.size_for(
            width,
            height,
            control.max_short_edge,
            control.scale_permille,
        );
        let wanted = match self.max_framerate {
            0 => FRAMERATE_DEFAULT,
            framerate => framerate,
        };
        let framerate = level_framerate(control.codec, (width, height), screen, path)
            .map_or(wanted, |level| wanted.min(level));
        Format {
            width,
            height,
            framerate,
        }
    }
}

fn level_framerate(
    codec: VideoRtpCodec,
    (width, height): (u32, u32),
    screen: bool,
    path: Path,
) -> Option<u32> {
    let source = if screen {
        VideoSource::Screen
    } else {
        VideoSource::Camera
    };
    let path = match path {
        Path::Hardware => EncodePath::Hardware,
        Path::Software => EncodePath::Software,
    };
    frame_rate_cap(source, codec, path, width, height)
}

fn lower<T: Copy + Ord + Default>(wanted: T, granted: T) -> T {
    if wanted > T::default() && granted > T::default() {
        wanted.min(granted)
    } else {
        wanted.max(granted)
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::command::EncoderPreference;

    #[test]
    fn sizes_keep_their_shape_and_never_grow() {
        let open = EncoderLimits::default();
        assert_eq!(open.size_for(1920, 1080, 0, 1_000), (1920, 1080));
        assert_eq!(open.size_for(1367, 769, 0, 1_000), (1366, 768));
        let edge = EncoderLimits {
            max_long_edge: 1280,
            ..open
        };
        assert_eq!(edge.size_for(640, 360, 0, 1_000), (640, 360));
        assert_eq!(edge.size_for(1080, 2340, 0, 1_000), (590, 1280));
        let pixels = EncoderLimits {
            max_pixels: 1280 * 720,
            ..open
        };
        assert_eq!(pixels.size_for(1920, 1080, 0, 1_000), (1280, 720));
        assert_eq!(pixels.size_for(1920, 1080, 540, 1_000), (960, 540));
        assert_eq!(pixels.size_for(1920, 1080, 0, 250), (320, 180));
    }

    #[test]
    fn a_codec_level_caps_the_frame_rate() {
        let limits = EncoderLimits {
            max_framerate: 120,
            ..EncoderLimits::default()
        };
        let control = |codec| LayerControl {
            connection: 1,
            layer: 0,
            codec,
            encoder: EncoderPreference::Automatic,
            scale_permille: 1_000,
            bitrate_bps: 0,
            max_framerate: 0,
            max_long_edge: 0,
            max_short_edge: 0,
            max_pixels: 0,
            active: true,
        };
        let framerate = |codec, size| {
            limits
                .format_for(&control(codec), size, true, Path::Hardware)
                .framerate
        };
        assert_eq!(framerate(VideoRtpCodec::H264, (3_840, 2_160)), 60);
        assert_eq!(framerate(VideoRtpCodec::Av1, (3_840, 2_160)), 120);
        assert_eq!(framerate(VideoRtpCodec::H264, (1_920, 1_080)), 120);
    }

    #[test]
    fn the_lower_limit_wins_and_a_missing_one_is_ignored() {
        let wanted = EncoderLimits {
            max_long_edge: 1920,
            max_framerate: 60,
            ..EncoderLimits::default()
        };
        let granted = EncoderLimits {
            max_long_edge: 1280,
            max_pixels: 921_600,
            bitrate: 2_000,
            ..EncoderLimits::default()
        };
        assert_eq!(
            wanted.limited_by(&granted),
            EncoderLimits {
                max_long_edge: 1280,
                max_pixels: 921_600,
                max_framerate: 60,
                bitrate: 2_000,
            }
        );
    }
}
