// SPDX-License-Identifier: AGPL-3.0-or-later

use std::ffi::c_void;
use std::sync::Arc;

use fluxer_voice_client_core::{EncodeLimits, VideoRtpCodec};
use parking_lot::RwLock;

use crate::command::ConnectionHandle;

#[derive(Clone, Copy, Debug)]
pub struct EncoderControl {
    connection: ConnectionHandle,
    bitrate_bps: Option<u32>,
    limits: Option<EncodeLimits>,
}

impl EncoderControl {
    pub fn new(connection: ConnectionHandle) -> Self {
        Self {
            connection,
            bitrate_bps: None,
            limits: None,
        }
    }

    pub fn bitrate_bps(&self) -> u32 {
        self.bitrate_bps.unwrap_or(0)
    }

    pub fn reset_bitrate(&mut self) {
        self.bitrate_bps = None;
    }

    pub fn set_bitrate(&mut self, bps: u32) -> bool {
        let suspended = self.bitrate_bps.replace(bps) == Some(0);
        suspended && bps > 0
    }

    pub fn set_limits(&mut self, limits: EncodeLimits) {
        self.limits = Some(limits);
    }

    fn active(&self) -> bool {
        self.bitrate_bps != Some(0) && self.limits.is_none_or(|limits| limits.active)
    }
}

pub type FrameCallback = extern "C" fn(
    context: *mut c_void,
    connection: u32,
    session: *const u8,
    session_len: usize,
    data: *const u8,
    data_len: usize,
    keyframe: bool,
);

pub type ControlCallback = extern "C" fn(
    context: *mut c_void,
    connection: u32,
    bitrate_bps: u32,
    max_framerate: u32,
    max_long_edge: u32,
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
        if codec != VideoRtpCodec::H264 {
            return;
        }
        if let Some(callbacks) = callbacks.as_ref() {
            (callbacks.frame)(
                callbacks.context,
                connection,
                session.as_ptr(),
                session.len(),
                data.as_ptr(),
                data.len(),
                keyframe,
            );
        }
    }

    pub fn control(&self, control: &EncoderControl, keyframe: bool) {
        let callbacks = self.0.read();
        if let Some(callbacks) = callbacks.as_ref() {
            (callbacks.control)(
                callbacks.context,
                control.connection,
                control.bitrate_bps(),
                control.limits.map_or(0, |limits| limits.max_framerate),
                control.limits.map_or(0, |limits| limits.max_long_edge),
                control.limits.map_or(0, |limits| limits.max_pixels),
                control.active(),
                keyframe,
            );
        }
    }
}

pub struct EncodedFrame {
    pub data: Vec<u8>,
    pub captured_us: u64,
    pub width: u32,
    pub height: u32,
    pub framerate: u32,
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
    fn a_zero_bitrate_pauses_the_encoder_until_it_rises() {
        let mut control = EncoderControl::new(1);
        assert!(control.active());
        assert!(!control.set_bitrate(500_000));
        assert!(!control.set_bitrate(0));
        assert!(!control.active());
        assert!(control.set_bitrate(300_000));
        assert!(control.active());
        assert_eq!(control.bitrate_bps(), 300_000);
        control.set_bitrate(0);
        control.reset_bitrate();
        assert!(control.active());
    }

    #[test]
    fn capture_time_becomes_a_wrapping_90_khz_clock() {
        assert_eq!(rtp_timestamp(0), 0);
        assert_eq!(rtp_timestamp(1_000_000), 90_000);
        assert_eq!(rtp_timestamp(33_333), 2_999);
        let wrap = (u64::from(u32::MAX) + 1) * 1_000 / 90;
        assert!(rtp_timestamp(wrap + 1_000) < 200);
    }
}
