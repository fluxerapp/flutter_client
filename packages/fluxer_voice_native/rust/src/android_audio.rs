// SPDX-License-Identifier: AGPL-3.0-or-later

use std::ffi::{CStr, c_int, c_void};

const USAGE_VOICE_COMMUNICATION: c_int = 2;
const CONTENT_TYPE_SPEECH: c_int = 1;
const INPUT_PRESET_VOICE_COMMUNICATION: c_int = 7;

const SESSION_ALLOCATE: c_int = 0;
const DIRECTION_INPUT: c_int = 1;
const RESULT_OK: c_int = 0;

const CALL_ATTRIBUTES: [(&CStr, c_int); 4] = [
    (c"AAudioStreamBuilder_setUsage", USAGE_VOICE_COMMUNICATION),
    (c"AAudioStreamBuilder_setContentType", CONTENT_TYPE_SPEECH),
    (
        c"AAudioStreamBuilder_setInputPreset",
        INPUT_PRESET_VOICE_COMMUNICATION,
    ),
    (c"AAudioStreamBuilder_setSessionId", SESSION_ALLOCATE),
];

unsafe extern "C" {
    fn __real_AAudioStreamBuilder_openStream(
        builder: *mut c_void,
        stream: *mut *mut c_void,
    ) -> c_int;
    fn AAudioStream_getDirection(stream: *mut c_void) -> c_int;
}

#[unsafe(no_mangle)]
unsafe extern "C" fn __wrap_AAudioStreamBuilder_openStream(
    builder: *mut c_void,
    stream: *mut *mut c_void,
) -> c_int {
    for (name, value) in CALL_ATTRIBUTES {
        let setter = unsafe { libc::dlsym(libc::RTLD_DEFAULT, name.as_ptr()) };
        if !setter.is_null() {
            let setter: unsafe extern "C" fn(*mut c_void, c_int) =
                unsafe { std::mem::transmute(setter) };
            unsafe { setter(builder, value) };
        }
    }
    let result = unsafe { __real_AAudioStreamBuilder_openStream(builder, stream) };
    if result == RESULT_OK {
        let stream = unsafe { *stream };
        if unsafe { AAudioStream_getDirection(stream) } == DIRECTION_INPUT {
            crate::android::microphone_opened(session_of(stream));
        }
    }
    result
}

fn session_of(stream: *mut c_void) -> c_int {
    let getter = unsafe { libc::dlsym(libc::RTLD_DEFAULT, c"AAudioStream_getSessionId".as_ptr()) };
    if getter.is_null() {
        return SESSION_ALLOCATE;
    }
    let getter: unsafe extern "C" fn(*mut c_void) -> c_int = unsafe { std::mem::transmute(getter) };
    unsafe { getter(stream) }
}
