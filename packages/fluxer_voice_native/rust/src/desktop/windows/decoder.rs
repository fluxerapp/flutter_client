// SPDX-License-Identifier: AGPL-3.0-or-later

use std::mem::ManuallyDrop;

use windows::Win32::Foundation::{E_FAIL, E_NOTIMPL, RECT};
use windows::Win32::Graphics::Direct3D11::ID3D11Texture2D;
use windows::Win32::Media::MediaFoundation::{
    CLSID_MSH264DecoderMFT, IMFDXGIBuffer, IMFDXGIDeviceManager, IMFSample, IMFTransform,
    MF_E_NOTACCEPTING, MF_E_TRANSFORM_NEED_MORE_INPUT, MF_E_TRANSFORM_STREAM_CHANGE,
    MF_LOW_LATENCY, MF_MT_FRAME_SIZE, MF_MT_MAJOR_TYPE, MF_MT_MINIMUM_DISPLAY_APERTURE,
    MF_MT_SUBTYPE, MF_SA_D3D11_AWARE, MFMediaType_Video, MFT_MESSAGE_NOTIFY_BEGIN_STREAMING,
    MFT_MESSAGE_NOTIFY_START_OF_STREAM, MFT_MESSAGE_SET_D3D_MANAGER, MFT_OUTPUT_DATA_BUFFER,
    MFT_OUTPUT_STREAM_CAN_PROVIDE_SAMPLES, MFT_OUTPUT_STREAM_PROVIDES_SAMPLES, MFVideoArea,
    MFVideoFormat_H264, MFVideoFormat_NV12,
};
use windows::Win32::System::Com::{CLSCTX_INPROC_SERVER, CoCreateInstance};
use windows::core::{Error, Interface, Result};

use super::foundation::{Foundation, pair, split};
use super::gpu::Gpu;

const INITIAL_SIZE: (u32, u32) = (1_920, 1_080);
const FRAME_TIME: i64 = 166_667;

pub struct DecodedTexture {
    pub texture: ID3D11Texture2D,
    pub slice: u32,
    pub visible: RECT,
}

pub struct HardwareDecoder {
    foundation: &'static Foundation,
    transform: IMFTransform,
    _manager: IMFDXGIDeviceManager,
    visible: RECT,
    time: i64,
}

impl HardwareDecoder {
    pub fn open(gpu: &Gpu) -> Result<Self> {
        let foundation = Foundation::get()?;
        let (manager, token) = foundation.device_manager()?;
        unsafe {
            manager.ResetDevice(&gpu.device, token)?;
            let transform: IMFTransform =
                CoCreateInstance(&CLSID_MSH264DecoderMFT, None, CLSCTX_INPROC_SERVER)?;
            let attributes = transform.GetAttributes()?;
            if attributes.GetUINT32(&MF_SA_D3D11_AWARE).unwrap_or(0) == 0 {
                return Err(Error::from(E_NOTIMPL));
            }
            attributes.SetUINT32(&MF_LOW_LATENCY, 1)?;
            transform.ProcessMessage(MFT_MESSAGE_SET_D3D_MANAGER, manager.as_raw() as usize)?;
            let input = foundation.media_type()?;
            input.SetGUID(&MF_MT_MAJOR_TYPE, &MFMediaType_Video)?;
            input.SetGUID(&MF_MT_SUBTYPE, &MFVideoFormat_H264)?;
            input.SetUINT64(&MF_MT_FRAME_SIZE, pair(INITIAL_SIZE.0, INITIAL_SIZE.1))?;
            transform.SetInputType(0, &input, 0)?;
            let mut decoder = Self {
                foundation,
                transform,
                _manager: manager,
                visible: RECT::default(),
                time: 0,
            };
            decoder.choose_output()?;
            decoder
                .transform
                .ProcessMessage(MFT_MESSAGE_NOTIFY_BEGIN_STREAMING, 0)?;
            decoder
                .transform
                .ProcessMessage(MFT_MESSAGE_NOTIFY_START_OF_STREAM, 0)?;
            Ok(decoder)
        }
    }

