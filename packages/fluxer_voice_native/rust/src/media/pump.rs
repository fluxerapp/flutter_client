// SPDX-License-Identifier: AGPL-3.0-or-later

use std::collections::VecDeque;
use std::sync::Arc;
use std::sync::atomic::{AtomicBool, Ordering};
use std::time::Duration;

use fluxer_voice_client_core as core;
use fluxer_voice_client_core::recv::budget::DecodeTiming;
use fluxer_voice_client_core::session::direct::{DirectInput, DirectOutput};
use fluxer_voice_client_core::transport::driver::DriverHost;
use fluxer_voice_client_core::transport::quinn::QuinnTarget;
use fluxer_voice_client_core::voice::OpusSettings;
use fluxer_voice_client_core::{
    AudioSource, ClientConfig, ClientSession, DaveOutbound, EncoderSettings, LimitsAck,
    MediaReceiveBudget, MediaSession, MediaSinkState, MediaTrack, Micros, PeerConnection,
    ReceiveReport, ResizeKeyframe, SessionDescription, SessionEvent, SinkWant, SsrcAssignment,
    TemporalLayer, TransportEnd, VideoFrame, VideoRtpCodec, VideoTrack, VoiceQosNegotiation,
};
use parking_lot::Mutex;
use tokio::sync::mpsc::UnboundedSender;

use super::dave::{DaveMessage, privacy_code};
use super::hub::AudioHub;
use super::microphone::Microphone;
use super::playout::{AudioFrame, Playout};
use crate::command::{ConnectionHandle, ConnectionKind, MicrophoneSettings};
use crate::event::{AudioFault, Event, EventSink};
use crate::host::capture::FrameWaker;
use crate::screen_audio::{
    ScreenAudioEncode, ScreenAudioEncoder, ScreenAudioPacket, ScreenAudioPcm,
};
use crate::tracks::PerTrack;
use crate::video::{DecodeReport, EncodedFrame, EncoderControl, VideoSink, rtp_timestamp};

const PLAYOUT_REPORT_INTERVAL: Micros = Micros(500_000);
const SCREEN_AUDIO_GAP: Micros = Micros(200_000);

pub struct MediaPlan {
    pub target: QuinnTarget,
    pub config: ClientConfig,
    pub qos: VoiceQosNegotiation,
}

pub struct OwnedLimits {
    pub revision: u64,
    pub layers: Vec<core::LayerLimit>,
    pub sources: Vec<core::SourceLimit>,
    pub audio: core::AudioLimits,
    pub attest: Option<(Vec<u32>, Duration)>,
}

pub enum MediaCommand {
    Connect(Box<MediaPlan>),
    Describe(SessionDescription),
    Joined(Vec<PeerConnection>),
    Left(PeerConnection),
    Ssrcs(PeerConnection, Vec<SsrcAssignment>),
    Dave(DaveMessage),
    Limits(Box<OwnedLimits>),
    SinkState(MediaSinkState),
    SinkWants(Vec<SinkWant>),
    AudioDtx(bool),
    ReceiveOnly(bool),
    VideoPublished(VideoTrack, bool),
    Microphone(MicrophoneSettings),
    Volume {
        user_id: u64,
        source: AudioSource,
        gain: f32,
    },
    Video(VideoTrack, EncodedFrame),
    Decoded(VideoTrack, DecodeReport),
    ScreenAudio(ScreenAudioPcm),
    Direct(DirectInput),
    #[cfg(test)]
    Opus(Vec<u8>),
}

impl MediaCommand {
    fn is_live_only(&self) -> bool {
        matches!(
            self,
            Self::Video(..) | Self::Decoded(..) | Self::ScreenAudio(_)
        )
    }
}

pub enum MediaNotice {
    Connected,
    Ended(TransportEnd),
    Dave(DaveOutbound),
    Speaking(VideoTrack, bool),
    LimitsAck(LimitsAck),
    ReceiveReports(Vec<ReceiveReport>),
    ReceiveBudget(MediaReceiveBudget),
    Direct(DirectOutput),
}

