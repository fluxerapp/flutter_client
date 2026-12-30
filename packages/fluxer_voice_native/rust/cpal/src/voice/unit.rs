// SPDX-License-Identifier: AGPL-3.0-or-later

use std::cell::UnsafeCell;
use std::ffi::c_void;
use std::ptr::{NonNull, null_mut};
use std::sync::OnceLock;
use std::thread;
use std::time::Duration;

use base::{
    Data, Error, ErrorKind, InputCallbackInfo, InputStreamTimestamp, OutputCallbackInfo,
    OutputStreamTimestamp, SampleFormat, StreamInstant,
};
use block2::{DynBlock, RcBlock};
use mach2::mach_time::{mach_timebase_info, mach_timebase_info_data_t};
use objc2_audio_toolbox::{
    AURenderCallback, AURenderCallbackStruct, AUVoiceIOOtherAudioDuckingConfiguration,
    AUVoiceIOOtherAudioDuckingLevel, AUVoiceIOSpeechActivityEvent, AudioComponentDescription,
    AudioComponentFindNext, AudioComponentInstanceDispose, AudioComponentInstanceNew,
    AudioOutputUnitStart, AudioOutputUnitStop, AudioUnit, AudioUnitInitialize, AudioUnitRender,
    AudioUnitRenderActionFlags, AudioUnitSetProperty, AudioUnitUninitialize,
    kAUVoiceIOProperty_MuteOutput, kAUVoiceIOProperty_MutedSpeechActivityEventListener,
    kAUVoiceIOProperty_OtherAudioDuckingConfiguration, kAUVoiceIOProperty_VoiceProcessingEnableAGC,
    kAudioOutputUnitProperty_EnableIO, kAudioOutputUnitProperty_SetInputCallback,
    kAudioUnitManufacturer_Apple, kAudioUnitProperty_MaximumFramesPerSlice,
    kAudioUnitProperty_SetRenderCallback, kAudioUnitProperty_StreamFormat, kAudioUnitScope_Global,
    kAudioUnitScope_Input, kAudioUnitScope_Output, kAudioUnitSubType_VoiceProcessingIO,
    kAudioUnitType_Output,
};
use objc2_core_audio_types::{
    AudioBuffer, AudioBufferList, AudioStreamBasicDescription, AudioTimeStamp,
    kAudioFormatFlagIsFloat, kAudioFormatFlagIsPacked, kAudioFormatLinearPCM,
};

use super::{INPUT_CHANNELS, OUTPUT_CHANNELS, SAMPLE_RATE, duplex, session};

const REMOTE_IO: u32 = u32::from_be_bytes(*b"rioc");
const OUTPUT_ELEMENT: u32 = 0;
const INPUT_ELEMENT: u32 = 1;
const FRAMES_MAX: u32 = 4_096;
const SAMPLE_BYTES: u32 = size_of::<f32>() as u32;
const INITIALIZE_ATTEMPTS: u32 = 5;
const INITIALIZE_PAUSE: Duration = Duration::from_millis(100);

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Mode {
    Playback,
    Raw,
    Voice,
}

impl Mode {
    pub fn captures(self) -> bool {
        self != Self::Playback
    }
}

struct Context {
    unit: AudioUnit,
    captured: UnsafeCell<Vec<f32>>,
    delay: Duration,
}

type SpeechListener = DynBlock<dyn Fn(AUVoiceIOSpeechActivityEvent)>;

pub struct Unit {
    context: Box<Context>,
    muted_speech: RcBlock<dyn Fn(AUVoiceIOSpeechActivityEvent)>,
    mode: Mode,
    hardware_rate: f64,
}

unsafe impl Send for Unit {}

pub fn instant(host_time: u64) -> StreamInstant {
    static TIMEBASE: OnceLock<(u64, u64)> = OnceLock::new();
    let (numerator, denominator) = *TIMEBASE.get_or_init(|| {
        let mut info = mach_timebase_info_data_t { numer: 0, denom: 0 };
        unsafe { mach_timebase_info(&raw mut info) };
        (u64::from(info.numer.max(1)), u64::from(info.denom.max(1)))
    });
    let nanos = u128::from(host_time) * u128::from(numerator) / u128::from(denominator);
    StreamInstant::new(
        (nanos / 1_000_000_000) as u64,
        (nanos % 1_000_000_000) as u32,
    )
}

fn checked(status: i32) -> Result<(), Error> {
    if status == 0 {
        Ok(())
    } else {
        Err(Error::with_message(
            ErrorKind::DeviceNotAvailable,
            format!("audio unit status {status}"),
        ))
    }
}

