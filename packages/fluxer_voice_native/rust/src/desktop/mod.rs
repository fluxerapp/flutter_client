// SPDX-License-Identifier: AGPL-3.0-or-later

pub mod api;
mod capture;
mod colour;
mod encoder;
pub mod limits;
mod picture;
mod shared_audio;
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
use self::limits::{EncoderLimits, Granted};
use self::view::View;
use crate::command::{ConnectionHandle, ConnectionKind};
use crate::engine::Routes;
use crate::event::EventSink;
use crate::video::VideoCallbacks;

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
    data: *const u8,
    data_len: usize,
    keyframe: bool,
) {
    let desktop = unsafe { &*context.cast::<Desktop>() };
    let session = unsafe { slice::from_raw_parts(session, session_len) };
    let data = unsafe { slice::from_raw_parts(data, data_len) };
    for view in desktop.views.lock().iter() {
        if view.shows(connection, session) {
            view.receive(data, keyframe);
        }
    }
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
    let desktop = unsafe { &*context.cast::<Desktop>() };
    if let Some(capture) = desktop.captures.lock().get(&connection) {
        capture.grant(Granted {
            limits: EncoderLimits {
                max_long_edge,
                max_pixels,
                max_framerate,
                bitrate: bitrate_bps,
            },
            active,
            keyframe,
        });
    }
}

#[cfg(test)]
mod tests;
