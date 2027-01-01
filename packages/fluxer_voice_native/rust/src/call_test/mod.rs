// SPDX-License-Identifier: AGPL-3.0-or-later

mod controls;
mod identity;
mod mic_test;
mod quality;
mod recovery;
mod video;

use std::ffi::c_void;
use std::io::{Read, Write};
use std::net::{SocketAddr, TcpListener as StdListener, UdpSocket};
use std::path::PathBuf;
use std::process::{Child, Command as Process, Stdio};
use std::ptr;
use std::slice;
use std::sync::atomic::{AtomicU32, Ordering};
use std::sync::{Arc, Once};
use std::thread;
use std::time::{Duration, Instant, SystemTime, UNIX_EPOCH};

use base64::Engine as _;
use base64::engine::general_purpose::{STANDARD, URL_SAFE_NO_PAD};
use fluxer_voice_client_core::voice::{VoiceEncoder, VoiceEncoderConfig};
use hmac::{Hmac, KeyInit, Mac};
use parking_lot::{Mutex, MutexGuard};
use serde_json::{Value, json};
use sha2::{Digest, Sha256};
use tokio::io::copy_bidirectional;
use tokio::net::{TcpListener, TcpStream};
use tokio::sync::watch;

use crate::audio::io::virtual_audio::VIRTUAL_AUDIO_ENV;
use crate::command::AudioSourceName;
use crate::engine::Engine;
use crate::event::{
    ConnectionState, DirectCallMode, DirectLinkState, DirectNotice, DirectSnapshot, Event,
};
use crate::media::MediaCommand;
use crate::screen_audio::{SCREEN_AUDIO_SAMPLE_RATE_HZ, ScreenAudioPcm};
use crate::sound::Clip;

const SERVER_ENV: &str = "FLUXER_VOICE_SERVER_BIN";
const KEY: &str = "test-key";
const SECRET: &str = "0123456789abcdef0123456789abcdef";
const GUILD: &str = "111";
const SCREEN_LANE: u32 = 100;
const INTERFACE: &str = "interface";
const WAIT: Duration = Duration::from_secs(15);
const PACKET: Duration = Duration::from_millis(20);

static VIRTUAL_AUDIO: Once = Once::new();

fn install_virtual_audio() {
    let directory = std::env::temp_dir().join(format!("fluxer-voice-{}", std::process::id()));
    std::fs::create_dir_all(&directory).expect("a directory for virtual audio");
    let voice = directory.join("voice.f32");
    let samples: Vec<u8> = voiced(3_000)
        .into_iter()
        .flat_map(f32::to_le_bytes)
        .collect();
    std::fs::write(&voice, samples).expect("the virtual microphone recording");
    let interface = directory.join("interface.f32");
    let samples: Vec<u8> = voiced(3_000)
        .into_iter()
        .flat_map(|sample| [sample, 0.0, 0.8, 0.8])
        .flat_map(f32::to_le_bytes)
        .collect();
    std::fs::write(&interface, samples).expect("the virtual interface recording");
    let config = directory.join("devices.json");
    let devices = json!({
        "inputs": [{
            "id": "microphone",
            "file": voice,
            "format": "f32",
            "sampleRate": 48_000,
            "channels": 1,
            "default": true,
        }, {
            "id": INTERFACE,
            "file": interface,
            "format": "f32",
            "sampleRate": 48_000,
            "channels": 4,
        }],
        "outputs": [{"id": "speaker", "default": true, "record": speaker_recording()}],
    });
    std::fs::write(&config, devices.to_string()).expect("the virtual device list");
    unsafe { std::env::set_var(VIRTUAL_AUDIO_ENV, config) };
}

fn speaker_recording() -> PathBuf {
    std::env::temp_dir()
        .join(format!("fluxer-voice-{}", std::process::id()))
        .join("speaker.f32")
}

fn speaker_frames() -> Vec<[f32; 2]> {
    std::fs::read(speaker_recording())
        .unwrap_or_default()
        .as_chunks::<4>()
        .0
        .iter()
        .map(|sample| f32::from_le_bytes(*sample))
        .collect::<Vec<f32>>()
        .as_chunks::<2>()
        .0
        .to_vec()
}

fn heard_from_speaker() -> Vec<f32> {
    speaker_frames().into_iter().map(|frame| frame[0]).collect()
}

static ONE_CALL_AT_A_TIME: Mutex<()> = Mutex::new(());

struct Server {
    _turn: MutexGuard<'static, ()>,
    process: Child,
    http: SocketAddr,
    quic: SocketAddr,
}

