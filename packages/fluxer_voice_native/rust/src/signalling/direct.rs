// SPDX-License-Identifier: AGPL-3.0-or-later

use std::collections::{BTreeMap, VecDeque};
use std::time::Duration;

use fluxer_voice_client_core::session::direct::{DirectInput, DirectOutput};
use fluxer_voice_protocol::direct::{
    DirectAvailability, DirectAvailabilityReason, DirectCandidate, DirectConsent, DirectEnd,
    DirectEndReason, DirectGrant, DirectIceServers, DirectMode, DirectOffer, DirectPath,
    DirectPeer, DirectPrepare, DirectRoomMode, DirectState, DirectStatus, DirectStatusReason,
    DirectSwitch, VOICE_DIRECT_CONSENT_PER_SECOND_MAX, VOICE_DIRECT_LINKS_MAX,
    VOICE_DIRECT_LOCAL_CANDIDATES_MAX,
};
use fluxer_voice_protocol::signalling::VoiceOpcode;
use serde::Deserialize;
use serde_json::{Value, json};
use tokio::time::Instant;

use super::want::LayerWant;
use crate::event::{DirectCallMode, DirectLinkState, DirectNotice, DirectPeerLink, DirectSnapshot};

const CONSENT_WINDOW: Duration = Duration::from_millis(1_250);
const CONSENT_RETRY: Duration = Duration::from_millis(500);
const WANT_LAYERS_MAX: usize = 64;

#[derive(Debug, Clone, Copy, Default, Deserialize)]
#[serde(default)]
pub struct Claim {
    consent: bool,
    eligible: bool,
    native: bool,
    relay_only: bool,
    mesh: bool,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
enum Phase {
    Preparing,
    Connected,
    Direct,
    Hosted,
}

struct Link {
    generation: u32,
    mode: DirectRoomMode,
    peer: DirectPeer,
    phase: Phase,
    ice_generation: u16,
    servers_rev: u32,
    grant_rev: u32,
    path: Option<DirectPath>,
    switched: Option<DirectMode>,
    last_status: Option<DirectStatus>,
    offer: Option<Value>,
    candidates: Vec<Value>,
}

impl Link {
    fn is_up(&self) -> bool {
        matches!(self.phase, Phase::Connected | Phase::Direct)
    }

    fn is_relayed(&self) -> bool {
        self.path == Some(DirectPath::Relay)
    }
}

struct Unreachable {
    peer: DirectPeer,
    direct_id: String,
    generation: u32,
}

enum Frame {
    Offer(Value),
    Candidate(Value),
    Status(DirectStatus),
    Consent(DirectConsent),
}

impl Frame {
    fn outlives_the_socket(&self) -> bool {
        matches!(self, Self::Status(status) if status.state == DirectState::Withdrawn)
    }

    fn encode(self) -> (VoiceOpcode, Value) {
        match self {
            Self::Offer(payload) => (VoiceOpcode::DirectOffer, payload),
            Self::Candidate(payload) => (VoiceOpcode::DirectCandidate, payload),
            Self::Status(status) => (VoiceOpcode::DirectStatus, status.to_value()),
            Self::Consent(consent) => (VoiceOpcode::DirectConsent, consent.to_value()),
        }
    }
}

#[derive(Default)]
pub struct Direct {
    claim: Option<Claim>,
    negotiated: bool,
    screen_on_link: bool,
    links: BTreeMap<String, Link>,
    unreachable: BTreeMap<String, Unreachable>,
    consent: bool,
    relay_only: bool,
    consent_seq: u64,
    consent_dirty: bool,
    consents_sent: VecDeque<Instant>,
    consent_retry: Option<Instant>,
    availability: Option<DirectAvailability>,
    notice: Option<DirectNotice>,
    wants: Option<String>,
    inputs: Vec<DirectInput>,
    frames: VecDeque<Frame>,
    published: Option<DirectSnapshot>,
}

impl Direct {
    pub fn new(claim: Option<Claim>) -> Self {
        let mut direct = Self {
            consent: claim.is_some_and(|claim| claim.consent),
            relay_only: claim.is_some_and(|claim| claim.relay_only),
            claim,
            ..Self::default()
        };
        direct.push_consent();
        direct
    }