struct Outgoing {
    encoder: EncoderControl,
    settings: Option<EncoderSettings>,
}

pub type Inputs = Arc<Mutex<VecDeque<MediaCommand>>>;

pub struct Pump {
    connection: ConnectionHandle,
    screen_connection: ConnectionHandle,
    kind: ConnectionKind,
    inputs: Inputs,
    notices: UnboundedSender<MediaNotice>,
    events: EventSink,
    hub: Arc<AudioHub>,
    video: VideoSink,
    outgoing: PerTrack<Outgoing>,
    screen_audio: Option<ScreenAudioEncoder>,
    last_screen_audio: Option<Micros>,
    playout: Playout,
    microphone: Option<Microphone>,
    wake: FrameWaker,
    stop: Arc<AtomicBool>,
    plan: Option<Box<MediaPlan>>,
    qos: Option<VoiceQosNegotiation>,
    room_dtx: bool,
    session_dtx: bool,
    ceiling: Option<u32>,
    target_bitrate: Option<u32>,
    opus: OpusSettings,
    speaking: bool,
    receive_only: bool,
    publish_generation: u64,
    next_report: Micros,
    round_trip_ms: Option<u64>,
    direct_inputs: Vec<DirectInput>,
    ended: bool,
}

pub struct PumpConfig {
    pub connection: ConnectionHandle,
    pub screen_connection: Option<ConnectionHandle>,
    pub kind: ConnectionKind,
    pub inputs: Inputs,
    pub notices: UnboundedSender<MediaNotice>,
    pub events: EventSink,
    pub hub: Arc<AudioHub>,
    pub video: VideoSink,
    pub wake: FrameWaker,
    pub stop: Arc<AtomicBool>,
}

impl Pump {
    pub fn new(config: PumpConfig) -> Self {
        let PumpConfig {
            connection,
            screen_connection,
            kind,
            inputs,
            notices,
            events,
            hub,
            video,
            wake,
            stop,
        } = config;
        hub.attach(connection);
        let screen_connection = screen_connection.unwrap_or(connection);
        Self {
            connection,
            screen_connection,
            kind,
            inputs,
            notices,
            events,
            playout: Playout::new(Arc::clone(&hub), connection),
            hub,
            video,
            outgoing: PerTrack::new(|track| Outgoing {
                encoder: EncoderControl::new(match track {
                    VideoTrack::Camera => connection,
                    VideoTrack::Screen => screen_connection,
                }),
                settings: None,
            }),
            screen_audio: None,
            last_screen_audio: None,
            microphone: None,
            wake,
            stop,
            plan: None,
            qos: None,
            room_dtx: false,
            session_dtx: false,
            ceiling: None,
            target_bitrate: None,
            opus: OpusSettings::default(),
            speaking: false,
            receive_only: false,
            publish_generation: 0,
            next_report: Micros::ZERO,
            round_trip_ms: None,
            direct_inputs: Vec::new(),
            ended: false,
        }
    }

    pub fn take_plan(&mut self) -> Option<Box<MediaPlan>> {
        let plan = self.plan.take()?;
        self.qos = Some(plan.qos);
        self.receive_only = plan.config.receive_only();
        self.publish_generation = plan.config.publish_generation();
        self.session_dtx = false;
        self.ended = false;
        Some(plan)
    }

    pub fn finished(&mut self) {
        if !self.ended {
            self.ended = true;
            let _ = self
                .notices
                .send(MediaNotice::Ended(TransportEnd::MediaUnreachable));
        }
    }

    pub fn release(&mut self) {
        if let Some(microphone) = self.microphone.take() {
            microphone.close(&self.hub);
        }
        self.hub.detach(self.connection);
    }

