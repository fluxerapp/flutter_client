// SPDX-License-Identifier: AGPL-3.0-or-later

use std::ffi::c_int;
use std::ptr::{self, NonNull};
use std::slice;
use std::sync::OnceLock;
use std::time::{Duration, Instant};

use fluxer_voice_client_core::{TemporalLayer, VideoRtpCodec};

use super::attempts::HardwareAttempts;
use super::encoder::{Encoded, Frame, FrameCodec, Shape};
use super::picture::{Picture as Pixels, PixelOrder};
use super::software::show_decoded;
use crate::codecs::{DecodeFailed, Picture};

const CHANGE_PAUSE: Duration = Duration::from_secs(3);
const SHARP_DROP_PAUSE: Duration = Duration::from_millis(500);
const PROBE_DECODES: u32 = 3;
const PROBE_SIZE: (u32, u32) = (1_280, 720);
const PROBE_BITRATE: u32 = 2_000_000;
const PROBE_FRAMES: u64 = 4;

#[repr(C)]
struct EncoderContext {
    _private: [u8; 0],
}

#[repr(C)]
struct DecoderContext {
    _private: [u8; 0],
}

#[repr(C)]
struct RawUnit {
    data: *const u8,
    len: usize,
    time: i64,
    keyframe: u32,
}

unsafe extern "C" {
    fn fluxer_hardware_encoder_open(
        codec: c_int,
        width: c_int,
        height: c_int,
        framerate: c_int,
        bitrate: i64,
    ) -> *mut EncoderContext;
    fn fluxer_hardware_encoder_set_bitrate(encoder: *mut EncoderContext, bitrate: i64) -> c_int;
    fn fluxer_hardware_encoder_send(
        encoder: *mut EncoderContext,
        picture: *const Picture,
        time: i64,
        keyframe: c_int,
    ) -> c_int;
    fn fluxer_hardware_encoder_receive(encoder: *mut EncoderContext, unit: *mut RawUnit) -> c_int;
    fn fluxer_hardware_encoder_close(encoder: *mut EncoderContext);
    fn fluxer_hardware_decoder_open(codec: c_int) -> *mut DecoderContext;
    fn fluxer_hardware_decoder_decode(
        decoder: *mut DecoderContext,
        data: *const u8,
        len: usize,
        shown: c_int,
        picture: *mut Picture,
    ) -> c_int;
    fn fluxer_hardware_decoder_close(decoder: *mut DecoderContext);
}

struct Session(NonNull<EncoderContext>);

impl Session {
    fn open(shape: Shape, bitrate: u32) -> Option<Self> {
        let encoder = unsafe {
            fluxer_hardware_encoder_open(
                shape.codec as c_int,
                shape.width as c_int,
                shape.height as c_int,
                shape.framerate.max(1) as c_int,
                i64::from(bitrate),
            )
        };
        NonNull::new(encoder).map(Self)
    }
}

impl Drop for Session {
    fn drop(&mut self) {
        unsafe { fluxer_hardware_encoder_close(self.0.as_ptr()) };
    }
}

pub struct HardwareEncoder {
    session: Session,
    shape: Shape,
    bitrate: u32,
    wanted: u32,
    changed: Instant,
}

impl HardwareEncoder {
    pub fn open(shape: Shape, bitrate: u32) -> Option<Self> {
        Some(Self {
            session: Session::open(shape, bitrate)?,
            shape,
            bitrate,
            wanted: bitrate,
            changed: Instant::now(),
        })
    }

    fn follow_bitrate(&mut self) -> bool {
        let pause = if self.wanted < self.bitrate / 2 {
            SHARP_DROP_PAUSE
        } else {
            CHANGE_PAUSE
        };
        if self.wanted == self.bitrate || self.changed.elapsed() < pause {
            return false;
        }
        self.changed = Instant::now();
        let changed = unsafe {
            fluxer_hardware_encoder_set_bitrate(self.session.0.as_ptr(), i64::from(self.wanted))
        };
        if changed != 0 {
            self.bitrate = self.wanted;
            return false;
        }
        let Some(session) = Session::open(self.shape, self.wanted) else {
            return false;
        };
        self.session = session;
        self.bitrate = self.wanted;
        true
    }
}

impl FrameCodec for HardwareEncoder {
    fn is_hardware(&self) -> bool {
        true
    }

    fn set_bitrate(&mut self, bitrate: u32) {
        self.wanted = bitrate;
    }

    fn encode(&mut self, frame: &Frame, captured_us: u64, keyframe: bool) -> Option<Vec<Encoded>> {
        let keyframe = self.follow_bitrate() || keyframe;
        let chroma = frame.width.div_ceil(2) as usize;
        let picture = Picture::borrowed(
            [&frame.y, &frame.u, &frame.v],
            [frame.width as usize, chroma, chroma],
            (frame.width, frame.height),
        );
        let encoder = self.session.0.as_ptr();
        let time = i64::try_from(captured_us).ok()?;
        let sent = unsafe {
            fluxer_hardware_encoder_send(encoder, &raw const picture, time, c_int::from(keyframe))
        };
        if sent < 0 {
            return None;
        }
        let mut encoded = Vec::new();
        loop {
            let mut unit = RawUnit {
                data: ptr::null(),
                len: 0,
                time: 0,
                keyframe: 0,
            };
            match unsafe { fluxer_hardware_encoder_receive(encoder, &raw mut unit) } {
                1 => encoded.push(Encoded {
                    data: unsafe { slice::from_raw_parts(unit.data, unit.len) }.to_vec(),
                    keyframe: unit.keyframe != 0,
                    captured_us: u64::try_from(unit.time).unwrap_or(captured_us),
                    temporal: TemporalLayer::SINGLE,
                }),
                0 => return Some(encoded),
                _ => return None,
            }
        }
    }
}

