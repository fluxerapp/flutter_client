// SPDX-License-Identifier: AGPL-3.0-or-later

use fluxer_voice_client_core::{
    LimitsAck, MediaReceiveBudget, PeerConnection, ReceiveReport, VideoRtpCodec, VideoTrack,
};
use fluxer_voice_protocol::qos::{MediaReceiveReport, MediaReceiveReportEntry};
use fluxer_voice_protocol::signalling::{
    VOICE_CAMERA_BACKUP_RID, VOICE_DAVE_PROTOCOL_VERSION, VOICE_FEATURE_DIRECT,
    VOICE_QOS_LIMITS_VERSION, VOICE_SESSION_FEATURES,
};
use serde::Deserialize;
use serde_json::{Value, json};

use super::ready::{self, Ready};
use super::roster::{self, VideoLayer};
use crate::command::{ConnectRequest, ConnectionKind};
use crate::tracks::source_name;
use crate::video::codec::CodecSet;
use crate::video::offer::offers;
use crate::video::publisher::{Backup, TrackCodecs};

#[derive(Deserialize)]
pub struct Transition {
    pub transition_id: u16,
}

#[derive(Deserialize)]
pub struct PrepareEpoch {
    pub transition_id: u16,
    pub epoch: u64,
    pub protocol_version: u16,
}

#[derive(Deserialize)]
pub struct Description {
    pub media_session_id: String,
    pub dave_protocol_version: u16,
    #[serde(flatten)]
    pub codecs: NamedCodecs,
}

#[derive(Default, Deserialize)]
pub struct NamedCodecs {
    #[serde(default)]
    video_codec: Option<String>,
    #[serde(default)]
    backup_video_codec: Option<String>,
    #[serde(default)]
    backup_video_quality: Option<u8>,
}

impl NamedCodecs {
    pub fn track_codecs(&self) -> Option<TrackCodecs> {
        let codec = VideoRtpCodec::from_protocol_name(self.video_codec.as_deref()?)?;
        let backup = self
            .backup_video_codec
            .as_deref()
            .and_then(VideoRtpCodec::from_protocol_name)
            .zip(self.backup_video_quality)
            .map(|(codec, quality)| Backup { codec, quality });
        Some(TrackCodecs { codec, backup })
    }
}

#[derive(Deserialize)]
pub struct Clients {
    pub user_ids: Vec<String>,
    pub session_ids: Vec<String>,
}

#[derive(Deserialize)]
pub struct Client {
    pub user_id: String,
    pub session_id: String,
}

impl Client {
    pub fn peer(&self) -> Option<PeerConnection> {
        roster::peer(&self.user_id, &self.session_id)
    }
}

#[derive(Deserialize)]
pub struct Speaking {
    pub user_id: String,
    pub session_id: String,
    pub ssrc: u32,
    #[serde(default)]
    pub speaking: u32,
}

#[derive(Deserialize)]
pub struct Video {
    pub user_id: String,
    pub session_id: String,
    #[serde(default)]
    pub audio_ssrc: u32,
    #[serde(default)]
    pub video_ssrc: u32,
    #[serde(default)]
    pub streams: Vec<VideoLayer>,
    #[serde(default)]
    pub source: Option<String>,
    #[serde(default)]
    pub refused: Option<String>,
}

impl Video {
    pub fn track(&self, kind: ConnectionKind) -> VideoTrack {
        match self.source.as_deref() {
            Some("screen") => VideoTrack::Screen,
            _ => kind.track(),
        }
    }
}

pub fn identify(request: &ConnectRequest, codecs: &CodecSet, direct: bool) -> Value {
    let negotiates_limits = ready::token_claim(&request.token, "qos").is_some();
    let mut streams = match request.kind {
        ConnectionKind::StreamWatch => Vec::new(),
        kind => offers(kind.track(), codecs, negotiates_limits),
    };
    let mut features = VOICE_SESSION_FEATURES.to_vec();
    if direct {
        streams.extend(offers(VideoTrack::Screen, codecs, negotiates_limits));
        features.push(VOICE_FEATURE_DIRECT);
    }
    let mut payload = json!({
        "server_id": request.server_id,
        "channel_id": request.channel_id,
        "user_id": request.user_id,
        "session_id": request.session_id,
        "token": request.token.as_str(),
        "video": !streams.is_empty(),
        "streams": streams,
        "max_dave_protocol_version": VOICE_DAVE_PROTOCOL_VERSION,
        "features": features,
    });
    if negotiates_limits {
        payload["qos_limits"] = json!(VOICE_QOS_LIMITS_VERSION);
    }
    payload
}

pub fn video(
    ready: &Ready,
    kind: ConnectionKind,
    track: VideoTrack,
    published: bool,
    backup: bool,
) -> Value {
    let is_backup = |layer: &VideoLayer| layer.rid == VOICE_CAMERA_BACKUP_RID;
    let mut layers: Vec<&VideoLayer> = ready.granted(track).filter(|_| published).collect();
    layers.sort_by_key(|layer| layer.quality);
    let top = layers.iter().rev().find(|layer| !is_backup(layer));
    let mut payload = json!({
        "audio_ssrc": ready.audio_ssrc(kind, track),
        "video_ssrc": top.map_or(0, |layer| layer.ssrc),
        "rtx_ssrc": top.map_or(0, |layer| layer.rtx_ssrc),
        "streams": layers
            .iter()
            .map(|layer| {
                json!({
                    "type": "video",
                    "rid": layer.rid,
                    "ssrc": layer.ssrc,
                    "rtx_ssrc": layer.rtx_ssrc,
                    "quality": layer.quality,
                    "active": if is_backup(layer) { backup } else { layer.active },
                })
            })
            .collect::<Vec<_>>(),
    });
    if track != kind.track() {
        payload["source"] = json!(source_name(track));
    }
    payload
}

pub fn limits_ack(ack: &LimitsAck) -> Value {
    let layers: Vec<Value> = ack
        .layers
        .iter()
        .map(|layer| {
            json!({
                "ssrc": layer.ssrc,
                "width": layer.settings.width,
                "height": layer.settings.height,
                "framerate": layer.settings.framerate,
                "bitrate": layer.settings.bitrate_bps,
            })
        })
        .collect();
    json!({"revision": ack.revision, "applied": ack.applied, "layers": layers})
}

pub fn receive_report(reports: &[ReceiveReport], budget: Option<MediaReceiveBudget>) -> Value {
    let reports = reports
        .iter()
        .map(|report| MediaReceiveReportEntry {
            ssrc: report.ssrc,
            decoded_width: report.decoded_width,
            decoded_height: report.decoded_height,
            decoded_fps: report.decoded_fps,
            frames_dropped: u32::try_from(report.frames_dropped).unwrap_or(u32::MAX),
        })
        .collect();
    MediaReceiveReport { reports, budget }.to_value()
}
