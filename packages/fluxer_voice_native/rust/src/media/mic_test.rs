// SPDX-License-Identifier: AGPL-3.0-or-later

use std::collections::VecDeque;
use std::sync::Arc;
use std::sync::atomic::{AtomicBool, AtomicU32, Ordering};
use std::thread::{self, Thread};
use std::time::Duration;

use fluxer_voice_client_core::dsp::Frame10ms;
use parking_lot::Mutex;

use super::capture::Capture;
use super::hub::AudioHub;
use super::input_meter::InputLevel;
use crate::audio::io::convert::f32_to_i16;
use crate::command::{ConnectionHandle, MicTestSettings};
use crate::event::AudioFault;
use crate::host::capture::FrameWaker;

const POLL: Duration = Duration::from_millis(10);
const MONITOR_DELAY_FRAMES: usize = 90;
const MONITOR_GAIN_MAX: f32 = 4.0;

static NEXT_HANDLE: AtomicU32 = AtomicU32::new(ConnectionHandle::MAX);

struct Shared {
    settings: Mutex<Option<MicTestSettings>>,
    stopped: AtomicBool,
}

pub struct MicTest {
    shared: Arc<Shared>,
    worker: Thread,
}

impl MicTest {
    pub fn start(hub: Arc<AudioHub>, settings: MicTestSettings) -> std::io::Result<Self> {
        let shared = Arc::new(Shared {
            settings: Mutex::new(Some(settings)),
            stopped: AtomicBool::new(false),
        });
        let worker = thread::Builder::new()
            .name("fluxer-voice-mic-test".to_owned())
            .spawn({
                let shared = Arc::clone(&shared);
                move || run(&hub, &shared)
            })?
            .thread()
            .clone();
        Ok(Self { shared, worker })
    }

    pub fn configure(&self, settings: MicTestSettings) {
        *self.shared.settings.lock() = Some(settings);
        self.worker.unpark();
    }
}

impl Drop for MicTest {
    fn drop(&mut self) {
        self.shared.stopped.store(true, Ordering::Release);
        self.worker.unpark();
    }
}

fn run(hub: &AudioHub, shared: &Shared) {
    let connection = NEXT_HANDLE.fetch_sub(1, Ordering::Relaxed);
    let wake: FrameWaker = {
        let worker = thread::current();
        Arc::new(move || worker.unpark())
    };
    hub.attach(connection);
    let mut capture: Option<Capture> = None;
    let mut monitor = Monitor::default();
    let mut level = InputLevel::new(Arc::clone(hub.input_meter()));
    while !shared.stopped.load(Ordering::Acquire) {
        let changed = shared.settings.lock().take();
        if let Some(MicTestSettings {
            mut microphone,
            monitor_gain,
        }) = changed
        {
            microphone.muted = false;
            monitor.gain = monitor_gain;
            if capture.as_ref().is_some_and(|open| !open.fits(&microphone))
                && let Some(stale) = capture.take()
            {
                stale.close(hub);
                monitor.clear();
            }
            match capture.as_mut() {
                Some(capture) => capture.configure(microphone, hub),
                None => {
                    capture = Capture::open(microphone, connection, hub, Arc::clone(&wake));
                    if capture.is_none() {
                        hub.report_fault(AudioFault::Microphone);
                    }
                }
            }
        }
        let canceller = hub.poll();
        if let Some(capture) = capture.as_mut() {
            capture.set_canceller(canceller);
            capture.pull(hub);
            while let Some(frame) = capture.take_frame() {
                level.measure(frame.pcm());
                if let Some((channels, due)) = monitor.delay(&frame) {
                    hub.play_monitor(connection, channels, due);
                }
            }
        }
        thread::park_timeout(POLL);
    }
    level.silence();
    if let Some(capture) = capture {
        capture.close(hub);
    }
    hub.detach(connection);
}

#[derive(Default)]
struct Monitor {
    gain: f32,
    waiting: VecDeque<Vec<i16>>,
    due: Vec<i16>,
}

impl Monitor {
    fn delay(&mut self, frame: &Frame10ms) -> Option<(u8, &[i16])> {
        let gain = if self.gain.is_finite() {
            self.gain.clamp(0.0, MONITOR_GAIN_MAX)
        } else {
            1.0
        };
        let mut samples = std::mem::take(&mut self.due);
        samples.clear();
        samples.extend(frame.pcm().iter().map(|sample| f32_to_i16(sample * gain)));
        self.waiting.push_back(samples);
        if self.waiting.len() <= MONITOR_DELAY_FRAMES {
            return None;
        }
        self.due = self.waiting.pop_front()?;
        Some((u8::try_from(frame.channels()).ok()?, &self.due))
    }

    fn clear(&mut self) {
        self.waiting.clear();
    }
}
