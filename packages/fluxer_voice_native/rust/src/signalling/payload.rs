// SPDX-License-Identifier: AGPL-3.0-or-later

use fluxer_voice_client_core::{
    LimitsAck, MediaReceiveBudget, PeerConnection, ReceiveReport, VideoTrack,
};
use fluxer_voice_protocol::qos::{MediaReceiveReport, MediaReceiveReportEntry};
use fluxer_voice_protocol::signalling::{
    VOICE_CAMERA_BACKUP_RID, VOICE_DAVE_PROTOCOL_VERSION, VOICE_QOS_LIMITS_VERSION,
    VOICE_SESSION_FEATURES,
};
use serde::Deserialize;
use serde_json::{Value, json};

use super::ready::{self, Ready};
use super::roster::{self, VideoLayer};
use crate::command::ConnectRequest;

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
}

pub fn identify(request: &ConnectRequest) -> Value {
    let kind = match request.kind.track() {
        VideoTrack::Camera => "video",
        VideoTrack::Screen => "screen",
    };
    let streams: Vec<Value> = request
        .video_offers
        .iter()
        .map(|offer| {
            json!({
                "type": kind,
                "rid": offer.rid,
                "quality": offer.quality,
                "active": true,
                "max_bitrate": offer.max_bitrate,
                "max_framerate": offer.max_framerate,
            })
        })
        .collect();
    let mut payload = json!({
        "server_id": request.server_id,
        "channel_id": request.channel_id,
        "user_id": request.user_id,
        "session_id": request.session_id,
        "token": request.token.as_str(),
        "video": !streams.is_empty(),
        "streams": streams,
        "max_dave_protocol_version": VOICE_DAVE_PROTOCOL_VERSION,
        "features": VOICE_SESSION_FEATURES,
    });
    if ready::token_has_quality_limits(&request.token) {
        payload["qos_limits"] = json!(VOICE_QOS_LIMITS_VERSION);
    }
    payload
}

pub fn video(ready: &Ready, published: bool) -> Value {
    let mut layers: Vec<&VideoLayer> = ready
        .streams
        .iter()
        .map(|grant| &grant.layer)
        .filter(|layer| published && layer.rid != VOICE_CAMERA_BACKUP_RID)
        .collect();
    layers.sort_by_key(|layer| layer.quality);
    let top = layers.last();
    json!({
        "audio_ssrc": ready.ssrc,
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
                    "active": layer.active,
                })
            })
            .collect::<Vec<_>>(),
    })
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
