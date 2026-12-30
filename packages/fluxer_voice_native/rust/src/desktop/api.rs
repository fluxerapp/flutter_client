// SPDX-License-Identifier: AGPL-3.0-or-later

use std::ffi::c_void;
use std::panic::{AssertUnwindSafe, catch_unwind};
use std::ptr;
use std::slice;
use std::sync::Arc;

use super::Desktop;
use super::capture::{Capture, Planes};
use super::limits::EncoderLimits;
use super::support::video_codecs;
use super::surface::Surface;
use super::view::{PictureCallback, View};
use crate::command::ConnectionHandle;
use crate::engine::Engine;
use crate::ffi::Buffer;

#[repr(C)]
pub struct PixelBuffer {
    pub data: *const u8,
    pub width: u32,
    pub height: u32,
}

#[repr(C)]
pub struct TextureHandle {
    pub handle: *mut c_void,
    pub width: u32,
    pub height: u32,
}

#[repr(C)]
pub struct I420 {
    pub y: *const u8,
    pub u: *const u8,
    pub v: *const u8,
    pub y_stride: i32,
    pub u_stride: i32,
    pub v_stride: i32,
    pub width: i32,
    pub height: i32,
}

#[repr(C)]
pub struct VideoApi {
    pub desktop: *const Desktop,
    pub open_view: extern "C" fn(
        desktop: *const Desktop,
        connection: ConnectionHandle,
        session: *const u8,
        session_len: usize,
        adapter: *mut c_void,
    ) -> *mut ViewHandle,
    pub view_has_texture: extern "C" fn(view: *const ViewHandle) -> bool,
    pub start_view: extern "C" fn(
        view: *const ViewHandle,
        id: i64,
        context: *mut c_void,
        changed: PictureCallback,
    ) -> bool,
    pub view_pixels: extern "C" fn(view: *const ViewHandle, pixels: *mut PixelBuffer) -> bool,
    pub view_texture: extern "C" fn(view: *const ViewHandle, texture: *mut TextureHandle) -> bool,
    pub stop_view: extern "C" fn(view: *const ViewHandle),
    pub free_view: extern "C" fn(view: *mut ViewHandle),
    pub start_capture: extern "C" fn(
        desktop: *const Desktop,
        connection: ConnectionHandle,
        limits: *const EncoderLimits,
    ) -> *mut CaptureHandle,
    pub push_frame: extern "C" fn(capture: *const CaptureHandle, frame: *const I420),
    pub push_audio: extern "C" fn(
        capture: *const CaptureHandle,
        samples: *const i16,
        frames: usize,
        channels: usize,
        sample_rate: u32,
    ),
    pub limit_capture: extern "C" fn(capture: *const CaptureHandle, limits: *const EncoderLimits),
    pub move_capture: extern "C" fn(capture: *const CaptureHandle, connection: ConnectionHandle),
    pub stop_capture: extern "C" fn(capture: *mut CaptureHandle),
}

unsafe impl Send for VideoApi {}
unsafe impl Sync for VideoApi {}

pub struct ViewHandle {
    desktop: Arc<Desktop>,
    view: Arc<View>,
}

pub struct CaptureHandle {
    desktop: Arc<Desktop>,
    capture: Arc<Capture>,
}

impl VideoApi {
    pub fn new(desktop: &Arc<Desktop>) -> Self {
        Self {
            desktop: Arc::as_ptr(desktop),
            open_view,
            view_has_texture,
            start_view,
            view_pixels,
            view_texture,
            stop_view,
            free_view,
            start_capture,
            push_frame,
            push_audio,
            limit_capture,
            move_capture,
            stop_capture,
        }
    }
}

#[unsafe(no_mangle)]
pub unsafe extern "C" fn fluxer_voice_video_api(engine: *const Engine) -> *const VideoApi {
    unsafe { engine.as_ref() }.map_or(ptr::null(), Engine::video_api)
}

#[unsafe(no_mangle)]
pub extern "C" fn fluxer_voice_video_codecs() -> Buffer {
    guarded(Buffer::EMPTY, || {
        serde_json::to_vec(video_codecs()).map_or(Buffer::EMPTY, Buffer::from_bytes)
    })
}

fn guarded<T>(fallback: T, body: impl FnOnce() -> T) -> T {
    catch_unwind(AssertUnwindSafe(body)).unwrap_or(fallback)
}

fn shared(desktop: *const Desktop) -> Arc<Desktop> {
    unsafe {
        Arc::increment_strong_count(desktop);
        Arc::from_raw(desktop)
    }
}

extern "C" fn open_view(
    desktop: *const Desktop,
    connection: ConnectionHandle,
    session: *const u8,
    session_len: usize,
    adapter: *mut c_void,
) -> *mut ViewHandle {
    guarded(ptr::null_mut(), || {
        let desktop = shared(desktop);
        let session = unsafe { slice::from_raw_parts(session, session_len) };
        let view = View::new(
            connection,
            String::from_utf8_lossy(session).into_owned(),
            desktop.routes.clone(),
            desktop.events.clone(),
            surface(adapter),
        );
        Box::into_raw(Box::new(ViewHandle { desktop, view }))
    })
}

