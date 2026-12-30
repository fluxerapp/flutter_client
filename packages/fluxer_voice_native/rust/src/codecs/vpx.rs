// SPDX-License-Identifier: AGPL-3.0-or-later

use std::ffi::{c_int, c_uint, c_ulong};
use std::ptr::{self, NonNull};
use std::slice;

use super::Picture;
use crate::video::upstream::codec::{SoftwarePreset, software_preset};

const TEMPORAL_LAYERS: u8 = 2;
const BUFFER_OPTIMAL_MS: u32 = 600;
const MAX_INTRA_PERCENT_MIN: u32 = 300;
const MICROS_PER_SECOND: u32 = 1_000_000;

#[repr(C)]
struct DecoderContext {
    _private: [u8; 0],
}

#[repr(C)]
struct EncoderContext {
    _private: [u8; 0],
}

#[repr(C)]
struct RawUnit {
    data: *const u8,
    len: usize,
    keyframe: u8,
    temporal_id: u8,
}

unsafe extern "C" {
    fn fluxer_vpx_decoder_open(vp9: c_int, threads: c_uint) -> *mut DecoderContext;
    fn fluxer_vpx_decoder_decode(
        decoder: *mut DecoderContext,
        data: *const u8,
        len: c_uint,
        picture: *mut Picture,
    ) -> c_int;
    fn fluxer_vpx_decoder_close(decoder: *mut DecoderContext);
    fn fluxer_vp8_encoder_open(
        width: c_uint,
        height: c_uint,
        kbps: c_uint,
        screen: c_int,
        speed: c_int,
        threads: c_uint,
        max_intra_percent: c_uint,
    ) -> *mut EncoderContext;
    fn fluxer_vp8_encoder_set_bitrate(encoder: *mut EncoderContext, kbps: c_uint) -> c_int;
    fn fluxer_vp8_encoder_encode(
        encoder: *mut EncoderContext,
        picture: *const Picture,
        nv12: c_int,
        time: i64,
        duration: c_ulong,
        keyframe: c_int,
        unit: *mut RawUnit,
    ) -> c_int;
    fn fluxer_vp8_encoder_close(encoder: *mut EncoderContext);
}

pub struct Decoder(NonNull<DecoderContext>);

unsafe impl Send for Decoder {}

impl Decoder {
    pub fn open(vp9: bool, threads: usize) -> Option<Self> {
        let decoder = unsafe { fluxer_vpx_decoder_open(c_int::from(vp9), threads as c_uint) };
        NonNull::new(decoder).map(Self)
    }

    pub fn decode(&mut self, access_unit: &[u8], picture: &mut Picture) -> c_int {
        let Some(len) = c_uint::try_from(access_unit.len())
            .ok()
            .filter(|len| *len > 0)
        else {
            return -1;
        };
        unsafe { fluxer_vpx_decoder_decode(self.0.as_ptr(), access_unit.as_ptr(), len, picture) }
    }
}

impl Drop for Decoder {
    fn drop(&mut self) {
        unsafe { fluxer_vpx_decoder_close(self.0.as_ptr()) };
    }
}

