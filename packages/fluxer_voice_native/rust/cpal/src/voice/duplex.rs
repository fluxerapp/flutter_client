// SPDX-License-Identifier: AGPL-3.0-or-later

use std::sync::atomic::{AtomicBool, Ordering};
use std::sync::{Arc, Mutex, MutexGuard, PoisonError, TryLockError};
use std::thread;

use base::{Data, Error, ErrorKind, InputCallbackInfo, OutputCallbackInfo};

use super::session::{self, SessionObserver};
use super::unit::{Mode, Unit};

pub type InputCallback = Box<dyn FnMut(&Data, &InputCallbackInfo) + Send>;
pub type OutputCallback = Box<dyn FnMut(&mut Data, &OutputCallbackInfo) + Send>;
type ErrorCallback = Box<dyn FnMut(Error) + Send>;
type SpeechCallback = Arc<dyn Fn(bool) + Send + Sync>;

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Side {
    Input,
    Output,
}

pub enum Callback {
    Input(InputCallback),
    Output(OutputCallback),
}

struct Registration {
    id: u64,
    playing: bool,
    failed: ErrorCallback,
}

struct Duplex {
    last_id: u64,
    input: Option<Registration>,
    output: Option<Registration>,
    echo_cancellation: bool,
    auto_gain: bool,
    muted: bool,
    unit: Option<Unit>,
    wanted: Option<Mode>,
    observer: Option<SessionObserver>,
}

static DUPLEX: Mutex<Duplex> = Mutex::new(Duplex {
    last_id: 0,
    input: None,
    output: None,
    echo_cancellation: true,
    auto_gain: true,
    muted: false,
    unit: None,
    wanted: None,
    observer: None,
});
static INPUT: Mutex<Option<InputCallback>> = Mutex::new(None);
static OUTPUT: Mutex<Option<OutputCallback>> = Mutex::new(None);
static ACTIVE: AtomicBool = AtomicBool::new(false);
static MUTED_SPEECH: Mutex<Option<SpeechCallback>> = Mutex::new(None);

fn lock<T>(mutex: &Mutex<T>) -> MutexGuard<'_, T> {
    mutex.lock().unwrap_or_else(PoisonError::into_inner)
}

fn with_callback<T>(slot: &Mutex<Option<T>>, run: impl FnOnce(&mut T)) -> bool {
    let mut held = match slot.try_lock() {
        Ok(held) => held,
        Err(TryLockError::Poisoned(held)) => held.into_inner(),
        Err(TryLockError::WouldBlock) => return false,
    };
    held.as_mut().map(run).is_some()
}

pub fn deliver_input(data: &Data, info: &InputCallbackInfo) {
    with_callback(&INPUT, |callback| callback(data, info));
}

pub fn fill_output(data: &mut Data, info: &OutputCallbackInfo) -> bool {
    with_callback(&OUTPUT, |callback| callback(data, info))
}

pub fn is_active() -> bool {
    ACTIVE.load(Ordering::Acquire)
}

pub fn set_processing(echo_cancellation: bool, auto_gain: bool) {
    let mut duplex = lock(&DUPLEX);
    if (duplex.echo_cancellation, duplex.auto_gain) == (echo_cancellation, auto_gain) {
        return;
    }
    duplex.echo_cancellation = echo_cancellation;
    duplex.auto_gain = auto_gain;
    if duplex.unit.is_some() {
        drop(duplex);
        rebuild_later(|duplex| duplex.wanted.is_some_and(Mode::captures));
    }
}

pub fn on_muted_speech(changed: impl Fn(bool) + Send + Sync + 'static) {
    *lock(&MUTED_SPEECH) = Some(Arc::new(changed));
}

pub fn deliver_muted_speech(speaking: bool) {
    let changed = lock(&MUTED_SPEECH).clone();
    if let Some(changed) = changed {
        changed(speaking);
    }
}

pub fn set_muted(muted: bool) {
    let mut duplex = lock(&DUPLEX);
    duplex.muted = muted;
    if let Some(unit) = &duplex.unit {
        unit.set_muted(muted);
    }
}

