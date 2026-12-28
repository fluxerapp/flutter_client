// SPDX-License-Identifier: AGPL-3.0-or-later

use std::collections::BTreeMap;

use fluxer_voice_client_core::{
    ConnectionId, PeerConnection, SsrcAssignment, SsrcKind, VideoTrack,
};
use fluxer_voice_protocol::signalling::VOICE_CAMERA_BACKUP_RID;
use serde::Deserialize;

use crate::command::ConnectionKind;

const CAMERA_BACKUP_LAYER: u8 = 3;

#[derive(Debug, Clone, PartialEq, Eq, Deserialize)]
pub struct VideoLayer {
    pub rid: String,
    pub ssrc: u32,
    #[serde(default)]
    pub rtx_ssrc: u32,
    #[serde(default)]
    pub quality: u8,
    #[serde(default)]
    pub active: bool,
}

#[derive(Debug, Clone, Default, PartialEq, Eq)]
pub struct Member {
    pub audio_ssrc: u32,
    pub video_ssrc: u32,
    pub layers: Vec<VideoLayer>,
}

pub struct Roster {
    local: PeerConnection,
    kind: ConnectionKind,
    members: BTreeMap<PeerConnection, Member>,
    early_audio: BTreeMap<PeerConnection, u32>,
}

impl Roster {
    pub fn new(local: PeerConnection, kind: ConnectionKind) -> Self {
        Self {
            local,
            kind,
            members: BTreeMap::new(),
            early_audio: BTreeMap::new(),
        }
    }

    pub fn join(&mut self, peer: PeerConnection) -> bool {
        if peer == self.local || self.members.contains_key(&peer) {
            return false;
        }
        let audio_ssrc = self.early_audio.remove(&peer).unwrap_or(0);
        self.members.insert(
            peer,
            Member {
                audio_ssrc,
                ..Member::default()
            },
        );
        true
    }

    pub fn leave(&mut self, peer: PeerConnection) -> bool {
        self.early_audio.remove(&peer);
        self.members.remove(&peer).is_some()
    }

    pub fn set_audio(&mut self, peer: PeerConnection, ssrc: u32) -> bool {
        if ssrc == 0 || peer == self.local {
            return false;
        }
        let Some(member) = self.members.get_mut(&peer) else {
            self.early_audio.insert(peer, ssrc);
            return false;
        };
        if member.audio_ssrc == ssrc {
            return false;
        }
        member.audio_ssrc = ssrc;
        true
    }

    pub fn set_video(
        &mut self,
        peer: PeerConnection,
        audio_ssrc: u32,
        video_ssrc: u32,
        layers: Vec<VideoLayer>,
    ) -> bool {
        let Some(member) = self.members.get_mut(&peer) else {
            return false;
        };
        if audio_ssrc != 0 {
            member.audio_ssrc = audio_ssrc;
        }
        member.video_ssrc = video_ssrc;
        member.layers = if video_ssrc == 0 { Vec::new() } else { layers };
        true
    }

    pub fn member(&self, peer: &PeerConnection) -> Option<&Member> {
        self.members.get(peer)
    }

    pub fn assignments(&self, peer: &PeerConnection) -> Vec<SsrcAssignment> {
        let Some(member) = self.members.get(peer) else {
            return Vec::new();
        };
        let mut assignments = Vec::with_capacity(1 + member.layers.len() * 2);
        if member.audio_ssrc != 0 {
            assignments.push(SsrcAssignment {
                ssrc: member.audio_ssrc,
                kind: SsrcKind::Audio(self.kind.audio_source()),
            });
        }
        assignments.extend(layer_assignments(self.kind.track(), &member.layers));
        assignments
    }
}

pub fn layer_assignments<'a>(
    track: VideoTrack,
    layers: impl IntoIterator<Item = &'a VideoLayer>,
) -> Vec<SsrcAssignment> {
    let backup =
        |layer: &VideoLayer| track == VideoTrack::Camera && layer.rid == VOICE_CAMERA_BACKUP_RID;
    let mut ordered: Vec<&VideoLayer> = layers.into_iter().collect();
    ordered.sort_by_key(|layer| (backup(layer), layer.quality));
    let mut next = 0;
    let mut assignments = Vec::with_capacity(ordered.len() * 2);
    for granted in ordered {
        let layer = if backup(granted) {
            CAMERA_BACKUP_LAYER
        } else {
            next += 1;
            next - 1
        };
        assignments.push(SsrcAssignment {
            ssrc: granted.ssrc,
            kind: SsrcKind::Video { track, layer },
        });
        if granted.rtx_ssrc != 0 {
            assignments.push(SsrcAssignment {
                ssrc: granted.rtx_ssrc,
                kind: SsrcKind::Rtx { track, layer },
            });
        }
    }
    assignments
}

pub fn peer(user_id: &str, session_id: &str) -> Option<PeerConnection> {
    Some(PeerConnection {
        user_id: user_id.parse().ok()?,
        session_id: ConnectionId::new(session_id)?,
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    fn layer(rid: &str, quality: u8, ssrc: u32) -> VideoLayer {
        VideoLayer {
            rid: rid.to_owned(),
            ssrc,
            rtx_ssrc: ssrc + 1,
            quality,
            active: true,
        }
    }

    fn roster() -> (Roster, PeerConnection) {
        let local = peer("1", "local").expect("local peer");
        let remote = peer("2", "remote").expect("remote peer");
        (Roster::new(local, ConnectionKind::Voice), remote)
    }

    #[test]
    fn a_member_joins_once_and_the_local_member_never() {
        let (mut roster, remote) = roster();
        assert!(roster.join(remote));
        assert!(!roster.join(remote));
        assert!(!roster.join(roster.local));
        assert!(roster.leave(remote));
        assert!(!roster.leave(remote));
    }

    #[test]
    fn an_early_speaking_report_is_applied_on_join() {
        let (mut roster, remote) = roster();
        assert!(!roster.set_audio(remote, 77));
        roster.join(remote);
        assert_eq!(roster.assignments(&remote)[0].ssrc, 77);
    }

    #[test]
    fn layers_are_ranked_by_quality_with_the_backup_last() {
        let (mut roster, remote) = roster();
        roster.join(remote);
        roster.set_video(
            remote,
            5,
            30,
            vec![
                layer("100", 100, 30),
                layer("b", 100, 40),
                layer("50", 50, 20),
            ],
        );
        let video: Vec<(u32, u8)> = roster
            .assignments(&remote)
            .into_iter()
            .filter_map(|assignment| match assignment.kind {
                SsrcKind::Video { layer, .. } => Some((assignment.ssrc, layer)),
                _ => None,
            })
            .collect();
        assert_eq!(video, vec![(20, 0), (30, 1), (40, CAMERA_BACKUP_LAYER)]);
    }
}
