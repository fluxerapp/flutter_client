// SPDX-License-Identifier: AGPL-3.0-or-later

use std::collections::HashMap;
use std::sync::Arc;

use fluxer_voice_client_core::AudioSource;
use parking_lot::Mutex;
use tokio::runtime::{Builder, Runtime};
use tokio::sync::mpsc::{UnboundedSender, unbounded_channel};

use crate::command::{
    Command, ConnectRequest, ConnectionHandle, ConnectionKind, MicrophoneSettings,
};
#[cfg(feature = "desktop-video")]
use crate::desktop::{Desktop, api::VideoApi};
use crate::event::{CloseReason, ConnectionState, Event, EventSink, Wake};
use crate::media::hub::AudioHub;
use crate::media::{MediaCommand, MediaHandle};
use crate::signalling::{Control, Session, SessionConfig};
use crate::video::VideoSink;

const VOLUME_MAX: f32 = 8.0;

struct Connection {
    kind: ConnectionKind,
    media: MediaHandle,
    controls: UnboundedSender<Control>,
}

#[derive(Default)]
struct State {
    connections: HashMap<ConnectionHandle, Connection>,
    microphone: MicrophoneSettings,
    volumes: HashMap<(u64, AudioSource), f32>,
}

#[derive(Clone, Default)]
pub struct Routes(Arc<Mutex<State>>);

impl Routes {
    pub fn send(&self, connection: ConnectionHandle, command: MediaCommand) {
        if let Some(connection) = self.0.lock().connections.get(&connection) {
            connection.media.send(command);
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
                if let Some(connection) = self.routes.0.lock().connections.remove(&connection) {
                    let _ = connection.controls.send(Control::Close);
                }
            }
            Command::SetMicrophone(settings) => {
                let mut state = self.routes.0.lock();
                state.microphone = settings;
                for connection in state.voice() {
                    connection.media.send(MediaCommand::Microphone(settings));
                }
            }
            Command::SetAudioActive { active } => self.hub.set_active(active),
            Command::SetDeafened { deafened } => self.hub.set_deafened(deafened),
            Command::SetInputDevice { device } => self.hub.set_input_device(device),
            Command::SetOutputDevice { device } => self.hub.set_output_device(device),
            Command::SetVolume {
                user_id,
                source,
                volume,
            } => {
                let Ok(user_id) = user_id.parse() else {
                    return;
                };
                let source = AudioSource::from(source);
                let gain = if volume.is_finite() {
                    volume.clamp(0.0, VOLUME_MAX)
                } else {
                    0.0
                };
                let mut state = self.routes.0.lock();
                state.volumes.insert((user_id, source), gain);
                for connection in state.connections.values() {
                    connection.media.send(MediaCommand::Volume {
                        user_id,
                        source,
                        gain,
                    });
                }
            }
            Command::SetReceiveOnly {
                connection,
                receive_only,
            } => self
                .routes
                .send(connection, MediaCommand::ReceiveOnly(receive_only)),
            Command::SetVideoWants { connection, wants } => {
                self.send(connection, Control::Wants(wants));
            }
            Command::SetVideoPublished {
                connection,
                published,
            } => self.send(connection, Control::Publish(published)),
        }
    }

    fn connect(&self, request: ConnectRequest) {
        let Some(runtime) = &self.runtime else {
            return;
        };
        let connection = request.connection;
        let kind = request.kind;
        let (controls, receiver) = unbounded_channel();
        let session = Session::start(SessionConfig {
            request,
            events: self.events.clone(),
            hub: Arc::clone(&self.hub),
            video: self.video.clone(),
            controls: receiver,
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
        state.connections.insert(
            connection,
            Connection {
                kind,
                media,
                controls,
            },
        );
        runtime.spawn(session.run());
    }

    fn refuse(&self, connection: ConnectionHandle, reason: CloseReason) {
        self.events.post(Event::State {
            connection,
            state: ConnectionState::Closed,
            reason: Some(reason),
        });
    }

    fn send(&self, connection: ConnectionHandle, control: Control) {
        if let Some(connection) = self.routes.0.lock().connections.get(&connection) {
            let _ = connection.controls.send(control);
        }
    }

    pub(crate) fn send_media(&self, connection: ConnectionHandle, command: MediaCommand) {
        self.routes.send(connection, command);
    }

    #[cfg(feature = "desktop-video")]
    pub fn video_api(&self) -> *const VideoApi {
        &raw const self.video_api
    }

    pub fn retire(&self) {
        self.events.detach();
        self.video.set(None);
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

impl State {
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