impl Server {
    fn start() -> Option<Self> {
        Self::start_behind(None)
    }

    fn start_behind(public_port: Option<u16>) -> Option<Self> {
        let Ok(binary) = std::env::var(SERVER_ENV) else {
            eprintln!("skipped: {SERVER_ENV} is not set");
            return None;
        };
        let turn = ONE_CALL_AT_A_TIME.lock();
        VIRTUAL_AUDIO.call_once(install_virtual_audio);
        let http = free_tcp();
        let admin = free_tcp();
        let quic = UdpSocket::bind("127.0.0.1:0")
            .and_then(|socket| socket.local_addr())
            .expect("a free UDP port");
        let settings = [
            ("REGION_ID", "test".to_owned()),
            ("SERVER_ID", "test-1.test".to_owned()),
            ("API_KEY", KEY.to_owned()),
            ("API_SECRET", SECRET.to_owned()),
            ("METRICS_TOKEN", SECRET.to_owned()),
            ("HTTP_BIND", http.to_string()),
            ("ADMIN_BIND", admin.to_string()),
            ("QUIC_BIND", quic.to_string()),
            ("QUIC_PUBLIC_HOST", "127.0.0.1".to_owned()),
            (
                "QUIC_PUBLIC_PORT",
                public_port.unwrap_or(quic.port()).to_string(),
            ),
            ("DIRECT_ENABLED", "true".to_owned()),
            ("DIRECT_STUN_URLS", "stun:127.0.0.1:9".to_owned()),
        ];
        let mut command = Process::new(binary);
        if std::env::var_os("RUST_LOG").is_none() {
            command.stdout(Stdio::null());
        }
        for (key, value) in settings {
            command.env(format!("FLUXER_VOICE_SERVER_{key}"), value);
        }
        let process = command.spawn().expect("the voice server starts");
        let deadline = Instant::now() + WAIT;
        while std::net::TcpStream::connect(http).is_err() {
            assert!(Instant::now() < deadline, "the voice server never listened");
            thread::sleep(Duration::from_millis(50));
        }
        Some(Self {
            _turn: turn,
            process,
            http,
            quic,
        })
    }

    fn start_direct() -> Option<Self> {
        let server = Self::start()?;
        server.control("direct_set_node", &json!({"enabled": true}));
        Some(server)
    }

    fn control(&self, method: &str, body: &Value) {
        let path = format!("/_fluxer/v1/{method}");
        let body = body.to_string();
        let now = unix_now();
        let token = sign(&json!({
            "aud": "fluxer-voice-control",
            "exp": now + 30,
            "iat": now,
            "iss": KEY,
            "jti": format!("{method}-{now}"),
            "method": "POST",
            "path": path,
            "sha256": STANDARD.encode(Sha256::digest(body.as_bytes())),
        }));
        let mut stream = std::net::TcpStream::connect(self.http).expect("the voice server");
        write!(
            stream,
            "POST {path} HTTP/1.1\r\nHost: test\r\nAuthorization: Bearer {token}\r\n\
             Content-Type: application/json\r\nContent-Length: {}\r\nConnection: close\r\n\r\n{body}",
            body.len()
        )
        .expect("the request");
        let mut answer = String::new();
        let _ = stream.read_to_string(&mut answer);
        assert!(answer.starts_with("HTTP/1.1 200"), "{answer}");
    }

    #[cfg(unix)]
    fn signal(&self, signal: libc::c_int) {
        unsafe { libc::kill(self.process.id().cast_signed(), signal) };
    }
}

fn unix_now() -> u64 {
    SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("clock after 1970")
        .as_secs()
}

fn sign(claims: &Value) -> String {
    let header = json!({"alg": "HS256", "kid": KEY, "typ": "JWT"});
    let signed = format!(
        "{}.{}",
        URL_SAFE_NO_PAD.encode(header.to_string()),
        URL_SAFE_NO_PAD.encode(claims.to_string())
    );
    let mut mac = Hmac::<Sha256>::new_from_slice(SECRET.as_bytes()).expect("hmac key");
    mac.update(signed.as_bytes());
    let signature = URL_SAFE_NO_PAD.encode(mac.finalize().into_bytes());
    format!("{signed}.{signature}")
}

impl Drop for Server {
    fn drop(&mut self) {
        let _ = self.process.kill();
        let _ = self.process.wait();
    }
}

fn free_tcp() -> SocketAddr {
    StdListener::bind("127.0.0.1:0")
        .and_then(|listener| listener.local_addr())
        .expect("a free TCP port")
}

