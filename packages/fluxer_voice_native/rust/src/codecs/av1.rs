// SPDX-License-Identifier: AGPL-3.0-or-later

use std::ffi::c_int;
use std::ptr::NonNull;

use super::Picture;

#[repr(C)]
struct Context {
    _private: [u8; 0],
}

unsafe extern "C" {
    fn fluxer_av1_decoder_open(threads: c_int) -> *mut Context;
    fn fluxer_av1_decoder_decode(
        decoder: *mut Context,
        data: *const u8,
        len: usize,
        picture: *mut Picture,
    ) -> c_int;
    fn fluxer_av1_decoder_close(decoder: *mut Context);
}

pub struct Decoder(NonNull<Context>);

unsafe impl Send for Decoder {}

impl Decoder {
    pub fn open(threads: usize) -> Option<Self> {
        NonNull::new(unsafe { fluxer_av1_decoder_open(threads as c_int) }).map(Self)
    }

    pub fn decode(&mut self, access_unit: &[u8], picture: &mut Picture) -> c_int {
        if access_unit.is_empty() {
            return -1;
        }
        unsafe {
            fluxer_av1_decoder_decode(
                self.0.as_ptr(),
                access_unit.as_ptr(),
                access_unit.len(),
                picture,
            )
        }
    }
}

impl Drop for Decoder {
    fn drop(&mut self) {
        unsafe { fluxer_av1_decoder_close(self.0.as_ptr()) };
    }
}
