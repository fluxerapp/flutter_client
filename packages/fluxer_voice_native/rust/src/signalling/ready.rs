// SPDX-License-Identifier: AGPL-3.0-or-later

use std::collections::HashMap;
use std::time::Duration;

use base64::Engine;
use base64::engine::general_purpose::{STANDARD, URL_SAFE_NO_PAD};
use fluxer_voice_client_core::session::{AUDIO_CEILING_MAX_BPS, AUDIO_CEILING_MIN_BPS};
use fluxer_voice_client_core::transport::quinn::QuinnTarget;
use fluxer_voice_client_core::{
    AudioLimits, ClientConfig, ConnectToken, DegradationPreference, IdentityHandle, LayerGrant,
    LayerLimit, LocalMember, MediaProtection, PeerConnection, SinkWant, SourceLimit,
    SsrcAssignment, SsrcKind, VideoTrack, VoiceQosNegotiation,
};
use fluxer_voice_protocol::media_contract::VOICE_VIDEO_CODECS;
use fluxer_voice_protocol::qos::{MediaLimits, QosDegradation};
use fluxer_voice_protocol::quic::endpoint::QuicTlsAuthentication;
use fluxer_voice_protocol::signalling::VoiceMediaSource;
use serde::Deserialize;
use serde_json::{Value, json};

use super::roster::{VideoLayer, layer_assignments};
use crate::command::{ConnectRequest, ConnectionKind};
use crate::media::{MediaPlan, OwnedLimits};
use crate::tracks::{TRACKS, audio_source, screen_audio_ssrc, source_name};

const DAVE_IDENTITY: IdentityHandle = IdentityHandle(1);
const QUALITY_MAX: u64 = 100;

#[derive(Debug, Clone, Deserialize)]
pub struct StreamGrant {
    pub source: String,
    #[serde(flatten)]
    pub layer: VideoLayer,
    pub max_bitrate: u32,
    pub max_framerate: u32,
}

#[derive(Deserialize)]
struct Tls {
    mode: String,
    #[serde(default)]
    leaf_certificate_sha256s: Vec<String>,
}

#[derive(Deserialize)]
pub struct Ready {
    pub ssrc: u32,
    pub ip: String,
    pub port: u16,
    #[serde(default)]
    pub hostname: Option<String>,
    #[serde(default)]
    pub streams: Vec<StreamGrant>,
    media_capabilities: u64,
    connect_token: String,
    quic_tls_authentication: Tls,
    #[serde(default)]
    qos_limits: Option<u16>,
}

impl Ready {
    pub fn plan(&self, request: &ConnectRequest, local: PeerConnection) -> Option<MediaPlan> {
        let ssrcs: Vec<SsrcAssignment> = TRACKS
            .into_iter()
            .filter(|track| self.carries(request.kind, *track))
            .flat_map(|track| {
                let audio = SsrcAssignment {
                    ssrc: self.audio_ssrc(request.kind, track),
                    kind: SsrcKind::Audio(audio_source(track)),
                };
                std::iter::once(audio).chain(self.layers(track))
            })
            .collect();
        let grants: Vec<LayerGrant> = ssrcs
            .iter()
            .filter_map(|assignment| {
                let SsrcKind::Video { track, layer } = assignment.kind else {
                    return None;
                };
                let grant = self
                    .streams
                    .iter()
                    .find(|grant| grant.layer.ssrc == assignment.ssrc)?;
                Some(LayerGrant {
                    track,
                    layer,
                    max_bitrate_bps: grant.max_bitrate,
                    max_framerate: grant.max_framerate,
                })
            })
            .collect();
        let token = ConnectToken::from_slice(&STANDARD.decode(&self.connect_token).ok()?).ok()?;
        let protection = if request.stage {
            MediaProtection::Transport
        } else {
            MediaProtection::Dave
        };
        let config = ClientConfig::new(
            token,
            self.media_capabilities,
            LocalMember {
                user_id: local.user_id,
                session_id: local.session_id,
                identity: DAVE_IDENTITY,
            },
            &ssrcs,
            &grants,
        )
        .ok()?
        .with_media_protection(protection)
        .with_receive_only(request.receive_only, 1);
        Some(MediaPlan {
            target: QuinnTarget {
                hostname: self.hostname.clone().unwrap_or_else(|| self.ip.clone()),
                port: self.port,
                tls: self.quic_tls_authentication.parse()?,
                packet_priority: true,
            },
            config,
            qos: self.qos(),
        })
    }

    pub fn qos(&self) -> VoiceQosNegotiation {
        self.qos_limits
            .map_or(VoiceQosNegotiation::Legacy, |version| {
                VoiceQosNegotiation::Negotiated { version }
            })
    }

    pub fn carries(&self, kind: ConnectionKind, track: VideoTrack) -> bool {
        track == kind.track()
            || (kind == ConnectionKind::Voice && self.granted(track).next().is_some())
    }

    pub fn audio_ssrc(&self, kind: ConnectionKind, track: VideoTrack) -> u32 {
        if track == kind.track() {
            self.ssrc
        } else {
            screen_audio_ssrc(self.ssrc)
        }
    }