impl Unit {
    pub fn start(mode: Mode, auto_gain: bool) -> Result<Self, Error> {
        let description = AudioComponentDescription {
            componentType: kAudioUnitType_Output,
            componentSubType: if mode == Mode::Voice {
                kAudioUnitSubType_VoiceProcessingIO
            } else {
                REMOTE_IO
            },
            componentManufacturer: kAudioUnitManufacturer_Apple,
            componentFlags: 0,
            componentFlagsMask: 0,
        };
        let mut unit: AudioUnit = null_mut();
        unsafe {
            let component = AudioComponentFindNext(null_mut(), NonNull::from(&description));
            if component.is_null() {
                return Err(Error::new(ErrorKind::DeviceNotAvailable));
            }
            checked(AudioComponentInstanceNew(
                component,
                NonNull::from(&mut unit),
            ))?;
        }
        let started = Self {
            context: Box::new(Context {
                unit,
                captured: UnsafeCell::new(vec![0.0; FRAMES_MAX as usize]),
                delay: Duration::from_secs_f64(
                    f64::from(session::buffer_frames(SAMPLE_RATE)) / f64::from(SAMPLE_RATE),
                ),
            }),
            muted_speech: RcBlock::new(|event| {
                duplex::deliver_muted_speech(event == AUVoiceIOSpeechActivityEvent::HasStarted);
            }),
            mode,
            hardware_rate: session::sample_rate(),
        };
        started.configure(auto_gain)?;
        started.initialize()?;
        checked(unsafe { AudioOutputUnitStart(unit) })?;
        Ok(started)
    }

    pub fn mode(&self) -> Mode {
        self.mode
    }

    pub fn hardware_rate(&self) -> f64 {
        self.hardware_rate
    }

    pub fn set_muted(&self, muted: bool) {
        if self.mode == Mode::Voice {
            let _ = self.set(
                kAUVoiceIOProperty_MuteOutput,
                kAudioUnitScope_Global,
                INPUT_ELEMENT,
                &u32::from(muted),
            );
        }
    }

    fn set<T>(&self, property: u32, scope: u32, element: u32, value: &T) -> Result<(), Error> {
        checked(unsafe {
            AudioUnitSetProperty(
                self.context.unit,
                property,
                scope,
                element,
                (&raw const *value).cast(),
                size_of::<T>() as u32,
            )
        })
    }

    fn configure(&self, auto_gain: bool) -> Result<(), Error> {
        self.set(
            kAudioUnitProperty_MaximumFramesPerSlice,
            kAudioUnitScope_Global,
            OUTPUT_ELEMENT,
            &FRAMES_MAX,
        )?;
        self.set(
            kAudioUnitProperty_StreamFormat,
            kAudioUnitScope_Input,
            OUTPUT_ELEMENT,
            &format(OUTPUT_CHANNELS),
        )?;
        self.set(
            kAudioUnitProperty_SetRenderCallback,
            kAudioUnitScope_Input,
            OUTPUT_ELEMENT,
            &self.callback(Some(render)),
        )?;
        self.set(
            kAudioOutputUnitProperty_EnableIO,
            kAudioUnitScope_Input,
            INPUT_ELEMENT,
            &u32::from(self.mode.captures()),
        )?;
        if self.mode.captures() {
            self.set(
                kAudioUnitProperty_StreamFormat,
                kAudioUnitScope_Output,
                INPUT_ELEMENT,
                &format(INPUT_CHANNELS),
            )?;
            self.set(
                kAudioOutputUnitProperty_SetInputCallback,
                kAudioUnitScope_Global,
                INPUT_ELEMENT,
                &self.callback(Some(capture)),
            )?;
        }
        if self.mode == Mode::Voice {
            let _ = self.set(
                kAUVoiceIOProperty_VoiceProcessingEnableAGC,
                kAudioUnitScope_Global,
                INPUT_ELEMENT,
                &u32::from(auto_gain),
            );
            let _ = self.set(
                kAUVoiceIOProperty_OtherAudioDuckingConfiguration,
                kAudioUnitScope_Global,
                OUTPUT_ELEMENT,
                &AUVoiceIOOtherAudioDuckingConfiguration {
                    mEnableAdvancedDucking: 0,
                    mDuckingLevel: AUVoiceIOOtherAudioDuckingLevel::Min,
                },
            );
            let listener: *const SpeechListener = &raw const *self.muted_speech;
            let _ = self.set(
                kAUVoiceIOProperty_MutedSpeechActivityEventListener,
                kAudioUnitScope_Global,
                INPUT_ELEMENT,
                &listener,
            );
        }
        Ok(())
    }

