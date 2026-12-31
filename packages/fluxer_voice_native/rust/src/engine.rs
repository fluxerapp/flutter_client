// SPDX-License-Identifier: AGPL-3.0-or-later

use std::collections::HashMap;
use std::sync::Arc;

use fluxer_voice_client_core::{AudioSource, VideoRtpCodec, VideoTrack};
use parking_lot::Mutex;
use tokio::runtime::{Builder, Runtime};
use tokio::sync::mpsc::{UnboundedSender, unbounded_channel};

use crate::command::{
    Command, ConnectRequest, ConnectionHandle, ConnectionKind, MicTestSettings, MicrophoneSettings,
};
#[cfg(feature = "desktop-video")]
use crate::desktop::{Desktop, api::VideoApi};
use crate::event::{AudioFault, CloseReason, ConnectionState, Event, EventSink, Wake};
use crate::identity::verification_code;
use crate::media::hub::AudioHub;
use crate::media::{MediaCommand, MediaHandle, MicTest};
use crate::signalling::{Control, Session, SessionConfig, peer};
use crate::sound::{Clip, SoundId};
use crate::video::codec::Direction;
use crate::video::{DecodeReport, EncodedFrame, VideoSink};

const VOLUME_MAX: f32 = 8.0;

struct Connection {
    call: ConnectionHandle,
    kind: ConnectionKind,
    media: MediaHandle,
    controls: UnboundedSender<Control>,
}

#[derive(Default)]
struct State {
    connections: HashMap<ConnectionHandle, Connection>,
    microphone: MicrophoneSettings,
    volumes: HashMap<(u64, AudioSource), f32>,
    balances: HashMap<u64, f32>,
    deafened: bool,
}

#[derive(Clone, Default)]
pub struct Routes(Arc<Mutex<State>>);

impl Routes {
    pub fn send(&self, connection: ConnectionHandle, command: MediaCommand) {
        if let Some(connection) = self.0.lock().connections.get(&connection) {
            connection.media.send(command);
        }
    }

    pub fn send_video(&self, connection: ConnectionHandle, frame: EncodedFrame) {
        if let Some(connection) = self.0.lock().connections.get(&connection) {
            let track = connection.kind.track();
            connection.media.send(MediaCommand::Video(track, frame));
        }
    }

    pub fn send_decoded(&self, connection: ConnectionHandle, report: DecodeReport) {
        if let Some(connection) = self.0.lock().connections.get(&connection) {
            let track = connection.kind.track();
            connection.media.send(MediaCommand::Decoded(track, report));
        }
    }

    pub fn codec_failed(
        &self,
        connection: ConnectionHandle,
        codec: VideoRtpCodec,
        direction: Direction,
    ) {
        if let Some(connection) = self.0.lock().connections.get(&connection) {
            let _ = connection
                .controls
                .send(Control::CodecFailed(codec, direction));
        }
    }

    #[cfg(feature = "desktop-video")]
    pub fn kind(&self, connection: ConnectionHandle) -> Option<ConnectionKind> {
        self.0
            .lock()
            .connections
            .get(&connection)
            .map(|connection| connection.kind)
    }
}

pub struct Engine {
    runtime: Option<Runtime>,
    hub: Arc<AudioHub>,
    events: EventSink,
    video: VideoSink,
    routes: Routes,
    mic_test: Mutex<Option<MicTest>>,
    #[cfg(feature = "desktop-video")]
    desktop: Arc<Desktop>,
    #[cfg(feature = "desktop-video")]
    video_api: VideoApi,
}

impl Engine {
    pub fn new(wake: Option<Wake>) -> std::io::Result<Self> {
        let runtime = Builder::new_multi_thread()
            .worker_threads(1)
            .thread_name("fluxer-voice-signalling")
            .enable_all()
            .build()?;
        let events = EventSink::new(wake);
        let video = VideoSink::default();
        let routes = Routes::default();
        #[cfg(feature = "desktop-video")]
        let desktop = Desktop::new(routes.clone(), events.clone());
        #[cfg(feature = "desktop-video")]
        video.set(Some(desktop.callbacks()));
        Ok(Self {
            runtime: Some(runtime),
            hub: AudioHub::new(events.clone()),
            events,
            video,
            routes,
            mic_test: Mutex::default(),
            #[cfg(feature = "desktop-video")]
            video_api: VideoApi::new(&desktop),
            #[cfg(feature = "desktop-video")]
            desktop,
        })
    }

