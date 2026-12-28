// SPDX-License-Identifier: AGPL-3.0-or-later

#![allow(dead_code)]

#[path = "../../../../fluxer/fluxer_voice/desktop/src/host/audio.rs"]
pub mod audio;
#[path = "../../../../fluxer/fluxer_voice/desktop/src/host/capture.rs"]
pub mod capture;
#[path = "../../../../fluxer/fluxer_voice/desktop/src/host/ring.rs"]
pub mod ring;

pub mod pump {
    pub use fluxer_voice_client_core::voice::audio_level_dbov;
}

pub mod protocol {
    #[derive(Debug, Clone, Copy, PartialEq, Eq, Hash)]
    pub enum StreamsOutputMode {
        SameAsVoice,
        SystemDefault,
        Device,
    }
}