#[cfg(windows)]
fn surface(adapter: *mut c_void) -> Surface {
    Surface::open(unsafe { super::windows::Adapter::borrow(adapter) })
}

#[cfg(not(windows))]
fn surface(_adapter: *mut c_void) -> Surface {
    Surface::pixels()
}

extern "C" fn view_has_texture(view: *const ViewHandle) -> bool {
    guarded(false, || {
        !matches!(unsafe { &*view }.view.surface(), Surface::Pixels(_))
    })
}

extern "C" fn start_view(
    view: *const ViewHandle,
    id: i64,
    context: *mut c_void,
    changed: PictureCallback,
) -> bool {
    guarded(false, || {
        let handle = unsafe { &*view };
        let started = handle.view.start(id, context, changed).is_ok();
        if started {
            handle.desktop.add_view(Arc::clone(&handle.view));
        }
        started
    })
}

extern "C" fn view_pixels(view: *const ViewHandle, pixels: *mut PixelBuffer) -> bool {
    guarded(false, || match unsafe { &*view }.view.surface() {
        Surface::Pixels(screen) => {
            screen.front(|picture| unsafe {
                pixels.write(PixelBuffer {
                    data: picture.pixels.as_ptr(),
                    width: picture.width,
                    height: picture.height,
                });
            });
            true
        }
        #[cfg(windows)]
        Surface::Texture(_) => false,
    })
}

extern "C" fn view_texture(view: *const ViewHandle, texture: *mut TextureHandle) -> bool {
    guarded(false, || match unsafe { &*view }.view.surface() {
        Surface::Pixels(_) => {
            let _ = texture;
            false
        }
        #[cfg(windows)]
        Surface::Texture(screen) => screen
            .front(|front| unsafe {
                texture.write(TextureHandle {
                    handle: front.handle(),
                    width: front.width,
                    height: front.height,
                });
            })
            .is_some(),
    })
}

extern "C" fn stop_view(view: *const ViewHandle) {
    guarded((), || {
        let handle = unsafe { &*view };
        handle.desktop.remove_view(&handle.view);
    });
}

extern "C" fn free_view(view: *mut ViewHandle) {
    guarded((), || {
        let handle = unsafe { Box::from_raw(view) };
        handle.desktop.remove_view(&handle.view);
    });
}

extern "C" fn start_capture(
    desktop: *const Desktop,
    connection: ConnectionHandle,
    limits: *const EncoderLimits,
) -> *mut CaptureHandle {
    guarded(ptr::null_mut(), || {
        let desktop = shared(desktop);
        let capture = Capture::start(
            connection,
            desktop.kind(connection),
            desktop.routes.clone(),
            unsafe { *limits },
        );
        desktop.add_capture(Arc::clone(&capture));
        Box::into_raw(Box::new(CaptureHandle { desktop, capture }))
    })
}

extern "C" fn push_frame(capture: *const CaptureHandle, frame: *const I420) {
    guarded((), || {
        let frame = unsafe { &*frame };
        if let Some(planes) = planes(frame) {
            unsafe { &*capture }.capture.push(&planes);
        }
    });
}

extern "C" fn push_audio(
    capture: *const CaptureHandle,
    samples: *const i16,
    frames: usize,
    channels: usize,
    sample_rate: u32,
) {
    guarded((), || {
        let samples = unsafe { slice::from_raw_parts(samples, frames * channels) };
        unsafe { &*capture }
            .capture
            .push_audio(samples, channels, sample_rate);
    });
}

extern "C" fn limit_capture(capture: *const CaptureHandle, limits: *const EncoderLimits) {
    guarded((), || {
        unsafe { &*capture }.capture.request(unsafe { *limits });
    });
}

extern "C" fn move_capture(capture: *const CaptureHandle, connection: ConnectionHandle) {
    guarded((), || {
        let handle = unsafe { &*capture };
        handle.desktop.move_capture(&handle.capture, connection);
    });
}

extern "C" fn stop_capture(capture: *mut CaptureHandle) {
    guarded((), || {
        let handle = unsafe { Box::from_raw(capture) };
        handle.desktop.remove_capture(&handle.capture);
    });
}

fn planes(frame: &I420) -> Option<Planes<'_>> {
    let width = u32::try_from(frame.width)
        .ok()
        .filter(|width| *width >= 2)?;
    let height = u32::try_from(frame.height)
        .ok()
        .filter(|height| *height >= 2)?;
    let plane = |data: *const u8, stride: i32, width: u32, height: u32| {
        let stride = usize::try_from(stride).ok()?;
        (!data.is_null() && stride >= width as usize).then(|| {
            let len = stride * (height as usize - 1) + width as usize;
            unsafe { slice::from_raw_parts(data, len) }
        })
    };
    let chroma = (width.div_ceil(2), height.div_ceil(2));
    Some(Planes {
        y: plane(frame.y, frame.y_stride, width, height)?,
        u: plane(frame.u, frame.u_stride, chroma.0, chroma.1)?,
        v: plane(frame.v, frame.v_stride, chroma.0, chroma.1)?,
        strides: [
            frame.y_stride as usize,
            frame.u_stride as usize,
            frame.v_stride as usize,
        ],
        width,
        height,
    })
}