#[derive(Clone, Copy)]
enum Gate {
    Open = 0,
    Refusing = 1,
    Stalled = 2,
}

struct Proxy {
    gate: Arc<AtomicU32>,
    address: SocketAddr,
    cut: watch::Sender<u32>,
    accepted: Arc<AtomicU32>,
    _runtime: tokio::runtime::Runtime,
}

impl Proxy {
    fn start(target: SocketAddr) -> Self {
        let runtime = tokio::runtime::Builder::new_multi_thread()
            .worker_threads(1)
            .enable_all()
            .build()
            .expect("proxy runtime");
        let listener = runtime
            .block_on(TcpListener::bind("127.0.0.1:0"))
            .expect("proxy listener");
        let address = listener.local_addr().expect("proxy address");
        let (cut, signal) = watch::channel(0);
        let accepted = Arc::new(AtomicU32::new(0));
        let count = Arc::clone(&accepted);
        let gate = Arc::new(AtomicU32::new(Gate::Open as u32));
        let passes = Arc::clone(&gate);
        runtime.spawn(async move {
            while let Ok((mut client, _)) = listener.accept().await {
                let gate = passes.load(Ordering::SeqCst);
                if gate == Gate::Refusing as u32 {
                    continue;
                }
                if gate == Gate::Stalled as u32 {
                    tokio::spawn(async move {
                        let _held = client;
                        std::future::pending::<()>().await;
                    });
                    continue;
                }
                count.fetch_add(1, Ordering::SeqCst);
                let mut signal = signal.clone();
                signal.mark_unchanged();
                tokio::spawn(async move {
                    let Ok(mut server) = TcpStream::connect(target).await else {
                        return;
                    };
                    tokio::select! {
                        _ = copy_bidirectional(&mut client, &mut server) => {}
                        _ = signal.changed() => {}
                    }
                });
            }
        });
        Self {
            gate,
            address,
            cut,
            accepted,
            _runtime: runtime,
        }
    }

    fn cut(&self, gate: Gate) {
        self.gate.store(gate as u32, Ordering::SeqCst);
        self.cut.send_modify(|cuts| *cuts += 1);
    }

    fn open(&self) {
        self.gate.store(Gate::Open as u32, Ordering::SeqCst);
    }
}

fn token(room: &Room, user: &str, session: &str) -> String {
    static ISSUED: AtomicU32 = AtomicU32::new(0);
    let now = unix_now();
    let issued = ISSUED.fetch_add(1, Ordering::Relaxed);
    let mut claims = json!({
        "aud": "fluxer-voice-connect",
        "cid": room.channel,
        "conn": session,
        "deaf": false,
        "entity_key": room.server_id,
        "exp": now + room.token_seconds,
        "grants": room.grants,
        "iat": now,
        "iss": KEY,
        "jti": format!("{user}-{session}-{}-{now}-{issued}", room.name),
        "kind": room.kind,
        "media_caps": {
            "camera_max_framerate": 30,
            "camera_max_height": 720,
            "screen_max_bitrate_bps": 9_000_000,
            "screen_max_framerate": 60,
            "screen_max_height": 1080,
        },
        "metadata": room.metadata,
        "mute": false,
        "nbf": now,
        "room": room.name,
        "sub": format!("user_{user}_{session}"),
        "uid": user,
    });
    if let Some(direct) = &room.direct {
        claims["direct"] = direct.clone();
    }
    sign(&claims)
}

struct Room {
    channel: &'static str,
    server_id: String,
    kind: &'static str,
    name: String,
    metadata: String,
    stage: bool,
    grants: Value,
    connection: &'static str,
    video: bool,
    direct: Option<Value>,
    token_seconds: u64,
}

impl Room {
    fn voice(channel: &'static str) -> Self {
        Self {
            channel,
            server_id: GUILD.to_owned(),
            kind: "guild",
            name: format!("guild_{GUILD}_channel_{channel}"),
            metadata: "{}".to_owned(),
            stage: false,
            grants: json!({"speak": true, "stream": true, "subscribe": true, "video": true}),
            connection: "voice",
            video: true,
            direct: None,
            token_seconds: 300,
        }
    }

    fn direct_call(channel: &'static str) -> Self {
        Self {
            server_id: channel.to_owned(),
            kind: "call",
            name: format!("dm_channel_{channel}"),
            direct: Some(direct_claim(true, false)),
            ..Self::voice(channel)
        }
    }

