// SPDX-License-Identifier: AGPL-3.0-or-later

use std::sync::Arc;
use std::sync::atomic::{AtomicU32, Ordering};
use std::thread::{self, JoinHandle};
use std::time::{Duration, Instant};

use fluxer_voice_client_core::VideoRtpCodec;
use parking_lot::{Condvar, Mutex};

use super::encoder::{Frame, FrameEncoder, Path, Shape, encodes_in_software};
use super::limits::EncoderLimits;
use crate::command::{ConnectionHandle, EncoderPreference};
use crate::engine::Routes;
use crate::rt::{PriorityProfile, RealtimePriorityGuard};
use crate::video::codec::Direction;
use crate::video::{EncodedFrame, LayerControl};

const REPEAT_AFTER: Duration = Duration::from_millis(500);
const RETRY_AFTER: Duration = Duration::from_secs(1);
const FAILURES_MAX: u32 = 2;
const SOFTWARE_BELOW_HEIGHT: u32 = 360;
const AV1_SOFTWARE_BELOW_HEIGHT: u32 = 270;

pub struct Source {
    pub connection: Arc<AtomicU32>,
    pub screen: bool,
    pub routes: Routes,
    pub started: Instant,
}

impl Source {
    pub fn connection(&self) -> ConnectionHandle {
        self.connection.load(Ordering::Acquire)
    }

    pub fn now(&self) -> u64 {
        self.started.elapsed().as_micros() as u64
    }
}

struct State {
    next: Option<Arc<Frame>>,
    requested: EncoderLimits,
    control: LayerControl,
    keyframe: bool,
    stopped: bool,
}

struct Work {
    frame: Option<Arc<Frame>>,
    limits: EncoderLimits,
    control: LayerControl,
    keyframe: bool,
}

pub struct LayerEncoder {
    source: Arc<Source>,
    state: Mutex<State>,
    wake: Condvar,
    thread: Mutex<Option<JoinHandle<()>>>,
}

impl LayerEncoder {
    pub fn start(
        source: Arc<Source>,
        requested: EncoderLimits,
        control: LayerControl,
        last: Option<Arc<Frame>>,
    ) -> std::io::Result<Arc<Self>> {
        let layer = Arc::new(Self {
            source,
            state: Mutex::new(State {
                next: last,
                requested,
                control,
                keyframe: true,
                stopped: false,
            }),
            wake: Condvar::new(),
            thread: Mutex::new(None),
        });
        let encoding = Arc::clone(&layer);
        let thread = thread::Builder::new()
            .name("fluxer-voice-encoder".to_owned())
            .spawn(move || encoding.run())?;
        *layer.thread.lock() = Some(thread);
        Ok(layer)
    }

    pub fn is_active(&self) -> bool {
        self.state.lock().control.active
    }

    pub fn request(&self, limits: EncoderLimits) {
        self.state.lock().requested = limits;
    }

    pub fn control(&self, control: LayerControl, keyframe: bool) {
        let mut state = self.state.lock();
        state.keyframe |= keyframe || control.active && !state.control.active;
        state.control = control;
        if state.keyframe {
            self.wake.notify_one();
        }
    }

    pub fn request_keyframe(&self) {
        self.state.lock().keyframe = true;
        self.wake.notify_one();
    }

    pub fn offer(&self, frame: &Arc<Frame>) {
        let mut state = self.state.lock();
        if state.control.active && !state.stopped {
            state.next = Some(Arc::clone(frame));
            self.wake.notify_one();
        }
    }

