// SPDX-License-Identifier: AGPL-3.0-or-later

use std::ffi::c_void;
use std::mem::ManuallyDrop;
use std::sync::Arc;
use std::time::{Duration, Instant};

use windows::Win32::Foundation::{E_FAIL, HANDLE, HMODULE, RECT, S_OK};
use windows::Win32::Graphics::Direct3D::{D3D_DRIVER_TYPE_HARDWARE, D3D_DRIVER_TYPE_UNKNOWN};
use windows::Win32::Graphics::Direct3D11::{
    D3D11_BIND_RENDER_TARGET, D3D11_BIND_SHADER_RESOURCE, D3D11_CREATE_DEVICE_BGRA_SUPPORT,
    D3D11_CREATE_DEVICE_VIDEO_SUPPORT, D3D11_DECODER_PROFILE_H264_VLD_NOFGT, D3D11_QUERY_DESC,
    D3D11_QUERY_EVENT, D3D11_RESOURCE_MISC_SHARED, D3D11_SDK_VERSION, D3D11_TEX2D_VPIV,
    D3D11_TEX2D_VPOV, D3D11_TEXTURE2D_DESC, D3D11_USAGE_DEFAULT,
    D3D11_VIDEO_FRAME_FORMAT_PROGRESSIVE, D3D11_VIDEO_PROCESSOR_COLOR_SPACE,
    D3D11_VIDEO_PROCESSOR_CONTENT_DESC, D3D11_VIDEO_PROCESSOR_INPUT_VIEW_DESC,
    D3D11_VIDEO_PROCESSOR_INPUT_VIEW_DESC_0, D3D11_VIDEO_PROCESSOR_OUTPUT_VIEW_DESC,
    D3D11_VIDEO_PROCESSOR_OUTPUT_VIEW_DESC_0, D3D11_VIDEO_PROCESSOR_STREAM,
    D3D11_VIDEO_USAGE_OPTIMAL_SPEED, D3D11_VPIV_DIMENSION_TEXTURE2D,
    D3D11_VPOV_DIMENSION_TEXTURE2D, D3D11CreateDevice, ID3D11Device, ID3D11DeviceContext,
    ID3D11Multithread, ID3D11Query, ID3D11Texture2D, ID3D11VideoContext, ID3D11VideoDevice,
    ID3D11VideoProcessor, ID3D11VideoProcessorEnumerator,
};
use windows::Win32::Graphics::Dxgi::Common::{
    DXGI_FORMAT_B8G8R8A8_UNORM, DXGI_FORMAT_NV12, DXGI_RATIONAL, DXGI_SAMPLE_DESC,
};
use windows::Win32::Graphics::Dxgi::{IDXGIAdapter, IDXGIResource};
use windows::core::{Error, Interface, Result};

use super::super::colour::Colour;
use super::Agile;

const TEXTURES: usize = 4;
const PIXEL_BYTES: u32 = 4;
const FINISH_TIMEOUT: Duration = Duration::from_secs(2);
const FINISH_POLL: Duration = Duration::from_micros(200);
const MATRIX_709: u32 = 1 << 2;
const RANGE_LIMITED: u32 = 1 << 4;
const RANGE_FULL: u32 = 2 << 4;

#[derive(Clone)]
pub struct Adapter(Option<Arc<Agile<IDXGIAdapter>>>);

impl Adapter {
    pub unsafe fn borrow(adapter: *mut c_void) -> Self {
        let adapter = unsafe { IDXGIAdapter::from_raw_borrowed(&adapter) };
        Self(adapter.map(|adapter| Arc::new(Agile(adapter.clone()))))
    }
}

pub struct SharedTexture {
    texture: Agile<ID3D11Texture2D>,
    handle: isize,
    pub width: u32,
    pub height: u32,
}

impl SharedTexture {
    pub fn handle(&self) -> *mut c_void {
        self.handle as *mut c_void
    }
}

struct Converter {
    source: (u32, u32),
    target: (u32, u32),
    enumerator: ID3D11VideoProcessorEnumerator,
    processor: ID3D11VideoProcessor,
}

pub struct Source<'a> {
    pub texture: &'a ID3D11Texture2D,
    pub slice: u32,
    pub visible: RECT,
    pub colour: Colour,
}

pub struct Gpu {
    pub device: ID3D11Device,
    context: ID3D11DeviceContext,
    video_device: ID3D11VideoDevice,
    video_context: ID3D11VideoContext,
    done: ID3D11Query,
    converter: Option<Converter>,
    textures: Vec<Arc<SharedTexture>>,
    next: usize,
}

