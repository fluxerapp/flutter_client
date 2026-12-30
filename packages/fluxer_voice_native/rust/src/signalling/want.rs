// SPDX-License-Identifier: AGPL-3.0-or-later

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct LayerWant {
    pub ssrc: u32,
    pub quality: u8,
    pub pixel_count: Option<u64>,
    pub max_framerate: Option<u16>,
}

impl LayerWant {
    pub fn of(ssrc: u32, quality: u8) -> Self {
        Self {
            ssrc,
            quality,
            pixel_count: None,
            max_framerate: None,
        }
    }
}
