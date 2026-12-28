// SPDX-License-Identifier: AGPL-3.0-or-later

mod decoder;
mod encoder;
mod foundation;
mod gpu;
mod painter;

pub use encoder::HardwareEncoder;
pub use foundation::Apartment;
pub use gpu::Adapter;
pub use painter::{Painter, Screen};

struct Agile<T>(T);

unsafe impl<T> Send for Agile<T> {}
unsafe impl<T> Sync for Agile<T> {}

#[cfg(test)]
mod tests;
