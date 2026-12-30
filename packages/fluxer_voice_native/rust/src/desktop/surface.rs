// SPDX-License-Identifier: AGPL-3.0-or-later

use std::sync::Arc;

use super::colour::Colour;
#[cfg(feature = "ffmpeg")]
use super::linux::HardwareVideo;
use super::picture::{Picture, PictureScreen, PixelOrder};
use super::software::SoftwareDecoder;
use super::view::Input;
#[cfg(windows)]
use super::windows::{Adapter, Painter, Screen};

pub enum Surface {
    Pixels(Arc<PictureScreen>),
    #[cfg(windows)]
    Texture(Arc<Screen>),
}

impl Surface {
    #[cfg(windows)]
    pub fn open(adapter: Adapter) -> Self {
        Screen::open(adapter).map_or_else(Self::pixels, Self::Texture)
    }

    pub fn pixels() -> Self {
        Self::Pixels(Arc::default())
    }

    pub fn decoder(&self) -> SurfaceDecoder {
        SurfaceDecoder {
            #[cfg(feature = "ffmpeg")]
            hardware: HardwareVideo::default(),
            software: SoftwareDecoder::default(),
            picture: Picture::default(),
            target: match self {
                Self::Pixels(screen) => Target::Pixels(Arc::clone(screen)),
                #[cfg(windows)]
                Self::Texture(screen) => Target::Texture(Painter::new(Arc::clone(screen))),
            },
        }
    }
}

enum Target {
    Pixels(Arc<PictureScreen>),
    #[cfg(windows)]
    Texture(Painter),
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Shown {
    pub width: u32,
    pub height: u32,
    pub hardware: bool,
    pub displayed: bool,
}

pub struct SurfaceDecoder {
    #[cfg(feature = "ffmpeg")]
    hardware: HardwareVideo,
    software: SoftwareDecoder,
    picture: Picture,
    target: Target,
}

impl SurfaceDecoder {
    pub fn decode(
        &mut self,
        input: &Input,
        colour: Colour,
        superseded: bool,
    ) -> Result<Option<Shown>, ()> {
        #[cfg(windows)]
        if let Target::Texture(painter) = &mut self.target
            && painter.uses_hardware(input.codec, input.keyframe)
        {
            match painter.decode(input.codec, &input.data, colour) {
                Ok(size) => return Ok(size.map(|size| shown(size, true, true))),
                Err(_) if !input.keyframe => return Err(()),
                Err(_) => self.software = SoftwareDecoder::default(),
            }
        }
        let order = match &self.target {
            Target::Pixels(_) => PixelOrder::Rgba,
            #[cfg(windows)]
            Target::Texture(_) => PixelOrder::Bgra,
        };
        let (decoded, hardware) = self.decode_to_memory(input, colour, order, superseded)?;
        let Some(size) = decoded else {
            return Ok(None);
        };
        if superseded {
            return Ok(Some(shown(size, hardware, false)));
        }
        match &mut self.target {
            Target::Pixels(screen) => screen.show(&mut self.picture),
            #[cfg(windows)]
            Target::Texture(painter) => {
                if painter
                    .upload(&self.picture.pixels, size.0, size.1)
                    .is_err()
                {
                    return Ok(None);
                }
            }
        }
        Ok(Some(shown(size, hardware, true)))
    }

    fn decode_to_memory(
        &mut self,
        input: &Input,
        colour: Colour,
        order: PixelOrder,
        superseded: bool,
    ) -> Result<(Option<(u32, u32)>, bool), ()> {
        #[cfg(feature = "ffmpeg")]
        if self.hardware.uses(input.codec, input.keyframe) {
            let picture = (!superseded).then_some((&mut self.picture, order));
            match self.hardware.decode(&input.data, picture) {
                Ok(size) => return Ok((size, true)),
                Err(()) if !input.keyframe => return Err(()),
                Err(()) => self.software = SoftwareDecoder::default(),
            }
        }
        let picture = (!superseded).then_some((&mut self.picture, order));
        let size = self
            .software
            .decode(input.codec, &input.data, colour, picture)?;
        Ok((size, false))
    }
}

fn shown((width, height): (u32, u32), hardware: bool, displayed: bool) -> Shown {
    Shown {
        width,
        height,
        hardware,
        displayed,
    }
}
