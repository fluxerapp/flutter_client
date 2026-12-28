// SPDX-License-Identifier: AGPL-3.0-or-later

use std::sync::Arc;
use std::time::Duration;

use fluxer_voice_client_core::{
    DaveOutbound, MediaSinkState, PeerConnection, SessionDescription, TransportEnd,
};
use fluxer_voice_protocol::commit_welcome::commit_welcome_frames;
use fluxer_voice_protocol::qos::MediaLimits;
use fluxer_voice_protocol::signalling::{VOICE_DAVE_PROTOCOL_VERSION, VoiceOpcode};
use futures_util::{SinkExt, StreamExt};
use serde::de::DeserializeOwned;
use serde_json::{Map, Value, json};
use tokio::sync::mpsc::{UnboundedReceiver, unbounded_channel};
use tokio::time::{Instant, sleep_until, timeout};
use tokio_tungstenite::Connector;
use tokio_tungstenite::tungstenite::Message;
use tokio_tungstenite::tungstenite::protocol::CloseFrame;
use tokio_tungstenite::tungstenite::protocol::frame::coding::CloseCode;
use url::Url;

use super::close::{close_reason, resumable};
use super::frame::{self, Decoded, Inbound, Payload};
use super::outbox::{DaveSent, Outbox};
use super::payload::{
    self, Client, Clients, Description, PrepareEpoch, Speaking, Transition, Video,
};
use super::ready::{self, Ready};
use super::roster::{self, Roster};
use super::socket::{self, Socket};
use crate::command::{ConnectRequest, ConnectionKind, VideoWant};
use crate::event::{CloseReason, ConnectionState, Event, EventSink};
use crate::media::hub::AudioHub;
use crate::media::{DaveMessage, MediaCommand, MediaHandle, MediaNotice, MediaThread};
use crate::video::VideoSink;

const QUALITY_FULL: u8 = 100;
const RESUME_WINDOW: Duration = Duration::from_secs(60);
const SETUP_TIMEOUT: Duration = Duration::from_secs(30);
const RESUME_REPLY_TIMEOUT: Duration = Duration::from_secs(10);
const RESUMES_MAX: usize = 20;
const STABLE_AFTER: Duration = Duration::from_secs(30);
const CLOSE_TIMEOUT: Duration = Duration::from_millis(500);
const RETRY_DELAYS_MS: [u64; 6] = [0, 500, 1_000, 2_000, 4_000, 5_000];
const HEARTBEATS_MISSED_MAX: u32 = 2;
const HEARTBEAT_INTERVAL_DEFAULT: Duration = Duration::from_millis(13_750);
const SPEAKING_VOICE: u32 = 1;
const SPEAKING_SOUNDSHARE: u32 = 2;

pub enum Control {
    Wants(Vec<VideoWant>),
    Publish(bool),
    Close,
}

pub struct SessionConfig {
    pub request: ConnectRequest,
    pub events: EventSink,
    pub hub: Arc<AudioHub>,
    pub video: VideoSink,
    pub controls: UnboundedReceiver<Control>,
}

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
enum Phase {
    Identifying,
    ConnectingMedia,
    Selecting,
    Established,
}

enum Step {
    Continue,
    Resume,
    Close(CloseReason),
}

enum Wake {
    Frame(Option<Result<Message, tokio_tungstenite::tungstenite::Error>>),
    Control(Option<Control>),
    Notice(Option<MediaNotice>),
    Heartbeat,
    Deadline,
}

struct Heartbeat {
    interval: Duration,
    next: Instant,
    missed: u32,
    acked: Instant,
    nonce: u64,
}

impl Heartbeat {
    fn new() -> Self {
        let now = Instant::now();
        Self {
            interval: HEARTBEAT_INTERVAL_DEFAULT,
            next: now + HEARTBEAT_INTERVAL_DEFAULT,
            missed: 0,
            acked: now,
            nonce: 0,
        }
    }
}

