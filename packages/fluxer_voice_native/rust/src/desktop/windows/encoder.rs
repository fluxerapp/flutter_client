// SPDX-License-Identifier: AGPL-3.0-or-later

use std::collections::VecDeque;
use std::mem::ManuallyDrop;
use std::time::{Duration, Instant};

use fluxer_voice_client_core::{TemporalLayer, VideoRtpCodec};
use windows::Win32::Foundation::{E_FAIL, E_NOTIMPL};
use windows::Win32::Media::MediaFoundation::{
    CODECAPI_AVEncCommonLowLatency, CODECAPI_AVEncCommonMeanBitRate,
    CODECAPI_AVEncCommonRateControlMode, CODECAPI_AVEncMPVDefaultBPictureCount,
    CODECAPI_AVEncMPVGOPSize, CODECAPI_AVEncVideoForceKeyFrame, CODECAPI_AVLowLatencyMode,
    ICodecAPI, IMFMediaEventGenerator, IMFSample, IMFTransform, METransformHaveOutput,
    METransformNeedInput, MF_E_NO_EVENTS_AVAILABLE, MF_E_TRANSFORM_NEED_MORE_INPUT,
    MF_E_TRANSFORM_STREAM_CHANGE, MF_EVENT_FLAG_NO_WAIT, MF_MT_AVG_BITRATE, MF_MT_FRAME_RATE,
    MF_MT_FRAME_SIZE, MF_MT_INTERLACE_MODE, MF_MT_MAJOR_TYPE, MF_MT_MPEG_SEQUENCE_HEADER,
    MF_MT_MPEG2_PROFILE, MF_MT_PIXEL_ASPECT_RATIO, MF_MT_SUBTYPE, MF_MT_VIDEO_NOMINAL_RANGE,
    MF_MT_YUV_MATRIX, MF_TRANSFORM_ASYNC, MF_TRANSFORM_ASYNC_UNLOCK, MFMediaType_Video,
    MFNominalRange_16_235, MFSampleExtension_CleanPoint, MFT_CATEGORY_VIDEO_ENCODER, MFT_ENUM_FLAG,
    MFT_ENUM_FLAG_HARDWARE, MFT_ENUM_FLAG_SORTANDFILTER, MFT_MESSAGE_NOTIFY_BEGIN_STREAMING,
    MFT_MESSAGE_NOTIFY_START_OF_STREAM, MFT_OUTPUT_DATA_BUFFER,
    MFT_OUTPUT_STREAM_CAN_PROVIDE_SAMPLES, MFT_OUTPUT_STREAM_PROVIDES_SAMPLES,
    MFT_REGISTER_TYPE_INFO, MFVideoFormat_NV12, MFVideoInterlace_Progressive,
    MFVideoTransferMatrix_BT601, eAVEncCommonRateControlMode_CBR,
};
use windows::Win32::System::Variant::VARIANT;
use windows::core::{Error, GUID, Interface, Result};

use super::super::encoder::{Encoded, Frame, FrameCodec, Shape};
use super::format::{encoder_profile, has_parameters, subtype, with_parameters};
use super::foundation::{Foundation, pair};

const GOP_FRAMES: u32 = 36_000;
const TICKS_PER_MICRO: i64 = 10;
const TICKS_PER_SECOND: i64 = 10_000_000;
const INPUT_TIMEOUT: Duration = Duration::from_millis(500);
const OUTPUT_WAIT: Duration = Duration::from_millis(40);
const POLL: Duration = Duration::from_micros(500);
const FRAMES_PENDING_MAX: usize = 30;
const PROBE_SIZE: (u32, u32) = (1_280, 720);
const PROBE_FRAMERATE: u32 = 30;
const PROBE_BITRATE: u32 = 2_000_000;
const PROBE_FRAMES: u64 = 8;

pub struct HardwareEncoder {
    foundation: &'static Foundation,
    codec: VideoRtpCodec,
    transform: IMFTransform,
    controls: ICodecAPI,
    events: Option<IMFMediaEventGenerator>,
    size: (usize, usize),
    frame_time: i64,
    inputs_wanted: usize,
    outputs_ready: usize,
    captured: VecDeque<u64>,
    lagging: bool,
    header: Vec<u8>,
}

impl HardwareEncoder {
    pub fn open(shape: Shape, bitrate: u32) -> Result<Self> {
        let encoder = Self::open_from(MFT_ENUM_FLAG_HARDWARE, shape, bitrate)?;
        if encoder.forces_keyframes() {
            Ok(encoder)
        } else {
            Err(Error::from(E_NOTIMPL))
        }
    }