    pub fn tick(&mut self, mut session: Option<&mut ClientSession>, now: Micros) -> bool {
        if self.stop.load(Ordering::Acquire)
            && let Some(session) = session.as_deref_mut()
        {
            session.close(now);
            return false;
        }
        if let Some(session) = session.as_deref_mut() {
            self.playout.recycle(session);
            if let Some(qos) = self.qos.take() {
                session.set_qos_negotiation(qos, now);
            }
        }
        self.drain(session.as_deref_mut(), now);
        if !self.direct_inputs.is_empty() {
            (self.wake)();
        }
        if self.publishes_voice() {
            let canceller = self.hub.poll();
            if let Some(microphone) = self.microphone.as_mut() {
                microphone.set_canceller(canceller);
                microphone.pull(&self.hub);
            }
        }
        self.playout.flush_all();
        self.report_speaking();
        let Some(session) = session else {
            return false;
        };
        self.sync_dtx(session, now);
        self.end_quiet_screen_audio(now);
        if now >= self.next_report {
            self.next_report = Micros(now.0 + PLAYOUT_REPORT_INTERVAL.0);
            self.playout.report(session, now);
        }
        let Some(microphone) = self.microphone.as_mut() else {
            return false;
        };
        let sent = microphone.send(session, now);
        let speaking = microphone.speaking() && self.hub.is_active();
        self.set_speaking(speaking);
        sent
    }

    fn drain(&mut self, mut session: Option<&mut ClientSession>, now: Micros) {
        loop {
            let Some(command) = self.next_command(session.is_some()) else {
                return;
            };
            self.apply(command, session.as_deref_mut(), now);
        }
    }

    fn next_command(&self, connected: bool) -> Option<MediaCommand> {
        let mut inputs = self.inputs.lock();
        if connected {
            return inputs.pop_front();
        }
        inputs.retain(|command| !command.is_live_only());
        let ready = inputs.iter().position(|command| {
            matches!(
                command,
                MediaCommand::Connect(_)
                    | MediaCommand::Microphone(_)
                    | MediaCommand::Volume { .. }
                    | MediaCommand::AudioDtx(_)
            )
        })?;
        if self.plan.is_some() {
            return None;
        }
        inputs.remove(ready)
    }

    fn apply(&mut self, command: MediaCommand, session: Option<&mut ClientSession>, now: Micros) {
        match command {
            MediaCommand::Connect(plan) => self.plan = Some(plan),
            MediaCommand::Microphone(settings) => self.configure_microphone(settings),
            MediaCommand::Volume {
                user_id,
                source,
                gain,
            } => self.playout.set_gain(user_id, source, gain),
            MediaCommand::AudioDtx(enabled) => {
                self.room_dtx = enabled;
                if let Some(microphone) = self.microphone.as_mut() {
                    microphone.set_dtx(enabled);
                }
            }
            command => {
                if let Some(session) = session {
                    self.apply_session(command, session, now);
                }
            }
        }
    }