pub struct Session {
    request: ConnectRequest,
    local: PeerConnection,
    events: EventSink,
    media: MediaThread,
    controls: UnboundedReceiver<Control>,
    notices: UnboundedReceiver<MediaNotice>,
    url: Url,
    connector: Option<Connector>,
    socket: Option<Socket>,
    phase: Phase,
    resuming: bool,
    sequence: Option<u16>,
    heartbeat: Heartbeat,
    deadline: Instant,
    ready: Option<Ready>,
    roster: Roster,
    outbox: Outbox,
    resumes: usize,
    connected_since: Instant,
    video_announced: bool,
    speaking: bool,
    published: bool,
    wants: Vec<VideoWant>,
    listing: bool,
}

impl Session {
    pub fn start(config: SessionConfig) -> Result<Self, CloseReason> {
        let SessionConfig {
            request,
            events,
            hub,
            video,
            controls,
        } = config;
        let local =
            roster::peer(&request.user_id, &request.session_id).ok_or(CloseReason::Rejected)?;
        let url = frame::voice_url(&request.endpoint).ok_or(CloseReason::Rejected)?;
        let connector = if url.scheme() == "wss" {
            Some(socket::tls().ok_or(CloseReason::Internal)?)
        } else {
            None
        };
        let (sender, notices) = unbounded_channel();
        let media = MediaThread::spawn(
            request.connection,
            request.kind,
            sender,
            events.clone(),
            hub,
            video,
        )
        .map_err(|_| CloseReason::Internal)?;
        Ok(Self {
            local,
            events,
            media,
            controls,
            notices,
            url,
            connector,
            socket: None,
            phase: Phase::Identifying,
            resuming: false,
            sequence: None,
            heartbeat: Heartbeat::new(),
            deadline: Instant::now() + SETUP_TIMEOUT,
            ready: None,
            roster: Roster::new(local, request.kind),
            outbox: Outbox::default(),
            resumes: 0,
            connected_since: Instant::now(),
            video_announced: false,
            speaking: false,
            published: false,
            wants: Vec::new(),
            listing: true,
            request,
        })
    }

    pub fn media(&self) -> MediaHandle {
        self.media.handle()
    }

    pub async fn run(mut self) {
        self.post_state(ConnectionState::Connecting, None);
        let reason = self.drive().await;
        self.shut_down().await;
        self.media.stop();
        let connection = self.request.connection;
        let events = self.events.clone();
        let _ = tokio::task::spawn_blocking(move || drop(self)).await;
        events.post(Event::State {
            connection,
            state: ConnectionState::Closed,
            reason: Some(reason),
        });
    }

    async fn drive(&mut self) -> CloseReason {
        match self.open().await {
            Ok(Some(socket)) => self.socket = Some(socket),
            Ok(None) => return CloseReason::Rejoin,
            Err(reason) => return reason,
        }
        let identify = payload::identify(&self.request);
        self.transmit(frame::text(VoiceOpcode::Identify, &identify))
            .await;
        loop {
            let step = match self.wait().await {
                Wake::Frame(frame) => self.on_frame(frame).await,
                Wake::Control(control) => self.on_control(control).await,
                Wake::Notice(notice) => self.on_notice(notice).await,
                Wake::Heartbeat => self.on_heartbeat().await,
                Wake::Deadline => self.on_deadline(),
            };
            match step {
                Step::Continue => {}
                Step::Close(reason) => return reason,
                Step::Resume => {
                    if let Some(reason) = self.resume().await {
                        return reason;
                    }
                }
            }
        }
    }

    async fn open(&mut self) -> Result<Option<Socket>, CloseReason> {
        let url = self.url.clone();
        let connector = self.connector.clone();
        self.until(async move { socket::open(&url, connector).await.ok() })
            .await
    }

    async fn until<T>(&mut self, future: impl Future<Output = T>) -> Result<T, CloseReason> {
        tokio::pin!(future);
        loop {
            let step = tokio::select! {
                done = &mut future => return Ok(done),
                control = self.controls.recv() => self.on_control(control).await,
                notice = self.notices.recv() => self.on_notice(notice).await,
            };
            if let Step::Close(reason) = step {
                return Err(reason);
            }
        }
    }

    async fn wait(&mut self) -> Wake {
        let deadline = (self.phase != Phase::Established || self.resuming).then_some(self.deadline);
        let Some(socket) = self.socket.as_mut() else {
            return Wake::Frame(None);
        };
        tokio::select! {
            biased;
            control = self.controls.recv() => Wake::Control(control),
            frame = socket.next() => Wake::Frame(frame),
            notice = self.notices.recv() => Wake::Notice(notice),
            () = sleep_until(self.heartbeat.next) => Wake::Heartbeat,
            () = sleep_until(deadline.unwrap_or(self.heartbeat.next)), if deadline.is_some() => {
                Wake::Deadline
            }
        }
    }

