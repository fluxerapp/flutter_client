// SPDX-License-Identifier: AGPL-3.0-or-later

#[cfg(feature = "dav1d")]
mod av1;
#[cfg(any(target_os = "macos", target_os = "ios"))]
mod ffi;
#[cfg(any(target_os = "macos", target_os = "ios"))]
mod nv12;
#[cfg(feature = "vpx")]
mod vpx;

#[cfg(test)]
mod tests;

use std::slice;

use fluxer_voice_client_core::VideoRtpCodec;

pub use vpx::{Planes, Vp8Encoder};

const DECODER_THREADS_MAX: usize = 4;
const MATRIX_UNSPECIFIED: u8 = 2;
const MATRIX_601: u8 = 6;

#[repr(C)]
#[derive(Debug, Clone, Copy)]
pub struct Picture {
    planes: [*const u8; 3],
    strides: [isize; 3],
    pub width: u32,
    pub height: u32,
    matrix: u8,
    full_range: u8,
}

impl Picture {
    pub const EMPTY: Self = Self {
        planes: [std::ptr::null(); 3],
        strides: [0; 3],
        width: 0,
        height: 0,
        matrix: MATRIX_UNSPECIFIED,
        full_range: 0,
    };

    #[cfg(feature = "ffmpeg")]
    pub fn borrowed(planes: [&[u8]; 3], strides: [usize; 3], (width, height): (u32, u32)) -> Self {
        Self {
            planes: planes.map(<[u8]>::as_ptr),
            strides: strides.map(|stride| stride as isize),
            width,
            height,
            ..Self::EMPTY
        }
    }

    pub fn is_nv12(&self) -> bool {
        self.planes[2].is_null()
    }

    pub fn matrix(&self) -> Option<u8> {
        (self.matrix != MATRIX_UNSPECIFIED).then_some(self.matrix)
    }

    pub fn is_full_range(&self) -> bool {
        self.full_range != 0
    }

    pub fn plane(&self, index: usize) -> (&[u8], usize) {
        let (width, height) = if index == 0 {
            (self.width, self.height)
        } else if self.is_nv12() {
            (self.width.div_ceil(2) * 2, self.height.div_ceil(2))
        } else {
            (self.width.div_ceil(2), self.height.div_ceil(2))
        };
        let stride = self.strides[index] as usize;
        let len = stride * (height as usize).saturating_sub(1) + width as usize;
        (
            unsafe { slice::from_raw_parts(self.planes[index], len) },
            stride,
        )
    }

    #[cfg(any(target_os = "macos", target_os = "ios"))]
    pub fn write_nv12(
        &self,
        luma: &mut [u8],
        luma_stride: usize,
        chroma: &mut [u8],
        stride: usize,
    ) {
        nv12::write(self, (luma, luma_stride), (chroma, stride));
    }
}

pub struct DecodeFailed;

enum Decoder {
    #[cfg(feature = "vpx")]
    Vpx(vpx::Decoder),
    #[cfg(feature = "dav1d")]
    Av1(av1::Decoder),
}

pub struct SoftwareDecoder {
    decoder: Decoder,
    assumes_601: bool,
}

impl SoftwareDecoder {
    pub fn open(codec: VideoRtpCodec) -> Option<Self> {
        let threads = std::thread::available_parallelism()
            .map_or(1, |threads| threads.get().min(DECODER_THREADS_MAX));
        let decoder = match codec {
            #[cfg(feature = "vpx")]
            VideoRtpCodec::Vp8 => Decoder::Vpx(vpx::Decoder::open(false, threads)?),
            #[cfg(feature = "vpx")]
            VideoRtpCodec::Vp9 => Decoder::Vpx(vpx::Decoder::open(true, threads)?),
            #[cfg(feature = "dav1d")]
            VideoRtpCodec::Av1 => Decoder::Av1(av1::Decoder::open(threads)?),
            _ => return None,
        };
        Some(Self {
            decoder,
            assumes_601: codec == VideoRtpCodec::Vp8,
        })
    }

    pub fn decode(&mut self, access_unit: &[u8]) -> Result<Option<Picture>, DecodeFailed> {
        let mut picture = Picture::EMPTY;
        let status = match &mut self.decoder {
            #[cfg(feature = "vpx")]
            Decoder::Vpx(decoder) => decoder.decode(access_unit, &mut picture),
            #[cfg(feature = "dav1d")]
            Decoder::Av1(decoder) => decoder.decode(access_unit, &mut picture),
        };
        if self.assumes_601 && picture.matrix == MATRIX_UNSPECIFIED {
            picture.matrix = MATRIX_601;
        }
        match status {
            0 => Ok(None),
            1 if picture.width > 0 && picture.height > 0 => Ok(Some(picture)),
            _ => Err(DecodeFailed),
        }
    }
}
