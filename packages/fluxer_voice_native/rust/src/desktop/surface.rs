// SPDX-License-Identifier: AGPL-3.0-or-later

use std::sync::Arc;

use super::colour::Colour;
use super::picture::{Picture, PictureScreen, PixelOrder, SoftwareDecoder};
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
}

pub struct SurfaceDecoder {
    software: SoftwareDecoder,
    picture: Picture,
    target: Target,
}

impl SurfaceDecoder {
    pub fn decode(
        &mut self,
        access_unit: &[u8],
        keyframe: bool,
        colour: Colour,
        superseded: bool,
    ) -> Result<Option<Shown>, ()> {
        #[cfg(windows)]
        if let Target::Texture(painter) = &mut self.target
            && painter.uses_hardware(keyframe)
        {
            match painter.decode(access_unit, colour) {
                Ok(size) => return Ok(size.map(|size| shown(size, true))),
                Err(_) if !keyframe => return Err(()),
                Err(_) => self.software = SoftwareDecoder::default(),
            }
        }
        #[cfg(not(windows))]
        let _ = keyframe;
        let order = match &self.target {
            Target::Pixels(_) => PixelOrder::Rgba,
            #[cfg(windows)]
            Target::Texture(_) => PixelOrder::Bgra,
        };
        let picture = (!superseded).then_some((&mut self.picture, order));
        let Some(size) = self.software.decode(access_unit, colour, picture)? else {
            return Ok(None);
        };
        if superseded {
            return Ok(Some(shown(size, false)));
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
        Ok(Some(shown(size, false)))
    }
}

fn shown((width, height): (u32, u32), hardware: bool) -> Shown {
    Shown {
        width,
        height,
        hardware,
    }
}