    async fn on_frame(
        &mut self,
        frame: Option<Result<Message, tokio_tungstenite::tungstenite::Error>>,
    ) -> Step {
        let decoded = match frame {
            Some(Ok(Message::Text(text))) => frame::decode_text(&text),
            Some(Ok(Message::Binary(bytes))) => frame::decode_binary(&bytes),
            Some(Ok(Message::Close(close))) => return self.on_close(close),
            Some(Ok(_)) => return Step::Continue,
            Some(Err(_)) | None => return self.lost(CloseReason::Rejoin),
        };
        match decoded {
            Decoded::Unknown(sequence) if self.follows(sequence) => Step::Continue,
            Decoded::Frame(frame) if self.follows(frame.seq) => {
                self.outbox.answered(frame.op);
                self.dispatch(frame).await
            }
            _ => Step::Close(CloseReason::Rejoin),
        }
    }

    fn follows(&mut self, sequence: Option<u16>) -> bool {
        let Some(sequence) = sequence else {
            return true;
        };
        let expected = self.sequence.map_or(0, |last| last.wrapping_add(1));
        self.sequence = Some(sequence);
        sequence == expected
    }

    fn on_close(&mut self, close: Option<CloseFrame>) -> Step {
        let (code, reason) = close.map_or((1006, String::new()), |close| {
            (u16::from(close.code), close.reason.to_string())
        });
        if resumable(code, &reason) {
            self.lost(CloseReason::Rejoin)
        } else {
            Step::Close(close_reason(code, &reason))
        }
    }

    fn lost(&mut self, otherwise: CloseReason) -> Step {
        self.socket = None;
        if self.phase == Phase::Established {
            Step::Resume
        } else {
            Step::Close(otherwise)
        }
    }

    async fn dispatch(&mut self, frame: Inbound) -> Step {
        match (frame.op, frame.payload) {
            (VoiceOpcode::Hello, Payload::Json(d)) => self.on_hello(&d).await,
            (VoiceOpcode::Heartbeat, _) => self.beat().await,
            (VoiceOpcode::HeartbeatAck, _) => {
                self.heartbeat.missed = 0;
                self.heartbeat.acked = Instant::now();
                Step::Continue
            }
            (VoiceOpcode::Ready, Payload::Json(d)) => self.on_ready(d),
            (VoiceOpcode::SessionDescription, Payload::Json(d)) => self.on_description(d).await,
            (VoiceOpcode::Resumed, _) => self.on_resumed().await,
            (VoiceOpcode::ClientsConnect, Payload::Json(d)) => self.on_clients(d),
            (op, Payload::Json(d)) => {
                self.listing = false;
                self.on_event(op, d).await
            }
            (op, Payload::Bytes(bytes)) => self.on_dave(op, bytes),
        }
    }

    async fn on_event(&mut self, op: VoiceOpcode, d: Value) -> Step {
        match op {
            VoiceOpcode::Speaking => self.on_speaking(d),
            VoiceOpcode::Video => {
                if self.on_video(d) {
                    self.send_wants().await;
                }
            }
            VoiceOpcode::ClientDisconnect => self.on_disconnect(d),
            VoiceOpcode::DaveExecuteTransition => {
                if let Some(transition) = parse::<Transition>(d) {
                    self.dave(DaveMessage::Execute {
                        transition_id: transition.transition_id,
                    });
                }
            }
            VoiceOpcode::DavePrepareEpoch => {
                if let Some(epoch) = parse::<PrepareEpoch>(d) {
                    self.dave(DaveMessage::PrepareEpoch {
                        transition_id: epoch.transition_id,
                        epoch: epoch.epoch,
                        protocol_version: epoch.protocol_version,
                    });
                }
            }
            VoiceOpcode::DavePrepareTransition => {
                return Step::Close(CloseReason::EncryptionUnsupported);
            }
            VoiceOpcode::AudioDtx => {
                let enabled = d.get("enabled").and_then(Value::as_bool).unwrap_or(false);
                self.media.send(MediaCommand::AudioDtx(enabled));
            }
            VoiceOpcode::MediaLimits => {
                if let (Ok(limits), Some(ready)) = (MediaLimits::from_value(&d), &self.ready) {
                    self.media
                        .send(MediaCommand::Limits(Box::new(ready.limits(&limits))));
                }
            }
            VoiceOpcode::MediaSinkWants => {
                if let Some(ready) = &self.ready {
                    let wants = ready.own_sink_wants(&d);
                    self.media.send(MediaCommand::SinkWants(wants));
                }
            }
            VoiceOpcode::MediaSinkState => {
                if let Ok(state) = MediaSinkState::from_value(&d) {
                    self.media.send(MediaCommand::SinkState(state));
                }
            }
            _ => {}
        }
        Step::Continue
    }