    pub fn events(&self) -> &EventSink {
        &self.events
    }

    pub fn apply(&self, command: Command) {
        match command {
            Command::Connect(request) => self.connect(*request),
            Command::Disconnect { connection } => {
                let mut state = self.routes.0.lock();
                if let Some(ended) = state.connections.get(&connection)
                    && ended.call == connection
                {
                    let _ = ended.controls.send(Control::Close);
                    state.connections.retain(|_, open| open.call != connection);
                }
            }
            Command::RenewGrant {
                connection,
                endpoint,
                token,
            } => self.send(connection, |_| Control::Grant { endpoint, token }),
            Command::SetMicrophone(settings) => {
                let mut state = self.routes.0.lock();
                state.microphone = settings;
                for connection in state.voice() {
                    connection.media.send(MediaCommand::Microphone(settings));
                }
            }
            Command::RestartMicrophone => self.hub.restart_capture(),
            Command::SetInputMeter { enabled } => self.hub.input_meter().set_enabled(enabled),
            Command::SetAudioActive { active } => self.hub.set_active(active),
            Command::SetShareAudioMuted { muted } => self.hub.set_share_audio_muted(muted),
            Command::SetDeafened { deafened } => {
                self.hub.set_deafened(deafened);
                let mut state = self.routes.0.lock();
                state.deafened = deafened;
                for connection in state.voice() {
                    let _ = connection.controls.send(Control::Deafened(deafened));
                }
            }
            Command::SetMicTest(settings) => self.set_mic_test(settings),
            Command::StopMicTest => *self.mic_test.lock() = None,
            Command::SetInputDevice { device, channels } => {
                self.hub.set_input_device(device, channels.into());
            }
            Command::CountInputChannels { device } => {
                if let Some(runtime) = &self.runtime {
                    let hub = Arc::clone(&self.hub);
                    runtime.spawn_blocking(move || hub.count_input_channels(device));
                }
            }
            Command::SetOutputDevice { device } => self.hub.set_output_device(device),
            Command::SetStreamOutput {
                same_as_voice,
                device,
            } => self.hub.set_stream_output(same_as_voice, device),
            Command::SetVolume {
                user_id,
                session_id: Some(session_id),
                source,
                volume,
            } => {
                let Some(peer) = peer(&user_id, &session_id) else {
                    return;
                };
                for connection in self.routes.0.lock().calls() {
                    connection.media.send(MediaCommand::SessionVolume {
                        remote: (peer, source.into()),
                        gain: clamped_gain(volume),
                    });
                }
            }
            Command::SetVolume {
                user_id,
                session_id: None,
                source,
                volume,
            } => {
                let Ok(user_id) = user_id.parse() else {
                    return;
                };
                let source = AudioSource::from(source);
                let gain = clamped_gain(volume);
                let mut state = self.routes.0.lock();
                state.volumes.insert((user_id, source), gain);
                for connection in state.calls() {
                    connection.media.send(MediaCommand::Volume {
                        user_id,
                        source,
                        gain,
                    });
                }
            }
            Command::SetBalance { user_id, balance } => {
                let Ok(user_id) = user_id.parse() else {
                    return;
                };
                let mut state = self.routes.0.lock();
                state.balances.insert(user_id, balance);
                for connection in state.calls() {
                    connection
                        .media
                        .send(MediaCommand::Balance { user_id, balance });
                }
            }
            Command::SetSoundGain { sound, gain } => {
                self.hub.set_sound_gain(sound, clamped_gain(gain));
            }
            Command::StopSound { sound } => self.hub.stop_sound(sound),
            Command::CompareIdentities {
                request,
                user_id,
                public_key,
                peer_user_id,
                peer_public_key,
            } => {
                if let Some(runtime) = &self.runtime {
                    let events = self.events.clone();
                    runtime.spawn_blocking(move || {
                        let code = verification_code(
                            (&user_id, &public_key),
                            (&peer_user_id, &peer_public_key),
                        );
                        events.post(Event::VerificationCode { request, code });
                    });
                }
            }
            Command::SetReceiveOnly {
                connection,
                receive_only,
            } => self
                .routes
                .send(connection, MediaCommand::ReceiveOnly(receive_only)),
            Command::SetDirectConsent {
                connection,
                consent,
                relay_only,
                seq,
            } => self.send(connection, |_| Control::DirectConsent {
                consent,
                relay_only,
                seq,
            }),
            Command::SetVideoWants { connection, wants } => {
                self.send(connection, |track| Control::Wants(track, wants));
            }
            Command::SetVideoPublished {
                connection,
                published,
            } => self.send(connection, |track| Control::Publish(track, published)),
        }
    }

