// SPDX-License-Identifier: AGPL-3.0-or-later

pub use base::*;

#[cfg(target_os = "ios")]
pub mod voice;

#[cfg(target_os = "ios")]
pub fn default_host() -> Host {
    platform::CustomHost::from_host(voice::VoiceHost).into()
}