    pub fn restart(&mut self, claim: Option<Claim>) {
        *self = Self {
            claim,
            consent: self.consent,
            relay_only: self.relay_only,
            consent_seq: self.consent_seq,
            consent_dirty: self.consent_seq > 0,
            published: self.published.take(),
            ..Self::default()
        };
        self.push_consent();
    }

    pub fn has_links(&self) -> bool {
        !self.links.is_empty()
    }

    pub fn enabled(&self) -> bool {
        self.claim.is_some_and(|claim| claim.native)
    }

    pub fn set_negotiated(&mut self, negotiated: bool) {
        self.negotiated = negotiated && self.enabled();
    }

    pub fn deadline(&self) -> Option<Instant> {
        self.consent_retry
    }

    pub fn take_inputs(&mut self) -> Vec<DirectInput> {
        std::mem::take(&mut self.inputs)
    }

    pub fn take_frames(&mut self, online: bool) -> Vec<(VoiceOpcode, Value)> {
        if online && self.negotiated {
            self.flush_consent();
            return self.frames.drain(..).map(Frame::encode).collect();
        }
        self.consent_retry = None;
        self.frames.retain(Frame::outlives_the_socket);
        while self.frames.len() > VOICE_DIRECT_LINKS_MAX {
            self.frames.pop_front();
        }
        Vec::new()
    }

    pub fn take_change(&mut self) -> Option<DirectSnapshot> {
        let next = self.snapshot()?;
        if self.published.as_ref() == Some(&next) {
            return None;
        }
        self.published = Some(next.clone());
        Some(next)
    }

    pub fn set_screen_on_link(&mut self, screen_on_link: bool) {
        self.screen_on_link = screen_on_link;
    }

    fn push_consent(&mut self) {
        if self.enabled() {
            self.inputs.push(DirectInput::Consent {
                consent: self.consent,
                relay_only: self.relay_only,
            });
        }
    }

    pub fn resumed(&mut self) {
        for link in self.links.values() {
            if link.phase == Phase::Preparing {
                self.frames.extend(link.offer.clone().map(Frame::Offer));
                self.frames
                    .extend(link.candidates.iter().cloned().map(Frame::Candidate));
            }
            self.frames
                .extend(link.last_status.clone().map(Frame::Status));
        }
    }

    pub fn set_consent(&mut self, consent: bool, relay_only: bool, seq: u64) {
        if seq <= self.consent_seq {
            return;
        }
        self.consent_seq = seq;
        self.consent_dirty = true;
        if consent == self.consent && relay_only == self.relay_only {
            return;
        }
        let withdrawn = (self.consent && !consent) || (relay_only && !self.relay_only);
        self.consent = consent;
        self.relay_only = relay_only;
        self.push_consent();
        if withdrawn {
            for (direct_id, link) in std::mem::take(&mut self.links) {
                self.close(direct_id, link, DirectStatusReason::Consent);
            }
            return;
        }
        for frame in &mut self.frames {
            if let Frame::Status(status) = frame
                && status.reason == Some(DirectStatusReason::Consent)
            {
                status.reason = Some(DirectStatusReason::Closed);
            }
        }
    }

    pub fn set_wants(&mut self, layers: &[LayerWant], audio_paused: bool) {
        if !self.enabled() {
            return;
        }
        let layers: Vec<Value> = layers
            .iter()
            .take(WANT_LAYERS_MAX)
            .map(|want| {
                json!({
                    "ssrc": want.ssrc,
                    "quality": want.quality,
                    "pixel_count": want.pixel_count,
                    "max_fps": want.max_framerate,
                })
            })
            .collect();
        let wants = json!({"layers": layers, "audio_paused": audio_paused}).to_string();
        if self.wants.as_ref() != Some(&wants) {
            self.inputs.push(DirectInput::Wants(wants.clone()));
            self.wants = Some(wants);
        }
    }

    pub fn peer_left(&mut self, connection_id: &str) {
        self.unreachable.remove(connection_id);
    }

