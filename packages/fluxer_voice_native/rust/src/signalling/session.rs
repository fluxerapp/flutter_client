// SPDX-License-Identifier: AGPL-3.0-or-later

use std::collections::BTreeMap;
use std::sync::Arc;
use std::time::Duration;

use fluxer_voice_client_core::{
    DaveOutbound, GroupFailure, MediaSinkState, PeerConnection, SessionDescription, TransportEnd,
    VideoRtpCodec, VideoTrack,
};
use fluxer_voice_protocol::commit_welcome::commit_welcome_frames;
use fluxer_voice_protocol::qos::MediaLimits;
use fluxer_voice_protocol::signalling::{
    VOICE_DAVE_PROTOCOL_VERSION, VOICE_FEATURE_DIRECT, VOICE_FEATURE_VIDEO_MAX_FPS,
    VOICE_HELLO_FEATURES_FIELD, VOICE_SINK_WANTS_MAX_FPS_FIELD, VOICE_SINK_WANTS_MAX_FPS_MAX,
    VoiceOpcode,
};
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
use zeroize::Zeroizing;

use super::close::{close_reason, needs_grant, resumable};
use super::direct::{self, Direct};
use super::frame::{self, Decoded, Inbound, Payload};
use super::health::{Keys, Silence};
use super::outbox::{DaveSent, Outbox};
use super::payload::{
    self, Client, Clients, Description, NamedCodecs, PrepareEpoch, Speaking, Transition, Video,
};
use super::quality::Quality;
use super::ready::{self, Ready};
use super::recovery::Recovery;
use super::roster::{self, Roster, SPEAKING_PRIORITY, SPEAKING_SOUNDSHARE, SPEAKING_VOICE};
use super::socket::{self, Socket};
use super::want::LayerWant;
use crate::command::{ConnectRequest, ConnectionHandle, ConnectionKind, VideoWant};
use crate::event::{CloseReason, ConnectionState, Event, EventSink};
use crate::media::hub::AudioHub;
use crate::media::{DaveMessage, MediaCommand, MediaHandle, MediaNotice, MediaThread};
use crate::network::Network;
use crate::tracks::{PerTrack, TRACKS};
use crate::video::VideoSink;
use crate::video::codec::{CodecSet, Direction};
use crate::video::publisher::TrackCodecs;

const QUALITY_FULL: u8 = 100;
const RESUME_WINDOW: Duration = Duration::from_secs(60);
const SETUP_TIMEOUT: Duration = Duration::from_secs(30);
const RESUME_REPLY_TIMEOUT: Duration = Duration::from_secs(10);
const RESUMES_MAX: usize = 20;
const STABLE_AFTER: Duration = Duration::from_secs(30);
const RESTART_TIMEOUT: Duration = Duration::from_secs(10);
const GRANT_TIMEOUT: Duration = Duration::from_secs(20);
const GRANT_MARGIN: Duration = Duration::from_secs(5);
const CLOSE_REASON_WAIT: Duration = Duration::from_millis(500);
const LISTING_WAIT: Duration = Duration::from_secs(2);
const CLOSE_TIMEOUT: Duration = Duration::from_millis(500);
const RETRY_DELAYS_MS: [u64; 6] = [0, 500, 1_000, 2_000, 4_000, 5_000];
const HEARTBEATS_MISSED_MAX: u32 = 2;
const HEARTBEAT_INTERVAL_DEFAULT: Duration = Duration::from_millis(13_750);
const CODEC_UPDATE_INTERVAL: Duration = Duration::from_secs(1);

pub enum Control {
    Wants(VideoTrack, Vec<VideoWant>),
    Publish(VideoTrack, bool),
    Deafened(bool),
    CodecFailed(VideoRtpCodec, Direction),
    DirectConsent {
        consent: bool,
        relay_only: bool,
        seq: u64,
    },
    Grant {
        endpoint: String,
        token: Zeroizing<String>,
    },
    Close,
}

pub struct SessionConfig {
    pub request: ConnectRequest,
    pub events: EventSink,
    pub hub: Arc<AudioHub>,
    pub video: VideoSink,
    pub controls: UnboundedReceiver<Control>,
    pub deafened: bool,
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
    Restart,
    Reroute,
    RenewGrant,
    Close(CloseReason),
}