    pub fn stop(&self) {
        self.state.lock().stopped = true;
        self.wake.notify_one();
        if let Some(thread) = self.thread.lock().take() {
            let _ = thread.join();
        }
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
            if state.control.active && (state.next.is_some() || repeats) {
                let granted = EncoderLimits::granted(&state.control);
                return Some(Work {
                    frame: state.next.take(),
                    limits: state.requested.limited_by(&granted),
                    control: state.control,
                    keyframe: std::mem::take(&mut state.keyframe),
                });
            }
            if has_last && state.control.active {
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
        let mut encoder = Encoder::default();
        let mut last: Option<Arc<Frame>> = None;
        let mut encoded_us: Option<u64> = None;
        while let Some(mut work) = self.work(last.is_some()) {
            let fresh = work.frame.take();
            let captured_us = fresh
                .as_ref()
                .map_or_else(|| self.source.now(), |frame| frame.captured_us);
            let is_fresh = fresh.is_some();
            last = fresh.or(last);
            let Some(frame) = last.as_ref() else {
                continue;
            };
            let framerate = encoder.framerate(&work, frame, self.source.screen);
            let early = encoded_us.is_some_and(|encoded| {
                let interval = 1_000_000 / u64::from(framerate.max(1));
                captured_us.saturating_sub(encoded) < interval * 9 / 10
            });
            if is_fresh && early && !work.keyframe {
                continue;
            }
            let captured_us = encoded_us.map_or(captured_us, |last| captured_us.max(last + 1));
            encoded_us = Some(captured_us);
            match self.encode(&mut encoder, frame, captured_us, &work) {
                Outcome::Sent => {}
                Outcome::Retry => self.state.lock().keyframe = true,
                Outcome::Pause => self.pause(),
                Outcome::GiveUp => {
                    self.source.routes.codec_failed(
                        self.source.connection(),
                        work.control.codec,
                        Direction::Encode,
                    );
                    self.pause();
                }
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
        encoder: &mut Encoder,
        frame: &Frame,
        captured_us: u64,
        work: &Work,
    ) -> Outcome {
        let started = Instant::now();
        let Some(open) = encoder.ready(work, frame, self.source.screen) else {
            return encoder.failed(work.control.codec);
        };
        open.set_bitrate(work.limits.bitrate);
        let shape = open.shape();
        let (hardware, bitrate) = (open.is_hardware(), open.bitrate());
        let Some(encoded) = open.encode(frame, captured_us, work.keyframe) else {
            return encoder.failed(work.control.codec);
        };
        encoder.failures = 0;
        let skipped = work.keyframe && !hardware && encoded.is_empty();
        let encode_us = u32::try_from(started.elapsed().as_micros()).unwrap_or(u32::MAX);
        for output in encoded {
            self.source.routes.send_video(
                self.source.connection(),
                EncodedFrame {
                    layer: work.control.layer,
                    codec: shape.codec,
                    data: output.data,
                    captured_us: output.captured_us,
                    width: shape.width,
                    height: shape.height,
                    framerate: shape.framerate,
                    bitrate,
                    encode_us,
                    temporal: output.temporal,
                    hardware,
                    keyframe: output.keyframe,
                },
            );
        }
        if skipped {
            Outcome::Retry
        } else {
            Outcome::Sent
        }
    }
}

enum Outcome {
    Sent,
    Retry,
    Pause,
    GiveUp,
}

#[derive(Default)]
struct Encoder {
    open: Option<FrameEncoder>,
    path: Option<Path>,
    without_hardware: Vec<VideoRtpCodec>,
    failures: u32,
}

impl Encoder {
    fn path_for(&self, control: &LayerControl, height: u32) -> Path {
        let codec = control.codec;
        let small = match codec {
            VideoRtpCodec::Av1 => AV1_SOFTWARE_BELOW_HEIGHT,
            _ => SOFTWARE_BELOW_HEIGHT,
        };
        let prefers_software = match control.encoder {
            EncoderPreference::Automatic => height < small,
            EncoderPreference::Hardware => false,
            EncoderPreference::Software => true,
        };
        if encodes_in_software(codec)
            && (prefers_software || self.without_hardware.contains(&codec))
        {
            Path::Software
        } else {
            Path::Hardware
        }
    }

    fn shape(&self, work: &Work, frame: &Frame, screen: bool) -> (Shape, Path) {
        let source = (frame.width, frame.height);
        let format = |path| work.limits.format_for(&work.control, source, screen, path);
        let path = self.path_for(&work.control, format(Path::Hardware).height);
        let format = format(path);
        let shape = Shape {
            codec: work.control.codec,
            width: format.width,
            height: format.height,
            framerate: format.framerate,
            screen,
        };
        (shape, path)
    }

    fn framerate(&self, work: &Work, frame: &Frame, screen: bool) -> u32 {
        self.shape(work, frame, screen).0.framerate
    }

    fn ready(&mut self, work: &Work, frame: &Frame, screen: bool) -> Option<&mut FrameEncoder> {
        let (shape, path) = self.shape(work, frame, screen);
        if self.path != Some(path) || self.open.as_ref().map(FrameEncoder::shape) != Some(shape) {
            self.open = None;
            self.open = FrameEncoder::open(shape, work.limits.bitrate, path);
            self.path = Some(path);
        }
        self.open.as_mut()
    }

    fn failed(&mut self, codec: VideoRtpCodec) -> Outcome {
        self.open = None;
        let path = self.path.take();
        if path == Some(Path::Hardware) && encodes_in_software(codec) {
            self.without_hardware.push(codec);
            return Outcome::Retry;
        }
        self.failures += 1;
        if self.failures < FAILURES_MAX {
            return Outcome::Pause;
        }
        self.failures = 0;
        Outcome::GiveUp
    }
}
