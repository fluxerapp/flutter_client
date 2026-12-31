// SPDX-License-Identifier: AGPL-3.0-or-later

#[cfg(target_os = "android")]
mod android;
#[cfg(target_os = "android")]
mod android_audio;
mod audio;
#[cfg(all(test, feature = "virtual-audio"))]
mod call_test;
#[cfg(feature = "vpx")]
mod codecs;
mod command;
#[cfg(feature = "desktop-video")]
mod desktop;
mod engine;
mod event;
mod ffi;
mod host;
mod identity;
mod media;
mod network;
#[allow(dead_code, unused_imports)]
#[path = "../../../../fluxer/fluxer_voice/desktop/src/rt/mod.rs"]
mod rt;
#[allow(dead_code)]
#[path = "../../../../fluxer/fluxer_voice/desktop/src/screen_audio/mod.rs"]
mod screen_audio;
mod signalling;
mod sound;
mod tracks;
mod video;