    async fn on_hello(&mut self, d: &Value) -> Step {
        if let Some(interval) = d.get("heartbeat_interval").and_then(Value::as_u64) {
            self.heartbeat.interval = Duration::from_millis(interval.clamp(1_000, 60_000));
        }
        self.heartbeat.missed = 0;
        self.beat().await
    }

    async fn on_heartbeat(&mut self) -> Step {
        if self.heartbeat.missed >= HEARTBEATS_MISSED_MAX {
            return self.lost(CloseReason::Rejoin);
        }
        self.beat().await
    }

    async fn beat(&mut self) -> Step {
        self.heartbeat.nonce += 1;
        self.heartbeat.missed += 1;
        self.heartbeat.next = Instant::now() + self.heartbeat.interval;
        let payload = json!({
            "t": self.heartbeat.nonce,
            "seq_ack": self.sequence.map_or(-1, i32::from),
        });
        self.transmit(frame::text(VoiceOpcode::Heartbeat, &payload))
            .await;
        Step::Continue
    }

    fn on_deadline(&mut self) -> Step {
        if self.resuming {
            return self.lost(CloseReason::Rejoin);
        }
        Step::Close(CloseReason::Rejoin)
    }

    fn on_ready(&mut self, d: Value) -> Step {
        let Some(ready) = parse::<Ready>(d) else {
            return Step::Close(CloseReason::Rejected);
        };
        let Some(plan) = ready.plan(&self.request, self.local) else {
            return Step::Close(CloseReason::Rejected);
        };
        self.media.send(MediaCommand::Connect(Box::new(plan)));
        self.ready = Some(ready);
        self.phase = Phase::ConnectingMedia;
        Step::Continue
    }

    async fn select_protocol(&mut self) -> Step {
        let Some(ready) = &self.ready else {
            return Step::Close(CloseReason::Rejoin);
        };
        let payload = json!({
            "protocol": "quic",
            "data": {
                "address": ready.ip,
                "port": ready.port,
                "mode": "aead_quic_tls13",
            },
            "codecs": ready::codecs(&self.request),
        });
        self.phase = Phase::Selecting;
        self.transmit(frame::text(VoiceOpcode::SelectProtocol, &payload))
            .await;
        Step::Continue
    }

    async fn on_description(&mut self, d: Value) -> Step {
        let Some(description) = parse::<Description>(d) else {
            return Step::Close(CloseReason::Rejected);
        };
        let expected = if self.request.stage {
            0
        } else {
            VOICE_DAVE_PROTOCOL_VERSION
        };
        let Ok(media_session_id) = description.media_session_id.parse() else {
            return Step::Close(CloseReason::Rejected);
        };
        if description.dave_protocol_version != expected {
            return Step::Close(CloseReason::EncryptionUnsupported);
        }
        self.media.send(MediaCommand::Describe(SessionDescription {
            media_session_id,
            dave_protocol_version: description.dave_protocol_version,
        }));
        self.phase = Phase::Established;
        self.connected_since = Instant::now();
        self.post_state(ConnectionState::Connected, None);
        self.announce().await;
        Step::Continue
    }

    async fn announce(&mut self) {
        self.flush().await;
        self.send_speaking().await;
        if self.published || self.video_announced {
            self.send_video().await;
        }
        self.send_wants().await;
    }

