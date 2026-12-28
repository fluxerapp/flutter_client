// SPDX-License-Identifier: AGPL-3.0-or-later

const SIZE_MIN: u32 = 16;

#[repr(C)]
#[derive(Debug, Clone, Copy, Default, PartialEq, Eq)]
pub struct EncoderLimits {
    pub max_long_edge: u32,
    pub max_pixels: u64,
    pub max_framerate: u32,
    pub bitrate: u32,
}

#[derive(Debug, Clone, Copy)]
pub struct Granted {
    pub limits: EncoderLimits,
    pub active: bool,
    pub keyframe: bool,
}

impl EncoderLimits {
    pub fn size_for(&self, width: u32, height: u32) -> (u32, u32) {
        let long_edge = f64::from(width.max(height));
        let pixels = f64::from(width) * f64::from(height);
        let edge_scale = match self.max_long_edge {
            0 => 1.0,
            max => f64::from(max) / long_edge,
        };
        let pixel_scale = match self.max_pixels {
            0 => 1.0,
            max => (max as f64 / pixels).sqrt(),
        };
        let scale = edge_scale.min(pixel_scale).min(1.0);
        let even = |value: u32| ((f64::from(value) * scale) as u32 / 2 * 2).max(SIZE_MIN);
        (even(width), even(height))
    }

    pub fn limited_by(&self, granted: &Self) -> Self {
        Self {
            max_long_edge: lower(self.max_long_edge, granted.max_long_edge),
            max_pixels: lower(self.max_pixels, granted.max_pixels),
            max_framerate: lower(self.max_framerate, granted.max_framerate),
            bitrate: lower(self.bitrate, granted.bitrate),
        }
    }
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

    #[test]
    fn sizes_keep_their_shape_and_never_grow() {
        let open = EncoderLimits::default();
        assert_eq!(open.size_for(1920, 1080), (1920, 1080));
        assert_eq!(open.size_for(1367, 769), (1366, 768));
        let edge = EncoderLimits {
            max_long_edge: 1280,
            ..open
        };
        assert_eq!(edge.size_for(640, 360), (640, 360));
        assert_eq!(edge.size_for(1080, 2340), (590, 1280));
        let pixels = EncoderLimits {
            max_pixels: 1280 * 720,
            ..open
        };
        assert_eq!(pixels.size_for(1920, 1080), (1280, 720));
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