    fn direct_mesh(channel: &'static str) -> Self {
        Self {
            direct: Some(direct_claim(true, true)),
            ..Self::voice(channel)
        }
    }

    fn on_an_unsupported_client(self) -> Self {
        Self {
            direct: Some(direct_claim(false, false)),
            ..self
        }
    }

    fn without_video(self) -> Self {
        Self {
            video: false,
            ..self
        }
    }

    fn stage(channel: &'static str) -> Self {
        let name = format!("guild_{GUILD}_channel_{channel}");
        Self {
            metadata: json!({"stage_role": "speaker", "room": name, "guild_id": GUILD}).to_string(),
            stage: true,
            ..Self::voice(channel)
        }
    }

    fn stream(channel: &'static str, owner: &str, server: &str, publisher: bool) -> Self {
        Self {
            server_id: format!("guild:{GUILD}:{channel}:{owner}"),
            kind: "stream",
            name: format!("stream_{server}"),
            grants: json!({
                "speak": false,
                "stream": publisher,
                "subscribe": !publisher,
                "video": false,
            }),
            connection: if publisher {
                "stream_publish"
            } else {
                "stream_watch"
            },
            ..Self::voice(channel)
        }
    }
}

fn direct_claim(native: bool, mesh: bool) -> Value {
    json!({
        "consent": true,
        "eligible": true,
        "assigned": true,
        "native": native,
        "mesh": mesh,
        "probe_ms": 8_000,
        "attempts_max": 3,
    })
}

struct Client {
    engine: Engine,
    user: &'static str,
    session: &'static str,
    codecs: &'static [&'static str],
    seen: Vec<Event>,
}

impl Client {
    fn join(server: SocketAddr, room: &Room, user: &'static str, session: &'static str) -> Self {
        Self::join_with(server, room, user, session, &["H264"])
    }

    fn join_with(
        server: SocketAddr,
        room: &Room,
        user: &'static str,
        session: &'static str,
        codecs: &'static [&'static str],
    ) -> Self {
        let client = Self {
            codecs,
            ..Self::idle(user, session)
        };
        client.connect(1, server, room);
        client
    }

    fn idle(user: &'static str, session: &'static str) -> Self {
        Self {
            engine: Engine::new(None).expect("engine"),
            user,
            session,
            codecs: &["H264"],
            seen: Vec::new(),
        }
    }

    fn connect(&self, connection: u32, server: SocketAddr, room: &Room) {
        self.command(self.connect_command(connection, server, room));
    }

    fn connect_command(&self, connection: u32, server: SocketAddr, room: &Room) -> Value {
        let (user, session) = (self.user, self.session);
        let codecs: Vec<Value> = self
            .codecs
            .iter()
            .filter(|_| room.video)
            .map(|name| json!({"name": name, "encode": true, "decode": true}))
            .collect();
        json!({
            "type": "connect",
            "connection": connection,
            "kind": room.connection,
            "endpoint": format!("ws://{server}"),
            "token": token(room, user, session),
            "server_id": room.server_id,
            "channel_id": room.channel,
            "user_id": user,
            "session_id": session,
            "stage": room.stage,
            "video_codecs": codecs,
            "screen_connection": connection + SCREEN_LANE,
        })
    }

    fn command(&self, command: Value) {
        self.engine
            .apply(serde_json::from_value(command).expect("a valid command"));
    }

    fn wait_for(&mut self, what: &str, found: impl Fn(&Event) -> bool) -> Event {
        let deadline = Instant::now() + WAIT;
        loop {
            self.seen.extend(self.engine.events().drain());
            if let Some(index) = self.seen.iter().position(&found) {
                return self.seen.remove(index);
            }
            assert!(
                Instant::now() < deadline,
                "{} never saw {what}: {:?}",
                self.user,
                self.seen
            );
            thread::sleep(Duration::from_millis(10));
        }
    }

    fn wait_connected(&mut self) {
        self.wait_for("connected", |event| {
            matches!(
                event,
                Event::State {
                    state: ConnectionState::Connected,
                    ..
                }
            )
        });
    }

    fn wait_reconnecting(&mut self) {
        self.wait_for("the reconnect", |event| {
            matches!(
                event,
                Event::State {
                    state: ConnectionState::Reconnecting,
                    ..
                }
            )
        });
    }

    fn wait_joined(&mut self, other: &str) -> bool {
        let event = self.wait_for("the other member", |event| {
            matches!(event, Event::ParticipantJoined { participant, .. } if participant.user_id == other)
        });
        matches!(event, Event::ParticipantJoined { existing: true, .. })
    }

    fn wait_direct(&mut self, what: &str, found: impl Fn(&DirectSnapshot) -> bool) {
        self.wait_for(
            what,
            |event| matches!(event, Event::Direct { snapshot, .. } if found(snapshot)),
        );
    }

    fn wait_mode(&mut self, mode: DirectCallMode) {
        self.wait_direct("the call mode", |snapshot| snapshot.mode == mode);
    }

    fn consent(&self, consent: bool, seq: u64) {
        self.command(json!({
            "type": "set_direct_consent",
            "connection": 1,
            "consent": consent,
            "relay_only": false,
            "seq": seq,
        }));
    }

    fn wait_quiet(&mut self, other: &Client) {
        self.wait_for("silence", |event| {
            matches!(
                event,
                Event::Speaking { participant, speaking: false, .. }
                    if participant.user_id == other.user
            )
        });
    }

    fn wait_code(&mut self) -> String {
        let event = self.wait_for("encryption", |event| {
            matches!(event, Event::Encrypted { code: Some(_), .. })
        });
        match event {
            Event::Encrypted {
                code: Some(code), ..
            } => code,
            _ => unreachable!(),
        }
    }

    fn share_audio_on(&self, lane: u32) {
        let samples = tone(20);
        paced(0..50, |_| {
            let pcm = ScreenAudioPcm::new(samples.clone(), SCREEN_AUDIO_SAMPLE_RATE_HZ, 2)
                .expect("valid audio");
            self.engine
                .routes()
                .send(lane, MediaCommand::ScreenAudio(pcm));
        });
    }

    fn talk(&self, packets: &[Vec<u8>]) {
        paced(packets, |packet| {
            self.engine
                .routes()
                .send(1, MediaCommand::Opus(packet.clone()));
        });
        self.engine.routes().send(1, MediaCommand::Opus(Vec::new()));
    }

    fn wait_heard(&mut self, other: &Client) {
        self.wait_for("speech", |event| {
            matches!(
                event,
                Event::Speaking { participant, speaking: true, .. }
                    if participant.user_id == other.user && participant.session_id == other.session
            )
        });
    }
}

