// SPDX-License-Identifier: AGPL-3.0-or-later

pub use base::*;

#[cfg(target_os = "ios")]
pub mod voice;

#[cfg(target_os = "ios")]
pub fn default_host() -> Host {
    platform::CustomHost::from_host(voice::VoiceHost).into()
}

#[cfg(any(target_os = "android", test))]
pub mod classic;

#[cfg(target_os = "android")]
pub fn default_host() -> Host {
    if classic::is_needed() {
        platform::CustomHost::from_host(classic::ClassicHost).into()
    } else {
        base::default_host()
    }
}