enum Wake {
    Frame(Option<Result<Message, tokio_tungstenite::tungstenite::Error>>),
    Control(Option<Control>),
    Notice(Option<MediaNotice>),
    Network,
    Heartbeat,
    Deadline,
    Consent,
    Codecs,
    Check,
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
    network: Network,
    notices: UnboundedReceiver<(u32, MediaNotice)>,
    generation: u32,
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
    video_announced: PerTrack<bool>,
    speaking: PerTrack<u32>,
    published: PerTrack<bool>,
    wants: PerTrack<Vec<VideoWant>>,
    deafened: bool,
    direct: Direct,
    listing: bool,
    codecs: CodecSet,
    codecs_due: Option<Instant>,
    codecs_sent: Option<Instant>,
    track_codecs: TrackCodecs,
    takes_max_framerate: bool,
    recovery: Recovery,
    grant_ends: Option<Instant>,
    close_reason_due: Option<Instant>,
    silence: Silence,
    keys: Keys,
    quality: Quality,
    known: BTreeMap<PeerConnection, PerTrack<bool>>,
    returned: Vec<(PeerConnection, PerTrack<bool>)>,
    listing_due: Option<Instant>,
}

impl Session {
    pub fn start(config: SessionConfig) -> Result<Self, CloseReason> {
        let SessionConfig {
            request,
            events,
            hub,
            video,
            controls,
            deafened,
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
        let media = MediaThread::spawn(&request, sender, events.clone(), hub, video)
            .map_err(|_| CloseReason::Internal)?;
        Ok(Self {
            local,
            events,
            media,
            controls,
            network: Network::follow(),
            notices,
            generation: 0,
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
            video_announced: PerTrack::default(),
            speaking: PerTrack::default(),
            published: PerTrack::default(),
            wants: PerTrack::default(),
            deafened,
            direct: Direct::new(direct_claim(&request)),
            listing: true,
            codecs: CodecSet::new(&request.video_codecs),
            codecs_due: None,
            codecs_sent: None,
            track_codecs: TrackCodecs::default(),
            takes_max_framerate: false,
            recovery: Recovery::new(),
            grant_ends: grant_end(&request.token),
            close_reason_due: None,
            silence: Silence::new(deafened),
            keys: Keys::default(),
            quality: Quality::default(),
            known: BTreeMap::new(),
            returned: Vec::new(),
            listing_due: None,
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
        let mut step = self.connect().await;
        loop {
            step = match step {
                Step::Continue => self.advance().await,
                Step::Resume => self.resume().await,
                Step::Restart => self.restart().await,
                Step::Reroute => self.reroute().await,
                Step::RenewGrant => self.renew_grant().await,
                Step::Close(reason) => return reason,
            };
        }
    }

    async fn advance(&mut self) -> Step {
        let step = match self.wait().await {
            Wake::Frame(frame) => self.on_frame(frame).await,
            Wake::Control(control) => self.on_control(control).await,
            Wake::Notice(notice) => self.on_notice(notice).await,
            Wake::Network => Step::Reroute,
            Wake::Heartbeat => self.on_heartbeat().await,
            Wake::Deadline => self.on_deadline(),
            Wake::Consent => Step::Continue,
            Wake::Codecs => self.send_codecs().await,
            Wake::Check => self.on_check(),
        };
        self.sync_direct().await;
        step
    }

    async fn connect(&mut self) -> Step {
        let socket = match self.open().await {
            Ok(Some(socket)) => socket,
            Ok(None) => return Step::Restart,
            Err(step) => return step,
        };
        self.socket = Some(socket);
        self.heartbeat = Heartbeat::new();
        self.deadline = Instant::now()
            + if self.recovery.was_established() {
                RESTART_TIMEOUT
            } else {
                SETUP_TIMEOUT
            };
        let identify = payload::identify(&self.request, &self.codecs, self.direct.enabled());
        self.transmit(frame::text(VoiceOpcode::Identify, &identify))
            .await;
        Step::Continue
    }

    async fn restart(&mut self) -> Step {
        if !self.may_recover() {
            return Step::Close(CloseReason::Rejoin);
        }
        self.reconnect().await
    }

    async fn reroute(&mut self) -> Step {
        self.recovery.moved();
        self.reconnect().await
    }

    async fn reconnect(&mut self) -> Step {
        let Some(delay) = self.recovery.next_delay() else {
            return Step::Close(CloseReason::Rejoin);
        };
        self.start_over();
        if let Err(step) = self.until(tokio::time::sleep(delay)).await {
            return step;
        }
        if self.grant_ends.is_some_and(|ends| Instant::now() >= ends) {
            return Step::RenewGrant;
        }
        self.connect().await
    }

    fn may_recover(&mut self) -> bool {
        self.phase != Phase::Established || self.recovery.dropped()
    }

    async fn renew_grant(&mut self) -> Step {
        if self.request.kind != ConnectionKind::Voice
            || !self.may_recover()
            || !self.recovery.renew()
        {
            return Step::Close(CloseReason::Rejoin);
        }
        self.start_over();
        loop {
            self.events.post(Event::GrantExpired {
                connection: self.request.connection,
            });
            match self.until(tokio::time::sleep(GRANT_TIMEOUT)).await {
                Ok(()) => return Step::Close(CloseReason::Rejoin),
                Err(Step::Reroute) => {}
                Err(step) => return step,
            }
        }
    }

    fn on_grant(&mut self, endpoint: String, token: Zeroizing<String>) -> Step {
        if token == self.request.token {
            return Step::Continue;
        }
        let Some(url) = frame::voice_url(&endpoint) else {
            return Step::Close(CloseReason::Rejected);
        };
        if url.scheme() == "wss" && self.connector.is_none() {
            self.connector = socket::tls();
        }
        self.url = url;
        self.grant_ends = grant_end(&token);
        self.request.endpoint = endpoint;
        self.request.token = token;
        Step::Restart
    }

    fn start_over(&mut self) {
        if self.phase == Phase::Established {
            self.post_state(ConnectionState::Reconnecting, None);
        }
        self.network.settle();
        self.generation = self.generation.wrapping_add(1);
        self.media.send(MediaCommand::Reset(self.generation));
        self.track_codecs = TrackCodecs::default();
        self.media.send(MediaCommand::Codecs(self.track_codecs));
        self.socket = None;
        self.phase = Phase::Identifying;
        self.resuming = false;
        self.resumes = 0;
        self.sequence = None;
        self.outbox = Outbox::default();
        self.ready = None;
        self.video_announced = PerTrack::default();
        self.speaking = PerTrack::default();
        self.codecs_due = None;
        self.close_reason_due = None;
        self.listing = true;
        self.listing_due = None;
        self.known.extend(self.roster.clear());
        for (peer, live) in self.returned.drain(..) {
            if let Some(known) = self.known.get_mut(&peer) {
                for track in TRACKS {
                    *known.get_mut(track) |= *live.get(track);
                }
            }
        }
        self.silence.restart();
        self.keys.restart();
        self.quality.restart();
        self.direct.restart(direct_claim(&self.request));
    }

    fn on_check(&mut self) -> Step {
        let now = Instant::now();
        let due = |at: Option<Instant>| at.is_some_and(|at| at <= now);
        if due(self.close_reason_due) {
            return Step::Restart;
        }
        if due(self.listing_due) {
            self.listing_due = None;
            self.settle_listing();
            for (peer, live) in std::mem::take(&mut self.returned) {
                for track in TRACKS {
                    if *live.get(track) {
                        self.post_video(peer, track);
                    }
                }
            }
        }
        if due(self.keys.due()) {
            return if self.keys.failed() {
                Step::Close(CloseReason::EncryptionUnsupported)
            } else {
                Step::Restart
            };
        }
        if self.online() && due(self.silence.due()) {
            self.silence.spend();
            return Step::Restart;
        }
        Step::Continue
    }

    fn settle_listing(&mut self) {
        for peer in std::mem::take(&mut self.known).into_keys() {
            self.forget(peer);
        }
    }

    fn expect_keys(&mut self) {
        let expected =
            !self.request.stage && self.phase == Phase::Established && !self.roster.is_empty();
        self.keys.expect(expected);
    }

    async fn open(&mut self) -> Result<Option<Socket>, Step> {
        let url = self.url.clone();
        let connector = self.connector.clone();
        self.until(async move { socket::open(&url, connector).await.ok() })
            .await
    }

    async fn until<T>(&mut self, future: impl Future<Output = T>) -> Result<T, Step> {
        tokio::pin!(future);
        loop {
            let step = tokio::select! {
                done = &mut future => return Ok(done),
                control = self.controls.recv() => self.on_control(control).await,
                () = self.network.changed() => Step::Reroute,
                notice = current(&mut self.notices, self.generation) => {
                    self.on_notice(notice).await
                }
            };
            self.sync_direct().await;
            if !matches!(step, Step::Continue) {
                return Err(step);
            }
        }
    }

    async fn sync_direct(&mut self) {
        for input in self.direct.take_inputs() {
            self.media.send(MediaCommand::Direct(input));
        }
        let online = self.online();
        for (op, payload) in self.direct.take_frames(online) {
            self.transmit(frame::text(op, &payload)).await;
        }
        if let Some(snapshot) = self.direct.take_change() {
            self.events.post(Event::Direct {
                connection: self.request.connection,
                snapshot,
            });
        }
    }

    async fn wait(&mut self) -> Wake {
        let deadline = (self.phase != Phase::Established || self.resuming).then_some(self.deadline);
        let consent = self.direct.deadline();
        let codecs = self.codecs_due.filter(|_| self.online());
        let check = [
            self.close_reason_due,
            self.listing_due,
            self.keys.due(),
            self.silence.due().filter(|_| self.online()),
        ]
        .into_iter()
        .flatten()
        .min();
        let Some(socket) = self.socket.as_mut() else {
            return Wake::Frame(None);
        };
        tokio::select! {
            biased;
            control = self.controls.recv() => Wake::Control(control),
            () = self.network.changed() => Wake::Network,
            frame = socket.next() => Wake::Frame(frame),
            notice = current(&mut self.notices, self.generation) => Wake::Notice(notice),
            () = sleep_until(self.heartbeat.next) => Wake::Heartbeat,
            () = sleep_until(deadline.unwrap_or(self.heartbeat.next)), if deadline.is_some() => {
                Wake::Deadline
            }
            () = sleep_until(consent.unwrap_or(self.heartbeat.next)), if consent.is_some() => {
                Wake::Consent
            }
            () = sleep_until(codecs.unwrap_or(self.heartbeat.next)), if codecs.is_some() => {
                Wake::Codecs
            }
            () = sleep_until(check.unwrap_or(self.heartbeat.next)), if check.is_some() => {
                Wake::Check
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
            Some(Err(_)) | None => return self.lost(),
        };
        match decoded {
            Decoded::Unknown(sequence) if self.follows(sequence) => Step::Continue,
            Decoded::Frame(frame) if self.follows(frame.seq) => {
                self.outbox.answered(frame.op);
                self.dispatch(frame).await
            }
            _ => Step::Restart,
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
            return self.lost();
        }
        if self.recovery.was_established() && needs_grant(code) {
            return Step::RenewGrant;
        }
        match close_reason(code, &reason) {
            CloseReason::Rejoin => Step::RenewGrant,
            reason => Step::Close(reason),
        }
    }

    fn lost(&mut self) -> Step {
        self.socket = None;
        if self.phase == Phase::Established && self.close_reason_due.is_none() {
            Step::Resume
        } else {
            Step::Restart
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
                self.listing &= op.requires_direct_negotiation();
                self.on_event(op, d).await
            }
            (op, Payload::Bytes(bytes)) => self.on_dave(op, bytes),
        }
    }

    async fn on_event(&mut self, op: VoiceOpcode, d: Value) -> Step {
        if matches!(
            op,
            VoiceOpcode::ClientFlags
                | VoiceOpcode::ClientPlatform
                | VoiceOpcode::Speaking
                | VoiceOpcode::Video
                | VoiceOpcode::ClientDisconnect
        ) {
            self.settle_listing();
        }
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
                    if ready.negotiates_limits()
                        && let Some(notice) = self.quality.observe(&limits)
                    {
                        self.events.post(Event::Quality {
                            connection: self.request.connection,
                            notice,
                        });
                    }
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
            VoiceOpcode::SessionUpdate => {
                if let Some(codecs) = parse::<NamedCodecs>(d).and_then(|named| named.track_codecs())
                {
                    self.set_track_codecs(codecs).await;
                }
            }
            op if op.requires_direct_negotiation() => self.direct.on_frame(op, &d),
            _ => {}
        }
        Step::Continue
    }

    async fn on_hello(&mut self, d: &Value) -> Step {
        if let Some(interval) = d.get("heartbeat_interval").and_then(Value::as_u64) {
            self.heartbeat.interval = Duration::from_millis(interval.clamp(1_000, 60_000));
        }
        let supports = |wanted: &str| {
            d.get(VOICE_HELLO_FEATURES_FIELD)
                .and_then(Value::as_array)
                .is_some_and(|features| features.iter().any(|name| name == wanted))
        };
        self.direct.set_negotiated(supports(VOICE_FEATURE_DIRECT));
        self.takes_max_framerate = supports(VOICE_FEATURE_VIDEO_MAX_FPS);
        self.heartbeat.missed = 0;
        self.beat().await
    }

    async fn on_heartbeat(&mut self) -> Step {
        if self.heartbeat.missed >= HEARTBEATS_MISSED_MAX {
            return self.lost();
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
        self.lost()
    }

    fn on_ready(&mut self, d: Value) -> Step {
        let Some(ready) = parse::<Ready>(d) else {
            return Step::Close(CloseReason::Rejected);
        };
        let Some(plan) = ready.plan(&self.request, self.local) else {
            return Step::Close(CloseReason::Rejected);
        };
        self.media.send(MediaCommand::Connect(Box::new(plan)));
        if self.generation > 0 {
            for track in TRACKS {
                if *self.published.get(track) {
                    self.media.send(MediaCommand::VideoPublished(track, true));
                }
            }
        }
        self.ready = Some(ready);
        self.phase = Phase::ConnectingMedia;
        Step::Continue
    }

    async fn select_protocol(&mut self) -> Step {
        let Some(ready) = &self.ready else {
            return Step::Restart;
        };
        let payload = json!({
            "protocol": "quic",
            "data": {
                "address": ready.ip,
                "port": ready.port,
                "mode": "aead_quic_tls13",
            },
            "codecs": self.codecs.advertisement(),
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
        if let Some(codecs) = description.codecs.track_codecs() {
            self.set_track_codecs(codecs).await;
        }
        self.phase = Phase::Established;
        self.connected_since = Instant::now();
        self.post_state(ConnectionState::Connected, None);
        let shares_screen = self.sends(VideoTrack::Screen);
        let announces_screen = shares_screen && !self.recovery.was_established();
        if let Some(connection) = self.request.screen_connection.filter(|_| announces_screen) {
            self.events.post(Event::State {
                connection,
                state: ConnectionState::Connected,
                reason: None,
            });
        }
        self.recovery.established();
        if !self.known.is_empty() || !self.returned.is_empty() {
            self.listing_due = Some(Instant::now() + LISTING_WAIT);
        }
        self.expect_keys();
        self.direct.set_screen_on_link(shares_screen);
        self.announce().await;
        Step::Continue
    }

    async fn set_track_codecs(&mut self, codecs: TrackCodecs) {
        if codecs == self.track_codecs {
            return;
        }
        let backup_changed = codecs.backup.is_some() != self.track_codecs.backup.is_some();
        self.track_codecs = codecs;
        self.media.send(MediaCommand::Codecs(codecs));
        if backup_changed && *self.published.get(VideoTrack::Camera) {
            self.send_video(VideoTrack::Camera).await;
        }
    }

    fn withdraw_codec(&mut self, codec: VideoRtpCodec, direction: Direction) {
        if self.codecs.withdraw(codec, direction) {
            let earliest = self.codecs_sent.map(|sent| sent + CODEC_UPDATE_INTERVAL);
            let now = Instant::now();
            self.codecs_due = Some(earliest.map_or(now, |earliest| earliest.max(now)));
            match direction {
                Direction::Decode => self.media.send(MediaCommand::Undecodable(codec)),
                Direction::Encode if !self.codecs.encodes_any() => self.report_encode_failure(),
                Direction::Encode => {}
            }
        }
    }

    fn report_encode_failure(&self) {
        for track in TRACKS {
            if *self.published.get(track)
                && let Some(connection) = self.handle_of(track)
            {
                self.events.post(Event::EncodeFailed { connection });
            }
        }
    }

    async fn send_codecs(&mut self) -> Step {
        self.codecs_due = None;
        self.codecs_sent = Some(Instant::now());
        let payload = json!({"codecs": self.codecs.advertisement()});
        self.transmit(frame::text(VoiceOpcode::SessionUpdate, &payload))
            .await;
        Step::Continue
    }

    fn handle_of(&self, track: VideoTrack) -> Option<ConnectionHandle> {
        if track == self.request.kind.track() {
            Some(self.request.connection)
        } else {
            self.request.screen_connection
        }
    }

    fn sends(&self, track: VideoTrack) -> bool {
        self.request.kind != ConnectionKind::StreamWatch
            && self
                .ready
                .as_ref()
                .is_some_and(|ready| ready.carries(self.request.kind, track))
    }

    async fn announce(&mut self) {
        self.flush().await;
        for track in TRACKS {
            if track == self.request.kind.track() || *self.video_announced.get(track) {
                self.send_speaking(track).await;
            }
            if *self.published.get(track) || *self.video_announced.get(track) {
                self.send_video(track).await;
            }
        }
        self.send_wants().await;
    }

    async fn on_resumed(&mut self) -> Step {
        self.resuming = false;
        self.connected_since = Instant::now();
        self.post_state(ConnectionState::Connected, None);
        self.announce().await;
        self.direct.resumed();
        Step::Continue
    }

    async fn resume(&mut self) -> Step {
        if self.outbox.awaits_answer() {
            return Step::Restart;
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
            if let Err(step) = self
                .until(tokio::time::sleep(Duration::from_millis(delay)))
                .await
            {
                return step;
            }
            if Instant::now() >= expires {
                break;
            }
            let opened = match self.open().await {
                Ok(opened) => opened,
                Err(step) => return step,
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
                return Step::Continue;
            }
        }
        Step::Close(CloseReason::Rejoin)
    }

    fn on_clients(&mut self, d: Value) -> Step {
        let Some(clients) = parse::<Clients>(d) else {
            return Step::Restart;
        };
        let peers: Vec<PeerConnection> = clients
            .user_ids
            .iter()
            .zip(&clients.session_ids)
            .filter_map(|(user_id, session_id)| roster::peer(user_id, session_id))
            .collect();
        self.listing &= !peers.is_empty();
        if peers.is_empty() {
            self.settle_listing();
        }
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
            if let Some(live) = self.known.remove(peer) {
                self.returned.push((*peer, live));
                continue;
            }
            self.events.post(Event::ParticipantJoined {
                connection: self.request.connection,
                participant: (*peer).into(),
                existing: self.listing,
            });
        }
        self.expect_keys();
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
            self.direct.peer_left(peer.session_id.as_str());
            self.silence.set_talking(peer, false);
            self.returned.retain(|(returned, _)| *returned != peer);
            self.expect_keys();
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
        if peer != self.local {
            let talking = speaking.speaking & SPEAKING_VOICE != 0;
            self.silence.set_talking(peer, talking);
            let priority = talking && speaking.speaking & SPEAKING_PRIORITY != 0;
            self.media.send(MediaCommand::Priority(peer, priority));
        }
        if self
            .roster
            .set_audio(peer, speaking.ssrc, speaking.speaking)
        {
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
        let track = video.track(self.request.kind);
        if peer == self.local {
            self.on_own_video(track, video.refused.as_deref());
            return false;
        }
        if self.roster.member(&peer).is_none() {
            self.join(vec![peer]);
        }
        if !self.roster.set_video(
            peer,
            track,
            video.audio_ssrc,
            video.video_ssrc,
            video.streams,
        ) {
            return false;
        }
        self.sync_ssrcs(peer);
        self.post_video(peer, track);
        true
    }

    fn on_own_video(&mut self, track: VideoTrack, refused: Option<&str>) {
        let Some(refused) = refused else {
            return;
        };
        if track != VideoTrack::Screen || !*self.published.get(track) {
            return;
        }
        *self.published.get_mut(track) = false;
        self.media.send(MediaCommand::VideoPublished(track, false));
        if let Some(connection) = self.request.screen_connection {
            self.events.post(Event::State {
                connection,
                state: ConnectionState::Closed,
                reason: Some(match refused {
                    "qos_limit" => CloseReason::QosLimit,
                    _ => CloseReason::IngressFull,
                }),
            });
        }
    }

    fn post_video(&self, peer: PeerConnection, track: VideoTrack) {
        if let (Some(member), Some(connection)) = (self.roster.member(&peer), self.handle_of(track))
        {
            self.events.post(Event::ParticipantVideo {
                connection,
                participant: peer.into(),
                active: member.get(track).is_live(),
            });
        }
    }

    fn wanted(&self) -> Vec<LayerWant> {
        let mut wanted: Vec<LayerWant> = TRACKS
            .into_iter()
            .flat_map(|track| self.wants.get(track).iter().map(move |want| (track, want)))
            .filter_map(|(track, want)| {
                let peer = roster::peer(&want.user_id, &want.session_id)?;
                let source = self.roster.member(&peer)?.get(track);
                let audio_ssrc = match track {
                    VideoTrack::Camera => 0,
                    VideoTrack::Screen => source.audio_ssrc,
                };
                Some([
                    LayerWant {
                        ssrc: source.video_ssrc,
                        quality: want.quality.min(QUALITY_FULL),
                        pixel_count: want.pixel_count,
                        max_framerate: want
                            .max_framerate
                            .map(|fps| fps.clamp(1, VOICE_SINK_WANTS_MAX_FPS_MAX)),
                    },
                    LayerWant::of(audio_ssrc, QUALITY_FULL),
                ])
            })
            .flatten()
            .collect();
        if self.request.kind == ConnectionKind::Voice {
            for member in self.roster.members() {
                let screen = member.get(VideoTrack::Screen);
                for ssrc in [screen.video_ssrc, screen.audio_ssrc] {
                    if wanted.iter().all(|wanted| wanted.ssrc != ssrc) {
                        wanted.push(LayerWant::of(ssrc, 0));
                    }
                }
            }
        }
        wanted.retain(|want| want.ssrc != 0);
        wanted
    }

    fn sync_link_wants(&mut self) {
        let wanted = self.wanted();
        self.direct.set_wants(&wanted, self.deafened);
    }

    fn wants_frame(&self) -> Message {
        let mut payload = Map::new();
        let mut pixel_counts = Map::new();
        let mut max_framerates = Map::new();
        payload.insert("any".to_owned(), json!(0));
        for want in self.wanted() {
            let ssrc = want.ssrc.to_string();
            if let Some(pixels) = want.pixel_count {
                pixel_counts.insert(ssrc.clone(), json!(pixels));
            }
            if let Some(framerate) = want.max_framerate.filter(|_| self.takes_max_framerate) {
                max_framerates.insert(ssrc.clone(), json!(framerate));
            }
            payload.insert(ssrc, json!(want.quality));
        }
        payload.insert("pixelCounts".to_owned(), Value::Object(pixel_counts));
        if !max_framerates.is_empty() {
            payload.insert(
                VOICE_SINK_WANTS_MAX_FPS_FIELD.to_owned(),
                Value::Object(max_framerates),
            );
        }
        frame::text(VoiceOpcode::MediaSinkWants, &Value::Object(payload))
    }

    async fn send_wants(&mut self) {
        self.sync_link_wants();
        let asked = TRACKS
            .iter()
            .any(|track| !self.wants.get(*track).is_empty());
        if asked || !self.wanted().is_empty() {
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
                None => return Step::Restart,
            },
            VoiceOpcode::MlsWelcome => match frame::split_transition(&bytes) {
                Some((transition_id, bytes)) => DaveMessage::Welcome {
                    transition_id,
                    bytes,
                },
                None => return Step::Restart,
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
            Some(Control::Wants(track, wants)) => {
                *self.wants.get_mut(track) = wants;
                self.sync_link_wants();
                let frame = self.wants_frame();
                self.deliver(frame).await;
            }
            Some(Control::Publish(track, published)) => {
                *self.published.get_mut(track) = published;
                self.media
                    .send(MediaCommand::VideoPublished(track, published));
                self.send_video(track).await;
            }
            Some(Control::Deafened(deafened)) => {
                self.deafened = deafened;
                self.silence.set_deafened(deafened);
                self.sync_link_wants();
            }
            Some(Control::Grant { endpoint, token }) => return self.on_grant(endpoint, token),
            Some(Control::CodecFailed(codec, direction)) => self.withdraw_codec(codec, direction),
            Some(Control::DirectConsent {
                consent,
                relay_only,
                seq,
            }) => self.direct.set_consent(consent, relay_only, seq),
        }
        Step::Continue
    }

    async fn on_notice(&mut self, notice: Option<MediaNotice>) -> Step {
        match notice {
            None => return Step::Close(CloseReason::Internal),
            Some(MediaNotice::Connected) => return self.select_protocol().await,
            Some(MediaNotice::Ended(end)) => return self.on_media_ended(end).await,
            Some(MediaNotice::Heard) => self.silence.heard(),
            Some(MediaNotice::RouteChanged) => {
                if cfg!(target_os = "android") || !self.direct.has_links() {
                    return Step::Reroute;
                }
            }
            Some(MediaNotice::GroupKeyed) => self.keys.keyed(),
            Some(MediaNotice::GroupLost(reason)) => {
                self.keys.lost();
                self.expect_keys();
                if reason == GroupFailure::BackendUnavailable {
                    return Step::Restart;
                }
            }
            Some(MediaNotice::Dave(message)) => return self.send_dave(message).await,
            Some(MediaNotice::Speaking {
                track,
                speaking,
                priority,
            }) => {
                *self.speaking.get_mut(track) = match (speaking, track) {
                    (false, _) => 0,
                    (true, VideoTrack::Screen) => SPEAKING_SOUNDSHARE,
                    (true, VideoTrack::Camera) if priority => SPEAKING_VOICE | SPEAKING_PRIORITY,
                    (true, VideoTrack::Camera) => SPEAKING_VOICE,
                };
                self.send_speaking(track).await;
            }
            Some(MediaNotice::Direct(output)) => self.direct.on_output(&output),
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
        if end == TransportEnd::MediaUnreachable && !self.recovery.was_established() {
            self.transmit(frame::text(VoiceOpcode::NoRoute, &json!({})))
                .await;
            return Step::Close(CloseReason::MediaUnreachable);
        }
        if end == TransportEnd::Closed && self.online() {
            self.close_reason_due = Some(Instant::now() + CLOSE_REASON_WAIT);
            return Step::Continue;
        }
        Step::Restart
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

    async fn send_speaking(&mut self, track: VideoTrack) {
        if !self.sends(track) {
            return;
        }
        let Some(ready) = &self.ready else {
            return;
        };
        let flags = *self.speaking.get(track);
        let ssrc = ready.audio_ssrc(self.request.kind, track);
        let payload = json!({"speaking": flags, "ssrc": ssrc});
        if self.online() {
            self.transmit(frame::text(VoiceOpcode::Speaking, &payload))
                .await;
        }
    }

    async fn send_video(&mut self, track: VideoTrack) {
        if !self.sends(track) {
            return;
        }
        let Some(ready) = &self.ready else {
            return;
        };
        let payload = payload::video(
            ready,
            self.request.kind,
            track,
            *self.published.get(track),
            self.track_codecs.backup.is_some(),
        );
        if self.online() {
            *self.video_announced.get_mut(track) = true;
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

async fn current(
    notices: &mut UnboundedReceiver<(u32, MediaNotice)>,
    generation: u32,
) -> Option<MediaNotice> {
    loop {
        let (sent_in, notice) = notices.recv().await?;
        if sent_in == generation {
            return Some(notice);
        }
    }
}

fn grant_end(token: &str) -> Option<Instant> {
    let lifetime = ready::token_lifetime(token)?.saturating_sub(GRANT_MARGIN);
    Some(Instant::now() + lifetime)
}

fn direct_claim(request: &ConnectRequest) -> Option<direct::Claim> {
    if request.kind != ConnectionKind::Voice || request.stage {
        return None;
    }
    parse(ready::token_claim(&request.token, "direct")?)
}

fn parse<T: DeserializeOwned>(value: Value) -> Option<T> {
    serde_json::from_value(value).ok()
}