fn paced<T>(items: impl IntoIterator<Item = T>, mut send: impl FnMut(T)) {
    let started = Instant::now();
    for (sent, item) in (1..).zip(items) {
        send(item);
        let next = started + PACKET * sent;
        thread::sleep(next.saturating_duration_since(Instant::now()));
    }
}

fn two_members(alice: SocketAddr, server: &Server, room: &Room) -> (Client, Client) {
    let mut alice = Client::join(alice, room, "201", "alice");
    alice.wait_connected();
    let mut bob = Client::join(server.http, room, "202", "bob");
    bob.wait_connected();
    assert_eq!(alice.wait_code(), bob.wait_code());
    (alice, bob)
}

fn voiced(milliseconds: usize) -> Vec<f32> {
    let mut phase = 0.0_f32;
    (0..milliseconds * 48)
        .map(|sample| {
            let envelope = 0.3 + 0.2 * ((sample / 480) as f32 * 0.3).sin();
            phase += 180.0 * std::f32::consts::TAU / 48_000.0;
            envelope * (phase.sin() + 0.5 * (2.0 * phase).sin() + 0.3 * (5.0 * phase).sin())
        })
        .collect()
}

fn speech(milliseconds: usize) -> Vec<Vec<u8>> {
    let mut encoder = VoiceEncoder::new(VoiceEncoderConfig {
        channels: 1,
        bitrate_bps: 64_000,
        music: false,
    })
    .expect("encoder");
    let mut packets = Vec::new();
    for frame in voiced(milliseconds).as_chunks::<480>().0 {
        if let Ok(Some(packet)) = encoder.push_10ms(frame) {
            packets.push(packet.to_vec());
        }
    }
    packets
}

fn tone(milliseconds: usize) -> Vec<f32> {
    (0..milliseconds * 48)
        .flat_map(|sample| {
            let value = 0.3 * (sample as f32 * 220.0 * std::f32::consts::TAU / 48_000.0).sin();
            [value, value]
        })
        .collect()
}

