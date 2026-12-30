// SPDX-License-Identifier: AGPL-3.0-or-later

use fluxer_voice_client_core::TemporalLayer;
use openh264::encoder::{
    BitRate, Complexity, Encoder, EncoderConfig, FrameRate, FrameType, Profile, RateControlMode,
    UsageType, VuiConfig,
};
use openh264::formats::YUVSlices;
use openh264::{OpenH264API, Timestamp};
use openh264_sys2::{
    ENCODER_OPTION_BITRATE, ENCODER_OPTION_MAX_BITRATE, SBitrateInfo, SPATIAL_LAYER_0,
    SPATIAL_LAYER_ALL,
};

use super::encoder::{Encoded, Frame, FrameCodec, Shape};

const SHARP_FRAMERATE_MAX: u32 = 30;

pub struct H264Encoder(Encoder);

impl H264Encoder {
    pub fn open(shape: Shape, bitrate: u32) -> Option<Self> {
        let sharp = shape.screen && shape.framerate <= SHARP_FRAMERATE_MAX;
        let config = EncoderConfig::new()
            .bitrate(BitRate::from_bps(bitrate))
            .max_frame_rate(FrameRate::from_hz(shape.framerate as f32))
            .usage_type(if sharp {
                UsageType::ScreenContentRealTime
            } else {
                UsageType::CameraVideoRealTime
            })
            .rate_control_mode(RateControlMode::Bitrate)
            .complexity(Complexity::Low)
            .profile(Profile::High)
            .skip_frames(true)
            .scene_change_detect(sharp)
            .adaptive_quantization(!sharp)
            .background_detection(!sharp)
            .vui(VuiConfig::bt601());
        Encoder::with_api_config(OpenH264API::from_source(), config)
            .ok()
            .map(Self)
    }
}

impl FrameCodec for H264Encoder {
    fn is_hardware(&self) -> bool {
        false
    }

    fn set_bitrate(&mut self, bitrate: u32) {
        for (option, layer) in [
            (ENCODER_OPTION_MAX_BITRATE, SPATIAL_LAYER_0),
            (ENCODER_OPTION_BITRATE, SPATIAL_LAYER_ALL),
        ] {
            let mut info = SBitrateInfo {
                iLayer: layer,
                iBitrate: i32::try_from(bitrate).unwrap_or(i32::MAX),
            };
            unsafe {
                self.0.raw_api().set_option(option, (&raw mut info).cast());
            }
        }
    }

    fn encode(&mut self, frame: &Frame, captured_us: u64, keyframe: bool) -> Option<Vec<Encoded>> {
        let width = frame.width as usize;
        let planes = YUVSlices::new(
            (&frame.y, &frame.u, &frame.v),
            (width, frame.height as usize),
            (width, width.div_ceil(2), width.div_ceil(2)),
        );
        if keyframe {
            self.0.force_intra_frame();
        }
        let timestamp = Timestamp::from_millis(captured_us / 1_000);
        let encoded = self.0.encode_at(&planes, timestamp).ok()?;
        let keyframe = matches!(encoded.frame_type(), FrameType::IDR);
        let data = encoded.to_vec();
        if data.is_empty() {
            return Some(Vec::new());
        }
        Some(vec![Encoded {
            data,
            keyframe,
            captured_us,
            temporal: TemporalLayer::SINGLE,
        }])
    }
}
