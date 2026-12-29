// SPDX-License-Identifier: AGPL-3.0-or-later

#![allow(clippy::missing_safety_doc, clippy::too_many_arguments)]

use std::ffi::c_void;
use std::panic::{AssertUnwindSafe, catch_unwind};
use std::ptr;
use std::slice;
use std::sync::atomic::{AtomicPtr, Ordering};

use crate::command::{Command, ConnectionHandle};
use crate::engine::Engine;
use crate::event::{PostToDart, Wake};
use crate::media::MediaCommand;
use crate::screen_audio::{SCREEN_AUDIO_SAMPLE_RATE_HZ, ScreenAudioPcm};
use crate::sound::{self, Clip, SoundId};
use crate::video::{ControlCallback, DecodeReport, EncodedFrame, FrameCallback, VideoCallbacks};

pub const ABI_VERSION: u32 = 1;

#[repr(C)]
pub struct Buffer {
    data: *mut u8,
    len: usize,
}

impl Buffer {
    const EMPTY: Self = Self {
        data: ptr::null_mut(),
        len: 0,
    };

    fn from_bytes(bytes: Vec<u8>) -> Self {
        let bytes = bytes.into_boxed_slice();
        let len = bytes.len();
        Self {
            data: Box::into_raw(bytes).cast(),
            len,
        }
    }
}

static LATEST: AtomicPtr<Engine> = AtomicPtr::new(ptr::null_mut());

fn guarded<T>(fallback: T, body: impl FnOnce() -> T) -> T {
    catch_unwind(AssertUnwindSafe(body)).unwrap_or(fallback)
}

#[unsafe(no_mangle)]
pub extern "C" fn fluxer_voice_abi_version() -> u32 {
    ABI_VERSION
}

#[unsafe(no_mangle)]
pub extern "C" fn fluxer_voice_create(port: i64, post: Option<PostToDart>) -> *mut Engine {
    guarded(ptr::null_mut(), || {
        let wake = post.map(|post| Wake { port, post });
        let Ok(engine) = Engine::new(wake) else {
            return ptr::null_mut();
        };
        let engine = Box::into_raw(Box::new(engine));
        let previous = LATEST.swap(engine, Ordering::AcqRel);
        unsafe { fluxer_voice_retire(previous) };
        engine
    })
}

#[unsafe(no_mangle)]
pub unsafe extern "C" fn fluxer_voice_destroy(engine: *mut Engine) {
    if engine.is_null() {
        return;
    }
    let _ = LATEST.compare_exchange(engine, ptr::null_mut(), Ordering::AcqRel, Ordering::Acquire);
    guarded((), || drop(unsafe { Box::from_raw(engine) }));
}

#[unsafe(no_mangle)]
pub unsafe extern "C" fn fluxer_voice_retire(engine: *const Engine) {
    if !engine.is_null() {
        guarded((), || unsafe { &*engine }.retire());
    }
}

#[unsafe(no_mangle)]
pub unsafe extern "C" fn fluxer_voice_command(
    engine: *const Engine,
    data: *const u8,
    len: usize,
) -> bool {
    if engine.is_null() || data.is_null() {
        return false;
    }
    guarded(false, || {
        let bytes = unsafe { slice::from_raw_parts(data, len) };
        let Ok(command) = serde_json::from_slice::<Command>(bytes) else {
            return false;
        };
        unsafe { &*engine }.apply(command);
        true
    })
}

#[unsafe(no_mangle)]
pub unsafe extern "C" fn fluxer_voice_take_events(engine: *const Engine) -> Buffer {
    if engine.is_null() {
        return Buffer::EMPTY;
    }
    guarded(Buffer::EMPTY, || {
        let events = unsafe { &*engine }.events().drain();
        if events.is_empty() {
            return Buffer::EMPTY;
        }
        serde_json::to_vec(&events).map_or(Buffer::EMPTY, Buffer::from_bytes)
    })
}

#[unsafe(no_mangle)]
pub unsafe extern "C" fn fluxer_voice_buffer_free(buffer: Buffer) {
    if !buffer.data.is_null() {
        drop(unsafe { Box::from_raw(ptr::slice_from_raw_parts_mut(buffer.data, buffer.len)) });
    }
}

#[repr(C)]
pub struct SoundBuffer {
    data: *mut i16,
    len: usize,
    channels: u32,
}

impl SoundBuffer {
    const EMPTY: Self = Self {
        data: ptr::null_mut(),
        len: 0,
        channels: 0,
    };
}

#[unsafe(no_mangle)]
pub unsafe extern "C" fn fluxer_voice_decode_sound(
    data: *const u8,
    len: usize,
    seconds_max: u32,
    channels_max: u32,
) -> SoundBuffer {
    if data.is_null() {
        return SoundBuffer::EMPTY;
    }
    guarded(SoundBuffer::EMPTY, || {
        let bytes = unsafe { slice::from_raw_parts(data, len) }.to_vec();
        sound::decode(bytes, seconds_max, channels_max).map_or(SoundBuffer::EMPTY, |clip| {
            let samples = clip.samples.into_boxed_slice();
            let len = samples.len();
            SoundBuffer {
                data: Box::into_raw(samples).cast(),
                len,
                channels: clip.channels as u32,
            }
        })
    })
}

