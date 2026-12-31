// SPDX-License-Identifier: AGPL-3.0-or-later

use std::collections::{HashSet, VecDeque};
use std::net::SocketAddr;
use std::sync::Arc;
use std::sync::atomic::{AtomicBool, Ordering};
use std::time::{Duration, Instant};

use base64::Engine;
use base64::engine::general_purpose::STANDARD;
use fluxer_voice_client_core as core;
use fluxer_voice_client_core::recv::budget::DecodeTiming;
use fluxer_voice_client_core::session::direct::{DirectInput, DirectOutput};
use fluxer_voice_client_core::transport::driver::DriverHost;
use fluxer_voice_client_core::transport::quinn::QuinnTarget;
use fluxer_voice_client_core::voice::OpusSettings;
use fluxer_voice_client_core::{
    AudioSource, ClientConfig, ClientSession, DaveOutbound, GroupFailure, LayerLimit, LimitsAck,
    MediaReceiveBudget, MediaSession, MediaSinkState, MediaTrack, Micros, PeerConnection,
    ReceiveReport, RemoteVideoSinkState, ResizeKeyframe, SessionDescription, SessionEvent,
    SessionStats, SinkWant, SsrcAssignment, SsrcKind, TransportEnd, VideoFrame, VideoRtpCodec,
    VideoTrack, VoiceQosNegotiation,
};
use parking_lot::Mutex;
use tokio::runtime::Handle;
use tokio::sync::mpsc::UnboundedSender;
use tokio::time::sleep;

use super::call_stats::CallStats;
use super::dave::{DaveMessage, privacy_code};
use super::hub::AudioHub;
use super::microphone::Microphone;
use super::pacer::CapturePacer;
use super::playout::{AudioFrame, Playout, RemoteKey};
use super::remote_videos::{RemoteVideos, VideoKey};
use super::route::Route;
use crate::command::{ConnectionHandle, ConnectionKind, EncoderPreference, MicrophoneSettings};
use crate::event::{AudioFault, CallQuality, Event, EventSink, VideoStatus};
use crate::host::capture::FrameWaker;
use crate::identity::CallIdentity;
use crate::screen_audio::{
    ScreenAudioEncode, ScreenAudioEncoder, ScreenAudioPacket, ScreenAudioPcm,
};
use crate::tracks::{PerTrack, TRACKS};
use crate::video::pressure::Pressure;
use crate::video::publisher::{Publisher, TrackCodecs};
use crate::video::{DecodeReport, EncodedFrame, VideoSink, rtp_timestamp};

const PLAYOUT_REPORT_INTERVAL: Micros = Micros(500_000);
const SCREEN_AUDIO_GAP: Micros = Micros(200_000);

pub struct MediaPlan {
    pub target: QuinnTarget,
    pub config: ClientConfig,
    pub layers: Vec<LayerLimit>,
    pub qos: VoiceQosNegotiation,
}

pub struct OwnedLimits {
    pub revision: u64,
    pub layers: Vec<LayerLimit>,
    pub sources: Vec<core::SourceLimit>,
    pub audio: core::AudioLimits,
    pub attest: Option<(Vec<u32>, Duration)>,
}

pub enum MediaCommand {
    Connect(Box<MediaPlan>),
    Reset(u32),
    Describe(SessionDescription),
    Joined(Vec<PeerConnection>),
    Left(PeerConnection),
    Ssrcs(PeerConnection, Vec<SsrcAssignment>),
    Dave(DaveMessage),
    Limits(Box<OwnedLimits>),
    SinkState(MediaSinkState),
    SinkWants(Vec<SinkWant>),
    AudioDtx(bool),
    Codecs(TrackCodecs),
    ReceiveOnly(bool),
    VideoPublished(VideoTrack, bool),
    Microphone(MicrophoneSettings),
    Volume {
        user_id: u64,
        source: AudioSource,
        gain: f32,
    },
    SessionVolume {
        remote: RemoteKey,
        gain: f32,
    },
    Balance {
        user_id: u64,
        balance: f32,
    },
    Priority(PeerConnection, bool),
    Video(VideoTrack, EncodedFrame),
    Decoded(VideoTrack, DecodeReport),
    Undecodable(VideoRtpCodec),
    ScreenAudio(ScreenAudioPcm),
    Direct(DirectInput),
    #[cfg(test)]
    Opus(Vec<u8>),
}