impl Gpu {
    pub fn open(adapter: &Adapter) -> Result<Self> {
        let adapter = adapter.0.as_ref().map(|adapter| &adapter.0);
        let mut device = None;
        let mut context = None;
        unsafe {
            D3D11CreateDevice(
                adapter,
                if adapter.is_some() {
                    D3D_DRIVER_TYPE_UNKNOWN
                } else {
                    D3D_DRIVER_TYPE_HARDWARE
                },
                HMODULE::default(),
                D3D11_CREATE_DEVICE_BGRA_SUPPORT | D3D11_CREATE_DEVICE_VIDEO_SUPPORT,
                None,
                D3D11_SDK_VERSION,
                Some(&raw mut device),
                None,
                Some(&raw mut context),
            )?;
        }
        let device: ID3D11Device = device.ok_or_else(|| Error::from(E_FAIL))?;
        let context: ID3D11DeviceContext = context.ok_or_else(|| Error::from(E_FAIL))?;
        let _ = unsafe {
            device
                .cast::<ID3D11Multithread>()?
                .SetMultithreadProtected(true)
        };
        let mut done = None;
        let event = D3D11_QUERY_DESC {
            Query: D3D11_QUERY_EVENT,
            MiscFlags: 0,
        };
        unsafe { device.CreateQuery(&raw const event, Some(&raw mut done))? };
        Ok(Self {
            video_device: device.cast()?,
            video_context: context.cast()?,
            done: done.ok_or_else(|| Error::from(E_FAIL))?,
            device,
            context,
            converter: None,
            textures: Vec::new(),
            next: 0,
        })
    }

    pub fn decodes_h264(&self) -> bool {
        unsafe {
            self.video_device
                .CheckVideoDecoderFormat(&D3D11_DECODER_PROFILE_H264_VLD_NOFGT, DXGI_FORMAT_NV12)
                .is_ok_and(|supported| supported.as_bool())
        }
    }

    pub fn draw(&mut self, source: &Source<'_>) -> Result<Arc<SharedTexture>> {
        let size = (
            (source.visible.right - source.visible.left) as u32,
            (source.visible.bottom - source.visible.top) as u32,
        );
        let target = self.target(size)?;
        let mut description = D3D11_TEXTURE2D_DESC::default();
        unsafe { source.texture.GetDesc(&raw mut description) };
        self.prepare((description.Width, description.Height), size)?;
        let converter = self.converter.as_ref().ok_or_else(|| Error::from(E_FAIL))?;
        let input = D3D11_VIDEO_PROCESSOR_INPUT_VIEW_DESC {
            FourCC: 0,
            ViewDimension: D3D11_VPIV_DIMENSION_TEXTURE2D,
            Anonymous: D3D11_VIDEO_PROCESSOR_INPUT_VIEW_DESC_0 {
                Texture2D: D3D11_TEX2D_VPIV {
                    MipSlice: 0,
                    ArraySlice: source.slice,
                },
            },
        };
        let output = D3D11_VIDEO_PROCESSOR_OUTPUT_VIEW_DESC {
            ViewDimension: D3D11_VPOV_DIMENSION_TEXTURE2D,
            Anonymous: D3D11_VIDEO_PROCESSOR_OUTPUT_VIEW_DESC_0 {
                Texture2D: D3D11_TEX2D_VPOV { MipSlice: 0 },
            },
        };
        let mut input_view = None;
        let mut output_view = None;
        unsafe {
            self.video_device.CreateVideoProcessorInputView(
                source.texture,
                &converter.enumerator,
                &raw const input,
                Some(&raw mut input_view),
            )?;
            self.video_device.CreateVideoProcessorOutputView(
                &target.texture.0,
                &converter.enumerator,
                &raw const output,
                Some(&raw mut output_view),
            )?;
            let matrix = if source.colour.is_709(size.1 as usize) {
                MATRIX_709
            } else {
                0
            };
            let range = if source.colour.is_full_range() {
                RANGE_FULL
            } else {
                RANGE_LIMITED
            };
            let video = &self.video_context;
            let processor = &converter.processor;
            video.VideoProcessorSetStreamColorSpace(
                processor,
                0,
                &D3D11_VIDEO_PROCESSOR_COLOR_SPACE {
                    _bitfield: matrix | range,
                },
            );
            video.VideoProcessorSetOutputColorSpace(
                processor,
                &D3D11_VIDEO_PROCESSOR_COLOR_SPACE { _bitfield: 0 },
            );
            video.VideoProcessorSetStreamSourceRect(
                processor,
                0,
                true,
                Some(&raw const source.visible),
            );
            let output_view = output_view.ok_or_else(|| Error::from(E_FAIL))?;
            let mut stream = D3D11_VIDEO_PROCESSOR_STREAM {
                Enable: true.into(),
                pInputSurface: ManuallyDrop::new(input_view),
                ..Default::default()
            };
            let drawn =
                video.VideoProcessorBlt(processor, &output_view, 0, std::slice::from_ref(&stream));
            ManuallyDrop::drop(&mut stream.pInputSurface);
            drawn?;
        }
        self.finish()?;
        Ok(target)
    }