    async fn on_resumed(&mut self) -> Step {
        self.resuming = false;
        self.connected_since = Instant::now();
        self.post_state(ConnectionState::Connected, None);
        self.announce().await;
        Step::Continue
    }

    async fn resume(&mut self) -> Option<CloseReason> {
        if self.outbox.awaits_answer() {
            return Some(CloseReason::Rejoin);
        }
        if !self.resuming && self.connected_since.elapsed() >= STABLE_AFTER {
            self.resumes = 0;
        }
        self.resuming = true;
        self.post_state(ConnectionState::Reconnecting, None);
        let expires = self.heartbeat.acked + RESUME_WINDOW;
        while self.resumes < RESUMES_MAX {
            let delay = RETRY_DELAYS_MS[self.resumes.min(RETRY_DELAYS_MS.len() - 1)];
            self.resumes += 1;
            if let Err(reason) = self
                .until(tokio::time::sleep(Duration::from_millis(delay)))
                .await
            {
                return Some(reason);
            }
            if Instant::now() >= expires {
                break;
            }
            let opened = match self.open().await {
                Ok(opened) => opened,
                Err(reason) => return Some(reason),
            };
            if let Some(socket) = opened {
                self.socket = Some(socket);
                self.heartbeat.missed = 0;
                self.heartbeat.next = Instant::now() + self.heartbeat.interval;
                self.deadline = Instant::now() + RESUME_REPLY_TIMEOUT;
                let payload = json!({
                    "server_id": self.request.server_id,
                    "channel_id": self.request.channel_id,
                    "session_id": self.request.session_id,
                    "token": self.request.token.as_str(),
                    "seq_ack": self.sequence.map_or(-1, i32::from),
                });
                self.transmit(frame::text(VoiceOpcode::Resume, &payload))
                    .await;
                return None;
            }
        }
        Some(CloseReason::Rejoin)
    }

    fn on_clients(&mut self, d: Value) -> Step {
        let Some(clients) = parse::<Clients>(d) else {
            return Step::Close(CloseReason::Rejoin);
        };
        let peers: Vec<PeerConnection> = clients
            .user_ids
            .iter()
            .zip(&clients.session_ids)
            .filter_map(|(user_id, session_id)| roster::peer(user_id, session_id))
            .collect();
        self.listing &= !peers.is_empty();
        self.join(peers);
        Step::Continue
    }

    fn join(&mut self, peers: Vec<PeerConnection>) {
        let joined: Vec<PeerConnection> = peers
            .into_iter()
            .filter(|peer| self.roster.join(*peer))
            .collect();
        if joined.is_empty() {
            return;
        }
        for peer in &joined {
            self.events.post(Event::ParticipantJoined {
                connection: self.request.connection,
                participant: (*peer).into(),
                existing: self.listing,
            });
        }
        self.media.send(MediaCommand::Joined(joined.clone()));
        for peer in joined {
            self.sync_ssrcs(peer);
        }
    }

    fn forget(&mut self, peer: PeerConnection) {
        self.media.send(MediaCommand::Left(peer));
        self.events.post(Event::ParticipantLeft {
            connection: self.request.connection,
            participant: peer.into(),
        });
    }

    fn sync_ssrcs(&self, peer: PeerConnection) {
        let ssrcs = self.roster.assignments(&peer);
        if !ssrcs.is_empty() {
            self.media.send(MediaCommand::Ssrcs(peer, ssrcs));
        }
    }

    fn on_disconnect(&mut self, d: Value) {
        if let Some(peer) = parse::<Client>(d).and_then(|client| client.peer())
            && self.roster.leave(peer)
        {
            self.forget(peer);
        }
    }

    fn on_speaking(&mut self, d: Value) {
        let Some(speaking) = parse::<Speaking>(d) else {
            return;
        };
        let Some(peer) = roster::peer(&speaking.user_id, &speaking.session_id) else {
            return;
        };
        if self.roster.set_audio(peer, speaking.ssrc) {
            self.sync_ssrcs(peer);
        }
    }

    fn on_video(&mut self, d: Value) -> bool {
        let Some(video) = parse::<Video>(d) else {
            return false;
        };
        let Some(peer) = roster::peer(&video.user_id, &video.session_id) else {
            return false;
        };
        if self.roster.member(&peer).is_none() {
            self.join(vec![peer]);
        }
        if !self
            .roster
            .set_video(peer, video.audio_ssrc, video.video_ssrc, video.streams)
        {
            return false;
        }
        self.sync_ssrcs(peer);
        self.post_video(peer);
        true
    }

