// SPDX-License-Identifier: AGPL-3.0-or-later

use fast_image_resize::images::{Image, ImageRef};
use fast_image_resize::{FilterType, PixelType, ResizeAlg, ResizeOptions, Resizer};
use fluxer_voice_client_core::{TemporalLayer, VideoRtpCodec};

use super::h264::H264Encoder;
#[cfg(feature = "ffmpeg")]
use super::linux::HardwareEncoder;
#[cfg(windows)]
use super::windows::HardwareEncoder;
use crate::codecs::{Planes, Vp8Encoder};

const BITRATE_DEFAULT: u32 = 1_500_000;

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

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Shape {
    pub codec: VideoRtpCodec,
    pub width: u32,
    pub height: u32,
    pub framerate: u32,
    pub screen: bool,
}

#[derive(Debug)]
pub struct Encoded {
    pub data: Vec<u8>,
    pub keyframe: bool,
    pub captured_us: u64,
    pub temporal: TemporalLayer,
}

pub trait FrameCodec {
    fn is_hardware(&self) -> bool;

    fn set_bitrate(&mut self, bitrate: u32);

    fn encode(&mut self, frame: &Frame, captured_us: u64, keyframe: bool) -> Option<Vec<Encoded>>;
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Path {
    Hardware,
    Software,
}

pub struct FrameEncoder {
    shape: Shape,
    bitrate: u32,
    codec: Box<dyn FrameCodec>,
    resizer: Resizer,
    scaled: Frame,
}

impl FrameEncoder {
    pub fn open(shape: Shape, bitrate: u32, path: Path) -> Option<Self> {
        let bitrate = effective_bitrate(bitrate);
        let codec = match path {
            Path::Hardware => hardware_codec(shape, bitrate),
            Path::Software => software_codec(shape, bitrate),
        }?;
        Some(Self {
            shape,
            bitrate,
            codec,
            resizer: Resizer::new(),
            scaled: Frame::default(),
        })
    }

    pub fn is_hardware(&self) -> bool {
        self.codec.is_hardware()
    }

    pub fn shape(&self) -> Shape {
        self.shape
    }

    pub fn bitrate(&self) -> u32 {
        self.bitrate
    }

    pub fn set_bitrate(&mut self, bitrate: u32) {
        let bitrate = effective_bitrate(bitrate);
        if bitrate != self.bitrate {
            self.bitrate = bitrate;
            self.codec.set_bitrate(bitrate);
        }
    }

    pub fn encode(
        &mut self,
        frame: &Frame,
        captured_us: u64,
        keyframe: bool,
    ) -> Option<Vec<Encoded>> {
        let source = if (frame.width, frame.height) == (self.shape.width, self.shape.height) {
            frame
        } else {
            self.scale(frame)?;
            &self.scaled
        };
        self.codec.encode(source, captured_us, keyframe)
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

impl FrameCodec for Vp8Encoder {
    fn is_hardware(&self) -> bool {
        false
    }

    fn set_bitrate(&mut self, bitrate: u32) {
        Vp8Encoder::set_bitrate(self, bitrate);
    }

    fn encode(&mut self, frame: &Frame, captured_us: u64, keyframe: bool) -> Option<Vec<Encoded>> {
        let chroma = frame.width.div_ceil(2) as usize;
        let planes = Planes::I420 {
            y: (&frame.y, frame.width as usize),
            u: (&frame.u, chroma),
            v: (&frame.v, chroma),
        };
        let unit = Vp8Encoder::encode(self, planes, captured_us, keyframe).ok()?;
        Some(
            unit.map(|unit| Encoded {
                data: unit.data.to_vec(),
                keyframe: unit.keyframe,
                captured_us,
                temporal: TemporalLayer::new(unit.temporal_id, unit.temporal_layers)
                    .unwrap_or(TemporalLayer::SINGLE),
            })
            .into_iter()
            .collect(),
        )
    }
}

#[cfg(windows)]
fn hardware_codec(shape: Shape, bitrate: u32) -> Option<Box<dyn FrameCodec>> {
    HardwareEncoder::open(shape, bitrate)
        .ok()
        .map(|encoder| Box::new(encoder) as _)
}

#[cfg(feature = "ffmpeg")]
fn hardware_codec(shape: Shape, bitrate: u32) -> Option<Box<dyn FrameCodec>> {
    HardwareEncoder::open(shape, bitrate).map(|encoder| Box::new(encoder) as _)
}

#[cfg(not(any(windows, feature = "ffmpeg")))]
fn hardware_codec(_shape: Shape, _bitrate: u32) -> Option<Box<dyn FrameCodec>> {
    None
}

fn software_codec(shape: Shape, bitrate: u32) -> Option<Box<dyn FrameCodec>> {
    match shape.codec {
        VideoRtpCodec::H264 => {
            H264Encoder::open(shape, bitrate).map(|encoder| Box::new(encoder) as _)
        }
        VideoRtpCodec::Vp8 => Vp8Encoder::open(
            shape.width,
            shape.height,
            shape.framerate,
            bitrate,
            shape.screen,
        )
        .map(|encoder| Box::new(encoder) as _),
        _ => None,
    }
}

pub fn encodes_in_software(codec: VideoRtpCodec) -> bool {
    matches!(codec, VideoRtpCodec::H264 | VideoRtpCodec::Vp8)
}

fn effective_bitrate(bitrate: u32) -> u32 {
    if bitrate == 0 {
        BITRATE_DEFAULT
    } else {
        bitrate
    }
}