    pub fn forces_keyframes(&self) -> bool {
        unsafe {
            self.controls
                .IsSupported(&CODECAPI_AVEncVideoForceKeyFrame)
                .is_ok()
        }
    }

    pub fn open_from(source: MFT_ENUM_FLAG, shape: Shape, bitrate: u32) -> Result<Self> {
        let foundation = Foundation::get()?;
        let output = MFT_REGISTER_TYPE_INFO {
            guidMajorType: MFMediaType_Video,
            guidSubtype: subtype(shape.codec),
        };
        let candidates = foundation.transforms(
            MFT_CATEGORY_VIDEO_ENCODER,
            source | MFT_ENUM_FLAG_SORTANDFILTER,
            None,
            Some(&output),
        )?;
        let mut last = Error::from(E_NOTIMPL);
        for candidate in candidates {
            let opened = unsafe { candidate.ActivateObject() }
                .and_then(|transform| Self::configure(foundation, transform, shape, bitrate));
            match opened {
                Ok(encoder) => return Ok(encoder),
                Err(error) => {
                    let _ = unsafe { candidate.ShutdownObject() };
                    last = error;
                }
            }
        }
        Err(last)
    }

    fn configure(
        foundation: &'static Foundation,
        transform: IMFTransform,
        shape: Shape,
        bitrate: u32,
    ) -> Result<Self> {
        unsafe {
            let attributes = transform.GetAttributes()?;
            let events = if attributes.GetUINT32(&MF_TRANSFORM_ASYNC).unwrap_or(0) == 0 {
                None
            } else {
                attributes.SetUINT32(&MF_TRANSFORM_ASYNC_UNLOCK, 1)?;
                Some(transform.cast()?)
            };
            let controls: ICodecAPI = transform.cast()?;
            let rate = pair(shape.framerate, 1);
            let kind = |subtype: &GUID| {
                let kind = foundation.media_type()?;
                kind.SetGUID(&MF_MT_MAJOR_TYPE, &MFMediaType_Video)?;
                kind.SetGUID(&MF_MT_SUBTYPE, subtype)?;
                kind.SetUINT64(&MF_MT_FRAME_SIZE, pair(shape.width, shape.height))?;
                kind.SetUINT64(&MF_MT_FRAME_RATE, rate)?;
                kind.SetUINT64(&MF_MT_PIXEL_ASPECT_RATIO, pair(1, 1))?;
                kind.SetUINT32(&MF_MT_INTERLACE_MODE, MFVideoInterlace_Progressive.0 as u32)?;
                kind.SetUINT32(&MF_MT_VIDEO_NOMINAL_RANGE, MFNominalRange_16_235.0 as u32)?;
                kind.SetUINT32(&MF_MT_YUV_MATRIX, MFVideoTransferMatrix_BT601.0 as u32)?;
                Ok::<_, Error>(kind)
            };
            let control = |name: &GUID, value: VARIANT| controls.SetValue(name, &raw const value);
            let _ = control(
                &CODECAPI_AVEncCommonRateControlMode,
                VARIANT::from(eAVEncCommonRateControlMode_CBR.0 as u32),
            );
            let _ = control(&CODECAPI_AVEncCommonMeanBitRate, VARIANT::from(bitrate));
            let _ = control(&CODECAPI_AVLowLatencyMode, VARIANT::from(true));
            let _ = control(&CODECAPI_AVEncCommonLowLatency, VARIANT::from(true));
            let _ = control(&CODECAPI_AVEncMPVGOPSize, VARIANT::from(GOP_FRAMES));
            let _ = control(&CODECAPI_AVEncMPVDefaultBPictureCount, VARIANT::from(0_u32));
            let output = kind(&subtype(shape.codec))?;
            output.SetUINT32(&MF_MT_AVG_BITRATE, bitrate)?;
            if let Some(profile) = encoder_profile(shape.codec) {
                output.SetUINT32(&MF_MT_MPEG2_PROFILE, profile)?;
            }
            transform.SetOutputType(0, &output, 0)?;
            transform.SetInputType(0, &kind(&MFVideoFormat_NV12)?, 0)?;
            transform.ProcessMessage(MFT_MESSAGE_NOTIFY_BEGIN_STREAMING, 0)?;
            transform.ProcessMessage(MFT_MESSAGE_NOTIFY_START_OF_STREAM, 0)?;
            let mut encoder = Self {
                foundation,
                codec: shape.codec,
                transform,
                controls,
                events,
                size: (shape.width as usize, shape.height as usize),
                frame_time: TICKS_PER_SECOND / i64::from(shape.framerate.max(1)),
                inputs_wanted: 0,
                outputs_ready: 0,
                captured: VecDeque::new(),
                lagging: false,
                header: Vec::new(),
            };
            encoder.read_header();
            Ok(encoder)
        }
    }