#[unsafe(no_mangle)]
pub unsafe extern "C" fn fluxer_voice_sound_free(buffer: SoundBuffer) {
    if !buffer.data.is_null() {
        drop(unsafe { Box::from_raw(ptr::slice_from_raw_parts_mut(buffer.data, buffer.len)) });
    }
}

unsafe fn clip_from(samples: *const i16, len: usize, channels: u32) -> Option<Clip> {
    if samples.is_null() {
        return None;
    }
    let samples = unsafe { slice::from_raw_parts(samples, len) }.to_vec();
    Clip::new(channels as usize, samples)
}

#[unsafe(no_mangle)]
pub unsafe extern "C" fn fluxer_voice_encode_sound(
    samples: *const i16,
    len: usize,
    channels: u32,
) -> Buffer {
    guarded(Buffer::EMPTY, || {
        unsafe { clip_from(samples, len, channels) }
            .and_then(|clip| sound::encode(&clip))
            .map_or(Buffer::EMPTY, Buffer::from_bytes)
    })
}

#[unsafe(no_mangle)]
pub unsafe extern "C" fn fluxer_voice_play_sound(
    engine: *const Engine,
    sound: SoundId,
    samples: *const i16,
    len: usize,
    channels: u32,
    gain: f32,
) -> bool {
    if engine.is_null() {
        return false;
    }
    guarded(false, || {
        unsafe { clip_from(samples, len, channels) }
            .is_some_and(|clip| unsafe { &*engine }.play_sound(sound, clip, gain))
    })
}

#[unsafe(no_mangle)]
pub unsafe extern "C" fn fluxer_voice_set_video_callbacks(
    engine: *const Engine,
    context: *mut c_void,
    frame: Option<FrameCallback>,
    control: Option<ControlCallback>,
) {
    if engine.is_null() {
        return;
    }
    let callbacks = frame.zip(control).map(|(frame, control)| VideoCallbacks {
        context,
        frame,
        control,
    });
    guarded((), || unsafe { &*engine }.video().set(callbacks));
}

#[unsafe(no_mangle)]
pub unsafe extern "C" fn fluxer_voice_push_video(
    engine: *const Engine,
    connection: ConnectionHandle,
    data: *const u8,
    data_len: usize,
    captured_us: u64,
    width: u32,
    height: u32,
    framerate: u32,
    keyframe: bool,
) {
    if engine.is_null() || data.is_null() {
        return;
    }
    guarded((), || {
        let data = unsafe { slice::from_raw_parts(data, data_len) }.to_vec();
        unsafe { &*engine }.routes().send_video(
            connection,
            EncodedFrame {
                data,
                captured_us,
                width,
                height,
                framerate,
                keyframe,
            },
        );
    });
}

#[unsafe(no_mangle)]
pub unsafe extern "C" fn fluxer_voice_report_decoded(
    engine: *const Engine,
    connection: ConnectionHandle,
    session: *const u8,
    session_len: usize,
    width: u32,
    height: u32,
    decode_us: u32,
    needs_keyframe: bool,
) {
    if engine.is_null() || session.is_null() {
        return;
    }
    guarded((), || {
        let session = unsafe { slice::from_raw_parts(session, session_len) };
        let Ok(session) = std::str::from_utf8(session) else {
            return;
        };
        unsafe { &*engine }.routes().send_decoded(
            connection,
            DecodeReport {
                session: session.to_owned(),
                width,
                height,
                decode_us,
                hardware: true,
                needs_keyframe,
            },
        );
    });
}

#[unsafe(no_mangle)]
pub unsafe extern "C" fn fluxer_voice_push_screen_audio(
    engine: *const Engine,
    connection: ConnectionHandle,
    samples: *const f32,
    frames: usize,
    channels: u32,
) {
    if samples.is_null() || !(1..=2).contains(&channels) {
        return;
    }
    let samples = unsafe { slice::from_raw_parts(samples, frames * channels as usize) };
    push_screen_audio(engine, connection, samples.to_vec(), channels);
}

pub fn push_screen_audio(
    engine: *const Engine,
    connection: ConnectionHandle,
    samples: Vec<f32>,
    channels: u32,
) {
    if engine.is_null() {
        return;
    }
    guarded((), || {
        if let Some(pcm) = ScreenAudioPcm::new(samples, SCREEN_AUDIO_SAMPLE_RATE_HZ, channels) {
            unsafe { &*engine }
                .routes()
                .send(connection, MediaCommand::ScreenAudio(pcm));
        }
    });
}
