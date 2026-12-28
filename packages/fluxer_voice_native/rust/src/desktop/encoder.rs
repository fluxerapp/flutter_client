// SPDX-License-Identifier: AGPL-3.0-or-later

use fast_image_resize::images::{Image, ImageRef};
use fast_image_resize::{FilterType, PixelType, ResizeAlg, ResizeOptions, Resizer};
use openh264::encoder::{
    BitRate, Complexity, Encoder, EncoderConfig, FrameRate, FrameType, Profile, RateControlMode,
    UsageType, VuiConfig,
};
use openh264::formats::YUVSlices;
use openh264::{OpenH264API, Timestamp};
use openh264_sys2::{
    ENCODER_OPTION_BITRATE, ENCODER_OPTION_MAX_BITRATE, SBitrateInfo, SPATIAL_LAYER_ALL,
};

#[cfg(windows)]
use super::windows::HardwareEncoder;

const BITRATE_DEFAULT: u32 = 1_500_000;
const FRAMERATE_DEFAULT: u32 = 30;
const SHARP_FRAMERATE_MAX: u32 = 30;

#[derive(Default)]
pub struct Frame {
    pub width: u32,
    pub height: u32,
    pub y: Vec<u8>,
    pub u: Vec<u8>,
    pub v: Vec<u8>,
    pub captured_us: u64,
}

impl Frame {
    fn planes(&self) -> [(&[u8], u32, u32); 3] {
        let (width, height) = (self.width.div_ceil(2), self.height.div_ceil(2));
        [
            (&self.y, self.width, self.height),
            (&self.u, width, height),
            (&self.v, width, height),
        ]
    }
}

#[derive(Clone, Copy, PartialEq, Eq)]
pub struct Shape {
    pub width: u32,
    pub height: u32,
    pub framerate: u32,
    pub screen: bool,
}

pub struct Encoded {
    pub data: Vec<u8>,
    pub keyframe: bool,
    pub captured_us: u64,
}

enum Codec {
    Software(Encoder),
    #[cfg(windows)]
    Hardware(HardwareEncoder),
}

pub struct FrameEncoder {
    shape: Shape,
    bitrate: u32,
    codec: Codec,
    resizer: Resizer,
    scaled: Frame,
}

impl FrameEncoder {
    pub fn open(shape: Shape, bitrate: u32, hardware: bool) -> Option<Self> {
        let bitrate = effective_bitrate(bitrate);
        let codec = hardware
            .then(|| hardware_codec(shape, bitrate))
            .flatten()
            .or_else(|| software_codec(shape, bitrate))?;
        Some(Self {
            shape,
            bitrate,
            codec,
            resizer: Resizer::new(),
            scaled: Frame::default(),
        })
    }

    pub fn is_hardware(&self) -> bool {
        !matches!(self.codec, Codec::Software(_))
    }

    pub fn shape(&self) -> Shape {
        self.shape
    }

    pub fn set_bitrate(&mut self, bitrate: u32) {
        let bitrate = effective_bitrate(bitrate);
        if bitrate == self.bitrate {
            return;
        }
        self.bitrate = bitrate;
        let encoder = match &mut self.codec {
            Codec::Software(encoder) => encoder,
            #[cfg(windows)]
            Codec::Hardware(encoder) => return encoder.set_bitrate(bitrate),
        };
        let mut info = SBitrateInfo {
            iLayer: SPATIAL_LAYER_ALL,
            iBitrate: i32::try_from(bitrate).unwrap_or(i32::MAX),
        };
        for option in [ENCODER_OPTION_MAX_BITRATE, ENCODER_OPTION_BITRATE] {
            unsafe {
                encoder.raw_api().set_option(option, (&raw mut info).cast());
            }
        }
    }

    pub fn encode(&mut self, frame: &Frame, keyframe: bool) -> Option<Vec<Encoded>> {
        let source = if (frame.width, frame.height) == (self.shape.width, self.shape.height) {
            frame
        } else {
            self.scale(frame)?;
            &self.scaled
        };
        let encoder = match &mut self.codec {
            Codec::Software(encoder) => encoder,
            #[cfg(windows)]
            Codec::Hardware(encoder) => {
                return encoder.encode(source, frame.captured_us, keyframe).ok();
            }
        };
        let width = source.width as usize;
        let planes = YUVSlices::new(
            (&source.y, &source.u, &source.v),
            (width, source.height as usize),
            (width, width.div_ceil(2), width.div_ceil(2)),
        );
        if keyframe {
            encoder.force_intra_frame();
        }
        let timestamp = Timestamp::from_millis(frame.captured_us / 1_000);
        let encoded = encoder.encode_at(&planes, timestamp).ok()?;
        let keyframe = matches!(encoded.frame_type(), FrameType::IDR);
        let data = encoded.to_vec();
        if data.is_empty() {
            return Some(Vec::new());
        }
        Some(vec![Encoded {
            data,
            keyframe,
            captured_us: frame.captured_us,
        }])
    }

    fn scale(&mut self, frame: &Frame) -> Option<()> {
        let options = ResizeOptions::new().resize_alg(ResizeAlg::Convolution(FilterType::Bilinear));
        self.scaled.width = self.shape.width;
        self.scaled.height = self.shape.height;
        let chroma = (self.shape.width / 2, self.shape.height / 2);
        let targets = [
            (&mut self.scaled.y, (self.shape.width, self.shape.height)),
            (&mut self.scaled.u, chroma),
            (&mut self.scaled.v, chroma),
        ];
        for ((source, width, height), (target, size)) in frame.planes().into_iter().zip(targets) {
            target.resize(size.0 as usize * size.1 as usize, 0);
            let source = ImageRef::new(width, height, source, PixelType::U8).ok()?;
            let mut target =
                Image::from_slice_u8(size.0, size.1, target.as_mut_slice(), PixelType::U8).ok()?;
            self.resizer.resize(&source, &mut target, &options).ok()?;
        }
        Some(())
    }
}

#[cfg(windows)]
fn hardware_codec(shape: Shape, bitrate: u32) -> Option<Codec> {
    HardwareEncoder::open(shape, bitrate)
        .ok()
        .map(Codec::Hardware)
}

#[cfg(not(windows))]
fn hardware_codec(_shape: Shape, _bitrate: u32) -> Option<Codec> {
    None
}

fn software_codec(shape: Shape, bitrate: u32) -> Option<Codec> {
    let sharp = shape.screen && effective_framerate(shape.framerate) <= SHARP_FRAMERATE_MAX;
    let config = EncoderConfig::new()
        .bitrate(BitRate::from_bps(bitrate))
        .max_frame_rate(FrameRate::from_hz(
            effective_framerate(shape.framerate) as f32
        ))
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
        .map(Codec::Software)
}

fn effective_bitrate(bitrate: u32) -> u32 {
    if bitrate == 0 {
        BITRATE_DEFAULT
    } else {
        bitrate
    }
}

pub fn effective_framerate(framerate: u32) -> u32 {
    if framerate == 0 {
        FRAMERATE_DEFAULT
    } else {
        framerate
    }
}
