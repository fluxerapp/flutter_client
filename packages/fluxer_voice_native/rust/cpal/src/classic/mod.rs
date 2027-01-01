// SPDX-License-Identifier: AGPL-3.0-or-later

mod clock;
#[cfg(target_os = "android")]
mod host;
#[cfg(target_os = "android")]
mod java;
#[cfg(target_os = "android")]
mod stream;
mod worker;

#[cfg(target_os = "android")]
pub use host::{ClassicHost, Hooks, install, is_needed};

const SAMPLE_RATE: u32 = 48_000;
const INPUT_CHANNELS: u16 = 1;
const OUTPUT_CHANNELS: u16 = 2;
const CHUNK_FRAMES: usize = SAMPLE_RATE as usize / 100;