    pub fn decode(&mut self, access_unit: &[u8]) -> Result<Option<DecodedTexture>> {
        let sample =
            self.foundation
                .sample(access_unit.len(), self.time, FRAME_TIME, |buffer| {
                    buffer.copy_from_slice(access_unit);
                })?;
        self.time += FRAME_TIME;
        let mut latest = None;
        unsafe {
            if let Err(error) = self.transform.ProcessInput(0, &sample, 0) {
                if error.code() != MF_E_NOTACCEPTING {
                    return Err(error);
                }
                latest = self.drain()?;
                self.transform.ProcessInput(0, &sample, 0)?;
            }
        }
        Ok(self.drain()?.or(latest))
    }

    fn drain(&mut self) -> Result<Option<DecodedTexture>> {
        let mut latest = None;
        loop {
            match self.output() {
                Ok(sample) => latest = Some(self.texture(&sample)?),
                Err(error) if error.code() == MF_E_TRANSFORM_NEED_MORE_INPUT => return Ok(latest),
                Err(error) if error.code() == MF_E_TRANSFORM_STREAM_CHANGE => {
                    self.choose_output()?;
                }
                Err(error) => return Err(error),
            }
        }
    }

    fn output(&self) -> Result<IMFSample> {
        unsafe {
            let info = self.transform.GetOutputStreamInfo(0)?;
            let provides = (MFT_OUTPUT_STREAM_PROVIDES_SAMPLES.0
                | MFT_OUTPUT_STREAM_CAN_PROVIDE_SAMPLES.0) as u32;
            let own = if info.dwFlags & provides == 0 {
                Some(self.foundation.empty_sample(info.cbSize)?)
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
            result?;
            sample.ok_or_else(|| Error::from(E_FAIL))
        }
    }

    fn texture(&self, sample: &IMFSample) -> Result<DecodedTexture> {
        unsafe {
            let buffer: IMFDXGIBuffer = sample.GetBufferByIndex(0)?.cast()?;
            let mut texture = std::ptr::null_mut();
            buffer.GetResource(&ID3D11Texture2D::IID, &raw mut texture)?;
            Ok(DecodedTexture {
                texture: ID3D11Texture2D::from_raw(texture),
                slice: buffer.GetSubresourceIndex()?,
                visible: self.visible,
            })
        }
    }

    fn choose_output(&mut self) -> Result<()> {
        unsafe {
            for index in 0.. {
                let kind = self.transform.GetOutputAvailableType(0, index)?;
                if kind.GetGUID(&MF_MT_SUBTYPE)? != MFVideoFormat_NV12 {
                    continue;
                }
                self.transform.SetOutputType(0, &kind, 0)?;
                let (width, height) = split(kind.GetUINT64(&MF_MT_FRAME_SIZE)?);
                self.visible = RECT {
                    left: 0,
                    top: 0,
                    right: width as i32,
                    bottom: height as i32,
                };
                let mut area = MFVideoArea::default();
                let bytes = std::slice::from_raw_parts_mut(
                    (&raw mut area).cast::<u8>(),
                    size_of::<MFVideoArea>(),
                );
                if kind
                    .GetBlob(&MF_MT_MINIMUM_DISPLAY_APERTURE, bytes, None)
                    .is_ok()
                    && area.Area.cx > 0
                    && area.Area.cy > 0
                {
                    let (left, top) =
                        (i32::from(area.OffsetX.value), i32::from(area.OffsetY.value));
                    self.visible = RECT {
                        left,
                        top,
                        right: left + area.Area.cx,
                        bottom: top + area.Area.cy,
                    };
                }
                return Ok(());
            }
        }
        Err(Error::from(E_NOTIMPL))
    }
}