    fn apply_session(&mut self, command: MediaCommand, session: &mut ClientSession, now: Micros) {
        match command {
            MediaCommand::Describe(description) => {
                let _ = session.on_session_description(description);
            }
            MediaCommand::Joined(members) => {
                for member in &members {
                    self.playout.join(*member);
                }
                let _ = session.members_joined(&members);
            }
            MediaCommand::Left(member) => {
                let _ = session.member_left(member);
                self.playout.leave(member);
            }
            MediaCommand::Ssrcs(member, ssrcs) => {
                let _ = session.peer_ssrcs(member, &ssrcs);
            }
            MediaCommand::Dave(message) => session.on_dave(message.as_inbound(), now),
            MediaCommand::Limits(limits) => self.replace_limits(&limits, session),
            MediaCommand::SinkState(state) => {
                let _ = session.on_media_sink_state(state);
            }
            MediaCommand::SinkWants(wants) => {
                let _ = session.sink_wants(&wants);
            }
            MediaCommand::ReceiveOnly(receive_only) => {
                if self.receive_only != receive_only {
                    self.receive_only = receive_only;
                    self.publish_generation += 1;
                    let _ = session.set_receive_only(receive_only, self.publish_generation);
                }
            }
            MediaCommand::VideoPublished(track, published) => {
                let _ = session.set_video_published(track, published);
                let outgoing = self.outgoing.get_mut(track);
                outgoing.settings = None;
                outgoing.encoder.reset_bitrate();
                if published {
                    outgoing.encoder.set_limits(session.encode_limits(track));
                    self.request_keyframe(track);
                } else {
                    let _ = session.encoder_configured(track, 0, None, ResizeKeyframe::Forced);
                }
            }
            #[cfg(test)]
            MediaCommand::Opus(opus) => {
                self.set_speaking(true);
                let frame = core::VoiceFrame {
                    opus: &opus,
                    level_dbov: 20,
                    gate: core::voice::VoiceGate::Open,
                };
                let _ = session.push_voice_frame(frame, now);
            }
            MediaCommand::Video(track, frame) => self.push_video(track, &frame, session, now),
            MediaCommand::Decoded(track, report) => {
                self.report_decoded(track, &report, session, now);
            }
            MediaCommand::Direct(input) => self.direct_inputs.push(input),
            MediaCommand::ScreenAudio(pcm) => self.push_screen_audio(&pcm, session, now),
            MediaCommand::Connect(_)
            | MediaCommand::Microphone(_)
            | MediaCommand::Volume { .. }
            | MediaCommand::AudioDtx(_) => {}
        }
    }

    fn replace_limits(&mut self, limits: &OwnedLimits, session: &mut ClientSession) {
        let _ = session.replace_grants(
            limits.revision,
            &core::MediaLimits {
                layers: &limits.layers,
                sources: &limits.sources,
                audio: limits.audio,
            },
        );
        self.ceiling = limits.audio.microphone_max_bps;
        if let Some(microphone) = self.microphone.as_mut() {
            microphone.set_ceiling(self.ceiling);
        }
        if let Some((ssrcs, interval)) = &limits.attest {
            let _ = session.request_receive_reports(ssrcs, *interval);
        }
    }

    fn configure_microphone(&mut self, settings: MicrophoneSettings) {
        if !self.publishes_voice() {
            return;
        }
        match (self.microphone.take(), settings.enabled) {
            (Some(mut microphone), true) => {
                microphone.configure(settings, &self.hub);
                self.microphone = Some(microphone);
            }
            (Some(microphone), false) => {
                microphone.close(&self.hub);
                self.set_speaking(false);
            }
            (None, true) => {
                let wake = Arc::clone(&self.wake);
                self.microphone = Microphone::open(settings, self.connection, &self.hub, wake);
                match self.microphone.as_mut() {
                    Some(microphone) => {
                        microphone.set_dtx(self.room_dtx);
                        microphone.set_ceiling(self.ceiling);
                        microphone.set_target_bitrate(self.target_bitrate);
                        microphone.apply_opus(self.opus);
                    }
                    None => self.events.post(Event::AudioFault {
                        fault: AudioFault::Microphone,
                    }),
                }
            }
            (None, false) => {}
        }
    }

    fn publishes_voice(&self) -> bool {
        self.kind == ConnectionKind::Voice
    }

    fn request_keyframe(&self, track: VideoTrack) {
        self.video.control(&self.outgoing.get(track).encoder, true);
    }

    fn handle_of(&self, track: VideoTrack) -> ConnectionHandle {
        match track {
            VideoTrack::Camera => self.connection,
            VideoTrack::Screen => self.screen_connection,
        }
    }

