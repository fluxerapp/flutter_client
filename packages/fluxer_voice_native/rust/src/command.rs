// SPDX-License-Identifier: AGPL-3.0-or-later

use fluxer_voice_client_core::{AudioSource, VideoTrack};
use serde::Deserialize;
use zeroize::Zeroizing;

use crate::audio::io::InputChannels;
use crate::sound::SoundId;
use crate::video::codec::CodecSupport;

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

#[derive(Clone, Deserialize)]
pub struct SavedIdentity {
    pub private_key: Zeroizing<String>,
    pub session_id: String,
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
    pub screen_connection: Option<ConnectionHandle>,
    #[serde(default)]
    pub video_codecs: Vec<CodecSupport>,
    #[serde(default)]
    pub screen_encoder: EncoderPreference,
    #[serde(default)]
    pub identity: Option<SavedIdentity>,
}

#[derive(Debug, Clone, Copy, Default, PartialEq, Eq, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum NoiseSuppression {
    Off,
    #[default]
    Rnnoise,
    System,
}

#[derive(Debug, Clone, Copy, Default, PartialEq, Eq, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum InputChannelChoice {
    First,
    Second,
    #[default]
    FirstTwo,
}

impl From<InputChannelChoice> for InputChannels {
    fn from(choice: InputChannelChoice) -> Self {
        match choice {
            InputChannelChoice::First => Self::First,
            InputChannelChoice::Second => Self::Second,
            InputChannelChoice::FirstTwo => Self::FirstTwo,
        }
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Deserialize)]
#[serde(default)]
pub struct MicrophoneSettings {
    pub enabled: bool,
    pub muted: bool,
    pub detects_muted_speech: bool,
    pub push_to_talk: bool,
    pub push_to_talk_held: bool,
    pub priority: bool,
    pub activity_threshold: Option<f32>,
    pub music: bool,
    pub echo_cancellation: bool,
    pub auto_gain: bool,
    pub noise_suppression: NoiseSuppression,
    pub stereo: bool,
    pub system_effects: bool,
    pub gain: f32,
    pub bitrate: u32,
}

impl MicrophoneSettings {
    pub const DEFAULT: Self = Self {
        enabled: false,
        muted: false,
        detects_muted_speech: false,
        push_to_talk: false,
        push_to_talk_held: false,
        priority: false,
        activity_threshold: None,
        music: false,
        echo_cancellation: true,
        auto_gain: true,
        noise_suppression: NoiseSuppression::Rnnoise,
        stereo: false,
        system_effects: false,
        gain: 1.0,
        bitrate: 64_000,
    };
}

impl Default for MicrophoneSettings {
    fn default() -> Self {
        Self::DEFAULT
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Deserialize)]
pub struct MicTestSettings {
    pub microphone: MicrophoneSettings,
    pub monitor_gain: f32,
}

#[derive(Debug, Clone, Copy, Default, PartialEq, Eq, Deserialize)]
#[serde(rename_all = "snake_case")]
#[repr(u8)]
pub enum EncoderPreference {
    #[default]
    Automatic = 0,
    Hardware = 1,
    Software = 2,
}

impl EncoderPreference {
    #[cfg(any(feature = "desktop-video", test))]
    pub fn of(value: u8) -> Self {
        match value {
            1 => Self::Hardware,
            2 => Self::Software,
            _ => Self::Automatic,
        }
    }
}

#[derive(Debug, Clone, PartialEq, Eq, Deserialize)]
pub struct VideoWant {
    pub user_id: String,
    pub session_id: String,
    pub quality: u8,
    #[serde(default)]
    pub pixel_count: Option<u64>,
    #[serde(default)]
    pub max_framerate: Option<u16>,
}

#[derive(Clone, Deserialize)]
#[serde(tag = "type", rename_all = "snake_case")]
pub enum Command {
    Connect(Box<ConnectRequest>),
    Disconnect {
        connection: ConnectionHandle,
    },
    RenewGrant {
        connection: ConnectionHandle,
        endpoint: String,
        token: Zeroizing<String>,
    },
    SetMicrophone(MicrophoneSettings),
    RestartMicrophone,
    SetInputMeter {
        enabled: bool,
    },
    SetAudioActive {
        active: bool,
    },
    SetDeafened {
        deafened: bool,
    },
    SetShareAudioMuted {
        muted: bool,
    },
    SetMicTest(MicTestSettings),
    StopMicTest,
    SetInputDevice {
        device: Option<String>,
        #[serde(default)]
        channels: InputChannelChoice,
    },
    CountInputChannels {
        device: Option<String>,
    },
    SetOutputDevice {
        device: Option<String>,
    },
    SetStreamOutput {
        same_as_voice: bool,
        device: Option<String>,
    },
    SetVolume {
        user_id: String,
        #[serde(default)]
        session_id: Option<String>,
        source: AudioSourceName,
        volume: f32,
    },
    SetBalance {
        user_id: String,
        balance: f32,
    },
    SetSoundGain {
        sound: SoundId,
        gain: f32,
    },
    StopSound {
        sound: SoundId,
    },
    CompareIdentities {
        request: u64,
        user_id: String,
        public_key: String,
        peer_user_id: String,
        peer_public_key: String,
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