    pub fn set_bitrate(&self, bitrate: u32) {
        let value = VARIANT::from(bitrate);
        let _ = unsafe {
            self.controls
                .SetValue(&CODECAPI_AVEncCommonMeanBitRate, &raw const value)
        };
    }

    pub fn encode(
        &mut self,
        frame: &Frame,
        captured_us: u64,
        keyframe: bool,
    ) -> Result<Vec<Encoded>> {
        let (width, height) = self.size;
        let pixels = width * height;
        let time = i64::try_from(captured_us).unwrap_or(0) * TICKS_PER_MICRO;
        let sample =
            self.foundation
                .sample(pixels + pixels / 2, time, self.frame_time, |buffer| {
                    let (luma, chroma) = buffer.split_at_mut(pixels);
                    luma.copy_from_slice(&frame.y[..pixels]);
                    let (pairs, _) = chroma.as_chunks_mut::<2>();
                    for ((pair, blue), red) in pairs.iter_mut().zip(&frame.u).zip(&frame.v) {
                        *pair = [*blue, *red];
                    }
                })?;
        if keyframe {
            let value = VARIANT::from(1_u32);
            unsafe {
                self.controls
                    .SetValue(&CODECAPI_AVEncVideoForceKeyFrame, &raw const value)?;
            }
        }
        if self.events.is_some() {
            self.encode_async(&sample, captured_us)
        } else {
            unsafe { self.transform.ProcessInput(0, &sample, 0)? };
            self.captured.push_back(captured_us);
            let mut encoded = Vec::new();
            while let Some(output) = self.output()? {
                encoded.push(output);
            }
            Ok(encoded)
        }
    }

    fn encode_async(&mut self, sample: &IMFSample, captured_us: u64) -> Result<Vec<Encoded>> {
        let mut encoded = Vec::new();
        let deadline = Instant::now() + INPUT_TIMEOUT;
        while self.inputs_wanted == 0 {
            self.poll_events()?;
            self.take_ready(&mut encoded)?;
            if self.inputs_wanted == 0 {
                if Instant::now() >= deadline {
                    return Err(Error::from(E_FAIL));
                }
                std::thread::sleep(POLL);
            }
        }
        unsafe { self.transform.ProcessInput(0, sample, 0)? };
        self.inputs_wanted -= 1;
        self.captured.push_back(captured_us);
        self.poll_events()?;
        self.take_ready(&mut encoded)?;
        let deadline = Instant::now() + OUTPUT_WAIT;
        while !self.lagging && !self.captured.is_empty() && Instant::now() < deadline {
            self.poll_events()?;
            if self.outputs_ready == 0 {
                std::thread::sleep(POLL);
            }
            self.take_ready(&mut encoded)?;
        }
        self.lagging = !self.captured.is_empty();
        if self.captured.len() > FRAMES_PENDING_MAX {
            return Err(Error::from(E_FAIL));
        }
        Ok(encoded)
    }

    fn take_ready(&mut self, encoded: &mut Vec<Encoded>) -> Result<()> {
        while self.outputs_ready > 0 {
            self.outputs_ready -= 1;
            if let Some(output) = self.output()? {
                encoded.push(output);
            }
        }
        Ok(())
    }

    fn poll_events(&mut self) -> Result<()> {
        let Some(events) = self.events.as_ref() else {
            return Ok(());
        };
        loop {
            let event = match unsafe { events.GetEvent(MF_EVENT_FLAG_NO_WAIT) } {
                Ok(event) => event,
                Err(error) if error.code() == MF_E_NO_EVENTS_AVAILABLE => return Ok(()),
                Err(error) => return Err(error),
            };
            unsafe {
                event.GetStatus()?.ok()?;
                let kind = event.GetType()?;
                if kind == METransformNeedInput.0 as u32 {
                    self.inputs_wanted += 1;
                } else if kind == METransformHaveOutput.0 as u32 {
                    self.outputs_ready += 1;
                }
            }
        }
    }