    pub fn on_frame(&mut self, op: VoiceOpcode, d: &Value) {
        if !self.negotiated {
            return;
        }
        match op {
            VoiceOpcode::DirectPrepare => self.on_prepare(d),
            VoiceOpcode::DirectOffer => {
                if let Ok(offer) = DirectOffer::from_value(d)
                    && self.accepts_ice(&offer.direct_id, offer.generation, offer.ice_generation)
                {
                    self.inputs.push(DirectInput::RemoteOffer(d.to_string()));
                }
            }
            VoiceOpcode::DirectCandidate => {
                if let Ok(candidate) = DirectCandidate::from_value(d)
                    && self.accepts_ice(
                        &candidate.direct_id,
                        candidate.generation,
                        candidate.ice_generation,
                    )
                {
                    self.inputs
                        .push(DirectInput::RemoteCandidate(d.to_string()));
                }
            }
            VoiceOpcode::DirectSwitch => self.on_switch(d),
            VoiceOpcode::DirectEnd => self.on_end(d),
            VoiceOpcode::DirectIceServers => {
                if let Ok(servers) = DirectIceServers::from_value(d)
                    && let Some(link) = self.live(&servers.direct_id, servers.generation)
                    && servers.servers_rev > link.servers_rev
                {
                    link.servers_rev = servers.servers_rev;
                    self.inputs.push(DirectInput::IceServers(d.to_string()));
                }
            }
            VoiceOpcode::DirectGrant => {
                if let Ok(grant) = DirectGrant::from_value(d)
                    && let Some(link) = self.live(&grant.direct_id, grant.generation)
                    && grant.grant_rev > link.grant_rev
                {
                    link.grant_rev = grant.grant_rev;
                    self.inputs.push(DirectInput::Grant(d.to_string()));
                }
            }
            VoiceOpcode::DirectAvailability => {
                if let Ok(availability) = DirectAvailability::from_value(d) {
                    self.availability = Some(availability);
                }
            }
            _ => {}
        }
    }

    pub fn on_output(&mut self, output: &DirectOutput) {
        match output {
            DirectOutput::Offer(payload) => self.on_local_offer(payload),
            DirectOutput::Candidate(payload) => self.on_local_candidate(payload),
            DirectOutput::Status(payload) => self.on_local_status(payload),
        }
    }

    fn live(&mut self, direct_id: &str, generation: u32) -> Option<&mut Link> {
        self.links
            .get_mut(direct_id)
            .filter(|link| link.generation == generation)
    }

    fn accepts_ice(&mut self, direct_id: &str, generation: u32, ice_generation: u16) -> bool {
        let consent = self.consent;
        let Some(link) = self.live(direct_id, generation) else {
            return false;
        };
        if ice_generation < link.ice_generation || !consent {
            return false;
        }
        link.ice_generation = ice_generation;
        true
    }

    fn on_prepare(&mut self, d: &Value) {
        let Ok(prepare) = DirectPrepare::from_value(d) else {
            return;
        };
        if !self.consent {
            return;
        }
        if let Some(existing) = self.links.get(&prepare.direct_id)
            && existing.generation >= prepare.generation
        {
            return;
        }
        let replaced: Vec<String> = self
            .links
            .iter()
            .filter(|(direct_id, link)| {
                **direct_id == prepare.direct_id
                    || (prepare.mode == DirectRoomMode::Pair && link.mode == DirectRoomMode::Pair)
            })
            .map(|(direct_id, _)| direct_id.clone())
            .collect();
        for direct_id in replaced {
            if let Some(link) = self.links.remove(&direct_id) {
                self.inputs.push(DirectInput::Close {
                    direct_id,
                    generation: link.generation,
                });
            }
        }
        if self.links.len() >= VOICE_DIRECT_LINKS_MAX {
            return;
        }
        self.unreachable.remove(&prepare.peer.connection_id);
        self.links.insert(
            prepare.direct_id,
            Link {
                generation: prepare.generation,
                mode: prepare.mode,
                peer: prepare.peer,
                phase: Phase::Preparing,
                ice_generation: 1,
                servers_rev: prepare.servers_rev,
                grant_rev: prepare.grant_rev,
                path: None,
                switched: None,
                last_status: None,
                offer: None,
                candidates: Vec::new(),
            },
        );
        self.inputs.push(DirectInput::Prepare(d.to_string()));
    }

