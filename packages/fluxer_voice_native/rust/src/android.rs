// SPDX-License-Identifier: AGPL-3.0-or-later

use std::ffi::c_void;
use std::sync::OnceLock;

use jni::objects::{JByteBuffer, JClass, JFloatArray, JObject, JString, JValue};
use jni::refs::Global;
use jni::sys::{jboolean, jint, jlong};
use jni::{Env, EnvUnowned, JavaVM, Outcome, jni_sig, jni_str};

use crate::engine::Engine;
use crate::ffi;

static VM: OnceLock<JavaVM> = OnceLock::new();
static CONTEXT: OnceLock<Global<JObject<'static>>> = OnceLock::new();

struct Listener(Global<JObject<'static>>);

fn engine(address: jlong) -> *const Engine {
    address as *const Engine
}

fn with_env(body: impl FnOnce(&mut Env<'_>) -> jni::errors::Result<()>) {
    if let Some(vm) = VM.get() {
        let _ = vm.attach_current_thread(|env| {
            let outcome = body(env);
            if env.exception_check() {
                env.exception_clear();
            }
            outcome
        });
    }
}

#[unsafe(no_mangle)]
pub extern "system" fn Java_com_fluxer_voice_engine_EngineLibrary_nativeInit<'local>(
    mut env: EnvUnowned<'local>,
    _class: JClass<'local>,
    context: JObject<'local>,
) {
    let _ = env
        .with_env(|env| -> jni::errors::Result<()> {
            if CONTEXT.get().is_some() {
                return Ok(());
            }
            let vm = env.get_java_vm()?;
            let context = env.new_global_ref(context)?;
            rustls_platform_verifier::android::init_with_env(env, unsafe {
                JObject::from_raw(env, context.as_raw())
            })?;
            unsafe {
                ndk_context::initialize_android_context(
                    vm.get_raw().cast::<c_void>(),
                    context.as_raw().cast::<c_void>(),
                );
            }
            let _ = VM.set(vm);
            let _ = CONTEXT.set(context);
            Ok(())
        })
        .into_outcome();
}

#[unsafe(no_mangle)]
pub extern "system" fn Java_com_fluxer_voice_engine_EngineLibrary_nativeSetListener<'local>(
    mut env: EnvUnowned<'local>,
    _class: JClass<'local>,
    address: jlong,
    listener: JObject<'local>,
) -> jlong {
    let outcome = env.with_env(|env| -> jni::errors::Result<jlong> {
        let listener = Box::into_raw(Box::new(Listener(env.new_global_ref(listener)?)));
        unsafe {
            ffi::fluxer_voice_set_video_callbacks(
                engine(address),
                listener.cast(),
                Some(on_frame),
                Some(on_control),
            );
        }
        Ok(listener as jlong)
    });
    match outcome.into_outcome() {
        Outcome::Ok(listener) => listener,
        Outcome::Err(_) | Outcome::Panic(_) => 0,
    }
}

#[unsafe(no_mangle)]
pub extern "system" fn Java_com_fluxer_voice_engine_EngineLibrary_nativeClearListener<'local>(
    _env: EnvUnowned<'local>,
    _class: JClass<'local>,
    address: jlong,
    listener: jlong,
) {
    unsafe {
        ffi::fluxer_voice_set_video_callbacks(engine(address), std::ptr::null_mut(), None, None);
        if listener != 0 {
            drop(Box::from_raw(listener as *mut Listener));
        }
    }
}

#[unsafe(no_mangle)]
pub extern "system" fn Java_com_fluxer_voice_engine_EngineLibrary_nativeRetire<'local>(
    _env: EnvUnowned<'local>,
    _class: JClass<'local>,
    address: jlong,
) {
    unsafe { ffi::fluxer_voice_retire(engine(address)) };
}