    pub fn granted(&self, track: VideoTrack) -> impl Iterator<Item = &VideoLayer> {
        self.streams
            .iter()
            .filter(move |grant| grant.source == source_name(track))
            .map(|grant| &grant.layer)
    }

    pub fn layers(&self, track: VideoTrack) -> Vec<SsrcAssignment> {
        layer_assignments(track, self.granted(track))
    }

    pub fn own_sink_wants(&self, wants: &Value) -> Vec<SinkWant> {
        self.streams
            .iter()
            .filter_map(|grant| {
                let ssrc = grant.layer.ssrc.to_string();
                let quality = wants.get(&ssrc)?.as_u64()?.min(QUALITY_MAX);
                Some(SinkWant {
                    ssrc: grant.layer.ssrc,
                    quality: u8::try_from(quality).ok()?,
                    pixel_count: wants
                        .get("pixelCounts")
                        .and_then(|pixels| pixels.get(&ssrc)?.as_u64()),
                })
            })
            .collect()
    }

    pub fn limits(&self, limits: &MediaLimits) -> OwnedLimits {
        let slots: HashMap<u32, (VideoTrack, u8)> = TRACKS
            .into_iter()
            .flat_map(|track| self.layers(track))
            .filter_map(|assignment| match assignment.kind {
                SsrcKind::Video { track, layer } => Some((assignment.ssrc, (track, layer))),
                _ => None,
            })
            .collect();
        let layers = limits
            .sources
            .iter()
            .flat_map(|source| &source.layers)
            .filter_map(|limit| {
                let (track, layer) = *slots.get(&limit.ssrc)?;
                Some(LayerLimit {
                    grant: LayerGrant {
                        track,
                        layer,
                        max_bitrate_bps: u32::try_from(limit.max_bitrate).unwrap_or(u32::MAX),
                        max_framerate: limit.max_framerate,
                    },
                    max_pixels: Some(limit.max_pixels),
                    max_long_edge: Some(limit.max_resolution.width()),
                    active: limit.active,
                })
            })
            .collect();
        let sources = limits
            .sources
            .iter()
            .map(|source| {
                let track = match source.source {
                    VoiceMediaSource::Camera => VideoTrack::Camera,
                    VoiceMediaSource::Screen => VideoTrack::Screen,
                };
                SourceLimit {
                    track,
                    degradation: match source.degradation {
                        QosDegradation::MaintainResolution => {
                            DegradationPreference::MaintainResolution
                        }
                        QosDegradation::MaintainFramerate => {
                            DegradationPreference::MaintainFramerate
                        }
                        QosDegradation::Balanced => DegradationPreference::Balanced,
                    },
                    active: source.active,
                }
            })
            .collect();
        OwnedLimits {
            revision: limits.revision,
            layers,
            sources,
            audio: AudioLimits {
                microphone_max_bps: audio_ceiling(limits.audio.mic_max_bitrate),
                screen_audio_max_bps: audio_ceiling(limits.audio.screen_audio_max_bitrate),
            },
            attest: limits.attest.as_ref().map(|attest| {
                (
                    attest.ssrcs.clone(),
                    Duration::from_millis(u64::from(attest.interval_ms)),
                )
            }),
        }
    }
}

impl Tls {
    fn parse(&self) -> Option<QuicTlsAuthentication> {
        match self.mode.as_str() {
            "web_pki" => Some(QuicTlsAuthentication::WebPki),
            "certificate_hash" => {
                let leaf_certificate_sha256s = self
                    .leaf_certificate_sha256s
                    .iter()
                    .map(|hash| hex::decode(hash).ok()?.try_into().ok())
                    .collect::<Option<Vec<[u8; 32]>>>()?;
                Some(QuicTlsAuthentication::CertificateHash {
                    leaf_certificate_sha256s,
                })
            }
            _ => None,
        }
    }
}

fn audio_ceiling(bps: u32) -> Option<u32> {
    (bps != 0).then(|| bps.clamp(AUDIO_CEILING_MIN_BPS, AUDIO_CEILING_MAX_BPS))
}

pub fn token_claim(token: &str, name: &str) -> Option<Value> {
    let claims = URL_SAFE_NO_PAD.decode(token.split('.').nth(1)?).ok()?;
    let mut claims: Value = serde_json::from_slice(&claims).ok()?;
    Some(claims.get_mut(name)?.take()).filter(|claim| !claim.is_null())
}

pub fn codecs(request: &ConnectRequest) -> Value {
    let mut codecs = vec![json!({
        "name": "opus",
        "type": "audio",
        "priority": 1_000,
        "payload_type": 120,
    })];
    let listed =
        |names: &[String], name: &str| names.iter().any(|listed| listed.eq_ignore_ascii_case(name));
    for codec in &VOICE_VIDEO_CODECS {
        let encode = listed(&request.encodable_codecs, codec.protocol_name);
        let decode = listed(&request.decodable_codecs, codec.protocol_name);
        if encode || decode {
            codecs.push(json!({
                "name": codec.protocol_name,
                "type": "video",
                "priority": codec.priority,
                "payload_type": codec.payload_type,
                "rtx_payload_type": codec.rtx_payload_type,
                "encode": encode,
                "decode": decode,
            }));
        }
    }
    Value::Array(codecs)
}

