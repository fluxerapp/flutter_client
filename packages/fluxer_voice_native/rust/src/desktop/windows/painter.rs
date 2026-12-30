// SPDX-License-Identifier: AGPL-3.0-or-later

use std::sync::{Arc, OnceLock};

use fluxer_voice_client_core::VideoRtpCodec;
use parking_lot::Mutex;
use windows::core::Result;

use super::super::attempts::HardwareAttempts;
use super::super::colour::Colour;
use super::decoder::HardwareDecoder;
use super::gpu::{Adapter, Gpu, SharedTexture, Source};

#[derive(Default)]
struct Textures {
    ready: Option<Arc<SharedTexture>>,
    front: Option<Arc<SharedTexture>>,
}

pub struct Screen {
    adapter: Adapter,
    textures: Mutex<Textures>,
}

impl Screen {
    pub fn open(adapter: Adapter) -> Option<Arc<Self>> {
        static SUPPORTED: OnceLock<bool> = OnceLock::new();
        let supported = *SUPPORTED.get_or_init(|| Gpu::open(&adapter).is_ok());
        supported.then(|| {
            Arc::new(Self {
                adapter,
                textures: Mutex::new(Textures::default()),
            })
        })
    }

    pub fn front<T>(&self, read: impl FnOnce(&SharedTexture) -> T) -> Option<T> {
        let mut textures = self.textures.lock();
        if textures.ready.is_some() {
            textures.front = textures.ready.take();
        }
        textures.front.as_deref().map(read)
    }

    fn show(&self, texture: Arc<SharedTexture>) {
        self.textures.lock().ready = Some(texture);
    }
}

pub struct Painter {
    screen: Arc<Screen>,
    gpu: Option<Gpu>,
    decoder: Option<(VideoRtpCodec, HardwareDecoder)>,
    attempts: HardwareAttempts,
    any_decoder: bool,
}

impl Painter {
    pub fn new(screen: Arc<Screen>) -> Self {
        Self {
            screen,
            gpu: None,
            decoder: None,
            attempts: HardwareAttempts::default(),
            any_decoder: false,
        }
    }

    pub fn uses_hardware(&self, codec: VideoRtpCodec, keyframe: bool) -> bool {
        self.decoder
            .as_ref()
            .is_some_and(|(open, _)| *open == codec)
            || keyframe && self.attempts.allow(codec)
    }

    pub fn decode(
        &mut self,
        codec: VideoRtpCodec,
        access_unit: &[u8],
        colour: Colour,
    ) -> Result<Option<(u32, u32)>> {
        let decoded = self.try_decode(codec, access_unit, colour);
        if decoded.is_ok() {
            self.attempts.succeeded(codec);
        } else {
            self.attempts.failed(codec);
            self.decoder = None;
            self.gpu = None;
        }
        decoded
    }

    fn try_decode(
        &mut self,
        codec: VideoRtpCodec,
        access_unit: &[u8],
        colour: Colour,
    ) -> Result<Option<(u32, u32)>> {
        let gpu = gpu(&mut self.gpu, &self.screen)?;
        let decoder = match &mut self.decoder {
            Some((open, decoder)) if *open == codec => decoder,
            slot => {
                if !self.any_decoder && !gpu.decodes(codec) {
                    self.attempts.refuse(codec);
                    return Err(windows::Win32::Foundation::E_NOTIMPL.into());
                }
                *slot = None;
                &mut slot.insert((codec, HardwareDecoder::open(gpu, codec)?)).1
            }
        };
        let Some(decoded) = decoder.decode(access_unit)? else {
            return Ok(None);
        };
        let texture = gpu.draw(&Source {
            texture: &decoded.texture,
            slice: decoded.slice,
            visible: decoded.visible,
            colour: if codec == VideoRtpCodec::H264 {
                colour
            } else {
                decoded.colour
            },
        })?;
        let size = (texture.width, texture.height);
        self.screen.show(texture);
        Ok(Some(size))
    }

    pub fn upload(&mut self, pixels: &[u8], width: u32, height: u32) -> Result<()> {
        let uploaded =
            gpu(&mut self.gpu, &self.screen).and_then(|gpu| gpu.upload(pixels, width, height));
        match uploaded {
            Ok(texture) => {
                self.screen.show(texture);
                Ok(())
            }
            Err(error) => {
                self.gpu = None;
                Err(error)
            }
        }
    }

    #[cfg(test)]
    pub fn with_any_decoder(screen: Arc<Screen>) -> Self {
        Self {
            any_decoder: true,
            ..Self::new(screen)
        }
    }
}

fn gpu<'a>(gpu: &'a mut Option<Gpu>, screen: &Screen) -> Result<&'a mut Gpu> {
    match gpu {
        Some(gpu) => Ok(gpu),
        None => Ok(gpu.insert(Gpu::open(&screen.adapter)?)),
    }
}