#[unsafe(no_mangle)]
pub extern "system" fn Java_com_fluxer_voice_engine_EngineLibrary_nativePushVideo<'local>(
    mut env: EnvUnowned<'local>,
    _class: JClass<'local>,
    address: jlong,
    connection: jint,
    data: JByteBuffer<'local>,
    offset: jint,
    length: jint,
    captured_us: jlong,
    width: jint,
    height: jint,
    framerate: jint,
    keyframe: jboolean,
) {
    let _ = env
        .with_env(|env| -> jni::errors::Result<()> {
            let capacity = env.get_direct_buffer_capacity(&data)?;
            let (offset, length) = (offset as usize, length as usize);
            if offset.checked_add(length).is_none_or(|end| end > capacity) {
                return Ok(());
            }
            let start = env.get_direct_buffer_address(&data)?;
            unsafe {
                ffi::fluxer_voice_push_video(
                    engine(address),
                    connection as u32,
                    start.add(offset),
                    length,
                    captured_us as u64,
                    width as u32,
                    height as u32,
                    framerate as u32,
                    keyframe,
                );
            }
            Ok(())
        })
        .into_outcome();
}

#[unsafe(no_mangle)]
pub extern "system" fn Java_com_fluxer_voice_engine_EngineLibrary_nativeReportDecoded<'local>(
    mut env: EnvUnowned<'local>,
    _class: JClass<'local>,
    address: jlong,
    connection: jint,
    session: JString<'local>,
    width: jint,
    height: jint,
    decode_us: jint,
    needs_keyframe: jboolean,
) {
    let _ = env
        .with_env(|env| -> jni::errors::Result<()> {
            let session = session.try_to_string(env)?;
            unsafe {
                ffi::fluxer_voice_report_decoded(
                    engine(address),
                    connection as u32,
                    session.as_ptr(),
                    session.len(),
                    width as u32,
                    height as u32,
                    decode_us as u32,
                    needs_keyframe,
                );
            }
            Ok(())
        })
        .into_outcome();
}

#[unsafe(no_mangle)]
pub extern "system" fn Java_com_fluxer_voice_engine_EngineLibrary_nativePushScreenAudio<'local>(
    mut env: EnvUnowned<'local>,
    _class: JClass<'local>,
    address: jlong,
    connection: jint,
    samples: JFloatArray<'local>,
    frames: jint,
    channels: jint,
) {
    let _ = env
        .with_env(|env| -> jni::errors::Result<()> {
            let wanted = (frames as usize) * (channels as usize);
            let mut pcm = vec![0.0; wanted.min(samples.len(env)?)];
            samples.get_region(env, 0, &mut pcm)?;
            ffi::push_screen_audio(engine(address), connection as u32, pcm, channels as u32);
            Ok(())
        })
        .into_outcome();
}

extern "C" fn on_frame(
    context: *mut c_void,
    connection: u32,
    session: *const u8,
    session_len: usize,
    data: *const u8,
    data_len: usize,
    keyframe: bool,
) {
    let listener = unsafe { &*context.cast::<Listener>() };
    let session = unsafe { std::slice::from_raw_parts(session, session_len) };
    let data = unsafe { std::slice::from_raw_parts(data, data_len) };
    let Ok(session) = std::str::from_utf8(session) else {
        return;
    };
    with_env(|env| {
        let session = env.new_string(session)?;
        let data = env.byte_array_from_slice(data)?;
        env.call_method(
            &listener.0,
            jni_str!("onFrame"),
            jni_sig!((jint, JString, byte[], jboolean) -> void),
            &[
                JValue::Int(connection as jint),
                JValue::from(&session),
                JValue::from(&data),
                JValue::Bool(keyframe),
            ],
        )?;
        Ok(())
    });
}

extern "C" fn on_control(
    context: *mut c_void,
    connection: u32,
    bitrate_bps: u32,
    max_framerate: u32,
    max_long_edge: u32,
    max_pixels: u64,
    active: bool,
    keyframe: bool,
) {
    let listener = unsafe { &*context.cast::<Listener>() };
    let int = |value: u32| JValue::Int(jint::try_from(value).unwrap_or(jint::MAX));
    with_env(|env| {
        env.call_method(
            &listener.0,
            jni_str!("onControl"),
            jni_sig!((jint, jint, jint, jint, jlong, jboolean, jboolean) -> void),
            &[
                JValue::Int(connection as jint),
                int(bitrate_bps),
                int(max_framerate),
                int(max_long_edge),
                JValue::Long(jlong::try_from(max_pixels).unwrap_or(jlong::MAX)),
                JValue::Bool(active),
                JValue::Bool(keyframe),
            ],
        )?;
        Ok(())
    });
}
