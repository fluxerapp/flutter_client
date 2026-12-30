// SPDX-License-Identifier: AGPL-3.0-or-later

#![allow(clippy::missing_safety_doc, clippy::too_many_arguments)]

use std::panic::{AssertUnwindSafe, catch_unwind};
use std::ptr;
use std::slice;

use super::{Picture, Planes, SoftwareDecoder, Vp8Encoder};
use crate::video::codec::codec_of;

pub struct DecoderHandle {
    decoder: SoftwareDecoder,
    picture: Option<Picture>,
}

#[repr(C)]
pub struct DecodedPicture {
    width: u32,
    height: u32,
    matrix: u32,
    full_range: u32,
}

#[repr(C)]
pub struct EncodedUnit {
    data: *const u8,
    len: usize,
    keyframe: u32,
    temporal_id: u32,
    temporal_layers: u32,
}

fn guarded<T>(fallback: T, body: impl FnOnce() -> T) -> T {
    catch_unwind(AssertUnwindSafe(body)).unwrap_or(fallback)
}

#[unsafe(no_mangle)]
pub extern "C" fn fluxer_voice_decoder_open(codec: u8) -> *mut DecoderHandle {
    guarded(ptr::null_mut(), || {
        codec_of(codec)
            .and_then(SoftwareDecoder::open)
            .map_or(ptr::null_mut(), |decoder| {
                Box::into_raw(Box::new(DecoderHandle {
                    decoder,
                    picture: None,
                }))
            })
    })
}

#[unsafe(no_mangle)]
pub unsafe extern "C" fn fluxer_voice_decoder_decode(
    handle: *mut DecoderHandle,
    data: *const u8,
    len: usize,
    decoded: *mut DecodedPicture,
) -> i32 {
    guarded(-1, || {
        let handle = unsafe { &mut *handle };
        handle.picture = None;
        let data = unsafe { slice::from_raw_parts(data, len) };
        match handle.decoder.decode(data) {
            Ok(Some(picture)) => {
                unsafe {
                    decoded.write(DecodedPicture {
                        width: picture.width,
                        height: picture.height,
                        matrix: picture.matrix().map_or(0, u32::from),
                        full_range: u32::from(picture.is_full_range()),
                    });
                }
                handle.picture = Some(picture);
                1
            }
            Ok(None) => 0,
            Err(_) => -1,
        }
    })
}

#[unsafe(no_mangle)]
pub unsafe extern "C" fn fluxer_voice_decoder_copy(
    handle: *const DecoderHandle,
    luma: *mut u8,
    luma_stride: usize,
    chroma: *mut u8,
    chroma_stride: usize,
) -> bool {
    guarded(false, || {
        let Some(picture) = &unsafe { &*handle }.picture else {
            return false;
        };
        let (width, height) = (picture.width as usize, picture.height as usize);
        if luma_stride < width || chroma_stride < width.div_ceil(2) * 2 {
            return false;
        }
        let (luma, chroma) = unsafe {
            (
                slice::from_raw_parts_mut(luma, luma_stride * height),
                slice::from_raw_parts_mut(chroma, chroma_stride * height.div_ceil(2)),
            )
        };
        picture.write_nv12(luma, luma_stride, chroma, chroma_stride);
        true
    })
}

#[unsafe(no_mangle)]
pub unsafe extern "C" fn fluxer_voice_decoder_close(handle: *mut DecoderHandle) {
    guarded((), || drop(unsafe { Box::from_raw(handle) }));
}

#[unsafe(no_mangle)]
pub extern "C" fn fluxer_voice_encoder_open(
    width: u32,
    height: u32,
    framerate: u32,
    bitrate: u32,
    screen: bool,
) -> *mut Vp8Encoder {
    guarded(ptr::null_mut(), || {
        Vp8Encoder::open(width, height, framerate, bitrate, screen)
            .map_or(ptr::null_mut(), |encoder| Box::into_raw(Box::new(encoder)))
    })
}

#[unsafe(no_mangle)]
pub unsafe extern "C" fn fluxer_voice_encoder_set_bitrate(encoder: *mut Vp8Encoder, bitrate: u32) {
    guarded((), || unsafe { &mut *encoder }.set_bitrate(bitrate));
}

#[unsafe(no_mangle)]
pub unsafe extern "C" fn fluxer_voice_encoder_encode(
    encoder: *mut Vp8Encoder,
    luma: *const u8,
    luma_stride: usize,
    chroma: *const u8,
    chroma_stride: usize,
    height: usize,
    captured_us: u64,
    keyframe: bool,
    encoded: *mut EncodedUnit,
) -> i32 {
    guarded(-1, || {
        let planes = unsafe {
            Planes::Nv12 {
                y: (
                    slice::from_raw_parts(luma, luma_stride * height),
                    luma_stride,
                ),
                uv: (
                    slice::from_raw_parts(chroma, chroma_stride * height.div_ceil(2)),
                    chroma_stride,
                ),
            }
        };
        match unsafe { &mut *encoder }.encode(planes, captured_us, keyframe) {
            Ok(Some(unit)) => {
                unsafe {
                    encoded.write(EncodedUnit {
                        data: unit.data.as_ptr(),
                        len: unit.data.len(),
                        keyframe: u32::from(unit.keyframe),
                        temporal_id: u32::from(unit.temporal_id),
                        temporal_layers: u32::from(unit.temporal_layers),
                    });
                }
                1
            }
            Ok(None) => 0,
            Err(()) => -1,
        }
    })
}

#[unsafe(no_mangle)]
pub unsafe extern "C" fn fluxer_voice_encoder_close(encoder: *mut Vp8Encoder) {
    guarded((), || drop(unsafe { Box::from_raw(encoder) }));
}
