// SPDX-License-Identifier: AGPL-3.0-or-later

use fluxer_voice_client_core::VideoRtpCodec;
use windows::Win32::Graphics::Direct3D11::{
    D3D11_DECODER_PROFILE_AV1_VLD_PROFILE0, D3D11_DECODER_PROFILE_H264_VLD_NOFGT,
    D3D11_DECODER_PROFILE_HEVC_VLD_MAIN, D3D11_DECODER_PROFILE_VP8_VLD,
    D3D11_DECODER_PROFILE_VP9_VLD_PROFILE0,
};
use windows::Win32::Media::MediaFoundation::{
    MFVideoFormat_AV1, MFVideoFormat_H264, MFVideoFormat_HEVC, MFVideoFormat_VP80,
    MFVideoFormat_VP90, eAVEncAV1VProfile_Main_420_8, eAVEncH264VProfile_High,
    eAVEncH265VProfile_Main_420_8,
};
use windows::core::GUID;

const HEVC_PARAMETERS: std::ops::RangeInclusive<u8> = 32..=34;
const H264_PARAMETERS: std::ops::RangeInclusive<u8> = 7..=8;
const AV1_SEQUENCE_HEADER: u8 = 1;
const AV1_CONFIG_MARKER: u8 = 0x81;
const AV1_CONFIG_BYTES: usize = 4;
const AV1_DELIMITER_BYTES: usize = 2;
const AV1_TEMPORAL_DELIMITER: u8 = 2;
const HEADER_SEARCH_BYTES: usize = 256;

pub fn subtype(codec: VideoRtpCodec) -> GUID {
    match codec {
        VideoRtpCodec::H264 => MFVideoFormat_H264,
        VideoRtpCodec::H265 => MFVideoFormat_HEVC,
        VideoRtpCodec::Av1 => MFVideoFormat_AV1,
        VideoRtpCodec::Vp8 => MFVideoFormat_VP80,
        VideoRtpCodec::Vp9 => MFVideoFormat_VP90,
    }
}

pub fn decoder_profile(codec: VideoRtpCodec) -> GUID {
    match codec {
        VideoRtpCodec::H264 => D3D11_DECODER_PROFILE_H264_VLD_NOFGT,
        VideoRtpCodec::H265 => D3D11_DECODER_PROFILE_HEVC_VLD_MAIN,
        VideoRtpCodec::Av1 => D3D11_DECODER_PROFILE_AV1_VLD_PROFILE0,
        VideoRtpCodec::Vp8 => D3D11_DECODER_PROFILE_VP8_VLD,
        VideoRtpCodec::Vp9 => D3D11_DECODER_PROFILE_VP9_VLD_PROFILE0,
    }
}

pub fn encoder_profile(codec: VideoRtpCodec) -> Option<u32> {
    match codec {
        VideoRtpCodec::H264 => Some(eAVEncH264VProfile_High.0 as u32),
        VideoRtpCodec::H265 => Some(eAVEncH265VProfile_Main_420_8.0 as u32),
        VideoRtpCodec::Av1 => Some(eAVEncAV1VProfile_Main_420_8.0 as u32),
        VideoRtpCodec::Vp8 | VideoRtpCodec::Vp9 => None,
    }
}

pub fn with_parameters(codec: VideoRtpCodec, parameters: &[u8], unit: &[u8]) -> Vec<u8> {
    let (skipped, position) = if codec == VideoRtpCodec::Av1 {
        let boxed = parameters.first() == Some(&AV1_CONFIG_MARKER);
        let delimited = unit
            .first()
            .is_some_and(|header| header >> 3 & 0x0F == AV1_TEMPORAL_DELIMITER);
        (
            if boxed { AV1_CONFIG_BYTES } else { 0 },
            if delimited { AV1_DELIMITER_BYTES } else { 0 },
        )
    } else {
        (0, 0)
    };
    let (before, after) = unit.split_at(position.min(unit.len()));
    [before, parameters.get(skipped..).unwrap_or_default(), after].concat()
}

pub fn has_parameters(codec: VideoRtpCodec, unit: &[u8]) -> bool {
    let start_codes = |matches: fn(u8) -> bool| {
        unit.windows(4)
            .take(HEADER_SEARCH_BYTES)
            .any(|bytes| bytes.starts_with(&[0, 0, 1]) && matches(bytes[3]))
    };
    match codec {
        VideoRtpCodec::H264 => start_codes(|header| H264_PARAMETERS.contains(&(header & 0x1F))),
        VideoRtpCodec::H265 => {
            start_codes(|header| HEVC_PARAMETERS.contains(&(header >> 1 & 0x3F)))
        }
        VideoRtpCodec::Av1 => {
            let kind = |header: Option<&u8>| header.map(|header| header >> 3 & 0x0F);
            match kind(unit.first()) {
                Some(AV1_TEMPORAL_DELIMITER) => kind(unit.get(2)) == Some(AV1_SEQUENCE_HEADER),
                first => first == Some(AV1_SEQUENCE_HEADER),
            }
        }
        VideoRtpCodec::Vp8 | VideoRtpCodec::Vp9 => true,
    }
}