    fn on_switch(&mut self, d: &Value) {
        let Ok(switch) = DirectSwitch::from_value(d) else {
            return;
        };
        let Some(link) = self
            .live(&switch.direct_id, switch.generation)
            .filter(|link| link.mode == DirectRoomMode::Pair)
        else {
            return;
        };
        link.switched = Some(switch.mode);
        if switch.mode == DirectMode::Hosted && link.phase == Phase::Direct {
            link.phase = Phase::Connected;
        }
        self.inputs.push(DirectInput::Switch(d.to_string()));
    }

    fn on_end(&mut self, d: &Value) {
        let Ok(end) = DirectEnd::from_value(d) else {
            return;
        };
        if self.live(&end.direct_id, end.generation).is_none() {
            return;
        }
        self.inputs.push(DirectInput::End(d.to_string()));
        let Some(link) = self.links.remove(&end.direct_id) else {
            return;
        };
        let pair = link.mode == DirectRoomMode::Pair;
        if end.reason == DirectEndReason::Unreachable && !pair {
            self.unreachable.insert(
                link.peer.connection_id.clone(),
                Unreachable {
                    peer: link.peer,
                    direct_id: end.direct_id,
                    generation: end.generation,
                },
            );
        }
        let notice = end_notice(end.reason);
        if pair || notice == Some(DirectNotice::Disabled) {
            self.notice = notice;
        }
    }

    fn on_local_offer(&mut self, payload: &str) {
        let Some((d, offer)) =
            parse(payload).and_then(|d| DirectOffer::from_value(&d).ok().map(|offer| (d, offer)))
        else {
            return;
        };
        let Some(link) = self
            .live(&offer.direct_id, offer.generation)
            .filter(|link| offer.ice_generation >= link.ice_generation)
        else {
            return;
        };
        if offer.ice_generation > link.ice_generation || link.offer.is_none() {
            link.candidates.clear();
        }
        link.ice_generation = offer.ice_generation;
        link.offer = Some(d.clone());
        self.frames.push_back(Frame::Offer(d));
    }

    fn on_local_candidate(&mut self, payload: &str) {
        let Some((d, candidate)) = parse(payload).and_then(|d| {
            DirectCandidate::from_value(&d)
                .ok()
                .map(|candidate| (d, candidate))
        }) else {
            return;
        };
        let Some(link) = self
            .live(&candidate.direct_id, candidate.generation)
            .filter(|link| candidate.ice_generation == link.ice_generation)
        else {
            return;
        };
        if link.candidates.len() <= VOICE_DIRECT_LOCAL_CANDIDATES_MAX {
            link.candidates.push(d.clone());
        }
        self.frames.push_back(Frame::Candidate(d));
    }

    fn on_local_status(&mut self, payload: &str) {
        let Some(status) = parse(payload).and_then(|d| DirectStatus::from_value(&d).ok()) else {
            return;
        };
        let Some(link) = self.live(&status.direct_id, status.generation) else {
            if self.reports_network_for_unreachable(&status) {
                self.frames.push_back(Frame::Status(status));
            }
            return;
        };
        if status.ice_generation < link.ice_generation || link.last_status.as_ref() == Some(&status)
        {
            return;
        }
        link.ice_generation = status.ice_generation;
        link.last_status = Some(status.clone());
        link.path = status.path.or(link.path);
        let pair = link.mode == DirectRoomMode::Pair;
        match status.state {
            DirectState::Connected | DirectState::Up => link.phase = Phase::Connected,
            DirectState::Switched => {
                link.phase = Phase::Direct;
                self.notice = None;
            }
            DirectState::Path | DirectState::Checking => {}
            DirectState::Hosted => link.phase = Phase::Hosted,
            DirectState::Lost | DirectState::Failed | DirectState::Withdrawn => {
                link.phase = Phase::Hosted;
                if pair {
                    self.notice = failure_notice(&status);
                }
            }
        }
        self.frames.push_back(Frame::Status(status));
    }

    fn reports_network_for_unreachable(&self, status: &DirectStatus) -> bool {
        status.state == DirectState::Checking
            && status.reason == Some(DirectStatusReason::Network)
            && self.unreachable.values().any(|unreachable| {
                unreachable.direct_id == status.direct_id
                    && unreachable.generation == status.generation
            })
    }

