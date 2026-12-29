// SPDX-License-Identifier: AGPL-3.0-or-later

use fluxer_voice_client_core::{AudioSource, VideoTrack};
use serde::Deserialize;
use zeroize::Zeroizing;

use crate::sound::SoundId;

pub type ConnectionHandle = u32;

#[derive(Debug, Clone, Copy, PartialEq, Eq, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum ConnectionKind {
    Voice,
    StreamPublish,
    StreamWatch,
}

impl ConnectionKind {
    pub fn track(self) -> VideoTrack {
        match self {
            Self::Voice => VideoTrack::Camera,
            Self::StreamPublish | Self::StreamWatch => VideoTrack::Screen,
        }
    }
}

#[derive(
    Debug, Clone, Copy, PartialEq, Eq, Hash, PartialOrd, Ord, Deserialize, serde::Serialize,
)]
#[serde(rename_all = "snake_case")]
pub enum AudioSourceName {
    Microphone,
    ScreenAudio,
}

impl From<AudioSource> for AudioSourceName {
    fn from(source: AudioSource) -> Self {
        match source {
            AudioSource::Microphone => Self::Microphone,
            AudioSource::ScreenAudio => Self::ScreenAudio,
        }
    }
}

impl From<AudioSourceName> for AudioSource {
    fn from(name: AudioSourceName) -> Self {
        match name {
            AudioSourceName::Microphone => Self::Microphone,
            AudioSourceName::ScreenAudio => Self::ScreenAudio,
        }
    }
}

#[derive(Debug, Clone, PartialEq, Eq, Deserialize)]
pub struct VideoOffer {
    pub rid: String,
    pub quality: u8,
    pub max_bitrate: u32,
    pub max_framerate: u32,
}

#[derive(Clone, Deserialize)]
pub struct ConnectRequest {
    pub connection: ConnectionHandle,
    pub kind: ConnectionKind,
    pub endpoint: String,
    pub token: Zeroizing<String>,
    pub server_id: String,
    pub channel_id: String,
    pub user_id: String,
    pub session_id: String,
    #[serde(default)]
    pub stage: bool,
    #[serde(default)]
    pub receive_only: bool,
    #[serde(default)]
    pub video_offers: Vec<VideoOffer>,
    #[serde(default)]
    pub screen_offers: Vec<VideoOffer>,
    #[serde(default)]
    pub screen_connection: Option<ConnectionHandle>,
    #[serde(default)]
    pub decodable_codecs: Vec<String>,
    #[serde(default)]
    pub encodable_codecs: Vec<String>,
}

#[derive(Debug, Clone, Copy, Default, PartialEq, Eq, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum NoiseSuppression {
    Off,
    #[default]
    Rnnoise,
}

#[derive(Debug, Clone, Copy, PartialEq, Deserialize)]
#[serde(default)]
pub struct MicrophoneSettings {
    pub enabled: bool,
    pub muted: bool,
    pub push_to_talk: bool,
    pub push_to_talk_held: bool,
    pub music: bool,
    pub echo_cancellation: bool,
    pub auto_gain: bool,
    pub noise_suppression: NoiseSuppression,
    pub gain: f32,
    pub bitrate: u32,
}

impl Default for MicrophoneSettings {
    fn default() -> Self {
        Self {
            enabled: false,
            muted: false,
            push_to_talk: false,
            push_to_talk_held: false,
            music: false,
            echo_cancellation: true,
            auto_gain: true,
            noise_suppression: NoiseSuppression::default(),
            gain: 1.0,
            bitrate: 64_000,
        }
    }
}

#[derive(Debug, Clone, PartialEq, Eq, Deserialize)]
pub struct VideoWant {
    pub user_id: String,
    pub session_id: String,
    pub quality: u8,
}

#[derive(Clone, Deserialize)]
#[serde(tag = "type", rename_all = "snake_case")]
pub enum Command {
    Connect(Box<ConnectRequest>),
    Disconnect {
        connection: ConnectionHandle,
    },
    SetMicrophone(MicrophoneSettings),
    SetAudioActive {
        active: bool,
    },
    SetDeafened {
        deafened: bool,
    },
    SetInputDevice {
        device: Option<String>,
    },
    SetOutputDevice {
        device: Option<String>,
    },
    SetVolume {
        user_id: String,
        source: AudioSourceName,
        volume: f32,
    },
    SetSoundGain {
        sound: SoundId,
        gain: f32,
    },
    StopSound {
        sound: SoundId,
    },
    SetReceiveOnly {
        connection: ConnectionHandle,
        receive_only: bool,
    },
    SetDirectConsent {
        connection: ConnectionHandle,
        consent: bool,
        relay_only: bool,
        seq: u64,
    },
    SetVideoWants {
        connection: ConnectionHandle,
        wants: Vec<VideoWant>,
    },
    SetVideoPublished {
        connection: ConnectionHandle,
        published: bool,
    },
}
