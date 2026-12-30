// SPDX-License-Identifier: AGPL-3.0-or-later

use std::sync::OnceLock;

use fluxer_voice_client_core::VideoRtpCodec;
use serde::Serialize;

use super::encoder::encodes_in_software;
use super::software::decodes_in_software;

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize)]
pub struct Support {
    pub codec: u8,
    pub hardware_encoder: bool,
    pub software_encoder: bool,
    pub hardware_decoder: bool,
    pub software_decoder: bool,
}

pub fn video_codecs() -> &'static [Support] {
    static SUPPORT: OnceLock<Vec<Support>> = OnceLock::new();
    SUPPORT.get_or_init(|| {
        #[cfg(windows)]
        let _apartment = super::windows::Apartment::enter();
        VideoRtpCodec::ALL
            .into_iter()
            .map(|codec| Support {
                codec: codec as u8,
                hardware_encoder: encodes_in_hardware(codec),
                software_encoder: encodes_in_software(codec),
                hardware_decoder: decodes_in_hardware(codec),
                software_decoder: decodes_in_software(codec),
            })
            .collect()
    })
}

#[cfg(feature = "ffmpeg")]
use super::linux::{decodes as decodes_in_hardware, encodes as encodes_in_hardware};
#[cfg(windows)]
use super::windows::{decodes as decodes_in_hardware, encodes as encodes_in_hardware};

#[cfg(not(any(windows, feature = "ffmpeg")))]
fn encodes_in_hardware(_codec: VideoRtpCodec) -> bool {
    false
}

#[cfg(not(any(windows, feature = "ffmpeg")))]
fn decodes_in_hardware(_codec: VideoRtpCodec) -> bool {
    false
}
