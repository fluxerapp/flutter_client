// SPDX-License-Identifier: AGPL-3.0-or-later

use std::ffi::c_void;
use std::sync::OnceLock;
use std::sync::atomic::{AtomicBool, AtomicI32, Ordering};

use jni::objects::{JByteBuffer, JClass, JFloatArray, JObject, JString, JValue};
use jni::refs::Global;
use jni::sys::{jboolean, jint, jlong};
use jni::{Env, EnvUnowned, JavaVM, Outcome, jni_sig, jni_str};

use crate::engine::Engine;
use crate::ffi;

static VM: OnceLock<JavaVM> = OnceLock::new();
static CONTEXT: OnceLock<Global<JObject<'static>>> = OnceLock::new();
static LIBRARY: OnceLock<Global<JClass<'static>>> = OnceLock::new();
static MICROPHONE_SESSION: AtomicI32 = AtomicI32::new(NO_SESSION);
static CANCELS_ECHO: AtomicBool = AtomicBool::new(true);
static MICROPHONE_HELD: AtomicBool = AtomicBool::new(false);
static DIRECT_INPUT: AtomicBool = AtomicBool::new(false);

const NO_SESSION: i32 = -1;
const SOURCE_VOICE_RECOGNITION: i32 = 6;
const SOURCE_VOICE_COMMUNICATION: i32 = 7;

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
    class: JClass<'local>,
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
            let _ = LIBRARY.set(env.new_global_ref(class)?);
            cpal::classic::install(cpal::classic::Hooks {
                source: microphone_source,
                opened: microphone_opened,
                closed: microphone_closed,
            });
            Ok(())
        })
        .into_outcome();
}

#[unsafe(no_mangle)]
pub extern "system" fn Java_com_fluxer_voice_engine_EngineLibrary_nativeHoldMicrophone<'local>(
    _env: EnvUnowned<'local>,
    _class: JClass<'local>,
    held: jboolean,
) {
    MICROPHONE_HELD.store(held, Ordering::Release);
}

#[unsafe(no_mangle)]
pub extern "system" fn Java_com_fluxer_voice_engine_EngineLibrary_nativeNetworkChanged<'local>(
    _env: EnvUnowned<'local>,
    _class: JClass<'local>,
) {
    crate::network::changed();
}

pub fn microphone_held() -> bool {
    MICROPHONE_HELD.load(Ordering::Acquire)
}

pub fn direct_input() -> bool {
    DIRECT_INPUT.load(Ordering::Acquire)
}

pub fn microphone_source() -> i32 {
    if direct_input() {
        SOURCE_VOICE_RECOGNITION
    } else {
        SOURCE_VOICE_COMMUNICATION
    }
}

pub fn set_direct_input(direct: bool) {
    DIRECT_INPUT.store(direct, Ordering::Release);
}

pub fn microphone_opened(session: i32) {
    MICROPHONE_SESSION.store(session.max(0), Ordering::Release);
    guard_microphone();
}

pub fn microphone_closed() {
    if MICROPHONE_SESSION.swap(NO_SESSION, Ordering::AcqRel) != NO_SESSION {
        call_library(|env, library| {
            env.call_static_method(
                library,
                jni_str!("onMicrophoneClosed"),
                jni_sig!(() -> ()),
                &[],
            )
            .map(drop)
        });
    }
}

pub fn set_echo_cancellation(enabled: bool) {
    if CANCELS_ECHO.swap(enabled, Ordering::AcqRel) != enabled
        && MICROPHONE_SESSION.load(Ordering::Acquire) != NO_SESSION
    {
        guard_microphone();
    }
}

fn guard_microphone() {
    let session = MICROPHONE_SESSION.load(Ordering::Acquire);
    let cancels_echo = CANCELS_ECHO.load(Ordering::Acquire);
    call_library(|env, library| {
        env.call_static_method(
            library,
            jni_str!("onMicrophoneOpened"),
            jni_sig!((jint, jboolean) -> ()),
            &[JValue::Int(session), JValue::Bool(cancels_echo)],
        )
        .map(drop)
    });
}

