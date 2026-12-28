// SPDX-License-Identifier: AGPL-3.0-or-later

use std::sync::Arc;
use std::sync::atomic::{AtomicU32, Ordering};
use std::thread::{self, JoinHandle};
use std::time::{Duration, Instant};

use parking_lot::{Condvar, Mutex};

use super::encoder::{Frame, FrameEncoder, Shape, effective_framerate};
use super::limits::{EncoderLimits, Granted};
use super::shared_audio::SharedAudio;
use crate::command::{ConnectionHandle, ConnectionKind};
use crate::engine::Routes;
use crate::media::MediaCommand;
use crate::rt::{PriorityProfile, RealtimePriorityGuard};
use crate::video::EncodedFrame;

const REPEAT_AFTER: Duration = Duration::from_millis(500);
const RETRY_AFTER: Duration = Duration::from_secs(1);

pub struct Planes<'a> {
    pub y: &'a [u8],
    pub u: &'a [u8],
    pub v: &'a [u8],
    pub strides: [usize; 3],
    pub width: u32,
    pub height: u32,
}

struct State {
    next: Option<Frame>,
    spare: Option<Frame>,
    requested: EncoderLimits,
    granted: Option<EncoderLimits>,
    active: bool,
    keyframe: bool,
    stopped: bool,
}

struct Work {
    frame: Option<Frame>,
    limits: EncoderLimits,
    keyframe: bool,
}

pub struct Capture {
    connection: AtomicU32,
    screen: bool,
    routes: Routes,
    started: Instant,
    state: Mutex<State>,
    wake: Condvar,
    audio: Mutex<SharedAudio>,
    thread: Mutex<Option<JoinHandle<()>>>,
}

impl Capture {
    pub fn start(
        connection: ConnectionHandle,
        kind: ConnectionKind,
        routes: Routes,
        requested: EncoderLimits,
    ) -> std::io::Result<Arc<Self>> {
        let capture = Arc::new(Self {
            connection: AtomicU32::new(connection),
            screen: kind != ConnectionKind::Voice,
            routes,
            started: Instant::now(),
            state: Mutex::new(State {
                next: None,
                spare: None,
                requested,
                granted: None,
                active: true,
                keyframe: true,
                stopped: false,
            }),
            wake: Condvar::new(),
            audio: Mutex::new(SharedAudio::default()),
            thread: Mutex::new(None),
        });
        let encoding = Arc::clone(&capture);
        let thread = thread::Builder::new()
            .name("fluxer-voice-encoder".to_owned())
            .spawn(move || encoding.run())?;
        *capture.thread.lock() = Some(thread);
        Ok(capture)
    }

    pub fn connection(&self) -> ConnectionHandle {
        self.connection.load(Ordering::Acquire)
    }

    pub fn move_to(&self, connection: ConnectionHandle) {
        self.connection.store(connection, Ordering::Release);
        self.state.lock().keyframe = true;
        self.wake.notify_one();
    }

    pub fn request(&self, limits: EncoderLimits) {
        self.state.lock().requested = limits;
    }

    pub fn grant(&self, granted: Granted) {
        let mut state = self.state.lock();
        state.keyframe |= granted.keyframe || granted.active && !state.active;
        state.active = granted.active;
        state.granted = Some(granted.limits);
        if state.keyframe {
            self.wake.notify_one();
        }
    }

    pub fn push(&self, planes: &Planes<'_>) {
        let mut frame = {
            let mut state = self.state.lock();
            if state.stopped || !state.active {
                return;
            }
            state
                .next
                .take()
                .or_else(|| state.spare.take())
                .unwrap_or_default()
        };
        frame.width = planes.width;
        frame.height = planes.height;
        frame.captured_us = self.now();
        let (width, height) = (planes.width as usize, planes.height as usize);
        let chroma = (width.div_ceil(2), height.div_ceil(2));
        copy(planes.y, planes.strides[0], (width, height), &mut frame.y);
        copy(planes.u, planes.strides[1], chroma, &mut frame.u);
        copy(planes.v, planes.strides[2], chroma, &mut frame.v);
        self.state.lock().next = Some(frame);
        self.wake.notify_one();
    }

    pub fn push_audio(&self, samples: &[i16], channels: usize, sample_rate: u32) {
        if let Some(pcm) = self.audio.lock().convert(samples, channels, sample_rate) {
            self.routes
                .send(self.connection(), MediaCommand::ScreenAudio(pcm));
        }
    }

