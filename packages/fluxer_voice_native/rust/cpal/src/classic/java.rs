// SPDX-License-Identifier: AGPL-3.0-or-later

use base::{Error, ErrorKind};
use jni::objects::{JObject, JValue};
use jni::refs::Global;
use jni::strings::JNIStr;
use jni::sys::jint;
use jni::{Env, JavaVM, jni_sig, jni_str};

use super::clock::Anchor;
use super::worker::Device;
use super::{CHUNK_FRAMES, INPUT_CHANNELS, OUTPUT_CHANNELS, SAMPLE_RATE};

const STREAM_VOICE_CALL: jint = 0;
const CHANNEL_OUT_STEREO: jint = 12;
const CHANNEL_IN_MONO: jint = 16;
const ENCODING_PCM_FLOAT: jint = 4;
const MODE_STREAM: jint = 1;
const BLOCKING: jint = 0;
const STATE_INITIALIZED: jint = 1;
const RECORDSTATE_RECORDING: jint = 3;
const TIMEBASE_MONOTONIC: jint = 0;
const TIMESTAMP_OK: jint = 0;
const BUFFERED_CHUNKS: usize = 6;

type Object = Global<JObject<'static>>;

fn with_env<T>(body: impl FnOnce(&mut Env<'_>) -> jni::errors::Result<T>) -> Option<T> {
    let vm = JavaVM::singleton().ok()?;
    vm.attach_current_thread(|env| {
        let outcome = body(env);
        if env.exception_check() {
            env.exception_clear();
        }
        outcome
    })
    .ok()
}

fn unavailable() -> Error {
    Error::new(ErrorKind::DeviceNotAvailable)
}

#[derive(Clone, Copy, PartialEq, Eq)]
pub enum Direction {
    Input,
    Output,
}

pub struct Audio {
    direction: Direction,
    object: Object,
    timestamp: Object,
    buffer_frames: u32,
}

impl Audio {
    pub fn open_output() -> Result<Self, Error> {
        with_env(|env| {
            let bytes = buffer_bytes(env, Direction::Output)?;
            let object = env.new_object(
                jni_str!("android/media/AudioTrack"),
                jni_sig!((jint, jint, jint, jint, jint, jint) -> ()),
                &[
                    JValue::Int(STREAM_VOICE_CALL),
                    JValue::Int(SAMPLE_RATE as jint),
                    JValue::Int(CHANNEL_OUT_STEREO),
                    JValue::Int(ENCODING_PCM_FLOAT),
                    JValue::Int(bytes),
                    JValue::Int(MODE_STREAM),
                ],
            )?;
            Self::wrap(env, Direction::Output, &object, bytes)
        })
        .ok_or_else(unavailable)?
        .checked()
    }

    pub fn open_input(source: i32) -> Result<Self, Error> {
        with_env(|env| {
            let bytes = buffer_bytes(env, Direction::Input)?;
            let object = env.new_object(
                jni_str!("android/media/AudioRecord"),
                jni_sig!((jint, jint, jint, jint, jint) -> ()),
                &[
                    JValue::Int(source),
                    JValue::Int(SAMPLE_RATE as jint),
                    JValue::Int(CHANNEL_IN_MONO),
                    JValue::Int(ENCODING_PCM_FLOAT),
                    JValue::Int(bytes),
                ],
            )?;
            Self::wrap(env, Direction::Input, &object, bytes)
        })
        .ok_or_else(unavailable)?
        .checked()
    }

    fn wrap(
        env: &mut Env<'_>,
        direction: Direction,
        object: &JObject<'_>,
        bytes: jint,
    ) -> jni::errors::Result<Self> {
        let timestamp = env.new_object(
            jni_str!("android/media/AudioTimestamp"),
            jni_sig!(() -> ()),
            &[],
        )?;
        Ok(Self {
            direction,
            object: env.new_global_ref(object)?,
            timestamp: env.new_global_ref(timestamp)?,
            buffer_frames: bytes as u32 / frame_bytes(direction) as u32,
        })
    }

    fn checked(self) -> Result<Self, Error> {
        if self.int(jni_str!("getState")) == Some(STATE_INITIALIZED) {
            Ok(self)
        } else {
            Err(unavailable())
        }
    }

    fn int(&self, name: &'static JNIStr) -> Option<jint> {
        with_env(|env| {
            env.call_method(&self.object, name, jni_sig!(() -> jint), &[])?
                .i()
        })
    }

    fn call(&self, name: &'static JNIStr) -> bool {
        with_env(|env| {
            env.call_method(&self.object, name, jni_sig!(() -> ()), &[])
                .map(drop)
        })
        .is_some()
    }

    pub fn session(&self) -> i32 {
        self.int(jni_str!("getAudioSessionId")).unwrap_or(0)
    }

    pub fn release(&self) {
        self.call(jni_str!("release"));
    }

    fn transfer_name(&self) -> &'static JNIStr {
        match self.direction {
            Direction::Output => jni_str!("write"),
            Direction::Input => jni_str!("read"),
        }
    }
}