    fn post_video(&self, peer: PeerConnection) {
        let Some(member) = self.roster.member(&peer) else {
            return;
        };
        self.events.post(Event::ParticipantVideo {
            connection: self.request.connection,
            participant: peer.into(),
            active: member.video_ssrc != 0 && member.layers.iter().any(|layer| layer.active),
        });
    }

    fn wanted(&self) -> Vec<(u32, u8)> {
        let watching = self.request.kind == ConnectionKind::StreamWatch;
        self.wants
            .iter()
            .filter_map(|want| {
                let peer = roster::peer(&want.user_id, &want.session_id)?;
                Some((want.quality.min(QUALITY_FULL), self.roster.member(&peer)?))
            })
            .flat_map(|(quality, member)| {
                let audio_ssrc = if watching { member.audio_ssrc } else { 0 };
                [(member.video_ssrc, quality), (audio_ssrc, QUALITY_FULL)]
            })
            .filter(|(ssrc, _)| *ssrc != 0)
            .collect()
    }

    fn wants_frame(&self) -> Message {
        let mut payload = Map::new();
        payload.insert("any".to_owned(), json!(0));
        for (ssrc, quality) in self.wanted() {
            payload.insert(ssrc.to_string(), json!(quality));
        }
        frame::text(VoiceOpcode::MediaSinkWants, &Value::Object(payload))
    }

    async fn send_wants(&mut self) {
        if !self.wants.is_empty() {
            let frame = self.wants_frame();
            self.deliver(frame).await;
        }
    }

    fn on_dave(&mut self, op: VoiceOpcode, bytes: Vec<u8>) -> Step {
        let message = match op {
            VoiceOpcode::MlsExternalSenderPackage => DaveMessage::ExternalSender(bytes),
            VoiceOpcode::MlsProposals => DaveMessage::Proposals(bytes),
            VoiceOpcode::MlsAnnounceCommit => match frame::split_transition(&bytes) {
                Some((transition_id, bytes)) => DaveMessage::Commit {
                    transition_id,
                    bytes,
                },
                None => return Step::Close(CloseReason::Rejoin),
            },
            VoiceOpcode::MlsWelcome => match frame::split_transition(&bytes) {
                Some((transition_id, bytes)) => DaveMessage::Welcome {
                    transition_id,
                    bytes,
                },
                None => return Step::Close(CloseReason::Rejoin),
            },
            _ => return Step::Continue,
        };
        self.dave(message);
        Step::Continue
    }

    fn dave(&self, message: DaveMessage) {
        self.media.send(MediaCommand::Dave(message));
    }

    async fn on_control(&mut self, control: Option<Control>) -> Step {
        match control {
            None | Some(Control::Close) => return Step::Close(CloseReason::Requested),
            Some(Control::Wants(wants)) => {
                self.wants = wants;
                let frame = self.wants_frame();
                self.deliver(frame).await;
            }
            Some(Control::Publish(published)) => {
                self.published = published;
                self.media.send(MediaCommand::VideoPublished(published));
                self.send_video().await;
            }
        }
        Step::Continue
    }

    async fn on_notice(&mut self, notice: Option<MediaNotice>) -> Step {
        match notice {
            None => return Step::Close(CloseReason::Internal),
            Some(MediaNotice::Connected) => return self.select_protocol().await,
            Some(MediaNotice::Ended(end)) => return self.on_media_ended(end).await,
            Some(MediaNotice::Dave(message)) => return self.send_dave(message).await,
            Some(MediaNotice::Speaking(speaking)) => {
                self.speaking = speaking;
                self.send_speaking().await;
            }
            Some(MediaNotice::LimitsAck(ack)) => {
                let payload = payload::limits_ack(&ack);
                self.deliver(frame::text(VoiceOpcode::MediaLimitsAck, &payload))
                    .await;
            }
            Some(MediaNotice::ReceiveReports(reports)) => {
                let payload = payload::receive_report(&reports, None);
                self.deliver(frame::text(VoiceOpcode::MediaReceiveReport, &payload))
                    .await;
            }
            Some(MediaNotice::ReceiveBudget(budget)) => {
                let payload = payload::receive_report(&[], Some(budget));
                self.deliver(frame::text(VoiceOpcode::MediaReceiveReport, &payload))
                    .await;
            }
        }
        Step::Continue
    }