    fn push_video(
        &mut self,
        track: VideoTrack,
        frame: &EncodedFrame,
        session: &mut ClientSession,
        now: Micros,
    ) {
        let outgoing = self.outgoing.get_mut(track);
        let settings = EncoderSettings {
            width: frame.width,
            height: frame.height,
            framerate: frame.framerate,
            bitrate_bps: outgoing.encoder.bitrate_bps(),
        };
        if outgoing.settings.map(shape) != Some(shape(settings)) {
            outgoing.settings = Some(settings);
            let _ = session.encoder_configured(track, 0, Some(settings), ResizeKeyframe::Request);
        }
        let _ = session.push_video_frame(
            VideoFrame {
                track,
                layer: 0,
                codec: VideoRtpCodec::H264,
                access_unit: &frame.data,
                keyframe: frame.keyframe,
                rtp_timestamp: rtp_timestamp(frame.captured_us),
                temporal: TemporalLayer::SINGLE,
            },
            now,
        );
    }

    fn report_decoded(
        &mut self,
        track: VideoTrack,
        report: &DecodeReport,
        session: &mut ClientSession,
        now: Micros,
    ) {
        let Some(peer) = self.playout.member(&report.session) else {
            return;
        };
        if report.needs_keyframe {
            session.decoder_needs_keyframe(peer, track, now);
            return;
        }
        session.video_decoded(
            peer,
            track,
            report.width,
            report.height,
            DecodeTiming {
                decode_time: Duration::from_micros(u64::from(report.decode_us)),
                hardware: report.hardware,
            },
            now,
        );
    }

    fn push_screen_audio(
        &mut self,
        pcm: &ScreenAudioPcm,
        session: &mut ClientSession,
        now: Micros,
    ) {
        if self.screen_audio.is_none() {
            self.screen_audio = ScreenAudioEncoder::new().ok();
        }
        let gap = self
            .last_screen_audio
            .is_none_or(|last| now.0.saturating_sub(last.0) > SCREEN_AUDIO_GAP.0);
        self.last_screen_audio = Some(now);
        if gap {
            let _ = session.resume_audio(AudioSource::ScreenAudio, now);
            self.notify(MediaNotice::Speaking(VideoTrack::Screen, true));
        }
        if let Some(encoder) = self.screen_audio.as_mut() {
            let _ = encoder.push(pcm, false, &mut |packet| match packet {
                ScreenAudioPacket::Opus { packet, level_dbov } => {
                    let _ = session.set_audio_level(AudioSource::ScreenAudio, level_dbov);
                    let _ = session.push_audio_frame(AudioSource::ScreenAudio, packet, now);
                }
                ScreenAudioPacket::Silence => {
                    let _ = session.skip_audio(AudioSource::ScreenAudio, now);
                }
            });
        }
    }

    fn end_quiet_screen_audio(&mut self, now: Micros) {
        if self
            .last_screen_audio
            .is_some_and(|last| now.0.saturating_sub(last.0) > SCREEN_AUDIO_GAP.0)
        {
            self.last_screen_audio = None;
            self.notify(MediaNotice::Speaking(VideoTrack::Screen, false));
        }
    }

    fn sync_dtx(&mut self, session: &mut ClientSession, now: Micros) {
        let dtx = self.room_dtx && self.microphone.as_ref().is_none_or(Microphone::dtx_allowed);
        if dtx != self.session_dtx {
            self.session_dtx = dtx;
            session.set_audio_dtx(dtx, now);
        }
    }

    fn set_speaking(&mut self, speaking: bool) {
        if self.speaking != speaking {
            self.speaking = speaking;
            self.events.post(Event::LocalSpeaking { speaking });
            self.notify(MediaNotice::Speaking(VideoTrack::Camera, speaking));
        }
    }

    fn report_speaking(&mut self) {
        let (connection, screen_connection) = (self.connection, self.screen_connection);
        let events = &self.events;
        self.playout.take_speaking(|(peer, source), speaking| {
            events.post(Event::Speaking {
                connection: match source {
                    AudioSource::Microphone => connection,
                    AudioSource::ScreenAudio => screen_connection,
                },
                participant: peer.into(),
                source: source.into(),
                speaking,
            });
        });
    }

    fn report_round_trip(&mut self, rtt_ms: u64) {
        if self.round_trip_ms != Some(rtt_ms) {
            self.round_trip_ms = Some(rtt_ms);
            self.events.post(Event::Stats {
                connection: self.connection,
                rtt_ms,
            });
        }
    }

