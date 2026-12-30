// SPDX-License-Identifier: AGPL-3.0-or-later

use std::collections::BTreeMap;

use fluxer_voice_client_core::send::ladder::CAMERA_BACKUP_LAYER;
use fluxer_voice_client_core::{
    ConnectionId, PeerConnection, SsrcAssignment, SsrcKind, VideoTrack,
};
use fluxer_voice_protocol::signalling::VOICE_CAMERA_BACKUP_RID;
use serde::Deserialize;

use crate::command::ConnectionKind;
use crate::tracks::{PerTrack, TRACKS, audio_source, screen_audio_ssrc};

pub const SPEAKING_VOICE: u32 = 1;
pub const SPEAKING_SOUNDSHARE: u32 = 2;
pub const SPEAKING_PRIORITY: u32 = 4;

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
pub struct Source {
    pub audio_ssrc: u32,
    pub video_ssrc: u32,
    pub layers: Vec<VideoLayer>,
}

impl Source {
    pub fn is_live(&self) -> bool {
        self.video_ssrc != 0 && self.layers.iter().any(|layer| layer.active)
    }
}

pub type Member = PerTrack<Source>;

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
        let mut member = Member::default();
        member.get_mut(self.kind.track()).audio_ssrc = audio_ssrc;
        self.members.insert(peer, member);
        true
    }

    pub fn clear(&mut self) -> Vec<(PeerConnection, PerTrack<bool>)> {
        self.early_audio.clear();
        std::mem::take(&mut self.members)
            .into_iter()
            .map(|(peer, member)| (peer, PerTrack::new(|track| member.get(track).is_live())))
            .collect()
    }

    pub fn is_empty(&self) -> bool {
        self.members.is_empty()
    }

    pub fn leave(&mut self, peer: PeerConnection) -> bool {
        self.early_audio.remove(&peer);
        self.members.remove(&peer).is_some()
    }

    pub fn set_audio(&mut self, peer: PeerConnection, ssrc: u32, speaking: u32) -> bool {
        if ssrc == 0 || peer == self.local {
            return false;
        }
        let known = match self.members.get(&peer) {
            Some(member) => member.get(self.kind.track()).audio_ssrc,
            None => self.early_audio.get(&peer).copied().unwrap_or(0),
        };
        if known == ssrc || self.is_shared_audio(known, ssrc, speaking) {
            return false;
        }
        let Some(member) = self.members.get_mut(&peer) else {
            self.early_audio.insert(peer, ssrc);
            return false;
        };
        member.get_mut(self.kind.track()).audio_ssrc = ssrc;
        true
    }

    fn is_shared_audio(&self, microphone: u32, ssrc: u32, speaking: u32) -> bool {
        self.kind == ConnectionKind::Voice
            && (speaking & SPEAKING_SOUNDSHARE != 0
                || (speaking & SPEAKING_VOICE == 0
                    && microphone != 0
                    && ssrc == screen_audio_ssrc(microphone)))
    }

    pub fn set_video(
        &mut self,
        peer: PeerConnection,
        track: VideoTrack,
        audio_ssrc: u32,
        video_ssrc: u32,
        layers: Vec<VideoLayer>,
    ) -> bool {
        let Some(member) = self.members.get_mut(&peer) else {
            return false;
        };
        let source = member.get_mut(track);
        if audio_ssrc != 0 || track != self.kind.track() {
            source.audio_ssrc = audio_ssrc;
        }
        source.video_ssrc = video_ssrc;
        source.layers = if video_ssrc == 0 { Vec::new() } else { layers };
        true
    }

    pub fn members(&self) -> impl Iterator<Item = &Member> {
        self.members.values()
    }

    pub fn member(&self, peer: &PeerConnection) -> Option<&Member> {
        self.members.get(peer)
    }

    pub fn assignments(&self, peer: &PeerConnection) -> Vec<SsrcAssignment> {
        let Some(member) = self.members.get(peer) else {
            return Vec::new();
        };
        let mut assignments = Vec::new();
        for track in TRACKS {
            let source = member.get(track);
            if source.audio_ssrc != 0 {
                assignments.push(SsrcAssignment {
                    ssrc: source.audio_ssrc,
                    kind: SsrcKind::Audio(audio_source(track)),
                });
            }
            assignments.extend(layer_assignments(track, &source.layers));
        }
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
        assignments.extend(layer_ssrcs(track, granted, layer));
    }
    assignments
}

pub fn layer_ssrcs(
    track: VideoTrack,
    granted: &VideoLayer,
    layer: u8,
) -> impl Iterator<Item = SsrcAssignment> + use<> {
    let media = SsrcAssignment {
        ssrc: granted.ssrc,
        kind: SsrcKind::Video { track, layer },
    };
    let retransmission = (granted.rtx_ssrc != 0).then_some(SsrcAssignment {
        ssrc: granted.rtx_ssrc,
        kind: SsrcKind::Rtx { track, layer },
    });
    std::iter::once(media).chain(retransmission)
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
        assert!(!roster.set_audio(remote, 77, SPEAKING_VOICE));
        assert!(!roster.set_audio(remote, 78, 0));
        roster.join(remote);
        assert_eq!(roster.assignments(&remote)[0].ssrc, 77);
    }

    #[test]
    fn layers_are_ranked_by_quality_with_the_backup_last() {
        let (mut roster, remote) = roster();
        roster.join(remote);
        roster.set_video(
            remote,
            VideoTrack::Camera,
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

    #[test]
    fn a_shared_screen_keeps_its_own_audio() {
        let (mut roster, remote) = roster();
        roster.join(remote);
        roster.set_audio(remote, 5, 0);
        assert!(!roster.set_audio(remote, 6, SPEAKING_SOUNDSHARE));
        assert!(!roster.set_audio(remote, 6, 0));
        roster.set_video(
            remote,
            VideoTrack::Screen,
            6,
            40,
            vec![layer("100", 100, 40)],
        );
        let member = roster.member(&remote).expect("the member");
        assert_eq!(member.get(VideoTrack::Camera).audio_ssrc, 5);
        assert!(!member.get(VideoTrack::Camera).is_live());
        assert!(member.get(VideoTrack::Screen).is_live());
        assert_eq!(roster.assignments(&remote).len(), 4);
        roster.set_video(remote, VideoTrack::Screen, 0, 0, Vec::new());
        assert_eq!(roster.assignments(&remote).len(), 1);
        assert!(roster.set_audio(remote, 9, SPEAKING_VOICE));
    }
}
