// SPDX-License-Identifier: AGPL-3.0-or-later

use std::sync::{Arc, OnceLock};

use parking_lot::Mutex;
use windows::core::Result;

use super::super::colour::Colour;
use super::decoder::HardwareDecoder;
use super::gpu::{Adapter, Gpu, SharedTexture, Source};

const HARDWARE_ATTEMPTS: u32 = 2;
const HEALTHY_FRAMES: u32 = 600;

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
    decoder: Option<HardwareDecoder>,
    attempts: u32,
    healthy: u32,
    any_decoder: bool,
}

impl Painter {
    pub fn new(screen: Arc<Screen>) -> Self {
        Self {
            screen,
            gpu: None,
            decoder: None,
            attempts: HARDWARE_ATTEMPTS,
            healthy: 0,
            any_decoder: false,
        }
    }

    pub fn uses_hardware(&self, keyframe: bool) -> bool {
        self.decoder.is_some() || keyframe && self.attempts > 0
    }

    pub fn decode(&mut self, access_unit: &[u8], colour: Colour) -> Result<Option<(u32, u32)>> {
        let decoded = self.try_decode(access_unit, colour);
        if decoded.is_ok() {
            self.healthy = self.healthy.saturating_add(1);
            if self.healthy >= HEALTHY_FRAMES {
                self.attempts = HARDWARE_ATTEMPTS;
            }
        } else {
            self.healthy = 0;
            self.attempts = self.attempts.saturating_sub(1);
            self.decoder = None;
            self.gpu = None;
        }
        decoded
    }

    fn try_decode(&mut self, access_unit: &[u8], colour: Colour) -> Result<Option<(u32, u32)>> {
        let gpu = gpu(&mut self.gpu, &self.screen)?;
        let decoder = match self.decoder.as_mut() {
            Some(decoder) => decoder,
            None => {
                if !self.any_decoder && !gpu.decodes_h264() {
                    self.attempts = 0;
                    return Err(windows::Win32::Foundation::E_NOTIMPL.into());
                }
                self.decoder.insert(HardwareDecoder::open(gpu)?)
            }
        };
        let Some(decoded) = decoder.decode(access_unit)? else {
            return Ok(None);
        };
        let texture = gpu.draw(&Source {
            texture: &decoded.texture,
            slice: decoded.slice,
            visible: decoded.visible,
            colour,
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
