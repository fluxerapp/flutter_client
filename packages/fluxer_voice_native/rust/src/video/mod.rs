// SPDX-License-Identifier: AGPL-3.0-or-later

pub mod codec;
pub mod offer;
pub mod pressure;
pub mod publisher;
#[allow(dead_code)]
pub mod upstream;

use std::ffi::c_void;
use std::sync::Arc;

use fluxer_voice_client_core::{TemporalLayer, VideoRtpCodec};
use parking_lot::RwLock;

use crate::command::{ConnectionHandle, EncoderPreference};

#[derive(Clone, Copy, Debug, PartialEq, Eq)]
pub struct LayerControl {
    pub connection: ConnectionHandle,
    pub layer: u8,
    pub codec: VideoRtpCodec,
    pub encoder: EncoderPreference,
    pub scale_permille: u32,
    pub bitrate_bps: u32,
    pub max_framerate: u32,
    pub max_long_edge: u32,
    pub max_short_edge: u32,
    pub max_pixels: u64,
    pub active: bool,
}

pub type FrameCallback = extern "C" fn(
    context: *mut c_void,
    connection: u32,
    session: *const u8,
    session_len: usize,
    codec: u8,
    data: *const u8,
    data_len: usize,
    keyframe: bool,
);

pub type ControlCallback = extern "C" fn(
    context: *mut c_void,
    connection: u32,
    layer: u8,
    codec: u8,
    encoder: u8,
    scale_permille: u32,
    bitrate_bps: u32,
    max_framerate: u32,
    max_long_edge: u32,
    max_short_edge: u32,
    max_pixels: u64,
    active: bool,
    keyframe: bool,
);

#[derive(Clone, Copy)]
pub struct VideoCallbacks {
    pub context: *mut c_void,
    pub frame: FrameCallback,
    pub control: ControlCallback,
}

unsafe impl Send for VideoCallbacks {}
unsafe impl Sync for VideoCallbacks {}

#[derive(Clone, Default)]
pub struct VideoSink(Arc<RwLock<Option<VideoCallbacks>>>);

impl VideoSink {
    pub fn set(&self, callbacks: Option<VideoCallbacks>) {
        *self.0.write() = callbacks;
    }

    pub fn deliver(
        &self,
        connection: ConnectionHandle,
        session: &str,
        codec: VideoRtpCodec,
        data: &[u8],
        keyframe: bool,
    ) {
        let callbacks = self.0.read();
        if let Some(callbacks) = callbacks.as_ref() {
            (callbacks.frame)(
                callbacks.context,
                connection,
                session.as_ptr(),
                session.len(),
                codec as u8,
                data.as_ptr(),
                data.len(),
                keyframe,
            );
        }
    }

    pub fn control(&self, control: &LayerControl, keyframe: bool) {
        let callbacks = self.0.read();
        if let Some(callbacks) = callbacks.as_ref() {
            (callbacks.control)(
                callbacks.context,
                control.connection,
                control.layer,
                control.codec as u8,
                control.encoder as u8,
                control.scale_permille,
                control.bitrate_bps,
                control.max_framerate,
                control.max_long_edge,
                control.max_short_edge,
                control.max_pixels,
                control.active,
                keyframe,
            );
        }
    }
}

#[derive(Debug, Clone)]
pub struct EncodedFrame {
    pub layer: u8,
    pub codec: VideoRtpCodec,
    pub data: Vec<u8>,
    pub captured_us: u64,
    pub width: u32,
    pub height: u32,
    pub framerate: u32,
    pub bitrate: u32,
    pub encode_us: u32,
    pub temporal: TemporalLayer,
    pub hardware: bool,
    pub keyframe: bool,
}

#[derive(Clone, Debug, PartialEq, Eq)]
pub struct DecodeReport {
    pub session: String,
    pub width: u32,
    pub height: u32,
    pub decode_us: u32,
    pub hardware: bool,
    pub needs_keyframe: bool,
}

pub fn rtp_timestamp(captured_us: u64) -> u32 {
    let ticks = u128::from(captured_us) * 90 / 1_000;
    (ticks & u128::from(u32::MAX)) as u32
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn capture_time_becomes_a_wrapping_90_khz_clock() {
        assert_eq!(rtp_timestamp(0), 0);
        assert_eq!(rtp_timestamp(1_000_000), 90_000);
        assert_eq!(rtp_timestamp(33_333), 2_999);
        let wrap = (u64::from(u32::MAX) + 1) * 1_000 / 90;
        assert!(rtp_timestamp(wrap + 1_000) < 200);
    }
}