#[test]
fn two_members_share_a_code_and_hear_each_other() {
    let Some(server) = Server::start() else {
        return;
    };
    let room = Room::voice("300");
    let mut alice = Client::join(server.http, &room, "201", "alice-1");
    alice.wait_connected();
    let mut bob = Client::join(server.http, &room, "202", "bob-1");
    bob.wait_connected();
    assert!(!alice.wait_joined("202"));
    assert!(bob.wait_joined("201"));
    assert_eq!(alice.wait_code(), bob.wait_code());
    let packets = speech(1_500);
    alice.talk(&packets);
    bob.wait_heard(&alice);
    bob.talk(&packets);
    alice.wait_heard(&bob);
    bob.command(json!({"type": "disconnect", "connection": 1}));
    alice.wait_for("the leave", |event| {
        matches!(event, Event::ParticipantLeft { participant, .. } if participant.user_id == "202")
    });
}

#[test]
fn a_soundboard_sound_plays_through_the_call() {
    const PITCH: usize = 1_000;
    const SECONDS: usize = 1;
    let Some(server) = Server::start() else {
        return;
    };
    let earlier = heard_from_speaker().len();
    let mut alice = Client::join(server.http, &Room::voice("315"), "201", "alice");
    alice.wait_connected();
    let samples = (0..48_000 * SECONDS)
        .map(|index| {
            let turn = (index * PITCH) as f32 / 48_000.0 * std::f32::consts::TAU;
            (turn.sin() * 16_000.0) as i16
        })
        .collect();
    let clip = Clip::new(1, samples).expect("a clip");
    let started = Instant::now();
    while !alice.engine.play_sound(7, clip.clone(), 1.0) {
        assert!(started.elapsed() < WAIT, "the call never took the sound");
        thread::sleep(Duration::from_millis(20));
    }
    alice.wait_for("the end of the sound", |event| {
        matches!(event, Event::SoundEnded { sound: 7 })
    });
    thread::sleep(Duration::from_millis(1_300));
    let heard = heard_from_speaker().split_off(earlier);
    let start = heard.iter().position(|sample| *sample > 0.3);
    let end = heard.iter().rposition(|sample| *sample > 0.3);
    let (start, end) = (start.expect("sound"), end.expect("sound"));
    assert!(
        (end - start).abs_diff(48_000 * SECONDS) < 480,
        "{}",
        end - start
    );
    let turns = heard[start..end]
        .windows(2)
        .filter(|pair| pair[0] < 0.0 && pair[1] >= 0.0)
        .count();
    assert!(turns.abs_diff(PITCH * SECONDS) < 10, "{turns}");
}

#[test]
fn a_member_without_video_is_still_heard() {
    let Some(server) = Server::start() else {
        return;
    };
    let mut alice = Client::join(
        server.http,
        &Room::voice("310").without_video(),
        "201",
        "alice-10",
    );
    alice.wait_connected();
    let mut bob = Client::join(server.http, &Room::voice("310"), "202", "bob-10");
    bob.wait_connected();
    assert_eq!(alice.wait_code(), bob.wait_code());
    let packets = speech(1_500);
    alice.talk(&packets);
    bob.wait_heard(&alice);
    bob.talk(&packets);
    alice.wait_heard(&bob);
}

#[test]
fn a_dropped_socket_resumes_without_leaving_the_call() {
    let Some(server) = Server::start() else {
        return;
    };
    let proxy = Proxy::start(server.http);
    let room = Room::voice("301");
    let (mut alice, mut bob) = two_members(proxy.address, &server, &room);
    let before = proxy.accepted.load(Ordering::SeqCst);
    proxy.cut(Gate::Open);
    alice.wait_reconnecting();
    alice.wait_connected();
    assert_eq!(proxy.accepted.load(Ordering::SeqCst), before + 1);
    let packets = speech(1_500);
    bob.talk(&packets);
    alice.wait_heard(&bob);
    alice.talk(&packets);
    bob.wait_heard(&alice);
    assert!(
        !bob.seen
            .iter()
            .any(|event| matches!(event, Event::ParticipantLeft { .. }))
    );
}

#[test]
fn a_microphone_is_captured_encoded_and_heard() {
    let Some(server) = Server::start() else {
        return;
    };
    let room = Room::voice("306");
    let (mut alice, mut bob) = two_members(server.http, &server, &room);
    let microphone = |muted: bool| {
        json!({
            "type": "set_microphone",
            "enabled": true,
            "muted": muted,
            "noise_suppression": "off",
            "echo_cancellation": false,
        })
    };
    alice.command(microphone(false));
    alice.wait_for("its own speech", |event| {
        matches!(event, Event::LocalSpeaking { speaking: true })
    });
    bob.wait_heard(&alice);
    alice.command(microphone(true));
    alice.wait_for("the mute", |event| {
        matches!(event, Event::LocalSpeaking { speaking: false })
    });
    bob.wait_for("the silence", |event| {
        matches!(
            event,
            Event::Speaking {
                speaking: false,
                ..
            }
        )
    });
    alice.command(microphone(false));
    bob.wait_heard(&alice);
}