#[cfg(test)]
mod tests {
    use super::*;

    fn tls(mode: &str, hashes: &[&str]) -> Option<QuicTlsAuthentication> {
        Tls {
            mode: mode.to_owned(),
            leaf_certificate_sha256s: hashes.iter().map(|hash| (*hash).to_owned()).collect(),
        }
        .parse()
    }

    fn request(encodable: &[&str], decodable: &[&str]) -> ConnectRequest {
        serde_json::from_value(json!({
            "connection": 1,
            "kind": "voice",
            "endpoint": "voice.example.com",
            "token": "token",
            "server_id": "1",
            "channel_id": "2",
            "user_id": "3",
            "session_id": "self",
            "encodable_codecs": encodable,
            "decodable_codecs": decodable,
        }))
        .expect("a valid request")
    }

    #[test]
    fn only_supported_video_codecs_are_offered() {
        let audio_only = codecs(&request(&[], &[]));
        assert_eq!(audio_only.as_array().map(Vec::len), Some(1));
        let video = codecs(&request(&[], &["h264"]));
        assert_eq!(video[1]["name"], "H264");
        assert_eq!(video[1]["encode"], false);
        assert_eq!(video[1]["decode"], true);
    }

    #[test]
    fn certificates_are_pinned_or_checked_against_the_web_roots() {
        assert!(matches!(
            tls("web_pki", &[]),
            Some(QuicTlsAuthentication::WebPki)
        ));
        assert!(matches!(
            tls("certificate_hash", &["ab".repeat(32).as_str()]),
            Some(QuicTlsAuthentication::CertificateHash { leaf_certificate_sha256s })
                if leaf_certificate_sha256s == [[0xab; 32]]
        ));
        assert!(tls("certificate_hash", &["abcd"]).is_none());
        assert!(tls("none", &[]).is_none());
    }

    #[test]
    fn viewers_are_counted_only_for_streams_this_client_sends() {
        let ready: Ready = serde_json::from_value(json!({
            "ssrc": 1,
            "ip": "127.0.0.1",
            "port": 1,
            "media_capabilities": 0,
            "connect_token": "",
            "quic_tls_authentication": {"mode": "web_pki"},
            "streams": [{
                "source": "camera",
                "rid": "100",
                "ssrc": 20,
                "rtx_ssrc": 21,
                "quality": 100,
                "max_bitrate": 1,
                "max_framerate": 30,
            }],
        }))
        .expect("a valid ready");
        let wants = ready.own_sink_wants(&json!({
            "any": 1,
            "20": 0,
            "77": 100,
            "pixelCounts": {"20": 921_600},
        }));
        assert_eq!(wants.len(), 1);
        assert_eq!((wants[0].ssrc, wants[0].quality), (20, 0));
        assert_eq!(wants[0].pixel_count, Some(921_600));
        assert!(ready.own_sink_wants(&json!({"any": 1})).is_empty());
    }

    #[test]
    fn a_screen_on_the_voice_connection_has_its_own_audio() {
        let grant = |source: &str, ssrc: u32| {
            json!({
                "source": source,
                "rid": "100",
                "ssrc": ssrc,
                "rtx_ssrc": ssrc + 1,
                "quality": 100,
                "max_bitrate": 1,
                "max_framerate": 30,
            })
        };
        let ready = |streams: Vec<Value>| -> Ready {
            serde_json::from_value(json!({
                "ssrc": 1,
                "ip": "127.0.0.1",
                "port": 1,
                "media_capabilities": 0,
                "connect_token": "",
                "quic_tls_authentication": {"mode": "web_pki"},
                "streams": streams,
            }))
            .expect("a valid ready")
        };
        let camera = ready(vec![grant("camera", 20)]);
        assert!(camera.carries(ConnectionKind::Voice, VideoTrack::Camera));
        assert!(!camera.carries(ConnectionKind::Voice, VideoTrack::Screen));
        let both = ready(vec![grant("camera", 20), grant("screen", 30)]);
        assert!(both.carries(ConnectionKind::Voice, VideoTrack::Screen));
        assert_eq!(
            both.audio_ssrc(ConnectionKind::Voice, VideoTrack::Screen),
            2
        );
        assert_eq!(both.granted(VideoTrack::Screen).count(), 1);
        let stream = ready(vec![grant("screen", 30)]);
        assert!(!stream.carries(ConnectionKind::StreamPublish, VideoTrack::Camera));
        assert_eq!(
            stream.audio_ssrc(ConnectionKind::StreamPublish, VideoTrack::Screen),
            1
        );
        assert_eq!(screen_audio_ssrc(u32::MAX), u32::MAX - 1);
    }

    #[test]
    fn a_missing_audio_ceiling_means_no_limit() {
        assert_eq!(audio_ceiling(0), None);
        assert_eq!(audio_ceiling(1_000), Some(AUDIO_CEILING_MIN_BPS));
        assert_eq!(audio_ceiling(64_000), Some(64_000));
    }
}
