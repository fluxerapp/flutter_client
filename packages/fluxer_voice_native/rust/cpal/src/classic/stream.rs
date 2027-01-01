// SPDX-License-Identifier: AGPL-3.0-or-later

use std::sync::{Arc, Mutex, MutexGuard, PoisonError, Weak};
use std::thread::{self, JoinHandle};
use std::time::Duration;

use base::{Error, ErrorKind};

use super::host::{Hooks, hooks};
use super::java::Audio;
use super::worker::{Callback, Device, ErrorCallback, Worker};

const SOURCE_VOICE_COMMUNICATION: i32 = 7;
const URGENT_AUDIO: libc::c_int = -19;
const BUSY_PAUSES: [Duration; 3] = [
    Duration::from_millis(50),
    Duration::from_millis(100),
    Duration::from_millis(150),
];

static CAPTURING: Mutex<Weak<Worker<Audio>>> = Mutex::new(Weak::new());

pub struct ClassicStream {
    worker: Arc<Worker<Audio>>,
    thread: Option<JoinHandle<()>>,
    hooks: Option<&'static Hooks>,
}

impl ClassicStream {
    pub fn open(callback: Callback, errors: ErrorCallback) -> Result<Self, Error> {
        let hooks = hooks().filter(|_| callback.is_input());
        let audio = match hooks {
            Some(hooks) => open_capture((hooks.source)())?,
            None => Audio::open_output()?,
        };
        let session = audio.session();
        let worker = Arc::new(Worker::new(audio));
        let runner = Arc::clone(&worker);
        let thread = thread::Builder::new()
            .name("fluxer-voice-io".to_owned())
            .spawn(move || {
                unsafe { libc::setpriority(libc::PRIO_PROCESS, 0, URGENT_AUDIO) };
                runner.run(callback, errors);
            })
            .map_err(|_| Error::new(ErrorKind::ResourceExhausted))?;
        if let Some(hooks) = hooks {
            *capturing() = Arc::downgrade(&worker);
            (hooks.opened)(session);
        }
        Ok(Self {
            worker,
            thread: Some(thread),
            hooks,
        })
    }

    pub fn play(&self) -> Result<(), Error> {
        self.worker.play()
    }

    pub fn pause(&self) {
        self.worker.pause();
    }

    pub fn buffer_frames(&self) -> u32 {
        self.worker.device.buffer_frames()
    }
}

impl Drop for ClassicStream {
    fn drop(&mut self) {
        self.worker.close();
        if let Some(thread) = self.thread.take() {
            let _ = thread.join();
        }
        if let Some(hooks) = self.hooks
            && capturing().ptr_eq(&Arc::downgrade(&self.worker))
        {
            (hooks.closed)();
        }
    }
}

fn capturing() -> MutexGuard<'static, Weak<Worker<Audio>>> {
    CAPTURING.lock().unwrap_or_else(PoisonError::into_inner)
}

fn open_capture(source: i32) -> Result<Audio, Error> {
    let previous = capturing().upgrade();
    if let Some(previous) = previous {
        previous.close();
        previous.device.release();
    }
    let mut opened = Audio::open_input(source);
    for pause in BUSY_PAUSES {
        if opened.is_ok() {
            break;
        }
        thread::sleep(pause);
        opened = Audio::open_input(source);
    }
    opened.or_else(|_| Audio::open_input(SOURCE_VOICE_COMMUNICATION))
}
