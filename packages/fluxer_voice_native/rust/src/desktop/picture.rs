// SPDX-License-Identifier: AGPL-3.0-or-later

use openh264::OpenH264API;
use openh264::decoder::{DecodedYUV, Decoder, DecoderConfig, Flush};
use openh264::formats::YUVSource;
use parking_lot::Mutex;
use yuv::{YuvError, YuvPlanarImage};

use super::colour::Colour;

pub const PIXEL_BYTES: usize = 4;

#[derive(Clone, Copy, PartialEq, Eq)]
pub enum PixelOrder {
    Rgba,
    #[cfg(windows)]
    Bgra,
}

pub struct Picture {
    pub pixels: Vec<u8>,
    pub width: u32,
    pub height: u32,
}

impl Default for Picture {
    fn default() -> Self {
        Self {
            pixels: vec![0; PIXEL_BYTES],
            width: 1,
            height: 1,
        }
    }
}

#[derive(Default)]
struct Pictures {
    ready: Picture,
    fresh: bool,
}

#[derive(Default)]
pub struct PictureScreen {
    pictures: Mutex<Pictures>,
    front: Mutex<Picture>,
}

impl PictureScreen {
    pub fn front<T>(&self, read: impl FnOnce(&Picture) -> T) -> T {
        let mut front = self.front.lock();
        let mut pictures = self.pictures.lock();
        if std::mem::take(&mut pictures.fresh) {
            std::mem::swap(&mut *front, &mut pictures.ready);
        }
        drop(pictures);
        read(&front)
    }

    pub fn show(&self, picture: &mut Picture) {
        let mut pictures = self.pictures.lock();
        std::mem::swap(&mut pictures.ready, picture);
        pictures.fresh = true;
    }
}

#[derive(Default)]
pub struct SoftwareDecoder(Option<Decoder>);

impl SoftwareDecoder {
    pub fn decode(
        &mut self,
        access_unit: &[u8],
        colour: Colour,
        target: Option<(&mut Picture, PixelOrder)>,
    ) -> Result<Option<(u32, u32)>, ()> {
        if self.0.is_none() {
            let config = DecoderConfig::new().flush_after_decode(Flush::Flush);
            self.0 = Decoder::with_api_config(OpenH264API::from_source(), config).ok();
        }
        let decoder = self.0.as_mut().ok_or(())?;
        let shown = match decoder.decode(access_unit) {
            Ok(Some(image)) => match target {
                Some((picture, order)) => draw(&image, colour, picture, order).map(Some),
                None => Ok(Some(size(&image))),
            },
            Ok(None) => Ok(None),
            Err(_) => Err(()),
        };
        if shown.is_err() {
            self.0 = None;
        }
        shown
    }
}

fn size(image: &DecodedYUV<'_>) -> (u32, u32) {
    let (width, height) = image.dimensions();
    (width as u32, height as u32)
}

fn draw(
    image: &DecodedYUV<'_>,
    colour: Colour,
    picture: &mut Picture,
    order: PixelOrder,
) -> Result<(u32, u32), ()> {
    let (width, height) = size(image);
    let (y_stride, u_stride, v_stride) = image.strides();
    let planes = YuvPlanarImage {
        y_plane: image.y(),
        y_stride: y_stride as u32,
        u_plane: image.u(),
        u_stride: u_stride as u32,
        v_plane: image.v(),
        v_stride: v_stride as u32,
        width,
        height,
    };
    picture.width = width;
    picture.height = height;
    picture
        .pixels
        .resize(width as usize * height as usize * PIXEL_BYTES, 0);
    let stride = width * PIXEL_BYTES as u32;
    let (range, matrix) = (colour.range(), colour.matrix(height as usize));
    let converted: Result<(), YuvError> = match order {
        PixelOrder::Rgba => {
            yuv::yuv420_to_rgba(&planes, &mut picture.pixels, stride, range, matrix)
        }
        #[cfg(windows)]
        PixelOrder::Bgra => {
            yuv::yuv420_to_bgra(&planes, &mut picture.pixels, stride, range, matrix)
        }
    };
    converted.map(|()| (width, height)).map_err(|_| ())
}
