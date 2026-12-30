// SPDX-License-Identifier: AGPL-3.0-or-later

use fluxer_voice_client_core::VideoRtpCodec;
use openh264::OpenH264API;
use openh264::decoder::{DecodedYUV, Decoder, DecoderConfig, Flush};
use openh264::formats::YUVSource;
use yuv::{YuvBiPlanarImage, YuvConversionMode, YuvError, YuvPlanarImage};

use super::colour::Colour;
use super::picture::{PIXEL_BYTES, Picture, PixelOrder};
use crate::codecs::{self, DecodeFailed, SoftwareDecoder as CodecDecoder};

enum Open {
    H264(Decoder),
    Other(VideoRtpCodec, CodecDecoder),
}

#[derive(Default)]
pub struct SoftwareDecoder(Option<Open>);

pub fn decodes_in_software(codec: VideoRtpCodec) -> bool {
    codec != VideoRtpCodec::H265
}

impl SoftwareDecoder {
    pub fn decode(
        &mut self,
        codec: VideoRtpCodec,
        access_unit: &[u8],
        colour: Colour,
        target: Option<(&mut Picture, PixelOrder)>,
    ) -> Result<Option<(u32, u32)>, ()> {
        if self.codec() != Some(codec) {
            self.0 = open(codec);
        }
        let shown = match self.0.as_mut().ok_or(())? {
            Open::H264(decoder) => match decoder.decode(access_unit) {
                Ok(Some(image)) => show(&h264_planes(&image), colour, target).map(Some),
                Ok(None) => Ok(None),
                Err(_) => Err(()),
            },
            Open::Other(_, decoder) => show_decoded(decoder.decode(access_unit), target),
        };
        if shown.is_err() {
            self.0 = None;
        }
        shown
    }

    fn codec(&self) -> Option<VideoRtpCodec> {
        match self.0.as_ref()? {
            Open::H264(_) => Some(VideoRtpCodec::H264),
            Open::Other(codec, _) => Some(*codec),
        }
    }
}

fn open(codec: VideoRtpCodec) -> Option<Open> {
    if codec == VideoRtpCodec::H264 {
        let config = DecoderConfig::new().flush_after_decode(Flush::Flush);
        return Decoder::with_api_config(OpenH264API::from_source(), config)
            .ok()
            .map(Open::H264);
    }
    CodecDecoder::open(codec).map(|decoder| Open::Other(codec, decoder))
}

fn h264_planes<'a>(image: &'a DecodedYUV<'_>) -> YuvPlanarImage<'a, u8> {
    let (width, height) = image.dimensions();
    let (y_stride, u_stride, v_stride) = image.strides();
    YuvPlanarImage {
        y_plane: image.y(),
        y_stride: y_stride as u32,
        u_plane: image.u(),
        u_stride: u_stride as u32,
        v_plane: image.v(),
        v_stride: v_stride as u32,
        width: width as u32,
        height: height as u32,
    }
}

pub fn show_decoded(
    decoded: Result<Option<codecs::Picture>, DecodeFailed>,
    target: Option<(&mut Picture, PixelOrder)>,
) -> Result<Option<(u32, u32)>, ()> {
    let Some(picture) = decoded.map_err(|_| ())? else {
        return Ok(None);
    };
    let colour = Colour::from_picture(picture.is_full_range(), picture.matrix());
    if picture.is_nv12() {
        show_nv12(&picture, colour, target).map(Some)
    } else {
        show(&planes(&picture), colour, target).map(Some)
    }
}

fn show_nv12(
    decoded: &codecs::Picture,
    colour: Colour,
    target: Option<(&mut Picture, PixelOrder)>,
) -> Result<(u32, u32), ()> {
    let size = (decoded.width, decoded.height);
    let Some((picture, order)) = target else {
        return Ok(size);
    };
    let stride = prepare(picture, size);
    let [(y_plane, y_stride), (uv_plane, uv_stride)] = [0, 1].map(|index| decoded.plane(index));
    let planes = YuvBiPlanarImage {
        y_plane,
        y_stride: y_stride as u32,
        uv_plane,
        uv_stride: uv_stride as u32,
        width: size.0,
        height: size.1,
    };
    let (range, matrix) = (colour.range(), colour.matrix(size.1 as usize));
    let mode = YuvConversionMode::Balanced;
    let converted: Result<(), YuvError> = match order {
        PixelOrder::Rgba => {
            yuv::yuv_nv12_to_rgba(&planes, &mut picture.pixels, stride, range, matrix, mode)
        }
        #[cfg(windows)]
        PixelOrder::Bgra => {
            yuv::yuv_nv12_to_bgra(&planes, &mut picture.pixels, stride, range, matrix, mode)
        }
    };
    converted.map(|()| size).map_err(|_| ())
}

fn prepare(picture: &mut Picture, size: (u32, u32)) -> u32 {
    picture.width = size.0;
    picture.height = size.1;
    picture
        .pixels
        .resize(size.0 as usize * size.1 as usize * PIXEL_BYTES, 0);
    size.0 * PIXEL_BYTES as u32
}

fn planes(picture: &codecs::Picture) -> YuvPlanarImage<'_, u8> {
    let [
        (y_plane, y_stride),
        (u_plane, u_stride),
        (v_plane, v_stride),
    ] = [0, 1, 2].map(|index| picture.plane(index));
    YuvPlanarImage {
        y_plane,
        y_stride: y_stride as u32,
        u_plane,
        u_stride: u_stride as u32,
        v_plane,
        v_stride: v_stride as u32,
        width: picture.width,
        height: picture.height,
    }
}

fn show(
    planes: &YuvPlanarImage<'_, u8>,
    colour: Colour,
    target: Option<(&mut Picture, PixelOrder)>,
) -> Result<(u32, u32), ()> {
    let size = (planes.width, planes.height);
    let Some((picture, order)) = target else {
        return Ok(size);
    };
    let stride = prepare(picture, size);
    let (range, matrix) = (colour.range(), colour.matrix(size.1 as usize));
    let converted: Result<(), YuvError> = match order {
        PixelOrder::Rgba => yuv::yuv420_to_rgba(planes, &mut picture.pixels, stride, range, matrix),
        #[cfg(windows)]
        PixelOrder::Bgra => yuv::yuv420_to_bgra(planes, &mut picture.pixels, stride, range, matrix),
    };
    converted.map(|()| size).map_err(|_| ())
}
