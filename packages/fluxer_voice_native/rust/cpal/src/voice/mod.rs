// SPDX-License-Identifier: AGPL-3.0-or-later

mod duplex;
mod session;
mod unit;

use std::fmt;
use std::time::Duration;
use std::vec::IntoIter;

use base::traits::{DeviceTrait, HostTrait, StreamTrait};
use base::{
    BufferSize, Data, DeviceDescription, DeviceDescriptionBuilder, DeviceId, Error, ErrorKind,
    FrameCount, HostId, InputCallbackInfo, OutputCallbackInfo, SampleFormat, StreamConfig,
    StreamInstant, SupportedBufferSize, SupportedStreamConfig, SupportedStreamConfigRange,
};

use duplex::{Callback, Side};

pub use duplex::{is_active, on_muted_speech, set_muted, set_processing};

const SAMPLE_RATE: u32 = 48_000;
const INPUT_CHANNELS: u16 = 1;
const OUTPUT_CHANNELS: u16 = 2;
const DEVICE_ID: &str = "default";
const DEVICE_NAME: &str = "Default Device";

pub struct VoiceHost;

#[derive(Debug, Clone, PartialEq, Eq, Hash)]
pub struct VoiceDevice;

pub struct VoiceStream {
    side: Side,
    id: u64,
}

impl HostTrait for VoiceHost {
    type Devices = IntoIter<VoiceDevice>;
    type Device = VoiceDevice;

    fn is_available() -> bool {
        true
    }

    fn devices(&self) -> Result<Self::Devices, Error> {
        Ok(vec![VoiceDevice].into_iter())
    }

    fn default_input_device(&self) -> Option<Self::Device> {
        session::has_input().then_some(VoiceDevice)
    }

    fn default_output_device(&self) -> Option<Self::Device> {
        Some(VoiceDevice)
    }
}

impl fmt::Display for VoiceDevice {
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

impl DeviceTrait for VoiceDevice {
    type SupportedInputConfigs = IntoIter<SupportedStreamConfigRange>;
    type SupportedOutputConfigs = IntoIter<SupportedStreamConfigRange>;
    type Stream = VoiceStream;

    fn description(&self) -> Result<DeviceDescription, Error> {
        Ok(DeviceDescriptionBuilder::new(DEVICE_NAME).build())
    }

    fn id(&self) -> Result<DeviceId, Error> {
        Ok(DeviceId::new(HostId::Custom, DEVICE_ID))
    }

    fn supported_input_configs(&self) -> Result<Self::SupportedInputConfigs, Error> {
        let configs = if session::has_input() {
            vec![config(INPUT_CHANNELS)]
        } else {
            Vec::new()
        };
        Ok(configs.into_iter())
    }

    fn supported_output_configs(&self) -> Result<Self::SupportedOutputConfigs, Error> {
        Ok(vec![config(OUTPUT_CHANNELS)].into_iter())
    }

    fn default_input_config(&self) -> Result<SupportedStreamConfig, Error> {
        if session::has_input() {
            Ok(config(INPUT_CHANNELS).with_sample_rate(SAMPLE_RATE))
        } else {
            Err(Error::new(ErrorKind::UnsupportedConfig))
        }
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
        Ok(VoiceStream {
            side: Side::Input,
            id: duplex::register(
                Callback::Input(Box::new(data_callback)),
                Box::new(error_callback),
            ),
        })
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
        Ok(VoiceStream {
            side: Side::Output,
            id: duplex::register(
                Callback::Output(Box::new(data_callback)),
                Box::new(error_callback),
            ),
        })
    }
}

impl StreamTrait for VoiceStream {
    fn play(&self) -> Result<(), Error> {
        duplex::set_playing(self.side, self.id, true)
    }

    fn pause(&self) -> Result<(), Error> {
        duplex::set_playing(self.side, self.id, false)
    }

    fn now(&self) -> StreamInstant {
        unit::instant(unsafe { mach2::mach_time::mach_absolute_time() })
    }

    fn buffer_size(&self) -> Result<FrameCount, Error> {
        Ok(session::buffer_frames(SAMPLE_RATE))
    }
}

impl Drop for VoiceStream {
    fn drop(&mut self) {
        duplex::unregister(self.side, self.id);
    }
}