    fn output(&mut self) -> Result<Option<Encoded>> {
        unsafe {
            let info = self.transform.GetOutputStreamInfo(0)?;
            let provides = (MFT_OUTPUT_STREAM_PROVIDES_SAMPLES.0
                | MFT_OUTPUT_STREAM_CAN_PROVIDE_SAMPLES.0) as u32;
            let own = if info.dwFlags & provides == 0 {
                let (width, height) = self.size;
                let capacity = info.cbSize.max((width * height * 2) as u32);
                Some(self.foundation.empty_sample(capacity)?)
            } else {
                None
            };
            let mut buffers = [MFT_OUTPUT_DATA_BUFFER {
                pSample: ManuallyDrop::new(own),
                ..Default::default()
            }];
            let mut status = 0;
            let result = self
                .transform
                .ProcessOutput(0, &mut buffers, &raw mut status);
            let [buffer] = buffers;
            let sample = ManuallyDrop::into_inner(buffer.pSample);
            drop(ManuallyDrop::into_inner(buffer.pEvents));
            match result {
                Ok(()) => {}
                Err(error) if error.code() == MF_E_TRANSFORM_NEED_MORE_INPUT => return Ok(None),
                Err(error) if error.code() == MF_E_TRANSFORM_STREAM_CHANGE => {
                    let kind = self.transform.GetOutputAvailableType(0, 0)?;
                    self.transform.SetOutputType(0, &kind, 0)?;
                    self.read_header();
                    return Ok(None);
                }
                Err(error) => return Err(error),
            }
            let sample = sample.ok_or_else(|| Error::from(E_FAIL))?;
            self.encoded(&sample).map(Some)
        }
    }

    fn encoded(&mut self, sample: &IMFSample) -> Result<Encoded> {
        unsafe {
            let keyframe = sample.GetUINT32(&MFSampleExtension_CleanPoint).unwrap_or(0) != 0;
            let buffer = sample.ConvertToContiguousBuffer()?;
            let mut start = std::ptr::null_mut();
            let mut len = 0;
            buffer.Lock(&raw mut start, None, Some(&raw mut len))?;
            let unit = std::slice::from_raw_parts(start, len as usize);
            let data = if keyframe && !has_parameters(self.codec, unit) {
                if self.header.is_empty() {
                    self.read_header();
                }
                with_parameters(self.codec, &self.header, unit)
            } else {
                unit.to_vec()
            };
            buffer.Unlock()?;
            Ok(Encoded {
                data,
                keyframe,
                captured_us: self.captured.pop_front().unwrap_or(0),
                temporal: TemporalLayer::SINGLE,
            })
        }
    }

    fn read_header(&mut self) {
        unsafe {
            let Ok(kind) = self.transform.GetOutputCurrentType(0) else {
                return;
            };
            let Ok(len) = kind.GetBlobSize(&MF_MT_MPEG_SEQUENCE_HEADER) else {
                return;
            };
            let mut header = vec![0; len as usize];
            if kind
                .GetBlob(&MF_MT_MPEG_SEQUENCE_HEADER, &mut header, None)
                .is_ok()
            {
                self.header = header;
            }
        }
    }
}

impl FrameCodec for HardwareEncoder {
    fn is_hardware(&self) -> bool {
        true
    }

    fn set_bitrate(&mut self, bitrate: u32) {
        HardwareEncoder::set_bitrate(self, bitrate);
    }

    fn encode(&mut self, frame: &Frame, captured_us: u64, keyframe: bool) -> Option<Vec<Encoded>> {
        HardwareEncoder::encode(self, frame, captured_us, keyframe).ok()
    }
}

pub fn encodes(codec: VideoRtpCodec) -> bool {
    if encoder_profile(codec).is_none() {
        return false;
    }
    let shape = Shape {
        codec,
        width: PROBE_SIZE.0,
        height: PROBE_SIZE.1,
        framerate: PROBE_FRAMERATE,
        screen: true,
    };
    let Ok(mut encoder) = HardwareEncoder::open(shape, PROBE_BITRATE) else {
        return false;
    };
    let pixels = (PROBE_SIZE.0 * PROBE_SIZE.1) as usize;
    let frame = Frame {
        width: PROBE_SIZE.0,
        height: PROBE_SIZE.1,
        y: vec![16; pixels],
        u: vec![128; pixels / 4],
        v: vec![128; pixels / 4],
        captured_us: 0,
    };
    (0..PROBE_FRAMES).any(|index| {
        encoder
            .encode(&frame, index * 33_333, index == 0)
            .is_ok_and(|encoded| encoded.iter().any(|unit| unit.keyframe))
    })
}