pub fn register(callback: Callback, failed: ErrorCallback) -> u64 {
    let mut duplex = lock(&DUPLEX);
    duplex.last_id += 1;
    let registration = Registration {
        id: duplex.last_id,
        playing: false,
        failed,
    };
    match callback {
        Callback::Input(callback) => {
            *lock(&INPUT) = Some(callback);
            duplex.input = Some(registration);
        }
        Callback::Output(callback) => {
            *lock(&OUTPUT) = Some(callback);
            duplex.output = Some(registration);
        }
    }
    duplex.last_id
}

pub fn set_playing(side: Side, id: u64, playing: bool) -> Result<(), Error> {
    let mut duplex = lock(&DUPLEX);
    let registration = duplex
        .side(side)
        .as_mut()
        .filter(|registration| registration.id == id)
        .ok_or_else(|| Error::new(ErrorKind::StreamInvalidated))?;
    registration.playing = playing;
    let outcome = duplex.sync(false);
    if outcome.is_err()
        && playing
        && let Some(registration) = duplex.side(side)
    {
        registration.playing = false;
    }
    outcome
}

pub fn unregister(side: Side, id: u64) {
    let mut duplex = lock(&DUPLEX);
    let held = duplex.side(side);
    if held
        .as_ref()
        .is_none_or(|registration| registration.id != id)
    {
        return;
    }
    *held = None;
    let _ = duplex.sync(false);
    match side {
        Side::Input => *lock(&INPUT) = None,
        Side::Output => *lock(&OUTPUT) = None,
    }
}

pub fn route_changed() {
    let rate = session::sample_rate();
    rebuild_later(move |duplex| {
        duplex
            .unit
            .as_ref()
            .is_some_and(|unit| rate > 0.0 && unit.hardware_rate() != rate)
    });
}

pub fn services_reset() {
    thread::spawn(|| {
        let mut duplex = lock(&DUPLEX);
        duplex.unit = None;
        duplex.wanted = None;
        ACTIVE.store(false, Ordering::Release);
        deliver_muted_speech(false);
        for side in [Side::Input, Side::Output] {
            if let Some(registration) = duplex.side(side) {
                (registration.failed)(Error::new(ErrorKind::StreamInvalidated));
            }
        }
    });
}

fn rebuild_later(due: impl FnOnce(&Duplex) -> bool + Send + 'static) {
    thread::spawn(move || {
        let mut duplex = lock(&DUPLEX);
        if !due(&duplex) {
            return;
        }
        if duplex.sync(true).is_err() {
            for side in [Side::Input, Side::Output] {
                if let Some(registration) = duplex.side(side) {
                    (registration.failed)(Error::new(ErrorKind::StreamInvalidated));
                }
            }
        }
    });
}

impl Duplex {
    fn side(&mut self, side: Side) -> &mut Option<Registration> {
        match side {
            Side::Input => &mut self.input,
            Side::Output => &mut self.output,
        }
    }

    fn mode(&self) -> Option<Mode> {
        let playing = |side: &Option<Registration>| side.as_ref().is_some_and(|side| side.playing);
        if playing(&self.input) {
            Some(if self.echo_cancellation {
                Mode::Voice
            } else {
                Mode::Raw
            })
        } else {
            playing(&self.output).then_some(Mode::Playback)
        }
    }

    fn sync(&mut self, force: bool) -> Result<(), Error> {
        let wanted = self.mode();
        if wanted == self.wanted && !force {
            return Ok(());
        }
        self.unit = None;
        self.wanted = None;
        ACTIVE.store(false, Ordering::Release);
        deliver_muted_speech(false);
        let Some(mode) = wanted else {
            self.observer = None;
            return Ok(());
        };
        let unit = match Unit::start(mode, self.auto_gain) {
            Err(_) if mode == Mode::Voice => Unit::start(Mode::Raw, self.auto_gain)?,
            unit => unit?,
        };
        unit.set_muted(self.muted);
        ACTIVE.store(unit.mode() == Mode::Voice, Ordering::Release);
        self.unit = Some(unit);
        self.wanted = wanted;
        if self.observer.is_none() {
            self.observer = Some(SessionObserver::new());
        }
        Ok(())
    }
}