    fn close(&mut self, direct_id: String, link: Link, reason: DirectStatusReason) {
        let withdrawn = link
            .last_status
            .is_some_and(|status| status.state == DirectState::Withdrawn);
        if !withdrawn {
            self.frames.push_back(Frame::Status(DirectStatus {
                direct_id: direct_id.clone(),
                generation: link.generation,
                ice_generation: link.ice_generation,
                state: DirectState::Withdrawn,
                path: None,
                family: None,
                reason: Some(reason),
            }));
        }
        self.inputs.push(DirectInput::Close {
            direct_id,
            generation: link.generation,
        });
    }

    fn flush_consent(&mut self) {
        self.consent_retry = None;
        if !self.consent_dirty {
            return;
        }
        let now = Instant::now();
        while self
            .consents_sent
            .front()
            .is_some_and(|sent| now.duration_since(*sent) >= CONSENT_WINDOW)
        {
            self.consents_sent.pop_front();
        }
        if self.consents_sent.len() >= VOICE_DIRECT_CONSENT_PER_SECOND_MAX as usize {
            self.consent_retry = Some(now + CONSENT_RETRY);
            return;
        }
        self.consents_sent.push_back(now);
        self.consent_dirty = false;
        self.frames.push_back(Frame::Consent(DirectConsent {
            consent: self.consent,
            relay_only: self.relay_only,
            seq: self.consent_seq,
        }));
    }

    fn snapshot(&self) -> Option<DirectSnapshot> {
        let claim = self.claim.filter(|claim| claim.eligible || claim.mesh)?;
        let hosted = DirectSnapshot {
            mode: DirectCallMode::Hosted,
            relayed: None,
            notice: None,
            screen_hosted: false,
            consent: self.consent,
            relay_only: self.relay_only,
            links: Vec::new(),
        };
        if !claim.native {
            return Some(DirectSnapshot {
                notice: Some(DirectNotice::Unsupported),
                ..hosted
            });
        }
        if claim.mesh {
            let links = self.peer_links();
            return Some(DirectSnapshot {
                mode: DirectCallMode::Mesh,
                relayed: links
                    .iter()
                    .filter(|link| link.state == DirectLinkState::Up)
                    .map(|link| link.relayed)
                    .reduce(|any, relayed| any || relayed),
                notice: if self.consent {
                    self.notice
                } else {
                    Some(DirectNotice::Consent)
                },
                links,
                ..hosted
            });
        }
        let direct = self
            .links
            .values()
            .find(|link| link.phase == Phase::Direct && link.switched == Some(DirectMode::Direct));
        Some(match direct {
            Some(link) => DirectSnapshot {
                mode: DirectCallMode::Direct,
                relayed: link.path.map(|_| link.is_relayed()),
                screen_hosted: !self.screen_on_link,
                ..hosted
            },
            None => DirectSnapshot {
                notice: self.hosted_notice(),
                ..hosted
            },
        })
    }

    fn peer_links(&self) -> Vec<DirectPeerLink> {
        let mut links: Vec<DirectPeerLink> = self
            .links
            .values()
            .map(|link| DirectPeerLink {
                user_id: link.peer.user_id.clone(),
                session_id: link.peer.connection_id.clone(),
                state: if link.is_up() {
                    DirectLinkState::Up
                } else {
                    DirectLinkState::Connecting
                },
                relayed: link.is_relayed(),
            })
            .chain(self.unreachable.values().map(|unreachable| DirectPeerLink {
                user_id: unreachable.peer.user_id.clone(),
                session_id: unreachable.peer.connection_id.clone(),
                state: DirectLinkState::Unreachable,
                relayed: false,
            }))
            .collect();
        links.sort_by(|left, right| left.session_id.cmp(&right.session_id));
        links
    }