    pub fn upload(&mut self, pixels: &[u8], width: u32, height: u32) -> Result<Arc<SharedTexture>> {
        let target = self.target((width, height))?;
        unsafe {
            self.context.UpdateSubresource(
                &target.texture.0,
                0,
                None,
                pixels.as_ptr().cast(),
                width * PIXEL_BYTES,
                0,
            );
        }
        self.finish()?;
        Ok(target)
    }

    fn finish(&self) -> Result<()> {
        unsafe {
            self.context.End(&self.done);
            self.context.Flush();
            let deadline = Instant::now() + FINISH_TIMEOUT;
            while (Interface::vtable(&self.context).GetData)(
                Interface::as_raw(&self.context),
                Interface::as_raw(&self.done),
                std::ptr::null_mut(),
                0,
                0,
            ) != S_OK
            {
                self.device.GetDeviceRemovedReason()?;
                if Instant::now() >= deadline {
                    return Err(Error::from(E_FAIL));
                }
                std::thread::sleep(FINISH_POLL);
            }
        }
        Ok(())
    }

    fn prepare(&mut self, source: (u32, u32), target: (u32, u32)) -> Result<()> {
        if self
            .converter
            .as_ref()
            .is_some_and(|converter| converter.source == source && converter.target == target)
        {
            return Ok(());
        }
        let rate = DXGI_RATIONAL {
            Numerator: 60,
            Denominator: 1,
        };
        let content = D3D11_VIDEO_PROCESSOR_CONTENT_DESC {
            InputFrameFormat: D3D11_VIDEO_FRAME_FORMAT_PROGRESSIVE,
            InputFrameRate: rate,
            InputWidth: source.0,
            InputHeight: source.1,
            OutputFrameRate: rate,
            OutputWidth: target.0,
            OutputHeight: target.1,
            Usage: D3D11_VIDEO_USAGE_OPTIMAL_SPEED,
        };
        unsafe {
            let enumerator = self
                .video_device
                .CreateVideoProcessorEnumerator(&raw const content)?;
            let processor = self.video_device.CreateVideoProcessor(&enumerator, 0)?;
            self.video_context.VideoProcessorSetStreamFrameFormat(
                &processor,
                0,
                D3D11_VIDEO_FRAME_FORMAT_PROGRESSIVE,
            );
            self.video_context
                .VideoProcessorSetStreamAutoProcessingMode(&processor, 0, false);
            self.converter = Some(Converter {
                source,
                target,
                enumerator,
                processor,
            });
        }
        Ok(())
    }

    fn target(&mut self, (width, height): (u32, u32)) -> Result<Arc<SharedTexture>> {
        if self
            .textures
            .first()
            .is_none_or(|texture| (texture.width, texture.height) != (width, height))
        {
            self.textures = (0..TEXTURES)
                .map(|_| self.shared_texture(width, height).map(Arc::new))
                .collect::<Result<_>>()?;
        }
        for _ in 0..TEXTURES {
            self.next = (self.next + 1) % TEXTURES;
            let texture = &self.textures[self.next];
            if Arc::strong_count(texture) == 1 {
                return Ok(Arc::clone(texture));
            }
        }
        Err(Error::from(E_FAIL))
    }

    fn shared_texture(&self, width: u32, height: u32) -> Result<SharedTexture> {
        let description = D3D11_TEXTURE2D_DESC {
            Width: width,
            Height: height,
            MipLevels: 1,
            ArraySize: 1,
            Format: DXGI_FORMAT_B8G8R8A8_UNORM,
            SampleDesc: DXGI_SAMPLE_DESC {
                Count: 1,
                Quality: 0,
            },
            Usage: D3D11_USAGE_DEFAULT,
            BindFlags: (D3D11_BIND_RENDER_TARGET.0 | D3D11_BIND_SHADER_RESOURCE.0) as u32,
            CPUAccessFlags: 0,
            MiscFlags: D3D11_RESOURCE_MISC_SHARED.0 as u32,
        };
        let mut texture = None;
        unsafe {
            self.device
                .CreateTexture2D(&raw const description, None, Some(&raw mut texture))?;
        }
        let texture: ID3D11Texture2D = texture.ok_or_else(|| Error::from(E_FAIL))?;
        let handle: HANDLE = unsafe { texture.cast::<IDXGIResource>()?.GetSharedHandle()? };
        Ok(SharedTexture {
            texture: Agile(texture),
            handle: handle.0 as isize,
            width,
            height,
        })
    }

    #[cfg(test)]
    pub fn context(&self) -> &ID3D11DeviceContext {
        &self.context
    }
}

impl SharedTexture {
    #[cfg(test)]
    pub fn texture(&self) -> &ID3D11Texture2D {
        &self.texture.0
    }
}
