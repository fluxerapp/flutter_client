// SPDX-License-Identifier: AGPL-3.0-or-later

use std::sync::{Condvar, Mutex, MutexGuard, PoisonError};
use std::thread;
use std::time::Duration;

use base::{
    Data, Error, ErrorKind, InputCallbackInfo, InputStreamTimestamp, OutputCallbackInfo,
    OutputStreamTimestamp, SampleFormat, StreamInstant,
};

use super::clock::{Anchor, Clock};
use super::{CHUNK_FRAMES, INPUT_CHANNELS, OUTPUT_CHANNELS, SAMPLE_RATE};

const NANOS_PER_SECOND: u64 = 1_000_000_000;
const CHUNK_NANOS: u64 = CHUNK_FRAMES as u64 * NANOS_PER_SECOND / SAMPLE_RATE as u64;
const CHUNKS_PER_ANCHOR: u32 = 10;
const RESTART_PAUSE: Duration = Duration::from_millis(5);

pub type ErrorCallback = Box<dyn FnMut(Error) + Send>;
type InputCallback = Box<dyn FnMut(&Data, &InputCallbackInfo) + Send>;
type OutputCallback = Box<dyn FnMut(&mut Data, &OutputCallbackInfo) + Send>;

pub trait Device: Send + Sync {
    fn start(&self) -> bool;
    fn pause(&self);
    fn transfer(&self, samples: &mut [f32]) -> Option<usize>;
    fn anchor(&self) -> Option<Anchor>;
    fn buffer_frames(&self) -> u32;
}

pub enum Callback {
    Input(InputCallback),
    Output(OutputCallback),
}

impl Callback {
    pub fn is_input(&self) -> bool {
        matches!(self, Self::Input(_))
    }

    fn channels(&self) -> usize {
        usize::from(match self {
            Self::Input(_) => INPUT_CHANNELS,
            Self::Output(_) => OUTPUT_CHANNELS,
        })
    }
}

#[derive(Clone, Copy, PartialEq, Eq)]
enum State {
    Paused,
    Running,
    Closed,
}

pub struct Worker<D> {
    pub device: D,
    state: Mutex<State>,
    changed: Condvar,
}

impl<D: Device> Worker<D> {
    pub fn new(device: D) -> Self {
        Self {
            device,
            state: Mutex::new(State::Paused),
            changed: Condvar::new(),
        }
    }

    pub fn play(&self) -> Result<(), Error> {
        let mut state = self.state();
        match *state {
            State::Running => Ok(()),
            State::Paused if self.device.start() => {
                *state = State::Running;
                self.changed.notify_all();
                Ok(())
            }
            State::Paused | State::Closed => Err(Error::new(ErrorKind::DeviceNotAvailable)),
        }
    }

    pub fn pause(&self) {
        self.leave(State::Paused);
    }

    pub fn close(&self) {
        self.leave(State::Closed);
    }

    fn leave(&self, next: State) {
        let mut state = self.state();
        if *state != next && *state != State::Closed {
            *state = next;
            self.changed.notify_all();
            self.device.pause();
        }
    }