#[test]
fn audio_comes_back_after_an_interruption() {
    let Some(server) = Server::start() else {
        return;
    };
    let room = Room::voice("307");
    let (alice, mut bob) = two_members(server.http, &server, &room);
    let packets = speech(1_500);
    thread::scope(|scope| {
        scope.spawn(|| alice.talk(&packets));
        bob.wait_heard(&alice);
        bob.command(json!({"type": "set_audio_active", "active": false}));
        bob.wait_for("the silence", |event| {
            matches!(
                event,
                Event::Speaking {
                    speaking: false,
                    ..
                }
            )
        });
    });
    thread::sleep(Duration::from_millis(200));
    bob.seen.extend(bob.engine.events().drain());
    bob.seen.clear();
    bob.command(json!({"type": "set_audio_active", "active": true}));
    alice.talk(&packets);
    bob.wait_heard(&alice);
}

#[test]
fn a_camera_turned_off_while_offline_is_off_after_the_resume() {
    let Some(server) = Server::start() else {
        return;
    };
    let proxy = Proxy::start(server.http);
    let room = Room::voice("308");
    let (mut alice, mut bob) = two_members(proxy.address, &server, &room);
    alice.publish(true);
    bob.wait_video(true);
    proxy.cut(Gate::Refusing);
    alice.wait_reconnecting();
    alice.publish(false);
    thread::sleep(Duration::from_millis(100));
    proxy.open();
    alice.wait_connected();
    bob.wait_video(false);
}

#[test]
fn hanging_up_does_not_wait_for_a_stalled_reconnect() {
    let Some(server) = Server::start() else {
        return;
    };
    let proxy = Proxy::start(server.http);
    let room = Room::voice("309");
    let (mut alice, _bob) = two_members(proxy.address, &server, &room);
    proxy.cut(Gate::Stalled);
    alice.wait_reconnecting();
    thread::sleep(Duration::from_millis(200));
    let started = Instant::now();
    alice.command(json!({"type": "disconnect", "connection": 1}));
    alice.wait_for("the end", |event| {
        matches!(
            event,
            Event::State {
                state: ConnectionState::Closed,
                ..
            }
        )
    });
    assert!(started.elapsed() < Duration::from_secs(2));
}

#[test]
fn a_stage_carries_audio_without_end_to_end_encryption() {
    let Some(server) = Server::start() else {
        return;
    };
    let room = Room::stage("302");
    let mut alice = Client::join(server.http, &room, "201", "alice-3");
    alice.wait_connected();
    let mut bob = Client::join(server.http, &room, "202", "bob-3");
    bob.wait_connected();
    alice.wait_joined("202");
    alice.talk(&speech(1_500));
    bob.wait_heard(&alice);
    assert!(
        !bob.seen
            .iter()
            .any(|event| matches!(event, Event::Encrypted { .. }))
    );
}

#[test]
fn a_refused_token_closes_the_connection() {
    let Some(server) = Server::start() else {
        return;
    };
    let room = Room::voice("303");
    let engine = Engine::new(None).expect("engine");
    let mut client = Client {
        engine,
        user: "201",
        session: "alice-4",
        codecs: &["H264"],
        seen: Vec::new(),
    };
    client.command(json!({
        "type": "connect",
        "connection": 1,
        "kind": "voice",
        "endpoint": format!("ws://{}", server.http),
        "token": "a.b.c",
        "server_id": room.server_id,
        "channel_id": room.channel,
        "user_id": client.user,
        "session_id": client.session,
    }));
    client.wait_for("the refusal", |event| {
        matches!(
            event,
            Event::State {
                state: ConnectionState::Closed,
                reason: Some(crate::event::CloseReason::Rejected),
                ..
            }
        )
    });
}