    async fn on_media_ended(&mut self, end: TransportEnd) -> Step {
        if end == TransportEnd::MediaUnreachable && self.phase != Phase::Established {
            self.transmit(frame::text(VoiceOpcode::NoRoute, &json!({})))
                .await;
            return Step::Close(CloseReason::MediaUnreachable);
        }
        Step::Close(CloseReason::Rejoin)
    }

    async fn send_dave(&mut self, message: DaveOutbound) -> Step {
        let (sent, frames) = match message {
            DaveOutbound::KeyPackage(bytes) => (
                DaveSent::KeyPackage,
                vec![frame::binary(VoiceOpcode::MlsKeyPackage, &bytes)],
            ),
            DaveOutbound::CommitWelcome(bytes) => match commit_welcome_frames(&bytes) {
                Some(frames) => (
                    DaveSent::CommitWelcome,
                    frames.into_iter().map(Message::binary).collect(),
                ),
                None => return Step::Close(CloseReason::Internal),
            },
            DaveOutbound::TransitionReady { transition_id } => (
                DaveSent::TransitionReady,
                vec![frame::text(
                    VoiceOpcode::DaveTransitionReady,
                    &json!({"transition_id": transition_id}),
                )],
            ),
            DaveOutbound::InvalidCommitWelcome { transition_id } => (
                DaveSent::InvalidCommitWelcome,
                vec![frame::text(
                    VoiceOpcode::MlsInvalidCommitWelcome,
                    &json!({"transition_id": transition_id}),
                )],
            ),
            _ => return Step::Continue,
        };
        for message in frames {
            self.enqueue(message, Some(sent)).await;
        }
        Step::Continue
    }

    async fn send_speaking(&mut self) {
        if self.request.kind == ConnectionKind::StreamWatch {
            return;
        }
        let Some(ready) = &self.ready else {
            return;
        };
        let flags = match (self.speaking, self.request.kind) {
            (false, _) => 0,
            (true, ConnectionKind::StreamPublish) => SPEAKING_SOUNDSHARE,
            (true, _) => SPEAKING_VOICE,
        };
        let payload = json!({"speaking": flags, "ssrc": ready.ssrc});
        if self.online() {
            self.transmit(frame::text(VoiceOpcode::Speaking, &payload))
                .await;
        }
    }

    async fn send_video(&mut self) {
        let Some(ready) = &self.ready else {
            return;
        };
        let payload = payload::video(ready, self.published);
        if self.online() {
            self.video_announced = true;
            self.transmit(frame::text(VoiceOpcode::Video, &payload))
                .await;
        }
    }

    fn online(&self) -> bool {
        self.socket.is_some() && self.phase == Phase::Established && !self.resuming
    }

    async fn deliver(&mut self, message: Message) {
        self.enqueue(message, None).await;
    }

    async fn enqueue(&mut self, message: Message, dave: Option<DaveSent>) {
        self.outbox.push(message, dave);
        if self.online() {
            self.flush().await;
        }
    }

    async fn flush(&mut self) {
        while let Some(message) = self.outbox.pop() {
            self.transmit(message).await;
        }
    }

    async fn transmit(&mut self, message: Message) {
        if let Some(socket) = self.socket.as_mut() {
            let _ = socket.send(message).await;
        }
    }

    async fn shut_down(&mut self) {
        if let Some(mut socket) = self.socket.take() {
            let close = CloseFrame {
                code: CloseCode::Normal,
                reason: "".into(),
            };
            let _ = timeout(CLOSE_TIMEOUT, socket.close(Some(close))).await;
        }
    }

    fn post_state(&self, state: ConnectionState, reason: Option<CloseReason>) {
        self.events.post(Event::State {
            connection: self.request.connection,
            state,
            reason,
        });
    }
}

fn parse<T: DeserializeOwned>(value: Value) -> Option<T> {
    serde_json::from_value(value).ok()
}