    fn state(&self) -> MutexGuard<'_, State> {
        self.state.lock().unwrap_or_else(PoisonError::into_inner)
    }

    fn is_running(&self) -> bool {
        *self.state() == State::Running
    }

    fn waits_until_running(&self) -> bool {
        let state = self
            .changed
            .wait_while(self.state(), |state| *state == State::Paused)
            .unwrap_or_else(PoisonError::into_inner);
        *state == State::Running
    }

    fn restart(&self) -> bool {
        let state = self.state();
        *state != State::Running || self.device.start()
    }

    pub fn run(&self, mut callback: Callback, mut errors: ErrorCallback) {
        let mut samples = vec![0.0; CHUNK_FRAMES * callback.channels()];
        let mut frame = 0;
        while self.waits_until_running() {
            if callback.is_input() {
                frame = 0;
            }
            let first = frame;
            self.pump(&mut callback, &mut samples, &mut frame);
            if !self.is_running() {
                continue;
            }
            thread::sleep(RESTART_PAUSE);
            if frame == first || !self.restart() {
                errors(Error::new(ErrorKind::StreamInvalidated));
                return;
            }
        }
    }

    fn pump(&self, callback: &mut Callback, samples: &mut [f32], frame: &mut i64) {
        let mut clock = Clock::default();
        let mut chunk = 0u32;
        while self.is_running() {
            if chunk.is_multiple_of(CHUNKS_PER_ANCHOR) {
                clock.set(self.device.anchor());
            }
            chunk = chunk.wrapping_add(1);
            let moved = match callback {
                Callback::Input(deliver) => self.capture(&clock, *frame, samples, deliver),
                Callback::Output(fill) => self.render(&clock, *frame, samples, fill),
            };
            match moved {
                None | Some(0) => return,
                Some(moved) => *frame += moved as i64,
            }
        }
    }

    fn capture(
        &self,
        clock: &Clock,
        frame: i64,
        samples: &mut [f32],
        deliver: &mut InputCallback,
    ) -> Option<usize> {
        let moved = self.device.transfer(samples).filter(|moved| *moved > 0)?;
        let now = now_nanos();
        let captured = clock.time_of(frame, now.saturating_sub(CHUNK_NANOS));
        deliver(
            &data(&mut samples[..moved * usize::from(INPUT_CHANNELS)]),
            &InputCallbackInfo::new(InputStreamTimestamp {
                callback: StreamInstant::from_nanos(now),
                capture: StreamInstant::from_nanos(captured),
            }),
        );
        Some(moved)
    }

    fn render(
        &self,
        clock: &Clock,
        frame: i64,
        samples: &mut [f32],
        fill: &mut OutputCallback,
    ) -> Option<usize> {
        let now = now_nanos();
        let queued =
            u64::from(self.device.buffer_frames()) * NANOS_PER_SECOND / u64::from(SAMPLE_RATE);
        let playback = clock.time_of(frame, now + queued).max(now);
        samples.fill(0.0);
        fill(
            &mut data(samples),
            &OutputCallbackInfo::new(OutputStreamTimestamp {
                callback: StreamInstant::from_nanos(now),
                playback: StreamInstant::from_nanos(playback),
            }),
        );
        self.device.transfer(samples)
    }
}

fn data(samples: &mut [f32]) -> Data {
    unsafe {
        Data::from_parts(
            samples.as_mut_ptr().cast(),
            samples.len(),
            SampleFormat::F32,
        )
    }
}

pub fn now_nanos() -> u64 {
    let mut time = libc::timespec {
        tv_sec: 0,
        tv_nsec: 0,
    };
    unsafe { libc::clock_gettime(libc::CLOCK_MONOTONIC, &raw mut time) };
    time.tv_sec as u64 * NANOS_PER_SECOND + time.tv_nsec as u64
}

#[cfg(test)]
mod tests {
    use std::sync::Arc;
    use std::sync::atomic::{AtomicBool, AtomicUsize, Ordering};
    use std::thread::JoinHandle;
    use std::time::Instant;

    use super::*;

    #[derive(Default)]
    struct Fake {
        playing: AtomicBool,
        refuses: AtomicBool,
        fails: AtomicBool,
        starts: AtomicUsize,
    }

    impl Device for Fake {
        fn start(&self) -> bool {
            self.starts.fetch_add(1, Ordering::SeqCst);
            let starts = !self.refuses.load(Ordering::SeqCst);
            self.playing.store(starts, Ordering::SeqCst);
            starts
        }

        fn pause(&self) {
            self.playing.store(false, Ordering::SeqCst);
        }

        fn transfer(&self, samples: &mut [f32]) -> Option<usize> {
            thread::sleep(Duration::from_millis(1));
            if self.fails.load(Ordering::SeqCst) {
                return None;
            }
            let playing = self.playing.load(Ordering::SeqCst);
            Some(if playing { samples.len() } else { 0 })
        }

        fn anchor(&self) -> Option<Anchor> {
            None
        }

        fn buffer_frames(&self) -> u32 {
            2_880
        }
    }

    struct Running {
        worker: Arc<Worker<Fake>>,
        heard: Arc<AtomicUsize>,
        errors: Arc<AtomicUsize>,
        thread: Option<JoinHandle<()>>,
    }

