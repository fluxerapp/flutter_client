// SPDX-License-Identifier: AGPL-3.0-or-later

use std::sync::Arc;
use std::sync::atomic::{AtomicBool, Ordering};
use std::thread::{self, JoinHandle};
use std::time::Duration;

use fluxer_voice_client_core::dave::NativeDaveFactory;
use fluxer_voice_client_core::transport::driver::{
    DriverHandle, HostRuntime, HostUnpark, driver_channel,
};
use fluxer_voice_client_core::{DaveBackendFactory, MediaProtection, Micros, TransportFactory};
use parking_lot::Mutex;
use tokio::sync::mpsc::UnboundedSender;

use super::hub::AudioHub;
use super::pump::{Inputs, MediaCommand, MediaNotice, MediaPlan, Pump, PumpConfig};
use crate::command::ConnectRequest;
use crate::event::EventSink;
use crate::identity::CallIdentity;
#[cfg(not(any(target_os = "android", target_os = "ios")))]
use crate::rt::{PriorityProfile, RealtimePriorityGuard};
use crate::video::VideoSink;

const IDLE_PARK: Duration = Duration::from_millis(20);

struct Wake {
    driver: Mutex<Option<DriverHandle>>,
    idle: HostUnpark,
}

impl Wake {
    fn wake(&self) {
        match self.driver.lock().as_ref() {
            Some(driver) => driver.wake(),
            None => self.idle.unpark(),
        }
    }
}

#[derive(Clone)]
pub struct MediaHandle {
    inputs: Inputs,
    wake: Arc<Wake>,
}

impl MediaHandle {
    pub fn send(&self, command: MediaCommand) {
        let waits = command.can_wait();
        self.inputs.lock().push_back(command);
        if !waits {
            self.wake.wake();
        }
    }
}

pub struct MediaThread {
    handle: MediaHandle,
    stop: Arc<AtomicBool>,
    join: Option<JoinHandle<()>>,
}

impl MediaThread {
    pub fn spawn(
        request: &ConnectRequest,
        notices: UnboundedSender<(u32, MediaNotice)>,
        events: EventSink,
        hub: Arc<AudioHub>,
        video: VideoSink,
    ) -> std::io::Result<Self> {
        let runtime = HostRuntime::new().map_err(std::io::Error::other)?;
        let inputs = Inputs::default();
        let wake = Arc::new(Wake {
            driver: Mutex::new(None),
            idle: runtime.unparker(),
        });
        let stop = Arc::new(AtomicBool::new(false));
        let pump_wake = Arc::clone(&wake);
        let config = PumpConfig {
            connection: request.connection,
            screen_connection: request.screen_connection,
            kind: request.kind,
            screen_encoder: request.screen_encoder,
            inputs: Arc::clone(&inputs),
            notices,
            events,
            hub,
            video,
            wake: Arc::new(move || pump_wake.wake()),
            stop: Arc::clone(&stop),
        };
        let encrypts = !request.stage;
        let saved = request.identity.clone();
        let thread_wake = Arc::clone(&wake);
        let join = thread::Builder::new()
            .name("fluxer-voice-media".to_owned())
            .spawn(move || {
                let identity = encrypts
                    .then(|| CallIdentity::new(saved.as_ref()))
                    .flatten();
                run(config, identity.as_ref(), &thread_wake, &runtime);
            })?;
        Ok(Self {
            handle: MediaHandle { inputs, wake },
            stop,
            join: Some(join),
        })
    }

    pub fn handle(&self) -> MediaHandle {
        self.handle.clone()
    }

    pub fn send(&self, command: MediaCommand) {
        self.handle.send(command);
    }

    pub fn stop(&self) {
        self.stop.store(true, Ordering::Release);
        self.handle.wake.wake();
    }
}

impl Drop for MediaThread {
    fn drop(&mut self) {
        self.stop();
        if let Some(join) = self.join.take() {
            let _ = join.join();
        }
    }
}

#[cfg(target_os = "android")]
fn raise_priority() {
    const URGENT_AUDIO: libc::c_int = -16;
    unsafe { libc::setpriority(libc::PRIO_PROCESS, 0, URGENT_AUDIO) };
}

#[cfg(target_os = "ios")]
fn raise_priority() {
    unsafe {
        libc::pthread_set_qos_class_self_np(libc::qos_class_t::QOS_CLASS_USER_INTERACTIVE, 0);
    }
}

#[cfg(not(any(target_os = "android", target_os = "ios")))]
fn raise_priority() -> Option<RealtimePriorityGuard> {
    RealtimePriorityGuard::acquire(PriorityProfile::Video).ok()
}

fn run(config: PumpConfig, identity: Option<&CallIdentity>, wake: &Wake, runtime: &HostRuntime) {
    let _priority = raise_priority();
    let stop = Arc::clone(&config.stop);
    let mut pump = Pump::new(config);
    if let Some(identity) = identity {
        pump.report_identity(identity);
    }
    while !stop.load(Ordering::Acquire) {
        pump.tick(None, Micros::ZERO);
        match pump.take_plan() {
            Some(plan) => connect(&mut pump, *plan, identity, wake, runtime),
            None => runtime.park(IDLE_PARK),
        }
    }
    pump.release();
}

fn connect(
    pump: &mut Pump,
    plan: MediaPlan,
    identity: Option<&CallIdentity>,
    wake: &Wake,
    runtime: &HostRuntime,
) {
    let factory: Box<dyn DaveBackendFactory> = match plan.config.media_protection() {
        MediaProtection::Transport => Box::new(TransportFactory),
        MediaProtection::Dave => match identity.and_then(CallIdentity::key) {
            Some(key) => Box::new(NativeDaveFactory::new(plan.config.local().identity, key)),
            None => {
                pump.finished();
                return;
            }
        },
    };
    let (handle, inbox) = driver_channel();
    *wake.driver.lock() = Some(handle);
    let _ = runtime.run_hosted(plan.target, plan.config, factory, inbox, pump, None);
    *wake.driver.lock() = None;
    pump.finished();
}