    fn notify(&self, notice: MediaNotice) {
        let _ = self.notices.send(notice);
    }
}

impl DriverHost for Pump {
    fn on_inputs(&mut self, session: &mut ClientSession, now: Micros) -> bool {
        self.tick(Some(session), now)
    }

    fn on_event(&mut self, event: SessionEvent) {
        match event {
            SessionEvent::Connected { .. } => self.notify(MediaNotice::Connected),
            SessionEvent::Ended(end) => {
                self.ended = true;
                self.notify(MediaNotice::Ended(end));
            }
            SessionEvent::AudioFrame {
                peer,
                source,
                timestamp,
                marker,
                voice_activity,
                arrival,
                opus,
            } => self.playout.accept(
                (peer, source),
                AudioFrame {
                    timestamp,
                    marker,
                    voice_activity,
                    arrival,
                    opus,
                },
            ),
            SessionEvent::JitterFloor(floor) => self.playout.set_floor(floor),
            SessionEvent::PlayoutDelay {
                peer, track, audio, ..
            } => {
                let source = match track {
                    VideoTrack::Camera => AudioSource::Microphone,
                    VideoTrack::Screen => AudioSource::ScreenAudio,
                };
                self.playout.set_lip_sync((peer, source), audio);
            }
            SessionEvent::AudioEncoder(settings) => {
                self.opus = settings;
                if let Some(microphone) = self.microphone.as_mut() {
                    microphone.apply_opus(settings);
                }
            }
            SessionEvent::TargetBitrate {
                track: MediaTrack::Audio(AudioSource::Microphone),
                bps,
            } => {
                self.target_bitrate = Some(bps);
                if let Some(microphone) = self.microphone.as_mut() {
                    microphone.set_target_bitrate(self.target_bitrate);
                }
            }
            SessionEvent::TargetBitrate {
                track: MediaTrack::Video { track, layer: 0 },
                bps,
            } => {
                let encoder = &mut self.outgoing.get_mut(track).encoder;
                let resumed = encoder.set_bitrate(bps);
                self.video.control(encoder, resumed);
            }
            SessionEvent::EncodeLimits { track, limits } => {
                let encoder = &mut self.outgoing.get_mut(track).encoder;
                encoder.set_limits(limits);
                self.video.control(encoder, false);
            }
            SessionEvent::KeyframeRequest { track, layer: 0 } => self.request_keyframe(track),
            SessionEvent::VideoAccessUnit {
                peer,
                track,
                codec,
                data,
                keyframe,
                ..
            } => self.video.deliver(
                self.handle_of(track),
                peer.session_id.as_str(),
                codec,
                &data,
                keyframe,
            ),
            SessionEvent::DaveOutbound { message } => self.notify(MediaNotice::Dave(message)),
            SessionEvent::EpochAuthenticator { bytes } => self.events.post(Event::Encrypted {
                connection: self.connection,
                code: privacy_code(&bytes),
            }),
            SessionEvent::LimitsAck(ack) => self.notify(MediaNotice::LimitsAck(ack)),
            SessionEvent::ReceiveReports(reports) => {
                self.notify(MediaNotice::ReceiveReports(reports));
            }
            SessionEvent::ReceiveBudget(budget) => self.notify(MediaNotice::ReceiveBudget(budget)),
            SessionEvent::Stats(stats) if self.publishes_voice() => {
                self.report_round_trip(stats.path_rtt_micros / 1_000);
            }
            _ => {}
        }
    }

    fn take_direct_inputs(&mut self, inputs: &mut Vec<DirectInput>) {
        inputs.append(&mut self.direct_inputs);
    }

    fn on_direct_output(&mut self, output: DirectOutput) {
        self.notify(MediaNotice::Direct(output));
    }
}

fn shape(settings: EncoderSettings) -> (u32, u32, u32) {
    (settings.width, settings.height, settings.framerate)
}