    impl Running {
        fn capture() -> Self {
            Self::start(|heard| {
                Callback::Input(Box::new(move |_, _| {
                    heard.fetch_add(1, Ordering::SeqCst);
                }))
            })
        }

        fn playback() -> Self {
            Self::start(|filled| {
                Callback::Output(Box::new(move |samples, info| {
                    let timestamp = info.timestamp();
                    assert_eq!(samples.len(), CHUNK_FRAMES * usize::from(OUTPUT_CHANNELS));
                    assert!(timestamp.playback > timestamp.callback);
                    filled.fetch_add(1, Ordering::SeqCst);
                }))
            })
        }

        fn start(callback: impl FnOnce(Arc<AtomicUsize>) -> Callback) -> Self {
            let worker = Arc::new(Worker::new(Fake::default()));
            let (heard, errors) = (Arc::default(), Arc::default());
            let (callback, fails) = (callback(Arc::clone(&heard)), Arc::clone(&errors));
            let runner = Arc::clone(&worker);
            let thread = thread::spawn(move || {
                runner.run(
                    callback,
                    Box::new(move |_| {
                        AtomicUsize::fetch_add(&fails, 1, Ordering::SeqCst);
                    }),
                );
            });
            Self {
                worker,
                heard,
                errors,
                thread: Some(thread),
            }
        }

        fn hears_more(&self) {
            let before = self.heard.load(Ordering::SeqCst);
            wait_for(|| self.heard.load(Ordering::SeqCst) > before + 2);
        }

        fn ends(&mut self) {
            wait_for(|| self.thread.as_ref().is_none_or(JoinHandle::is_finished));
            self.thread.take().map(JoinHandle::join);
        }
    }

    impl Drop for Running {
        fn drop(&mut self) {
            self.worker.close();
            self.ends();
        }
    }

    fn wait_for(done: impl Fn() -> bool) {
        let started = Instant::now();
        while !done() {
            assert!(started.elapsed() < Duration::from_secs(5));
            thread::sleep(Duration::from_millis(1));
        }
    }

    #[test]
    fn a_device_that_cannot_start_says_so_at_once() {
        let running = Running::capture();
        running.worker.device.refuses.store(true, Ordering::SeqCst);
        assert!(running.worker.play().is_err());
        running.worker.device.refuses.store(false, Ordering::SeqCst);
        assert!(running.worker.play().is_ok());
        running.hears_more();
        assert_eq!(running.errors.load(Ordering::SeqCst), 0);
    }

    #[test]
    fn pausing_and_playing_again_at_once_keeps_the_audio() {
        let running = Running::capture();
        for _ in 0..50 {
            running.worker.play().expect("a device that starts");
            running.worker.pause();
        }
        assert!(!running.worker.device.playing.load(Ordering::SeqCst));
        running.worker.play().expect("a device that starts");
        running.hears_more();
        running.worker.pause();
        thread::sleep(Duration::from_millis(10));
        assert!(!running.worker.device.playing.load(Ordering::SeqCst));
        assert_eq!(running.errors.load(Ordering::SeqCst), 0);
    }

    #[test]
    fn playback_is_timed_after_what_is_already_queued() {
        let running = Running::playback();
        running.worker.play().expect("a device that starts");
        running.hears_more();
        assert_eq!(running.errors.load(Ordering::SeqCst), 0);
    }

    #[test]
    fn closing_ends_the_thread_without_an_error() {
        let mut running = Running::capture();
        running.worker.play().expect("a device that starts");
        running.hears_more();
        running.worker.close();
        running.ends();
        assert!(running.worker.play().is_err());
        assert!(!running.worker.device.playing.load(Ordering::SeqCst));
        assert_eq!(running.errors.load(Ordering::SeqCst), 0);
    }

    #[test]
    fn a_device_that_dies_is_started_once_more_and_then_reported() {
        let mut running = Running::capture();
        running.worker.play().expect("a device that starts");
        running.hears_more();
        running.worker.device.fails.store(true, Ordering::SeqCst);
        running.ends();
        assert_eq!(running.errors.load(Ordering::SeqCst), 1);
        assert_eq!(running.worker.device.starts.load(Ordering::SeqCst), 2);
    }
}
