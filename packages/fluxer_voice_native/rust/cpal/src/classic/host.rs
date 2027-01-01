// SPDX-License-Identifier: AGPL-3.0-or-later

use std::fmt;
use std::sync::OnceLock;
use std::time::Duration;
use std::vec::IntoIter;

use base::traits::{DeviceTrait, HostTrait, StreamTrait};
use base::{
    BufferSize, Data, DeviceDescription, DeviceDescriptionBuilder, DeviceId, Error, ErrorKind,
    FrameCount, HostId, InputCallbackInfo, OutputCallbackInfo, SampleFormat, StreamConfig,
    StreamInstant, SupportedBufferSize, SupportedStreamConfig, SupportedStreamConfigRange,
};

use super::stream::ClassicStream;
use super::worker::{Callback, now_nanos};
use super::{INPUT_CHANNELS, OUTPUT_CHANNELS, SAMPLE_RATE};

const DEVICE_ID: &str = "default";
const DEVICE_NAME: &str = "Default Device";

#[derive(Clone, Copy)]
pub struct Hooks {
    pub source: fn() -> i32,
    pub opened: fn(i32),
    pub closed: fn(),
}

static HOOKS: OnceLock<Hooks> = OnceLock::new();

pub fn install(hooks: Hooks) {
    let _ = HOOKS.set(hooks);
}

pub(super) fn hooks() -> Option<&'static Hooks> {
    HOOKS.get()
}

pub fn is_needed() -> bool {
    static NEEDED: OnceLock<bool> = OnceLock::new();
    *NEEDED.get_or_init(|| {
        let usage = c"AAudioStreamBuilder_setUsage";
        hooks().is_some() && unsafe { libc::dlsym(libc::RTLD_DEFAULT, usage.as_ptr()) }.is_null()
    })
}

pub struct ClassicHost;

#[derive(Debug, Clone, PartialEq, Eq, Hash)]
pub struct ClassicDevice;

impl HostTrait for ClassicHost {
    type Devices = IntoIter<ClassicDevice>;
    type Device = ClassicDevice;

    fn is_available() -> bool {
        is_needed()
    }

    fn devices(&self) -> Result<Self::Devices, Error> {
        Ok(vec![ClassicDevice].into_iter())
    }

    fn default_input_device(&self) -> Option<Self::Device> {
        Some(ClassicDevice)
    }

    fn default_output_device(&self) -> Option<Self::Device> {
        Some(ClassicDevice)
    }
}

impl fmt::Display for ClassicDevice {
    fn fmt(&self, formatter: &mut fmt::Formatter<'_>) -> fmt::Result {
        formatter.write_str(DEVICE_NAME)
    }
}

fn config(channels: u16) -> SupportedStreamConfigRange {
    SupportedStreamConfigRange::new(
        channels,
        SAMPLE_RATE,
        SAMPLE_RATE,
        SupportedBufferSize::Unknown,
        SampleFormat::F32,
    )
}

fn check(config: &StreamConfig, format: SampleFormat, channels: u16) -> Result<(), Error> {
    let fits = format == SampleFormat::F32
        && config.sample_rate == SAMPLE_RATE
        && config.channels == channels
        && config.buffer_size == BufferSize::Default;
    if fits {
        Ok(())
    } else {
        Err(Error::new(ErrorKind::UnsupportedConfig))
    }
}

impl DeviceTrait for ClassicDevice {
    type SupportedInputConfigs = IntoIter<SupportedStreamConfigRange>;
    type SupportedOutputConfigs = IntoIter<SupportedStreamConfigRange>;
    type Stream = ClassicStream;

    fn description(&self) -> Result<DeviceDescription, Error> {
        Ok(DeviceDescriptionBuilder::new(DEVICE_NAME).build())
    }

    fn id(&self) -> Result<DeviceId, Error> {
        Ok(DeviceId::new(HostId::Custom, DEVICE_ID))
    }

    fn supported_input_configs(&self) -> Result<Self::SupportedInputConfigs, Error> {
        Ok(vec![config(INPUT_CHANNELS)].into_iter())
    }

    fn supported_output_configs(&self) -> Result<Self::SupportedOutputConfigs, Error> {
        Ok(vec![config(OUTPUT_CHANNELS)].into_iter())
    }

    fn default_input_config(&self) -> Result<SupportedStreamConfig, Error> {
        Ok(config(INPUT_CHANNELS).with_sample_rate(SAMPLE_RATE))
    }

    fn default_output_config(&self) -> Result<SupportedStreamConfig, Error> {
        Ok(config(OUTPUT_CHANNELS).with_sample_rate(SAMPLE_RATE))
    }

    fn build_input_stream_raw<D, E>(
        &self,
        config: StreamConfig,
        sample_format: SampleFormat,
        data_callback: D,
        error_callback: E,
        _timeout: Option<Duration>,
    ) -> Result<Self::Stream, Error>
    where
        D: FnMut(&Data, &InputCallbackInfo) + Send + 'static,
        E: FnMut(Error) + Send + 'static,
    {
        check(&config, sample_format, INPUT_CHANNELS)?;
        ClassicStream::open(
            Callback::Input(Box::new(data_callback)),
            Box::new(error_callback),
        )
    }

    fn build_output_stream_raw<D, E>(
        &self,
        config: StreamConfig,
        sample_format: SampleFormat,
        data_callback: D,
        error_callback: E,
        _timeout: Option<Duration>,
    ) -> Result<Self::Stream, Error>
    where
        D: FnMut(&mut Data, &OutputCallbackInfo) + Send + 'static,
        E: FnMut(Error) + Send + 'static,
    {
        check(&config, sample_format, OUTPUT_CHANNELS)?;
        ClassicStream::open(
            Callback::Output(Box::new(data_callback)),
            Box::new(error_callback),
        )
    }
}

impl StreamTrait for ClassicStream {
    fn play(&self) -> Result<(), Error> {
        self.play()
    }

    fn pause(&self) -> Result<(), Error> {
        self.pause();
        Ok(())
    }

    fn now(&self) -> StreamInstant {
        StreamInstant::from_nanos(now_nanos())
    }

    fn buffer_size(&self) -> Result<FrameCount, Error> {
        Ok(self.buffer_frames())
    }
}