    pub fn stop(&self) {
        self.state.lock().stopped = true;
        self.wake.notify_one();
        if let Some(thread) = self.thread.lock().take() {
            let _ = thread.join();
        }
    }

    fn now(&self) -> u64 {
        self.started.elapsed().as_micros() as u64
    }

    fn work(&self, has_last: bool) -> Option<Work> {
        let deadline = Instant::now() + REPEAT_AFTER;
        let mut state = self.state.lock();
        loop {
            if state.stopped {
                return None;
            }
            let due = Instant::now() >= deadline;
            let repeats = has_last && (state.keyframe || due);
            if state.active && (state.next.is_some() || repeats) {
                let granted = state.granted.unwrap_or_default();
                return Some(Work {
                    frame: state.next.take(),
                    limits: state.requested.limited_by(&granted),
                    keyframe: std::mem::take(&mut state.keyframe),
                });
            }
            if has_last && state.active {
                self.wake.wait_until(&mut state, deadline);
            } else {
                self.wake.wait(&mut state);
            }
        }
    }

    fn run(&self) {
        let _priority = RealtimePriorityGuard::acquire(PriorityProfile::Video);
        #[cfg(windows)]
        let _apartment = super::windows::Apartment::enter();
        let mut hardware = true;
        let mut encoder: Option<FrameEncoder> = None;
        let mut last: Option<Frame> = None;
        let mut encoded_us = None;
        while let Some(mut work) = self.work(last.is_some()) {
            match work.frame.take() {
                Some(frame) => {
                    let early = encoded_us.is_some_and(|encoded| {
                        let interval =
                            1_000_000 / u64::from(effective_framerate(work.limits.max_framerate));
                        frame.captured_us.saturating_sub(encoded) < interval * 9 / 10
                    });
                    self.state.lock().spare = last.replace(frame);
                    if early && !work.keyframe {
                        continue;
                    }
                }
                None => {
                    if let Some(frame) = last.as_mut() {
                        frame.captured_us = self.now();
                    }
                }
            }
            let Some(frame) = last.as_ref() else {
                continue;
            };
            encoded_us = Some(frame.captured_us);
            if self.encode(&mut encoder, frame, &work, hardware) {
                continue;
            }
            if encoder.take().is_some_and(|encoder| encoder.is_hardware()) {
                hardware = false;
                self.state.lock().keyframe = true;
            } else {
                self.pause();
            }
        }
    }

    fn pause(&self) {
        let deadline = Instant::now() + RETRY_AFTER;
        let mut state = self.state.lock();
        state.keyframe = true;
        while !state.stopped && !self.wake.wait_until(&mut state, deadline).timed_out() {}
    }

    fn encode(
        &self,
        encoder: &mut Option<FrameEncoder>,
        frame: &Frame,
        work: &Work,
        hardware: bool,
    ) -> bool {
        let limits = &work.limits;
        let (width, height) = limits.size_for(frame.width, frame.height);
        let shape = Shape {
            width,
            height,
            framerate: limits.max_framerate,
            screen: self.screen,
        };
        if encoder.as_ref().map(FrameEncoder::shape) != Some(shape) {
            *encoder = FrameEncoder::open(shape, limits.bitrate, hardware);
        }
        let Some(encoder) = encoder.as_mut() else {
            return false;
        };
        encoder.set_bitrate(limits.bitrate);
        let Some(encoded) = encoder.encode(frame, work.keyframe) else {
            return false;
        };
        if work.keyframe && !encoder.is_hardware() && encoded.is_empty() {
            self.state.lock().keyframe = true;
        }
        for output in encoded {
            self.routes.send(
                self.connection(),
                MediaCommand::Video(EncodedFrame {
                    data: output.data,
                    captured_us: output.captured_us,
                    width,
                    height,
                    framerate: effective_framerate(limits.max_framerate),
                    keyframe: output.keyframe,
                }),
            );
        }
        true
    }
}

fn copy(source: &[u8], stride: usize, (width, height): (usize, usize), target: &mut Vec<u8>) {
    target.clear();
    target.reserve(width * height);
    for row in source.chunks(stride).take(height) {
        target.extend_from_slice(&row[..width]);
    }
}
