// SPDX-License-Identifier: AGPL-3.0-or-later

pub mod api;
#[cfg(any(feature = "ffmpeg", windows, test))]
mod attempts;
mod capture;
mod colour;
mod encoder;
mod h264;
mod layer;
pub mod limits;
#[cfg(feature = "ffmpeg")]
mod linux;
mod picture;
mod shared_audio;
mod software;
mod support;
mod surface;
mod view;
#[cfg(windows)]
mod windows;

use std::collections::HashMap;
use std::ffi::c_void;
use std::slice;
use std::sync::Arc;

use parking_lot::Mutex;

use self::capture::Capture;
use self::view::View;
use crate::command::{ConnectionHandle, ConnectionKind, EncoderPreference};
use crate::engine::Routes;
use crate::event::EventSink;
use crate::video::codec::codec_of;
use crate::video::{LayerControl, VideoCallbacks};

pub struct Desktop {
    routes: Routes,
    events: EventSink,
    views: Mutex<Vec<Arc<View>>>,
    captures: Mutex<HashMap<ConnectionHandle, Arc<Capture>>>,
}

impl Desktop {
    pub fn new(routes: Routes, events: EventSink) -> Arc<Self> {
        Arc::new(Self {
            routes,
            events,
            views: Mutex::new(Vec::new()),
            captures: Mutex::new(HashMap::new()),
        })
    }

    pub fn callbacks(self: &Arc<Self>) -> VideoCallbacks {
        VideoCallbacks {
            context: Arc::as_ptr(self).cast_mut().cast(),
            frame: on_frame,
            control: on_control,
        }
    }

    pub fn close(&self) {
        let views = std::mem::take(&mut *self.views.lock());
        views.iter().for_each(|view| view.stop());
        let captures = std::mem::take(&mut *self.captures.lock());
        captures.values().for_each(|capture| capture.stop());
    }

    fn add_view(&self, view: Arc<View>) {
        self.views.lock().push(view);
    }

    fn remove_view(&self, view: &Arc<View>) {
        self.views.lock().retain(|open| !Arc::ptr_eq(open, view));
        view.stop();
    }

    fn add_capture(&self, capture: Arc<Capture>) {
        let connection = capture.connection();
        if let Some(previous) = self.captures.lock().insert(connection, capture) {
            previous.stop();
        }
    }

    fn move_capture(&self, capture: &Arc<Capture>, to: ConnectionHandle) {
        let mut captures = self.captures.lock();
        captures.retain(|_, open| !Arc::ptr_eq(open, capture));
        capture.move_to(to);
        captures.insert(to, Arc::clone(capture));
    }

    fn remove_capture(&self, capture: &Arc<Capture>) {
        self.captures
            .lock()
            .retain(|_, open| !Arc::ptr_eq(open, capture));
        capture.stop();
    }

    fn kind(&self, connection: ConnectionHandle) -> ConnectionKind {
        self.routes
            .kind(connection)
            .unwrap_or(ConnectionKind::Voice)
    }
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
    let desktop = unsafe { &*context.cast::<Desktop>() };
    let session = unsafe { slice::from_raw_parts(session, session_len) };
    let data = unsafe { slice::from_raw_parts(data, data_len) };
    let Some(codec) = codec_of(codec) else {
        return;
    };
    for view in desktop.views.lock().iter() {
        if view.shows(connection, session) {
            view.receive(codec, data, keyframe);
        }
    }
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
    let desktop = unsafe { &*context.cast::<Desktop>() };
    let Some(codec) = codec_of(codec) else {
        return;
    };
    if let Some(capture) = desktop.captures.lock().get(&connection) {
        capture.control(
            LayerControl {
                connection,
                layer,
                codec,
                encoder: EncoderPreference::of(encoder),
                scale_permille,
                bitrate_bps,
                max_framerate,
                max_long_edge,
                max_short_edge,
                max_pixels,
                active,
            },
            keyframe,
        );
    }
}

#[cfg(test)]
mod tests;