    fn hosted_notice(&self) -> Option<DirectNotice> {
        if !self.consent {
            return Some(DirectNotice::Consent);
        }
        match self
            .availability
            .and_then(|availability| availability.reason)
        {
            Some(DirectAvailabilityReason::PeerWeb) => Some(DirectNotice::PeerWeb),
            Some(DirectAvailabilityReason::PeerUnsupported) => Some(DirectNotice::PeerUnsupported),
            Some(DirectAvailabilityReason::Disabled) => Some(DirectNotice::Disabled),
            None => self.notice,
        }
    }
}

fn parse(payload: &str) -> Option<Value> {
    serde_json::from_str(payload).ok()
}

fn failure_notice(status: &DirectStatus) -> Option<DirectNotice> {
    match status.reason {
        Some(DirectStatusReason::Consent | DirectStatusReason::Moving) => None,
        _ if status.state == DirectState::Lost => Some(DirectNotice::Lost),
        _ => Some(DirectNotice::Failed),
    }
}

fn end_notice(reason: DirectEndReason) -> Option<DirectNotice> {
    match reason {
        DirectEndReason::ThirdMember => Some(DirectNotice::ThirdMember),
        DirectEndReason::Failed
        | DirectEndReason::Timeout
        | DirectEndReason::Attempts
        | DirectEndReason::Unreachable => Some(DirectNotice::Failed),
        DirectEndReason::Lost => Some(DirectNotice::Lost),
        DirectEndReason::Moving => Some(DirectNotice::Moving),
        DirectEndReason::Withdrawn => Some(DirectNotice::Consent),
        DirectEndReason::Disabled => Some(DirectNotice::Disabled),
        DirectEndReason::Grant => Some(DirectNotice::Grant),
        DirectEndReason::Left | DirectEndReason::Replaced | DirectEndReason::Budget => None,
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    const ID: &str = "0123456789abcdef0123456789abcdef";

    fn direct(consent: bool, mesh: bool) -> Direct {
        let mut direct = Direct::new(Some(Claim {
            consent,
            eligible: true,
            native: true,
            relay_only: false,
            mesh,
        }));
        direct.set_negotiated(true);
        direct.set_screen_on_link(true);
        direct.take_inputs();
        direct
    }

    fn prepare(generation: u32, mode: &str) -> Value {
        json!({
            "direct_id": ID,
            "generation": generation,
            "mode": mode,
            "peer": {"user_id": "202", "connection_id": "bob"},
            "role": "controlling",
            "probe_ms": 8_000,
            "relay_only": false,
            "ice_servers": [{"urls": ["stun:127.0.0.1:3478"]}],
            "ice_expires_ms": 3_600_000,
            "servers_rev": 1,
            "peer_video": [],
            "grant_rev": 1,
            "grant": [{
                "source": "mic",
                "ssrc": 10,
                "codec": "opus",
                "payload_type": 120,
                "max_bitrate": 64_000,
                "allowed": true,
            }],
            "peer_grant": [{"source": "mic", "allowed": true, "max_bitrate": 64_000}],
        })
    }

    fn status(generation: u32, state: &str, path: Option<&str>) -> DirectOutput {
        let mut payload = json!({
            "direct_id": ID,
            "generation": generation,
            "ice_generation": 1,
            "state": state,
        });
        if let Some(path) = path {
            payload["path"] = json!(path);
            payload["family"] = json!("v4");
        }
        DirectOutput::Status(payload.to_string())
    }

    fn switch(mode: &str) -> Value {
        json!({"direct_id": ID, "generation": 1, "mode": mode})
    }

    fn end(reason: &str) -> Value {
        json!({"direct_id": ID, "generation": 1, "reason": reason})
    }

    fn go_direct(direct: &mut Direct) {
        direct.on_frame(VoiceOpcode::DirectPrepare, &prepare(1, "pair"));
        direct.on_output(&status(1, "connected", Some("host")));
        direct.on_frame(VoiceOpcode::DirectSwitch, &switch("direct"));
        direct.on_output(&status(1, "switched", Some("host")));
    }

    fn mode(direct: &Direct) -> DirectCallMode {
        direct.snapshot().expect("an eligible call").mode
    }

    #[test]
    fn a_pair_goes_direct_and_back() {
        let mut direct = direct(true, false);
        go_direct(&mut direct);
        assert_eq!(direct.take_inputs().len(), 2);
        let snapshot = direct.take_change().expect("a change");
        assert_eq!(snapshot.mode, DirectCallMode::Direct);
        assert_eq!(snapshot.relayed, Some(false));
        assert!(!snapshot.screen_hosted);
        assert!(direct.take_change().is_none());

        direct.on_frame(VoiceOpcode::DirectEnd, &end("third_member"));
        let snapshot = direct.take_change().expect("a change");
        assert_eq!(snapshot.mode, DirectCallMode::Hosted);
        assert_eq!(snapshot.notice, Some(DirectNotice::ThirdMember));
    }

    #[test]
    fn nothing_connects_without_consent() {
        let mut direct = direct(false, false);
        direct.on_frame(VoiceOpcode::DirectPrepare, &prepare(1, "pair"));
        assert!(direct.take_inputs().is_empty());
        assert_eq!(
            direct.snapshot().and_then(|snapshot| snapshot.notice),
            Some(DirectNotice::Consent)
        );
    }

    #[test]
    fn withdrawing_consent_closes_the_link_even_while_offline() {
        let mut direct = direct(true, false);
        go_direct(&mut direct);
        direct.take_inputs();
        direct.take_frames(true);
        direct.set_consent(false, false, 1);
        let inputs = direct.take_inputs();
        assert!(matches!(
            inputs[0],
            DirectInput::Consent { consent: false, .. }
        ));
        assert!(matches!(inputs[1], DirectInput::Close { .. }));
        assert_eq!(mode(&direct), DirectCallMode::Hosted);
        assert!(direct.take_frames(false).is_empty());
        let frames = direct.take_frames(true);
        assert_eq!(frames[0].0, VoiceOpcode::DirectStatus);
        assert_eq!(frames[0].1["reason"], "consent");
        assert_eq!(frames[1].0, VoiceOpcode::DirectConsent);
        assert_eq!(frames[1].1["seq"], 1);
    }

    #[test]
    fn hiding_the_address_drops_a_link_that_shows_it() {
        let mut direct = direct(true, false);
        go_direct(&mut direct);
        direct.take_inputs();
        direct.set_consent(true, true, 1);
        assert!(matches!(direct.take_inputs()[1], DirectInput::Close { .. }));
    }

    #[test]
    fn consent_changes_stay_under_the_server_limit() {
        let mut direct = direct(true, false);
        for seq in 1..=3 {
            direct.set_consent(seq % 2 == 0, false, seq);
            direct.take_frames(true);
        }
        assert!(direct.deadline().is_some());
        assert!(direct.consent_dirty);
        direct.take_frames(false);
        assert!(direct.deadline().is_none());
        assert!(direct.consent_dirty);
        direct.set_consent(true, false, 2);
        assert_eq!(direct.consent_seq, 3);
    }

    #[test]
    fn an_attempt_is_repeated_after_a_resume() {
        let mut direct = direct(true, false);
        direct.on_frame(VoiceOpcode::DirectPrepare, &prepare(2, "pair"));
        direct.on_output(&status(1, "connected", Some("host")));
        assert!(direct.take_frames(true).is_empty());
        direct.on_output(&status(2, "checking", None));
        assert_eq!(direct.take_frames(true).len(), 1);
        direct.on_output(&status(2, "checking", None));
        assert!(direct.take_frames(true).is_empty());
        direct.resumed();
        assert_eq!(direct.take_frames(true).len(), 1);
    }

    #[test]
    fn a_mesh_lists_who_cannot_be_reached() {
        let mut direct = direct(true, true);
        direct.on_frame(VoiceOpcode::DirectPrepare, &prepare(1, "mesh"));
        direct.on_output(&status(1, "up", Some("relay")));
        let snapshot = direct.snapshot().expect("a mesh");
        assert_eq!(snapshot.mode, DirectCallMode::Mesh);
        assert_eq!(snapshot.relayed, Some(true));
        assert_eq!(snapshot.links[0].state, DirectLinkState::Up);

        direct.on_frame(VoiceOpcode::DirectEnd, &end("unreachable"));
        let snapshot = direct.snapshot().expect("a mesh");
        assert_eq!(snapshot.relayed, None);
        assert_eq!(snapshot.links[0].state, DirectLinkState::Unreachable);
        direct.peer_left("bob");
        assert!(direct.snapshot().expect("a mesh").links.is_empty());
    }

    #[test]
    fn a_client_the_server_calls_unsupported_stays_hosted() {
        let mut direct = Direct::new(Some(Claim {
            consent: true,
            eligible: true,
            ..Claim::default()
        }));
        direct.set_negotiated(true);
        direct.on_frame(VoiceOpcode::DirectPrepare, &prepare(1, "pair"));
        assert!(direct.take_inputs().is_empty());
        assert_eq!(
            direct.snapshot().and_then(|snapshot| snapshot.notice),
            Some(DirectNotice::Unsupported)
        );
        assert!(Direct::new(None).snapshot().is_none());
    }
}
