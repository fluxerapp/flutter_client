// SPDX-License-Identifier: AGPL-3.0-or-later

use std::collections::VecDeque;
use std::ffi::c_void;
use std::sync::Arc;
use std::thread::{self, JoinHandle};
use std::time::Instant;

use fluxer_voice_client_core::VideoRtpCodec;
use parking_lot::{Condvar, Mutex};

use super::colour::Colour;
use super::surface::Surface;
use crate::command::ConnectionHandle;
use crate::engine::Routes;
use crate::event::{Event, EventSink};
use crate::rt::{PriorityProfile, RealtimePriorityGuard};
use crate::video::DecodeReport;
use crate::video::codec::Direction;

const FRAMES_WAITING_MAX: usize = 30;
const FAILURES_MAX: u32 = 3;

pub type PictureCallback = extern "C" fn(context: *mut c_void, view: i64);

struct Listener {
    id: i64,
    context: *mut c_void,
    changed: PictureCallback,
}

unsafe impl Send for Listener {}

pub struct Input {
    pub codec: VideoRtpCodec,
    pub data: Vec<u8>,
    pub keyframe: bool,
}

struct Queue {
    waiting: VecDeque<Input>,
    needs_keyframe: bool,
    stopped: bool,
}

pub struct View {
    connection: ConnectionHandle,
    session: String,
    routes: Routes,
    events: EventSink,
    queue: Mutex<Queue>,
    wake: Condvar,
    surface: Surface,
    thread: Mutex<Option<JoinHandle<()>>>,
}

impl View {
    pub fn new(
        connection: ConnectionHandle,
        session: String,
        routes: Routes,
        events: EventSink,
        surface: Surface,
    ) -> Arc<Self> {
        Arc::new(Self {
            connection,
            session,
            routes,
            events,
            queue: Mutex::new(Queue {
                waiting: VecDeque::new(),
                needs_keyframe: true,
                stopped: false,
            }),
            wake: Condvar::new(),
            surface,
            thread: Mutex::new(None),
        })
    }

    pub fn start(
        self: &Arc<Self>,
        id: i64,
        context: *mut c_void,
        changed: PictureCallback,
    ) -> std::io::Result<()> {
        let listener = Listener {
            id,
            context,
            changed,
        };
        let decoding = Arc::clone(self);
        let thread = thread::Builder::new()
            .name("fluxer-voice-decoder".to_owned())
            .spawn(move || decoding.run(listener))?;
        *self.thread.lock() = Some(thread);
        self.request_keyframe();
        Ok(())
    }

    pub fn surface(&self) -> &Surface {
        &self.surface
    }

    pub fn shows(&self, connection: ConnectionHandle, session: &[u8]) -> bool {
        self.connection == connection && self.session.as_bytes() == session
    }

    pub fn receive(&self, codec: VideoRtpCodec, data: &[u8], keyframe: bool) {
        let mut queue = self.queue.lock();
        if queue.stopped || queue.needs_keyframe && !keyframe {
            return;
        }
        if queue.waiting.len() >= FRAMES_WAITING_MAX {
            queue.waiting.clear();
            queue.needs_keyframe = true;
            drop(queue);
            self.request_keyframe();
            return;
        }
        queue.needs_keyframe = false;
        queue.waiting.push_back(Input {
            codec,
            data: data.to_vec(),
            keyframe,
        });
        self.wake.notify_one();
    }

    pub fn stop(&self) {
        {
            let mut queue = self.queue.lock();
            queue.stopped = true;
            queue.waiting.clear();
        }
        self.wake.notify_one();
        if let Some(thread) = self.thread.lock().take() {
            let _ = thread.join();
        }
    }

    fn next(&self) -> Option<(Input, bool)> {
        let mut queue = self.queue.lock();
        loop {
            if queue.stopped {
                return None;
            }
            if let Some(input) = queue.waiting.pop_front() {
                return Some((input, !queue.waiting.is_empty()));
            }
            self.wake.wait(&mut queue);
        }
    }

    fn run(&self, listener: Listener) {
        let _priority = RealtimePriorityGuard::acquire(PriorityProfile::Video);
        #[cfg(windows)]
        let _apartment = super::windows::Apartment::enter();
        let mut decoder = self.surface.decoder();
        let mut colour = Colour::UNSPECIFIED;
        let mut size = (0, 0);
        let mut failures = 0;
        while let Some((input, superseded)) = self.next() {
            let started = Instant::now();
            if input.keyframe {
                colour = match input.codec {
                    VideoRtpCodec::H264 => Colour::of(&input.data).unwrap_or(colour),
                    _ => Colour::UNSPECIFIED,
                };
            }
            let shown = match decoder.decode(&input, colour, superseded) {
                Ok(Some(shown)) => shown,
                Ok(None) => continue,
                Err(()) => {
                    failures += u32::from(input.keyframe);
                    if failures == FAILURES_MAX {
                        self.routes
                            .codec_failed(self.connection, input.codec, Direction::Decode);
                    }
                    self.restart();
                    continue;
                }
            };
            failures = 0;
            let next = (shown.width, shown.height);
            if shown.displayed {
                if next != size {
                    size = next;
                    self.events.post(Event::ViewSize {
                        view: listener.id,
                        width: next.0,
                        height: next.1,
                    });
                }
                (listener.changed)(listener.context, listener.id);
            }
            self.report(DecodeReport {
                session: self.session.clone(),
                width: next.0,
                height: next.1,
                decode_us: u32::try_from(started.elapsed().as_micros()).unwrap_or(u32::MAX),
                hardware: shown.hardware,
                needs_keyframe: false,
            });
        }
    }

    fn restart(&self) {
        {
            let mut queue = self.queue.lock();
            while queue.waiting.front().is_some_and(|input| !input.keyframe) {
                queue.waiting.pop_front();
            }
            if !queue.waiting.is_empty() {
                return;
            }
            queue.needs_keyframe = true;
        }
        self.request_keyframe();
    }

    fn request_keyframe(&self) {
        self.report(DecodeReport {
            session: self.session.clone(),
            width: 0,
            height: 0,
            decode_us: 0,
            hardware: false,
            needs_keyframe: true,
        });
    }

    fn report(&self, report: DecodeReport) {
        self.routes.send_decoded(self.connection, report);
    }
}