pub struct HardwareDecoder(NonNull<DecoderContext>);

unsafe impl Send for HardwareDecoder {}

impl HardwareDecoder {
    pub fn open(codec: VideoRtpCodec) -> Option<Self> {
        NonNull::new(unsafe { fluxer_hardware_decoder_open(codec as c_int) }).map(Self)
    }

    pub fn decode(
        &mut self,
        access_unit: &[u8],
        shown: bool,
    ) -> Result<Option<Picture>, DecodeFailed> {
        let mut picture = Picture::EMPTY;
        let status = unsafe {
            fluxer_hardware_decoder_decode(
                self.0.as_ptr(),
                access_unit.as_ptr(),
                access_unit.len(),
                c_int::from(shown),
                &raw mut picture,
            )
        };
        match status {
            0 => Ok(None),
            1 if picture.width > 0 && picture.height > 0 => Ok(Some(picture)),
            _ => Err(DecodeFailed),
        }
    }
}

impl Drop for HardwareDecoder {
    fn drop(&mut self) {
        unsafe { fluxer_hardware_decoder_close(self.0.as_ptr()) };
    }
}

#[derive(Default)]
pub struct HardwareVideo {
    open: Option<(VideoRtpCodec, HardwareDecoder)>,
    attempts: HardwareAttempts,
}

impl HardwareVideo {
    pub fn uses(&mut self, codec: VideoRtpCodec, keyframe: bool) -> bool {
        if self.open.as_ref().is_some_and(|(open, _)| *open == codec) {
            return true;
        }
        self.open = None;
        if keyframe && self.attempts.allow(codec) {
            self.open = decodes(codec)
                .then(|| HardwareDecoder::open(codec))
                .flatten()
                .map(|decoder| (codec, decoder));
            if self.open.is_none() {
                self.attempts.refuse(codec);
            }
        }
        self.open.is_some()
    }

    pub fn decode(
        &mut self,
        access_unit: &[u8],
        target: Option<(&mut Pixels, PixelOrder)>,
    ) -> Result<Option<(u32, u32)>, ()> {
        let (codec, decoder) = self.open.as_mut().ok_or(())?;
        let codec = *codec;
        let decoded = decoder.decode(access_unit, target.is_some());
        let shown = show_decoded(decoded, target);
        if shown.is_ok() {
            self.attempts.succeeded(codec);
        } else {
            self.attempts.failed(codec);
            self.open = None;
        }
        shown
    }
}

fn encodes_a_picture(codec: VideoRtpCodec) -> Option<bool> {
    let shape = Shape {
        codec,
        width: PROBE_SIZE.0,
        height: PROBE_SIZE.1,
        framerate: 30,
        screen: true,
    };
    let mut encoder = HardwareEncoder::open(shape, PROBE_BITRATE)?;
    let pixels = (PROBE_SIZE.0 * PROBE_SIZE.1) as usize;
    let frame = Frame {
        width: PROBE_SIZE.0,
        height: PROBE_SIZE.1,
        y: vec![16; pixels],
        u: vec![128; pixels / 4],
        v: vec![128; pixels / 4],
        captured_us: 0,
    };
    let mut encoded = Vec::new();
    for index in 0..PROBE_FRAMES {
        encoded.extend(encoder.encode(&frame, index * 33_333, index == 0)?);
    }
    Some(encoded.first()?.keyframe)
}

pub fn encodes(codec: VideoRtpCodec) -> bool {
    encodes_a_picture(codec).unwrap_or(false)
}

pub fn decodes(codec: VideoRtpCodec) -> bool {
    static SUPPORTED: [OnceLock<bool>; VideoRtpCodec::COUNT] =
        [const { OnceLock::new() }; VideoRtpCodec::COUNT];
    *SUPPORTED[codec.index()].get_or_init(|| {
        HardwareDecoder::open(codec).is_some_and(|mut decoder| {
            (0..PROBE_DECODES)
                .any(|_| matches!(decoder.decode(sample_of(codec), true), Ok(Some(_))))
        })
    })
}

fn sample_of(codec: VideoRtpCodec) -> &'static [u8] {
    match codec {
        VideoRtpCodec::Vp8 => include_bytes!("fixtures/red.vp8"),
        VideoRtpCodec::Vp9 => include_bytes!("fixtures/red.vp9"),
        VideoRtpCodec::H264 => include_bytes!("fixtures/red_bt709_high.h264"),
        VideoRtpCodec::H265 => include_bytes!("fixtures/red.h265"),
        VideoRtpCodec::Av1 => include_bytes!("fixtures/red.av1"),
    }
}
