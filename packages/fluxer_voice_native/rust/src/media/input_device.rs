// SPDX-License-Identifier: AGPL-3.0-or-later

use std::ffi::c_void;
use std::ptr::{NonNull, null};
use std::sync::Arc;
use std::sync::mpsc::{Receiver, Sender, channel};
use std::thread;
use std::time::Duration;

use block2::RcBlock;
use cpal::traits::DeviceTrait;
use objc2_core_audio::{
    AudioObjectAddPropertyListenerBlock, AudioObjectGetPropertyData, AudioObjectHasProperty,
    AudioObjectID, AudioObjectPropertyAddress, AudioObjectPropertyScope,
    AudioObjectPropertySelector, AudioObjectRemovePropertyListenerBlock,
    AudioObjectSetPropertyData, kAudioDevicePropertyBufferFrameSize,
    kAudioDevicePropertyNominalSampleRate, kAudioDevicePropertyVoiceActivityDetectionEnable,
    kAudioDevicePropertyVoiceActivityDetectionState, kAudioHardwarePropertyDefaultInputDevice,
    kAudioHardwarePropertyDevices, kAudioHardwarePropertyTranslateUIDToDevice,
    kAudioObjectPropertyElementMain, kAudioObjectPropertyScopeGlobal,
    kAudioObjectPropertyScopeInput, kAudioObjectSystemObject,
};
use objc2_core_foundation::CFString;
use parking_lot::Mutex;

use super::muted_speech::SpeechReport;
use crate::audio::io::{DeviceDirection, list_devices, resolve_device};
use crate::host::audio::DeviceChoice;

const SYSTEM: AudioObjectID = kAudioObjectSystemObject as AudioObjectID;
const DEFAULT_INPUT: AudioObjectPropertyAddress = address(
    kAudioHardwarePropertyDefaultInputDevice,
    kAudioObjectPropertyScopeGlobal,
);
const DEVICES: AudioObjectPropertyAddress = address(
    kAudioHardwarePropertyDevices,
    kAudioObjectPropertyScopeGlobal,
);
const DEVICE_OF_UID: AudioObjectPropertyAddress = address(
    kAudioHardwarePropertyTranslateUIDToDevice,
    kAudioObjectPropertyScopeGlobal,
);
const BLOCK_FRAMES: AudioObjectPropertyAddress = address(
    kAudioDevicePropertyBufferFrameSize,
    kAudioObjectPropertyScopeGlobal,
);
const SAMPLE_RATE: AudioObjectPropertyAddress = address(
    kAudioDevicePropertyNominalSampleRate,
    kAudioObjectPropertyScopeGlobal,
);
const DETECTION: AudioObjectPropertyAddress = address(
    kAudioDevicePropertyVoiceActivityDetectionEnable,
    kAudioObjectPropertyScopeInput,
);
const VOICE: AudioObjectPropertyAddress = address(
    kAudioDevicePropertyVoiceActivityDetectionState,
    kAudioObjectPropertyScopeInput,
);

const BLOCK_MAX: Duration = Duration::from_millis(20);
const BLOCK_TARGET: Duration = Duration::from_millis(10);

enum Control {
    Follow(Option<DeviceChoice>),
    DevicesChanged,
    Stop,
}

#[derive(Default)]
struct Wanted {
    device: DeviceChoice,
    open: bool,
    worker: Option<Sender<Control>>,
}

pub struct InputDevice {
    report: Arc<SpeechReport>,
    wanted: Mutex<Wanted>,
}

impl InputDevice {
    pub fn new(report: Arc<SpeechReport>) -> Self {
        Self {
            report,
            wanted: Mutex::default(),
        }
    }

    pub fn set_open(&self, open: bool) {
        let mut wanted = self.wanted.lock();
        if wanted.open != open {
            wanted.open = open;
            self.follow(&mut wanted);
        }
    }

    pub fn select(&self, device: &DeviceChoice) {
        let mut wanted = self.wanted.lock();
        if wanted.device != *device {
            wanted.device = device.clone();
            if wanted.open {
                self.follow(&mut wanted);
            }
        }
    }

    fn follow(&self, wanted: &mut Wanted) {
        if wanted.worker.is_none() {
            let (controls, received) = channel();
            let report = Arc::clone(&self.report);
            let changed = controls.clone();
            let worker = thread::Builder::new()
                .name("fluxer-voice-input-device".to_owned())
                .spawn(move || follow(&received, &changed, &report));
            if worker.is_err() {
                return;
            }
            wanted.worker = Some(controls);
        }
        if let Some(worker) = &wanted.worker {
            let device = wanted.open.then(|| wanted.device.clone());
            let _ = worker.send(Control::Follow(device));
        }
    }
}

impl Drop for InputDevice {
    fn drop(&mut self) {
        if let Some(worker) = &self.wanted.get_mut().worker {
            let _ = worker.send(Control::Stop);
        }
    }
}

fn follow(controls: &Receiver<Control>, changed: &Sender<Control>, report: &Arc<SpeechReport>) {
    let mut choice = None;
    let mut devices = None;
    let mut followed: Option<Followed> = None;
    while let Ok(control) = controls.recv() {
        match control {
            Control::Follow(device) => choice = device,
            Control::DevicesChanged => {}
            Control::Stop => return,
        }
        if choice.is_none() {
            devices = None;
        } else if devices.is_none() {
            devices = Some([DEFAULT_INPUT, DEVICES].map(|address| {
                let changed = changed.clone();
                Listener::add(SYSTEM, address, move || {
                    let _ = changed.send(Control::DevicesChanged);
                })
            }));
        }
        let device = choice.as_ref().and_then(input_device);
        if followed.as_ref().map(|followed| followed.device) != device {
            drop(followed.take());
            report.set_speaking(false);
            followed = device.map(|device| Followed {
                device,
                _blocks: keep_blocks_short(device),
                _voice: VoiceDetection::start(device, report),
            });
        }
    }
}

