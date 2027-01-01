// SPDX-License-Identifier: AGPL-3.0-or-later

use std::collections::VecDeque;
use std::sync::Arc;
use std::sync::atomic::{AtomicBool, Ordering};

use fluxer_voice_client_core::PeerConnection;
use parking_lot::Mutex;
use serde::Serialize;

use crate::command::{AudioSourceName, ConnectionHandle};
use crate::sound::SoundId;

const EVENTS_QUEUED_MAX: usize = 4_096;

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize)]
#[serde(rename_all = "snake_case")]
pub enum ConnectionState {
    Connecting,
    Connected,
    Reconnecting,
    Closed,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize)]
#[serde(rename_all = "snake_case")]
pub enum CloseReason {
    Requested,
    Rejoin,
    Removed,
    CallEnded,
    SessionExpired,
    OverLimit,
    MediaUnreachable,
    IngressFull,
    QosLimit,
    DirectUnavailable,
    DirectRequired,
    EncryptionUnsupported,
    Rejected,
    RateLimited,
    Internal,
}

#[derive(Debug, Clone, PartialEq, Eq, Hash, PartialOrd, Ord, Serialize)]
pub struct ParticipantKey {
    pub user_id: String,
    pub session_id: String,
}

impl From<PeerConnection> for ParticipantKey {
    fn from(peer: PeerConnection) -> Self {
        Self {
            user_id: peer.user_id.to_string(),
            session_id: peer.session_id.as_str().to_owned(),
        }
    }
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize)]
#[serde(rename_all = "snake_case")]
pub enum AudioFault {
    Microphone,
    MicrophonePermission,
    Playout,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize)]
#[serde(rename_all = "snake_case")]
pub enum DirectCallMode {
    Hosted,
    Direct,
    Mesh,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize)]
#[serde(rename_all = "snake_case")]
pub enum DirectNotice {
    Unsupported,
    PeerWeb,
    PeerUnsupported,
    Disabled,
    ThirdMember,
    Failed,
    Lost,
    Moving,
    Consent,
    Grant,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, Serialize)]
#[serde(rename_all = "snake_case")]
pub enum DirectLinkState {
    Connecting,
    Up,
    Unreachable,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
pub struct DirectPeerLink {
    pub user_id: String,
    pub session_id: String,
    pub state: DirectLinkState,
    pub relayed: bool,
}

#[derive(Debug, Clone, PartialEq, Eq, Serialize)]
pub struct DirectSnapshot {
    pub mode: DirectCallMode,
    pub relayed: Option<bool>,
    pub notice: Option<DirectNotice>,
    pub screen_hosted: bool,
    pub consent: bool,
    pub relay_only: bool,
    pub links: Vec<DirectPeerLink>,
}

#[derive(Debug, Clone, Copy, Default, PartialEq, Eq, Serialize)]
#[serde(rename_all = "snake_case")]
pub enum VideoStatus {
    #[default]
    Playing,
    Paused,
    Frozen,
    Undecodable,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq, PartialOrd, Ord, Serialize)]
#[serde(rename_all = "snake_case")]
pub enum QualityNotice {
    Entitlement,
    Channel,
    Community,
    Staff,
    NodeBusy,
    OverLimit,
    Restored,
}

#[derive(Debug, Clone, Copy, Default, PartialEq, Serialize)]
pub struct AudioQuality {
    pub packet_loss: Option<f64>,
    pub audio_dropouts: Option<f64>,
    pub audio_delay_ms: Option<u64>,
    pub jitter_ms: Option<u64>,
}

#[derive(Debug, Clone, Copy, Default, PartialEq, Serialize)]
pub struct VideoWindow {
    pub freezes: u64,
    pub delay_us: u64,
    pub squared_delay: f64,
}

#[derive(Debug, Clone, Copy, Default, PartialEq, Serialize)]
pub struct CallQuality {
    pub rtt_ms: Option<u64>,
    #[serde(flatten)]
    pub audio: AudioQuality,
    pub video: Option<VideoWindow>,
}