#[test]
fn a_call_of_two_talks_and_shares_a_screen_directly() {
    let Some(server) = Server::start_direct() else {
        return;
    };
    let (mut alice, mut bob) = two_members(server.http, &server, &Room::direct_call("401"));
    alice.wait_mode(DirectCallMode::Direct);
    bob.wait_mode(DirectCallMode::Direct);

    #[cfg(unix)]
    server.signal(libc::SIGSTOP);
    alice.talk(&speech(1_000));
    bob.wait_heard(&alice);
    bob.wait_quiet(&alice);
    #[cfg(unix)]
    server.signal(libc::SIGCONT);

    let lane = 1 + SCREEN_LANE;
    let capture = alice.watch_pictures();
    let screen = bob.watch_pictures();
    alice.publish_on(lane, true);
    bob.wait_for("the shared screen", |event| {
        matches!(event, Event::ParticipantVideo { connection, active: true, .. } if *connection == lane)
    });
    bob.want_on(lane, &alice);
    let picture = alice.film_on(lane, capture, screen);
    assert!(picture.starts_with(&[0, 0, 0, 1, 0x67]));
    for muted in [false, true] {
        alice.command(json!({"type": "set_share_audio_muted", "muted": muted}));
        alice.share_audio_on(lane);
        bob.wait_for("the shared audio", |event| {
            matches!(
                event,
                Event::Speaking { connection, source: AudioSourceName::ScreenAudio, speaking, .. }
                    if *connection == lane && *speaking != muted
            )
        });
    }

    bob.consent(false, 1);
    for member in [&mut alice, &mut bob] {
        member.wait_direct("the way back to the server", |snapshot| {
            snapshot.mode == DirectCallMode::Hosted
                && snapshot.notice == Some(DirectNotice::Consent)
        });
    }
    alice.talk(&speech(1_000));
    bob.wait_heard(&alice);
}

#[test]
fn a_direct_connection_turned_off_while_offline_is_off_after_the_resume() {
    let Some(server) = Server::start_direct() else {
        return;
    };
    let proxy = Proxy::start(server.http);
    let (mut alice, mut bob) = two_members(proxy.address, &server, &Room::direct_call("404"));
    assert!(bob.wait_joined("201"));
    alice.wait_mode(DirectCallMode::Direct);
    bob.wait_mode(DirectCallMode::Direct);
    proxy.cut(Gate::Refusing);
    alice.wait_reconnecting();
    alice.consent(false, 1);
    alice.consent(true, 2);
    alice.consent(false, 3);
    alice.wait_direct("the choice", |snapshot| {
        snapshot.mode == DirectCallMode::Hosted && !snapshot.consent
    });
    proxy.open();
    alice.wait_connected();
    bob.wait_direct("the way back to the server", |snapshot| {
        snapshot.mode == DirectCallMode::Hosted && snapshot.notice.is_some()
    });
    alice.talk(&speech(1_000));
    bob.wait_heard(&alice);
}

#[test]
fn a_mesh_connects_every_member_directly() {
    let Some(server) = Server::start_direct() else {
        return;
    };
    let room = Room::direct_mesh("402");
    let (mut alice, mut bob) = two_members(server.http, &server, &room);
    let mut carol = Client::join(server.http, &room, "203", "carol");
    carol.wait_connected();
    for member in [&mut alice, &mut bob, &mut carol] {
        member.wait_direct("two open links", |snapshot| {
            snapshot.mode == DirectCallMode::Mesh
                && snapshot.links.len() == 2
                && snapshot
                    .links
                    .iter()
                    .all(|link| link.state == DirectLinkState::Up)
        });
    }
    carol.talk(&speech(1_000));
    alice.wait_heard(&carol);
    bob.wait_heard(&carol);
}

#[test]
fn a_call_with_an_unsupported_client_stays_on_the_server() {
    let Some(server) = Server::start_direct() else {
        return;
    };
    let mut alice = Client::join(server.http, &Room::direct_call("403"), "201", "alice");
    alice.wait_connected();
    let room = Room::direct_call("403").on_an_unsupported_client();
    let mut bob = Client::join(server.http, &room, "202", "bob");
    bob.wait_connected();
    alice.wait_direct("the reason", |snapshot| {
        snapshot.notice == Some(DirectNotice::PeerWeb)
    });
    bob.wait_direct("the reason", |snapshot| {
        snapshot.notice == Some(DirectNotice::Unsupported)
    });
    alice.wait_code();
    alice.talk(&speech(1_000));
    bob.wait_heard(&alice);

    let lane = 1 + SCREEN_LANE;
    let capture = alice.watch_pictures();
    let screen = bob.watch_pictures();
    alice.publish_on(lane, true);
    bob.wait_for("the shared screen", |event| {
        matches!(event, Event::ParticipantVideo { connection, active: true, .. } if *connection == lane)
    });
    bob.want_on(lane, &alice);
    let picture = alice.film_on(lane, capture, screen);
    assert!(picture.starts_with(&[0, 0, 0, 1, 0x67]));
}