impl MediaCommand {
    pub fn can_wait(&self) -> bool {
        matches!(self, Self::Decoded(_, report) if !report.needs_keyframe)
    }

    fn is_live_only(&self) -> bool {
        #[cfg(test)]
        if matches!(self, Self::Opus(_)) {
            return true;
        }
        matches!(
            self,
            Self::Video(..) | Self::Decoded(..) | Self::ScreenAudio(_)
        )
    }
}

pub enum MediaNotice {
    Connected,
    Ended(TransportEnd),
    Heard,
    RouteChanged,
    GroupKeyed,
    GroupLost(GroupFailure),
    Dave(DaveOutbound),
    Speaking {
        track: VideoTrack,
        speaking: bool,
        priority: bool,
    },
    LimitsAck(LimitsAck),
    ReceiveReports(Vec<ReceiveReport>),
    ReceiveBudget(MediaReceiveBudget),
    Direct(DirectOutput),
}

pub type Inputs = Arc<Mutex<VecDeque<MediaCommand>>>;

pub struct Pump {
    connection: ConnectionHandle,
    screen_connection: ConnectionHandle,
    kind: ConnectionKind,
    inputs: Inputs,
    notices: UnboundedSender<(u32, MediaNotice)>,
    generation: u32,
    closing: bool,
    heard: bool,
    route: Option<Route>,
    events: EventSink,
    hub: Arc<AudioHub>,
    video: VideoSink,
    publishers: PerTrack<Publisher>,
    camera_backup: Option<u8>,
    pressure: Pressure,
    screen_audio: Option<ScreenAudioEncoder>,
    last_screen_audio: Option<Micros>,
    playout: Playout,
    microphone: Option<Microphone>,
    pacer: CapturePacer,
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
    priority: bool,
    receive_only: bool,
    receive_only_wanted: Option<bool>,
    publish_generation: u64,
    next_report: Micros,
    started: Instant,
    videos: RemoteVideos,
    stats: CallStats,
    quality: CallQuality,
    encrypted: bool,
    direct_inputs: Vec<DirectInput>,
    ended: bool,
}