    fn callback(&self, run: AURenderCallback) -> AURenderCallbackStruct {
        AURenderCallbackStruct {
            inputProc: run,
            inputProcRefCon: (&raw const *self.context).cast_mut().cast(),
        }
    }

    fn initialize(&self) -> Result<(), Error> {
        let mut outcome = checked(unsafe { AudioUnitInitialize(self.context.unit) });
        for _ in 1..INITIALIZE_ATTEMPTS {
            if outcome.is_ok() || self.mode != Mode::Voice {
                break;
            }
            thread::sleep(INITIALIZE_PAUSE);
            outcome = checked(unsafe { AudioUnitInitialize(self.context.unit) });
        }
        outcome
    }
}

impl Drop for Unit {
    fn drop(&mut self) {
        unsafe {
            AudioOutputUnitStop(self.context.unit);
            AudioUnitUninitialize(self.context.unit);
            AudioComponentInstanceDispose(self.context.unit);
        }
    }
}

fn format(channels: u16) -> AudioStreamBasicDescription {
    let frame_bytes = u32::from(channels) * SAMPLE_BYTES;
    AudioStreamBasicDescription {
        mSampleRate: f64::from(SAMPLE_RATE),
        mFormatID: kAudioFormatLinearPCM,
        mFormatFlags: kAudioFormatFlagIsFloat | kAudioFormatFlagIsPacked,
        mBytesPerPacket: frame_bytes,
        mFramesPerPacket: 1,
        mBytesPerFrame: frame_bytes,
        mChannelsPerFrame: u32::from(channels),
        mBitsPerChannel: SAMPLE_BYTES * 8,
        mReserved: 0,
    }
}

unsafe extern "C-unwind" fn render(
    context: NonNull<c_void>,
    _flags: NonNull<AudioUnitRenderActionFlags>,
    time: NonNull<AudioTimeStamp>,
    _element: u32,
    _frames: u32,
    buffers: *mut AudioBufferList,
) -> i32 {
    if buffers.is_null() {
        return 0;
    }
    let context = unsafe { context.cast::<Context>().as_ref() };
    let buffer = unsafe { (*buffers).mBuffers[0] };
    if buffer.mData.is_null() {
        return 0;
    }
    unsafe { std::ptr::write_bytes(buffer.mData.cast::<u8>(), 0, buffer.mDataByteSize as usize) };
    let samples = buffer.mDataByteSize as usize / size_of::<f32>();
    let mut data = unsafe { Data::from_parts(buffer.mData.cast(), samples, SampleFormat::F32) };
    let callback = instant(unsafe { time.as_ref() }.mHostTime);
    duplex::fill_output(
        &mut data,
        &OutputCallbackInfo::new(OutputStreamTimestamp {
            callback,
            playback: callback + context.delay,
        }),
    );
    0
}

unsafe extern "C-unwind" fn capture(
    context: NonNull<c_void>,
    flags: NonNull<AudioUnitRenderActionFlags>,
    time: NonNull<AudioTimeStamp>,
    element: u32,
    frames: u32,
    _buffers: *mut AudioBufferList,
) -> i32 {
    let context = unsafe { context.cast::<Context>().as_ref() };
    let captured = unsafe { &mut *context.captured.get() };
    let samples = frames as usize * usize::from(INPUT_CHANNELS);
    if samples > captured.len() {
        return 0;
    }
    let mut buffers = AudioBufferList {
        mNumberBuffers: 1,
        mBuffers: [AudioBuffer {
            mNumberChannels: u32::from(INPUT_CHANNELS),
            mDataByteSize: samples as u32 * SAMPLE_BYTES,
            mData: captured.as_mut_ptr().cast(),
        }],
    };
    let status = unsafe {
        AudioUnitRender(
            context.unit,
            flags.as_ptr(),
            time,
            element,
            frames,
            NonNull::from(&mut buffers),
        )
    };
    if status != 0 {
        return status;
    }
    let data =
        unsafe { Data::from_parts(captured.as_mut_ptr().cast(), samples, SampleFormat::F32) };
    let callback = instant(unsafe { time.as_ref() }.mHostTime);
    duplex::deliver_input(
        &data,
        &InputCallbackInfo::new(InputStreamTimestamp {
            callback,
            capture: callback
                .checked_sub(context.delay)
                .unwrap_or(StreamInstant::ZERO),
        }),
    );
    0
}