    fn set_mic_test(&self, settings: MicTestSettings) {
        let mut test = self.mic_test.lock();
        if let Some(running) = test.as_ref() {
            running.configure(settings);
            return;
        }
        match MicTest::start(Arc::clone(&self.hub), settings) {
            Ok(started) => *test = Some(started),
            Err(_) => self.hub.report_fault(AudioFault::Microphone),
        }
    }

    pub fn play_sound(&self, sound: SoundId, clip: Clip, gain: f32) -> bool {
        self.hub.play_sound(sound, clip, clamped_gain(gain))
    }

    fn connect(&self, mut request: ConnectRequest) {
        let Some(runtime) = &self.runtime else {
            return;
        };
        let connection = request.connection;
        let kind = request.kind;
        if kind != ConnectionKind::Voice {
            request.screen_connection = None;
        }
        let screen = request.screen_connection;
        let deafened = self.routes.0.lock().deafened;
        let (controls, receiver) = unbounded_channel();
        let session = Session::start(SessionConfig {
            request,
            events: self.events.clone(),
            hub: Arc::clone(&self.hub),
            video: self.video.clone(),
            controls: receiver,
            deafened,
        });
        let session = match session {
            Ok(session) => session,
            Err(reason) => {
                self.refuse(connection, reason);
                return;
            }
        };
        let media = session.media();
        let mut state = self.routes.0.lock();
        if kind == ConnectionKind::Voice {
            media.send(MediaCommand::Microphone(state.microphone));
        }
        for ((user_id, source), gain) in &state.volumes {
            media.send(MediaCommand::Volume {
                user_id: *user_id,
                source: *source,
                gain: *gain,
            });
        }
        for (user_id, balance) in &state.balances {
            media.send(MediaCommand::Balance {
                user_id: *user_id,
                balance: *balance,
            });
        }
        let lanes = [
            Some((connection, kind)),
            screen.map(|screen| (screen, ConnectionKind::StreamPublish)),
        ];
        for (handle, kind) in lanes.into_iter().flatten() {
            state.connections.insert(
                handle,
                Connection {
                    call: connection,
                    kind,
                    media: media.clone(),
                    controls: controls.clone(),
                },
            );
        }
        runtime.spawn(session.run());
    }

    fn refuse(&self, connection: ConnectionHandle, reason: CloseReason) {
        self.events.post(Event::State {
            connection,
            state: ConnectionState::Closed,
            reason: Some(reason),
        });
    }

    fn send(&self, connection: ConnectionHandle, control: impl FnOnce(VideoTrack) -> Control) {
        if let Some(connection) = self.routes.0.lock().connections.get(&connection) {
            let _ = connection.controls.send(control(connection.kind.track()));
        }
    }

    #[cfg(test)]
    pub(crate) fn hub(&self) -> &AudioHub {
        &self.hub
    }

    pub(crate) fn routes(&self) -> &Routes {
        &self.routes
    }

    #[cfg(feature = "desktop-video")]
    pub fn video_api(&self) -> *const VideoApi {
        &raw const self.video_api
    }

    pub fn retire(&self) {
        self.events.detach();
        self.video.set(None);
        *self.mic_test.lock() = None;
        #[cfg(feature = "desktop-video")]
        self.desktop.close();
        for (_, connection) in self.routes.0.lock().connections.drain() {
            let _ = connection.controls.send(Control::Close);
        }
    }

    pub fn video(&self) -> &VideoSink {
        &self.video
    }
}

fn clamped_gain(volume: f32) -> f32 {
    if volume.is_finite() {
        volume.clamp(0.0, VOLUME_MAX)
    } else {
        0.0
    }
}

impl State {
    fn calls(&self) -> impl Iterator<Item = &Connection> {
        self.connections
            .iter()
            .filter(|(handle, connection)| connection.call == **handle)
            .map(|(_, connection)| connection)
    }

    fn voice(&self) -> impl Iterator<Item = &Connection> {
        self.connections
            .values()
            .filter(|connection| connection.kind == ConnectionKind::Voice)
    }
}

impl Drop for Engine {
    fn drop(&mut self) {
        self.retire();
        if let Some(runtime) = self.runtime.take() {
            runtime.shutdown_timeout(std::time::Duration::from_secs(3));
        }
    }
}