#[derive(Debug, Clone, PartialEq, Serialize)]
#[serde(tag = "type", rename_all = "snake_case")]
pub enum Event {
    State {
        connection: ConnectionHandle,
        state: ConnectionState,
        reason: Option<CloseReason>,
    },
    GrantExpired {
        connection: ConnectionHandle,
    },
    ParticipantJoined {
        connection: ConnectionHandle,
        #[serde(flatten)]
        participant: ParticipantKey,
        existing: bool,
    },
    ParticipantLeft {
        connection: ConnectionHandle,
        #[serde(flatten)]
        participant: ParticipantKey,
    },
    Speaking {
        connection: ConnectionHandle,
        #[serde(flatten)]
        participant: ParticipantKey,
        source: AudioSourceName,
        speaking: bool,
    },
    PrioritySpeaking {
        connection: ConnectionHandle,
        #[serde(flatten)]
        participant: ParticipantKey,
        speaking: bool,
    },
    LocalSpeaking {
        speaking: bool,
    },
    MutedSpeech {
        speaking: bool,
    },
    InputLevel {
        level: f32,
    },
    SystemProcessing {
        active: bool,
    },
    SystemNoiseReduction {
        active: bool,
    },
    InputChannels {
        device: Option<String>,
        channels: Option<u16>,
    },
    ParticipantVideo {
        connection: ConnectionHandle,
        #[serde(flatten)]
        participant: ParticipantKey,
        active: bool,
    },
    ParticipantVideoStatus {
        connection: ConnectionHandle,
        #[serde(flatten)]
        participant: ParticipantKey,
        status: VideoStatus,
    },
    Encrypted {
        connection: ConnectionHandle,
        code: Option<String>,
    },
    LocalIdentity {
        connection: ConnectionHandle,
        public_key: String,
        signature: Option<String>,
    },
    PeerIdentity {
        connection: ConnectionHandle,
        #[serde(flatten)]
        participant: ParticipantKey,
        public_key: String,
    },
    VerificationCode {
        request: u64,
        code: Option<String>,
    },
    VideoEncoder {
        connection: ConnectionHandle,
        codec: u8,
        hardware: bool,
    },
    EncodeFailed {
        connection: ConnectionHandle,
    },
    FramerateLowered {
        connection: ConnectionHandle,
        framerate: Option<u32>,
    },
    Quality {
        connection: ConnectionHandle,
        notice: QualityNotice,
    },
    Direct {
        connection: ConnectionHandle,
        #[serde(flatten)]
        snapshot: DirectSnapshot,
    },
    SoundEnded {
        sound: SoundId,
    },
    AudioFault {
        fault: AudioFault,
    },
    Stats {
        connection: ConnectionHandle,
        #[serde(flatten)]
        quality: CallQuality,
    },
    #[cfg(feature = "desktop-video")]
    ViewSize {
        view: i64,
        width: u32,
        height: u32,
    },
}

#[repr(C)]
pub struct DartMessage {
    kind: i32,
    value: [u64; 5],
}

pub type PostToDart = extern "C" fn(port: i64, message: *mut DartMessage) -> i8;

#[derive(Clone, Copy)]
pub struct Wake {
    pub port: i64,
    pub post: PostToDart,
}

impl Wake {
    fn send(self) {
        const NULL: i32 = 0;
        let mut message = DartMessage {
            kind: NULL,
            value: [0; 5],
        };
        (self.post)(self.port, &raw mut message);
    }
}

struct Shared {
    queue: Mutex<VecDeque<Event>>,
    woken: AtomicBool,
    wake: Mutex<Option<Wake>>,
}

#[derive(Clone)]
pub struct EventSink(Arc<Shared>);

impl EventSink {
    pub fn new(wake: Option<Wake>) -> Self {
        Self(Arc::new(Shared {
            queue: Mutex::new(VecDeque::new()),
            woken: AtomicBool::new(false),
            wake: Mutex::new(wake),
        }))
    }

    pub fn post(&self, event: Event) {
        {
            let mut queue = self.0.queue.lock();
            if queue.len() >= EVENTS_QUEUED_MAX {
                let droppable = queue.iter().position(|event| {
                    matches!(
                        event,
                        Event::Stats { .. } | Event::Speaking { .. } | Event::InputLevel { .. }
                    )
                });
                queue.remove(droppable.unwrap_or(0));
            }
            queue.push_back(event);
        }
        if !self.0.woken.swap(true, Ordering::AcqRel)
            && let Some(wake) = *self.0.wake.lock()
        {
            wake.send();
        }
    }

    pub fn drain(&self) -> Vec<Event> {
        self.0.woken.store(false, Ordering::Release);
        self.0.queue.lock().drain(..).collect()
    }

    pub fn detach(&self) {
        *self.0.wake.lock() = None;
    }
}