pub struct PumpConfig {
    pub connection: ConnectionHandle,
    pub screen_connection: Option<ConnectionHandle>,
    pub kind: ConnectionKind,
    pub screen_encoder: EncoderPreference,
    pub inputs: Inputs,
    pub notices: UnboundedSender<(u32, MediaNotice)>,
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
            screen_encoder,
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
            generation: 0,
            closing: false,
            heard: false,
            route: None,
            events,
            playout: Playout::new(Arc::clone(&hub), connection),
            hub,
            video,
            publishers: PerTrack::new(|track| match track {
                VideoTrack::Camera => {
                    Publisher::new(track, connection, EncoderPreference::Automatic)
                }
                VideoTrack::Screen => Publisher::new(track, screen_connection, screen_encoder),
            }),
            camera_backup: None,
            pressure: Pressure::default(),
            screen_audio: None,
            last_screen_audio: None,
            microphone: None,
            pacer: CapturePacer::default(),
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
            priority: false,
            receive_only: false,
            receive_only_wanted: None,
            publish_generation: 0,
            next_report: Micros::ZERO,
            started: Instant::now(),
            videos: RemoteVideos::default(),
            stats: CallStats::default(),
            quality: CallQuality::default(),
            encrypted: false,
            direct_inputs: Vec::new(),
            ended: false,
        }
    }

    pub fn take_plan(&mut self) -> Option<Box<MediaPlan>> {
        let plan = self.plan.take()?;
        self.qos = Some(plan.qos);
        for track in TRACKS {
            self.publishers.get_mut(track).set_layers(&plan.layers);
        }
        self.camera_backup = None;
        self.pressure.restart();
        self.pacer.restart();
        self.next_report = Micros::ZERO;
        self.last_screen_audio = None;
        self.target_bitrate = None;
        if let Some(microphone) = self.microphone.as_mut() {
            microphone.reconnect();
        }
        self.receive_only = plan.config.receive_only();
        self.publish_generation = plan.config.publish_generation();
        self.session_dtx = false;
        self.ended = false;
        Some(plan)
    }

    pub fn finished(&mut self) {
        if !self.ended {
            self.ended = true;
            self.notify(MediaNotice::Ended(TransportEnd::MediaUnreachable));
        }
    }

    fn reset(&mut self, generation: u32, session: Option<&mut ClientSession>, now: Micros) {
        self.generation = generation;
        self.direct_inputs.clear();
        self.plan = None;
        self.qos = None;
        self.heard = false;
        self.route = None;
        self.set_speaking(false);
        for peer in self.playout.clear() {
            self.post_speaking(peer, false);
        }
        for video in self.videos.clear() {
            self.post_video_status(video, VideoStatus::Playing);
        }
        self.stats.restart();
        self.lose_encryption();
        if let Some(session) = session {
            self.closing = true;
            self.ended = true;
            session.close(now);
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
        if session.is_none() {
            self.closing = false;
        } else if self.closing {
            return false;
        }
        if let Some(session) = session.as_deref_mut() {
            self.playout.recycle(session);
            if let Some(qos) = self.qos.take() {
                session.set_qos_negotiation(qos, now);
            }
        }
        self.drain(session.as_deref_mut(), now);
        if self.closing {
            return false;
        }
        if !self.direct_inputs.is_empty() {
            (self.wake)();
        }
        if self.publishes_voice() {
            let canceller = self.hub.poll();
            if let Some(microphone) = self.microphone.as_mut() {
                microphone.set_canceller(canceller);
                let captured = microphone.pull(&self.hub);
                self.await_microphone(captured && session.is_some(), now);
            }
        }
        self.playout.flush_all();
        self.report_speaking();
        let Some(session) = session else {
            return false;
        };
        self.follow_pressure(session, now);
        self.sync_receive_only(session);
        self.sync_video(session);
        self.sync_dtx(session, now);
        self.end_quiet_screen_audio(now);
        if now >= self.next_report {
            self.next_report = Micros(now.0 + PLAYOUT_REPORT_INTERVAL.0);
            self.playout.report(session, now);
        }
        if let Some(microphone) = self.microphone.as_mut() {
            microphone.send(session, &self.hub, now);
            let speaking = microphone.speaking() && self.hub.is_active();
            self.set_speaking(speaking);
        }
        false
    }

    fn await_microphone(&mut self, captured: bool, now: Micros) {
        if self
            .microphone
            .as_ref()
            .is_none_or(|microphone| !microphone.wants_frames(&self.hub))
        {
            self.pacer.stop();
            return;
        }
        if let Some(delay) = self.pacer.next(captured, now)
            && let Ok(runtime) = Handle::try_current()
        {
            let wake = Arc::clone(&self.wake);
            runtime.spawn(async move {
                sleep(delay).await;
                wake();
            });
        }
    }

    fn drain(&mut self, mut session: Option<&mut ClientSession>, now: Micros) {
        while !self.closing {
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
                    | MediaCommand::Reset(_)
                    | MediaCommand::Microphone(_)
                    | MediaCommand::Volume { .. }
                    | MediaCommand::SessionVolume { .. }
                    | MediaCommand::Balance { .. }
                    | MediaCommand::AudioDtx(_)
                    | MediaCommand::ReceiveOnly(_)
            )
        })?;
        if self.plan.is_some() {
            return None;
        }
        if matches!(inputs.get(ready), Some(MediaCommand::Reset(_))) {
            inputs.drain(..ready);
            return inputs.pop_front();
        }
        inputs.remove(ready)
    }

    fn apply(&mut self, command: MediaCommand, session: Option<&mut ClientSession>, now: Micros) {
        match command {
            MediaCommand::Connect(plan) => self.plan = Some(plan),
            MediaCommand::Reset(generation) => self.reset(generation, session, now),
            MediaCommand::ReceiveOnly(receive_only) => {
                self.receive_only_wanted = Some(receive_only);
            }
            MediaCommand::Microphone(settings) => self.configure_microphone(settings),
            MediaCommand::Volume {
                user_id,
                source,
                gain,
            } => self.playout.set_gain(user_id, source, gain),
            MediaCommand::SessionVolume { remote, gain } => {
                self.playout.set_session_gain(remote, gain);
            }
            MediaCommand::Balance { user_id, balance } => {
                self.playout.set_balance(user_id, balance);
            }
            MediaCommand::Codecs(codecs) => {
                for track in TRACKS {
                    self.publishers.get_mut(track).set_codecs(codecs);
                }
            }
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
                for track in TRACKS {
                    self.videos.stop((member, track));
                }
            }
            MediaCommand::Ssrcs(member, ssrcs) => {
                for assignment in &ssrcs {
                    if let SsrcKind::Audio(source) = assignment.kind
                        && self.playout.set_ssrc((member, source), assignment.ssrc)
                    {
                        self.post_speaking((member, source), false);
                    }
                }
                for track in TRACKS {
                    let shows = ssrcs.iter().any(
                        |assignment| matches!(assignment.kind, SsrcKind::Video { track: shown, .. } if shown == track),
                    );
                    if !shows && self.videos.stop((member, track)) {
                        self.post_video_status((member, track), VideoStatus::Playing);
                    }
                }
                let _ = session.peer_ssrcs(member, &ssrcs);
            }
            MediaCommand::Priority(member, priority) => {
                if self.playout.set_priority(member, priority) {
                    self.events.post(Event::PrioritySpeaking {
                        connection: self.connection,
                        participant: member.into(),
                        speaking: priority,
                    });
                }
            }
            MediaCommand::Dave(message) => session.on_dave(message.as_inbound(), now),
            MediaCommand::Limits(limits) => self.replace_limits(&limits, session),
            MediaCommand::SinkState(state) => {
                let _ = session.on_media_sink_state(state);
            }
            MediaCommand::SinkWants(wants) => {
                let _ = session.sink_wants(&wants);
            }
            MediaCommand::VideoPublished(track, published) => {
                let publisher = self.publishers.get_mut(track);
                publisher.set_encode_limits(session.encode_limits(track));
                publisher.set_published(published);
                let _ = session.set_video_published(track, published);
            }
            #[cfg(test)]
            MediaCommand::Opus(opus) if opus.is_empty() => self.set_speaking(false),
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
            MediaCommand::Undecodable(codec) => {
                self.videos.refuse_codec(codec);
                self.report_video_status();
            }
            MediaCommand::Direct(input) => self.direct_inputs.push(input),
            MediaCommand::ScreenAudio(pcm) => self.push_screen_audio(&pcm, session, now),
            MediaCommand::Connect(_)
            | MediaCommand::Reset(_)
            | MediaCommand::ReceiveOnly(_)
            | MediaCommand::Microphone(_)
            | MediaCommand::Volume { .. }
            | MediaCommand::SessionVolume { .. }
            | MediaCommand::Balance { .. }
            | MediaCommand::Codecs(_)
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
        for track in TRACKS {
            self.publishers.get_mut(track).set_layers(&limits.layers);
        }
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
        if self
            .microphone
            .as_ref()
            .is_some_and(|open| settings.enabled && !open.fits(&settings))
            && let Some(stale) = self.microphone.take()
        {
            stale.close(&self.hub);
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

    fn sync_receive_only(&mut self, session: &mut ClientSession) {
        if let Some(receive_only) = self.receive_only_wanted
            && self.receive_only != receive_only
        {
            self.receive_only = receive_only;
            self.publish_generation += 1;
            let _ = session.set_receive_only(receive_only, self.publish_generation);
        }
    }

    fn follow_pressure(&mut self, session: &mut ClientSession, now: Micros) {
        let Some(sample) = self.pressure.poll(now) else {
            return;
        };
        if let Some(level) = sample.changed {
            session.set_cpu_pressure(level, now);
        }
        self.publishers
            .get_mut(VideoTrack::Camera)
            .follow_pressure(sample.camera_steps, now);
        self.publishers
            .get_mut(VideoTrack::Screen)
            .follow_pressure(sample.screen_steps, now);
    }

    fn sync_video(&mut self, session: &mut ClientSession) {
        let backup = self.publishers.get(VideoTrack::Camera).backup_rung();
        if backup != self.camera_backup {
            self.camera_backup = backup;
            let _ = session.set_camera_backup(backup);
        }
        for track in TRACKS {
            if let Some(framerate) = self.publishers.get_mut(track).take_lowered_framerate() {
                self.events.post(Event::FramerateLowered {
                    connection: self.handle_of(track),
                    framerate,
                });
            }
            for layer in self.publishers.get_mut(track).take_idle() {
                let _ = session.encoder_configured(track, layer, None, ResizeKeyframe::Forced);
            }
            self.send_controls(track);
        }
    }

    fn send_controls(&mut self, track: VideoTrack) {
        for (control, keyframe) in self.publishers.get_mut(track).take_controls() {
            self.video.control(&control, keyframe);
        }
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
        let connection = self.handle_of(track);
        let publisher = self.publishers.get_mut(track);
        if publisher.changes_encoder(frame) {
            self.events.post(Event::VideoEncoder {
                connection,
                codec: frame.codec as u8,
                hardware: frame.hardware,
            });
        }
        if let Some(settings) = publisher.accept(frame, now) {
            let _ = session.encoder_configured(
                track,
                frame.layer,
                Some(settings),
                ResizeKeyframe::Forced,
            );
        }
        let _ = session.push_video_frame(
            VideoFrame {
                track,
                layer: frame.layer,
                codec: frame.codec,
                access_unit: &frame.data,
                keyframe: frame.keyframe,
                rtp_timestamp: rtp_timestamp(frame.captured_us),
                temporal: frame.temporal,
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
        self.videos
            .decoded((peer, track), u64::from(report.decode_us), self.elapsed());
        self.report_video_status();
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
        if self.hub.is_share_audio_muted() {
            return;
        }
        if self.screen_audio.is_none() {
            self.screen_audio = ScreenAudioEncoder::new().ok();
        }
        let gap = self
            .last_screen_audio
            .is_none_or(|last| now.0.saturating_sub(last.0) > SCREEN_AUDIO_GAP.0);
        self.last_screen_audio = Some(now);
        if gap {
            let _ = session.resume_audio(AudioSource::ScreenAudio, now);
            self.notify_screen_audio(true);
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
            self.notify_screen_audio(false);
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
        let priority = speaking
            && self
                .microphone
                .as_ref()
                .is_some_and(Microphone::has_priority);
        if (self.speaking, self.priority) == (speaking, priority) {
            return;
        }
        if self.speaking != speaking {
            self.events.post(Event::LocalSpeaking { speaking });
        }
        self.speaking = speaking;
        self.priority = priority;
        self.notify(MediaNotice::Speaking {
            track: VideoTrack::Camera,
            speaking,
            priority,
        });
    }

    fn notify_screen_audio(&self, speaking: bool) {
        self.notify(MediaNotice::Speaking {
            track: VideoTrack::Screen,
            speaking,
            priority: false,
        });
    }

    fn report_speaking(&mut self) {
        for (peer, speaking) in self.playout.take_speaking() {
            self.post_speaking(peer, speaking);
        }
    }

    fn post_speaking(&self, (peer, source): RemoteKey, speaking: bool) {
        self.events.post(Event::Speaking {
            connection: match source {
                AudioSource::Microphone => self.connection,
                AudioSource::ScreenAudio => self.screen_connection,
            },
            participant: peer.into(),
            source: source.into(),
            speaking,
        });
    }

    fn follow_route(&mut self) {
        if std::mem::take(&mut self.heard) {
            self.notify(MediaNotice::Heard);
        }
        if self.route.as_mut().is_some_and(Route::moved) {
            self.notify(MediaNotice::RouteChanged);
        }
    }

    fn elapsed(&self) -> Micros {
        Micros(u64::try_from(self.started.elapsed().as_micros()).unwrap_or(u64::MAX))
    }

    fn report_video_status(&mut self) {
        for (video, status) in self.videos.take_changes() {
            self.post_video_status(video, status);
        }
    }

    fn post_video_status(&self, (peer, track): VideoKey, status: VideoStatus) {
        self.events.post(Event::ParticipantVideoStatus {
            connection: self.handle_of(track),
            participant: peer.into(),
            status,
        });
    }

    fn lose_encryption(&mut self) {
        if std::mem::take(&mut self.encrypted) {
            self.events.post(Event::Encrypted {
                connection: self.connection,
                code: None,
            });
        }
    }

    fn report_quality(&mut self, stats: &SessionStats) {
        if self.kind == ConnectionKind::StreamPublish {
            return;
        }
        let quality = CallQuality {
            rtt_ms: (stats.path_rtt_micros > 0).then_some(stats.path_rtt_micros / 1_000),
            audio: self.stats.sample(stats, &self.playout.playing()),
            video: self.videos.window(),
        };
        if self.quality != quality {
            self.quality = quality;
            self.events.post(Event::Stats {
                connection: self.connection,
                quality,
            });
        }
    }

    pub fn report_identity(&self, identity: &CallIdentity) {
        if self.kind == ConnectionKind::Voice {
            self.events.post(Event::LocalIdentity {
                connection: self.connection,
                public_key: identity.public_key.clone(),
                signature: identity.signature.clone(),
            });
        }
    }

    fn notify(&self, notice: MediaNotice) {
        let _ = self.notices.send((self.generation, notice));
    }
}

impl DriverHost for Pump {
    fn on_inputs(&mut self, session: &mut ClientSession, now: Micros) -> bool {
        self.tick(Some(session), now)
    }

    fn on_dialled(&mut self, remote: SocketAddr) {
        self.route = Some(Route::to(remote));
    }

    fn on_event(&mut self, event: SessionEvent) {
        if self.closing {
            return;
        }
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
            } => {
                self.heard = true;
                self.stats.heard_frame();
                self.playout.accept(
                    (peer, source),
                    AudioFrame {
                        timestamp,
                        marker,
                        voice_activity,
                        arrival,
                        opus,
                    },
                );
            }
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
                track: MediaTrack::Video { track, layer },
                bps,
            } => {
                self.publishers.get_mut(track).set_target(layer, bps);
                self.send_controls(track);
            }
            SessionEvent::EncodeLimits { track, limits } => {
                self.publishers.get_mut(track).set_encode_limits(limits);
                self.send_controls(track);
            }
            SessionEvent::KeyframeRequest { track, layer } => {
                self.publishers.get_mut(track).request_keyframe(layer);
                self.send_controls(track);
            }
            SessionEvent::VideoAccessUnit {
                peer,
                track,
                codec,
                data,
                keyframe,
                ..
            } => {
                self.videos.received((peer, track), codec, self.elapsed());
                self.report_video_status();
                self.video.deliver(
                    self.handle_of(track),
                    peer.session_id.as_str(),
                    codec,
                    &data,
                    keyframe,
                );
            }
            SessionEvent::RemoteVideoSinks { sinks, .. } => {
                let paused: HashSet<VideoKey> = sinks
                    .iter()
                    .filter(|sink| sink.state == RemoteVideoSinkState::Paused)
                    .map(|sink| (sink.peer, sink.track))
                    .collect();
                self.videos.set_paused(&paused);
                self.report_video_status();
            }
            SessionEvent::DaveOutbound { message } => self.notify(MediaNotice::Dave(message)),
            SessionEvent::EpochAuthenticator { bytes } => {
                self.encrypted = true;
                self.events.post(Event::Encrypted {
                    connection: self.connection,
                    code: privacy_code(&bytes),
                });
            }
            SessionEvent::PeerIdentity { peer, public_key }
                if self.kind == ConnectionKind::Voice =>
            {
                self.events.post(Event::PeerIdentity {
                    connection: self.connection,
                    participant: peer.into(),
                    public_key: STANDARD.encode(public_key),
                });
            }
            SessionEvent::LimitsAck(ack) => self.notify(MediaNotice::LimitsAck(ack)),
            SessionEvent::ReceiveReports(reports) => {
                self.notify(MediaNotice::ReceiveReports(reports));
            }
            SessionEvent::ReceiveBudget(budget) => self.notify(MediaNotice::ReceiveBudget(budget)),
            SessionEvent::Stats(stats) => {
                self.report_quality(&stats);
                self.follow_route();
            }
            SessionEvent::GroupKeyed => self.notify(MediaNotice::GroupKeyed),
            SessionEvent::GroupFailed { reason } => {
                self.lose_encryption();
                self.notify(MediaNotice::GroupLost(reason));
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