fn call_library(call: impl FnOnce(&mut Env<'_>, &JClass<'_>) -> jni::errors::Result<()>) {
    if let Some(library) = LIBRARY.get() {
        with_env(|env| call(env, library));
    }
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
    layer: jint,
    codec: jint,
    data: JByteBuffer<'local>,
    offset: jint,
    length: jint,
    captured_us: jlong,
    width: jint,
    height: jint,
    framerate: jint,
    bitrate: jint,
    encode_us: jint,
    temporal_id: jint,
    temporal_layers: jint,
    hardware: jboolean,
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
                    layer as u8,
                    codec as u8,
                    start.add(offset),
                    length,
                    captured_us as u64,
                    width as u32,
                    height as u32,
                    framerate as u32,
                    bitrate as u32,
                    encode_us as u32,
                    temporal_id as u8,
                    temporal_layers as u8,
                    hardware,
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
    hardware: jboolean,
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
                    hardware,
                    needs_keyframe,
                );
            }
            Ok(())
        })
        .into_outcome();
}

#[unsafe(no_mangle)]
pub extern "system" fn Java_com_fluxer_voice_engine_EngineLibrary_nativeCodecFailed<'local>(
    _env: EnvUnowned<'local>,
    _class: JClass<'local>,
    address: jlong,
    connection: jint,
    codec: jint,
    encodes: jboolean,
) {
    unsafe {
        ffi::fluxer_voice_codec_failed(engine(address), connection as u32, codec as u8, encodes);
    }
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
    codec: u8,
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
            jni_sig!((jint, JString, jint, byte[], jboolean) -> void),
            &[
                JValue::Int(connection as jint),
                JValue::from(&session),
                JValue::Int(jint::from(codec)),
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
) {
    let listener = unsafe { &*context.cast::<Listener>() };
    let int = |value: u32| JValue::Int(jint::try_from(value).unwrap_or(jint::MAX));
    with_env(|env| {
        env.call_method(
            &listener.0,
            jni_str!("onControl"),
            jni_sig!(
                (jint, jint, jint, jint, jint, jint, jint, jint, jint, jlong, jboolean, jboolean)
                    -> void
            ),
            &[
                JValue::Int(connection as jint),
                JValue::Int(jint::from(layer)),
                JValue::Int(jint::from(codec)),
                JValue::Int(jint::from(encoder)),
                int(scale_permille),
                int(bitrate_bps),
                int(max_framerate),
                int(max_long_edge),
                int(max_short_edge),
                JValue::Long(jlong::try_from(max_pixels).unwrap_or(jlong::MAX)),
                JValue::Bool(active),
                JValue::Bool(keyframe),
            ],
        )?;
        Ok(())
    });
}

const POWER_SERVICE: &str = "power";
const THERMAL_STATUS_SDK_MIN: i32 = 29;

fn with_power_manager<T>(
    read: impl FnOnce(&mut Env<'_>, &JObject<'_>) -> jni::errors::Result<T>,
) -> Option<T> {
    static MANAGER: OnceLock<Global<JObject<'static>>> = OnceLock::new();
    let context = CONTEXT.get()?;
    let mut value = None;
    with_env(|env| {
        if MANAGER.get().is_none() {
            let name = env.new_string(POWER_SERVICE)?;
            let manager = env
                .call_method(
                    context,
                    jni_str!("getSystemService"),
                    jni_sig!((JString) -> JObject),
                    &[JValue::from(&name)],
                )?
                .l()?;
            if !manager.is_null() {
                let _ = MANAGER.set(env.new_global_ref(manager)?);
            }
        }
        if let Some(manager) = MANAGER.get() {
            value = Some(read(env, manager)?);
        }
        Ok(())
    });
    value
}

fn sdk() -> i32 {
    static SDK: OnceLock<i32> = OnceLock::new();
    *SDK.get_or_init(|| {
        let mut sdk = 0;
        with_env(|env| {
            sdk = env
                .get_static_field(
                    jni_str!("android/os/Build$VERSION"),
                    jni_str!("SDK_INT"),
                    jni_sig!(jint),
                )?
                .i()?;
            Ok(())
        });
        sdk
    })
}

pub fn thermal_status() -> Option<i32> {
    if sdk() < THERMAL_STATUS_SDK_MIN {
        return None;
    }
    with_power_manager(|env, manager| {
        env.call_method(
            manager,
            jni_str!("getCurrentThermalStatus"),
            jni_sig!(() -> jint),
            &[],
        )?
        .i()
    })
}

pub fn power_saving() -> bool {
    with_power_manager(|env, manager| {
        env.call_method(
            manager,
            jni_str!("isPowerSaveMode"),
            jni_sig!(() -> jboolean),
            &[],
        )?
        .z()
    })
    .unwrap_or(false)
}