#[derive(Debug, Clone, Copy)]
pub enum Planes<'a> {
    #[cfg(feature = "desktop-video")]
    I420 {
        y: (&'a [u8], usize),
        u: (&'a [u8], usize),
        v: (&'a [u8], usize),
    },
    #[cfg(any(target_os = "macos", target_os = "ios", test))]
    Nv12 {
        y: (&'a [u8], usize),
        uv: (&'a [u8], usize),
    },
}

pub struct Unit<'a> {
    pub data: &'a [u8],
    pub keyframe: bool,
    pub temporal_id: u8,
    pub temporal_layers: u8,
}

pub struct Vp8Encoder {
    encoder: NonNull<EncoderContext>,
    width: u32,
    height: u32,
    framerate: u32,
    last_time: Option<i64>,
}

unsafe impl Send for Vp8Encoder {}

impl Vp8Encoder {
    pub fn open(
        width: u32,
        height: u32,
        framerate: u32,
        bitrate: u32,
        screen: bool,
    ) -> Option<Self> {
        let framerate = framerate.max(1);
        let speed = match software_preset("libvpx", width, height, framerate) {
            Some(SoftwarePreset::Vpx(speed)) => speed,
            _ => return None,
        };
        let encoder = unsafe {
            fluxer_vp8_encoder_open(
                width,
                height,
                kbps(bitrate),
                c_int::from(screen),
                speed as c_int,
                threads(width, height),
                (BUFFER_OPTIMAL_MS * framerate / 20).max(MAX_INTRA_PERCENT_MIN),
            )
        };
        Some(Self {
            encoder: NonNull::new(encoder)?,
            width,
            height,
            framerate,
            last_time: None,
        })
    }

    pub fn set_bitrate(&mut self, bitrate: u32) {
        unsafe { fluxer_vp8_encoder_set_bitrate(self.encoder.as_ptr(), kbps(bitrate)) };
    }

    pub fn encode(
        &mut self,
        planes: Planes<'_>,
        captured_us: u64,
        keyframe: bool,
    ) -> Result<Option<Unit<'_>>, ()> {
        let (nv12, sources) = match planes {
            #[cfg(feature = "desktop-video")]
            Planes::I420 { y, u, v } => (false, [y, u, v]),
            #[cfg(any(target_os = "macos", target_os = "ios", test))]
            Planes::Nv12 { y, uv } => (true, [y, uv, uv]),
        };
        if !self.fits(sources, nv12) {
            return Err(());
        }
        let picture = Picture {
            planes: sources.map(|(plane, _)| plane.as_ptr()),
            strides: sources.map(|(_, stride)| stride as isize),
            width: self.width,
            height: self.height,
            ..Picture::EMPTY
        };
        let captured = i64::try_from(captured_us).map_err(|_| ())?;
        let time = self
            .last_time
            .map_or(captured, |last| captured.max(last + 1));
        self.last_time = Some(time);
        let mut unit = RawUnit {
            data: ptr::null(),
            len: 0,
            keyframe: 0,
            temporal_id: 0,
        };
        let status = unsafe {
            fluxer_vp8_encoder_encode(
                self.encoder.as_ptr(),
                &raw const picture,
                c_int::from(nv12),
                time,
                c_ulong::from(MICROS_PER_SECOND / self.framerate),
                c_int::from(keyframe),
                &raw mut unit,
            )
        };
        match status {
            1 => Ok(Some(Unit {
                data: unsafe { slice::from_raw_parts(unit.data, unit.len) },
                keyframe: unit.keyframe != 0,
                temporal_id: unit.temporal_id,
                temporal_layers: TEMPORAL_LAYERS,
            })),
            0 => Ok(None),
            _ => Err(()),
        }
    }

    fn fits(&self, sources: [(&[u8], usize); 3], nv12: bool) -> bool {
        let (width, height) = (self.width as usize, self.height as usize);
        let chroma = (width.div_ceil(2), height.div_ceil(2));
        let chroma = if nv12 {
            (chroma.0 * 2, chroma.1)
        } else {
            chroma
        };
        let sizes = [(width, height), chroma, chroma];
        sources
            .iter()
            .zip(sizes)
            .all(|((plane, stride), (width, height))| {
                *stride >= width && plane.len() >= stride * (height - 1) + width
            })
    }
}

impl Drop for Vp8Encoder {
    fn drop(&mut self) {
        unsafe { fluxer_vp8_encoder_close(self.encoder.as_ptr()) };
    }
}

fn kbps(bitrate: u32) -> c_uint {
    (bitrate / 1_000).max(1)
}

fn threads(width: u32, height: u32) -> c_uint {
    let available = std::thread::available_parallelism().map_or(1, std::num::NonZero::get);
    let wanted = match width * height {
        pixels if pixels >= 1_920 * 1_080 => 4,
        pixels if pixels > 640 * 480 => 2,
        _ => 1,
    };
    wanted.min(available as c_uint)
}