struct Followed {
    device: AudioObjectID,
    _blocks: Option<Listener>,
    _voice: Option<VoiceDetection>,
}

fn keep_blocks_short(device: AudioObjectID) -> Option<Listener> {
    let listener = Listener::add(device, BLOCK_FRAMES, move || shorten_blocks(device));
    shorten_blocks(device);
    listener
}

fn shorten_blocks(device: AudioObjectID) {
    let (Some(frames), Some(rate)) = (
        read::<u32>(device, &BLOCK_FRAMES),
        read::<f64>(device, &SAMPLE_RATE),
    ) else {
        return;
    };
    if f64::from(frames) > rate * BLOCK_MAX.as_secs_f64() {
        write(
            device,
            &BLOCK_FRAMES,
            (rate * BLOCK_TARGET.as_secs_f64()) as u32,
        );
    }
}

struct VoiceDetection {
    device: AudioObjectID,
    _state: Listener,
}

impl VoiceDetection {
    fn start(device: AudioObjectID, report: &Arc<SpeechReport>) -> Option<Self> {
        if !unsafe { AudioObjectHasProperty(device, NonNull::from(&DETECTION)) } {
            return None;
        }
        let report = Arc::clone(report);
        let state = Listener::add(device, VOICE, move || {
            report.set_speaking(read::<u32>(device, &VOICE) == Some(1));
        })?;
        write(device, &DETECTION, 1).then_some(Self {
            device,
            _state: state,
        })
    }
}

impl Drop for VoiceDetection {
    fn drop(&mut self) {
        write(self.device, &DETECTION, 0);
    }
}

type Changed = dyn Fn(u32, NonNull<AudioObjectPropertyAddress>);

struct Listener {
    object: AudioObjectID,
    address: AudioObjectPropertyAddress,
    changed: RcBlock<Changed>,
}

impl Listener {
    fn add(
        object: AudioObjectID,
        address: AudioObjectPropertyAddress,
        changed: impl Fn() + 'static,
    ) -> Option<Self> {
        let changed: RcBlock<Changed> =
            RcBlock::new(move |_: u32, _: NonNull<AudioObjectPropertyAddress>| changed());
        let status = unsafe {
            AudioObjectAddPropertyListenerBlock(
                object,
                NonNull::from(&address),
                None,
                RcBlock::as_ptr(&changed),
            )
        };
        (status == 0).then_some(Self {
            object,
            address,
            changed,
        })
    }
}

impl Drop for Listener {
    fn drop(&mut self) {
        unsafe {
            AudioObjectRemovePropertyListenerBlock(
                self.object,
                NonNull::from(&self.address),
                None,
                RcBlock::as_ptr(&self.changed),
            );
        }
    }
}

const fn address(
    selector: AudioObjectPropertySelector,
    scope: AudioObjectPropertyScope,
) -> AudioObjectPropertyAddress {
    AudioObjectPropertyAddress {
        mSelector: selector,
        mScope: scope,
        mElement: kAudioObjectPropertyElementMain,
    }
}

fn input_device(choice: &DeviceChoice) -> Option<AudioObjectID> {
    let id = if *choice == DeviceChoice::Default {
        None
    } else {
        choice.resolve(&list_devices(DeviceDirection::Input).ok()?)
    };
    let device = resolve_device(DeviceDirection::Input, id.as_deref()).ok()?;
    device_of_uid(device.id().ok()?.id())
}

fn device_of_uid(uid: &str) -> Option<AudioObjectID> {
    let uid = CFString::from_str(uid);
    let uid: *const CFString = &raw const *uid;
    read_with(
        SYSTEM,
        &DEVICE_OF_UID,
        size_of_val(&uid) as u32,
        (&raw const uid).cast(),
    )
    .filter(|device| *device != 0)
}

fn read<T: Copy + Default>(
    object: AudioObjectID,
    address: &AudioObjectPropertyAddress,
) -> Option<T> {
    read_with(object, address, 0, null())
}

fn read_with<T: Copy + Default>(
    object: AudioObjectID,
    address: &AudioObjectPropertyAddress,
    qualifier_bytes: u32,
    qualifier: *const c_void,
) -> Option<T> {
    let mut value = T::default();
    let mut bytes = size_of::<T>() as u32;
    let status = unsafe {
        AudioObjectGetPropertyData(
            object,
            NonNull::from(address),
            qualifier_bytes,
            qualifier,
            NonNull::from(&mut bytes),
            NonNull::from(&mut value).cast(),
        )
    };
    (status == 0 && bytes == size_of::<T>() as u32).then_some(value)
}

fn write(object: AudioObjectID, address: &AudioObjectPropertyAddress, value: u32) -> bool {
    unsafe {
        AudioObjectSetPropertyData(
            object,
            NonNull::from(address),
            0,
            null(),
            size_of::<u32>() as u32,
            NonNull::from(&value).cast(),
        ) == 0
    }
}
