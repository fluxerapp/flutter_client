// SPDX-License-Identifier: AGPL-3.0-or-later

use std::ffi::{CStr, c_int, c_void};
use std::ptr;
use std::sync::atomic::{AtomicPtr, Ordering};

const USAGE_VOICE_COMMUNICATION: c_int = 2;
const CONTENT_TYPE_SPEECH: c_int = 1;

const SESSION_ALLOCATE: c_int = 0;
const DIRECTION_INPUT: c_int = 1;
const RESULT_OK: c_int = 0;

const CALL_ATTRIBUTES: [(&CStr, c_int); 3] = [
    (c"AAudioStreamBuilder_setUsage", USAGE_VOICE_COMMUNICATION),
    (c"AAudioStreamBuilder_setContentType", CONTENT_TYPE_SPEECH),
    (c"AAudioStreamBuilder_setSessionId", SESSION_ALLOCATE),
];

static MICROPHONE: AtomicPtr<c_void> = AtomicPtr::new(ptr::null_mut());

unsafe extern "C" {
    fn __real_AAudioStreamBuilder_openStream(
        builder: *mut c_void,
        stream: *mut *mut c_void,
    ) -> c_int;
    fn __real_AAudioStream_close(stream: *mut c_void) -> c_int;
    fn AAudioStream_getDirection(stream: *mut c_void) -> c_int;
}

#[unsafe(no_mangle)]
unsafe extern "C" fn __wrap_AAudioStreamBuilder_openStream(
    builder: *mut c_void,
    stream: *mut *mut c_void,
) -> c_int {
    let preset = (
        c"AAudioStreamBuilder_setInputPreset",
        crate::android::microphone_source(),
    );
    for (name, value) in CALL_ATTRIBUTES.into_iter().chain([preset]) {
        if let Some(setter) = symbol(name) {
            let setter: unsafe extern "C" fn(*mut c_void, c_int) =
                unsafe { std::mem::transmute(setter) };
            unsafe { setter(builder, value) };
        }
    }
    if crate::android::direct_input() {
        unsafe { keep_private(builder) };
    }
    let result = unsafe { __real_AAudioStreamBuilder_openStream(builder, stream) };
    if result == RESULT_OK {
        let stream = unsafe { *stream };
        if unsafe { AAudioStream_getDirection(stream) } == DIRECTION_INPUT {
            MICROPHONE.store(stream, Ordering::Release);
            crate::android::microphone_opened(session_of(stream));
        }
    }
    result
}

#[unsafe(no_mangle)]
unsafe extern "C" fn __wrap_AAudioStream_close(stream: *mut c_void) -> c_int {
    let was_microphone = MICROPHONE
        .compare_exchange(stream, ptr::null_mut(), Ordering::AcqRel, Ordering::Acquire)
        .is_ok();
    let result = unsafe { __real_AAudioStream_close(stream) };
    if was_microphone {
        crate::android::microphone_closed();
    }
    result
}

fn symbol(name: &CStr) -> Option<*mut c_void> {
    let found = unsafe { libc::dlsym(libc::RTLD_DEFAULT, name.as_ptr()) };
    (!found.is_null()).then_some(found)
}

unsafe fn keep_private(builder: *mut c_void) {
    if let Some(setter) = symbol(c"AAudioStreamBuilder_setPrivacySensitive") {
        let setter: unsafe extern "C" fn(*mut c_void, bool) =
            unsafe { std::mem::transmute(setter) };
        unsafe { setter(builder, true) };
    }
}

fn session_of(stream: *mut c_void) -> c_int {
    let Some(getter) = symbol(c"AAudioStream_getSessionId") else {
        return SESSION_ALLOCATE;
    };
    let getter: unsafe extern "C" fn(*mut c_void) -> c_int = unsafe { std::mem::transmute(getter) };
    unsafe { getter(stream) }
}
