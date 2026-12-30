// SPDX-License-Identifier: AGPL-3.0-or-later

use parking_lot::Mutex;

pub const PIXEL_BYTES: usize = 4;

#[derive(Clone, Copy, PartialEq, Eq)]
pub enum PixelOrder {
    Rgba,
    #[cfg(windows)]
    Bgra,
}

pub struct Picture {
    pub pixels: Vec<u8>,
    pub width: u32,
    pub height: u32,
}

impl Default for Picture {
    fn default() -> Self {
        Self {
            pixels: vec![0; PIXEL_BYTES],
            width: 1,
            height: 1,
        }
    }
}

#[derive(Default)]
struct Pictures {
    ready: Picture,
    fresh: bool,
}

#[derive(Default)]
pub struct PictureScreen {
    pictures: Mutex<Pictures>,
    front: Mutex<Picture>,
}

impl PictureScreen {
    pub fn front<T>(&self, read: impl FnOnce(&Picture) -> T) -> T {
        let mut front = self.front.lock();
        let mut pictures = self.pictures.lock();
        if std::mem::take(&mut pictures.fresh) {
            std::mem::swap(&mut *front, &mut pictures.ready);
        }
        drop(pictures);
        read(&front)
    }

    pub fn show(&self, picture: &mut Picture) {
        let mut pictures = self.pictures.lock();
        std::mem::swap(&mut pictures.ready, picture);
        pictures.fresh = true;
    }
}