impl Device for Audio {
    fn start(&self) -> bool {
        match self.direction {
            Direction::Output => self.call(jni_str!("play")),
            Direction::Input => {
                self.call(jni_str!("startRecording"))
                    && self.int(jni_str!("getRecordingState")) == Some(RECORDSTATE_RECORDING)
            }
        }
    }

    fn pause(&self) {
        match self.direction {
            Direction::Output => self.call(jni_str!("pause")),
            Direction::Input => self.call(jni_str!("stop")),
        };
    }

    fn transfer(&self, samples: &mut [f32]) -> Option<usize> {
        let bytes = size_of_val(samples);
        let moved = with_env(|env| {
            let buffer =
                unsafe { env.new_direct_byte_buffer(samples.as_mut_ptr().cast::<u8>(), bytes)? };
            let (name, size) = (self.transfer_name(), JValue::Int(bytes as jint));
            env.call_method(
                &self.object,
                name,
                jni_sig!((java.nio.ByteBuffer, jint, jint) -> jint),
                &[JValue::from(&buffer), size, JValue::Int(BLOCKING)],
            )?
            .i()
        })?;
        usize::try_from(moved)
            .ok()
            .map(|moved| moved / frame_bytes(self.direction))
    }

    fn anchor(&self) -> Option<Anchor> {
        with_env(|env| {
            let timestamp = env.new_local_ref(&self.timestamp)?;
            let known = match self.direction {
                Direction::Output => env
                    .call_method(
                        &self.object,
                        jni_str!("getTimestamp"),
                        jni_sig!((android.media.AudioTimestamp) -> jboolean),
                        &[JValue::from(&timestamp)],
                    )?
                    .z()?,
                Direction::Input => {
                    env.call_method(
                        &self.object,
                        jni_str!("getTimestamp"),
                        jni_sig!((android.media.AudioTimestamp, jint) -> jint),
                        &[JValue::from(&timestamp), JValue::Int(TIMEBASE_MONOTONIC)],
                    )?
                    .i()?
                        == TIMESTAMP_OK
                }
            };
            if !known {
                return Ok(None);
            }
            Ok(Some(Anchor {
                frame: env
                    .get_field(&timestamp, jni_str!("framePosition"), jni_sig!(jlong))?
                    .j()?,
                nanos: env
                    .get_field(&timestamp, jni_str!("nanoTime"), jni_sig!(jlong))?
                    .j()?,
            }))
        })
        .flatten()
    }
    fn buffer_frames(&self) -> u32 {
        self.buffer_frames
    }
}

impl Drop for Audio {
    fn drop(&mut self) {
        self.release();
    }
}

fn frame_bytes(direction: Direction) -> usize {
    let channels = match direction {
        Direction::Input => INPUT_CHANNELS,
        Direction::Output => OUTPUT_CHANNELS,
    };
    usize::from(channels) * size_of::<f32>()
}

fn buffer_bytes(env: &mut Env<'_>, direction: Direction) -> jni::errors::Result<jint> {
    let (class, channels) = match direction {
        Direction::Input => (jni_str!("android/media/AudioRecord"), CHANNEL_IN_MONO),
        Direction::Output => (jni_str!("android/media/AudioTrack"), CHANNEL_OUT_STEREO),
    };
    let least = env
        .call_static_method(
            class,
            jni_str!("getMinBufferSize"),
            jni_sig!((jint, jint, jint) -> jint),
            &[
                JValue::Int(SAMPLE_RATE as jint),
                JValue::Int(channels),
                JValue::Int(ENCODING_PCM_FLOAT),
            ],
        )?
        .i()?;
    let chunk = CHUNK_FRAMES * frame_bytes(direction);
    Ok(least.max((chunk * BUFFERED_CHUNKS) as jint))
}
