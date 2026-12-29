// SPDX-License-Identifier: AGPL-3.0-or-later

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
use crate::video::{EncodedFrame, VideoCallbacks};

const SERVER_ENV: &str = "FLUXER_VOICE_SERVER_BIN";
const KEY: &str = "test-key";
const SECRET: &str = "0123456789abcdef0123456789abcdef";
const GUILD: &str = "111";
const SCREEN_LANE: u32 = 100;
const WAIT: Duration = Duration::from_secs(15);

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
    let config = directory.join("devices.json");
    let devices = json!({
        "inputs": [{
            "id": "microphone",
            "file": voice,
            "format": "f32",
            "sampleRate": 48_000,
            "channels": 1,
            "default": true,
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

fn heard_from_speaker() -> Vec<f32> {
    std::fs::read(speaker_recording())
        .unwrap_or_default()
        .as_chunks::<8>()
        .0
        .iter()
        .map(|frame| f32::from_le_bytes([frame[0], frame[1], frame[2], frame[3]]))
        .collect()
}

static ONE_CALL_AT_A_TIME: Mutex<()> = Mutex::new(());

struct Server {
    _turn: MutexGuard<'static, ()>,
    process: Child,
    http: SocketAddr,
}

impl Server {
    fn start() -> Option<Self> {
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
            ("QUIC_PUBLIC_PORT", quic.port().to_string()),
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
        })
    }

    fn start_direct() -> Option<Self> {
        let server = Self::start()?;
        let path = "/_fluxer/v1/direct_set_node";
        let body = json!({"enabled": true}).to_string();
        let now = unix_now();
        let token = sign(&json!({
            "aud": "fluxer-voice-control",
            "exp": now + 30,
            "iat": now,
            "iss": KEY,
            "jti": format!("direct-{now}"),
            "method": "POST",
            "path": path,
            "sha256": STANDARD.encode(Sha256::digest(body.as_bytes())),
        }));
        let mut stream = std::net::TcpStream::connect(server.http).expect("the voice server");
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
        Some(server)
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
    let now = unix_now();
    let mut claims = json!({
        "aud": "fluxer-voice-connect",
        "cid": room.channel,
        "conn": session,
        "deaf": false,
        "entity_key": room.server_id,
        "exp": now + 300,
        "grants": room.grants,
        "iat": now,
        "iss": KEY,
        "jti": format!("{user}-{session}-{}-{now}", room.name),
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
    seen: Vec<Event>,
}

impl Client {
    fn join(server: SocketAddr, room: &Room, user: &'static str, session: &'static str) -> Self {
        let engine = Engine::new(None).expect("engine");
        let client = Self {
            engine,
            user,
            session,
            seen: Vec::new(),
        };
        client.connect(1, server, room);
        client
    }

    fn connect(&self, connection: u32, server: SocketAddr, room: &Room) {
        let (user, session) = (self.user, self.session);
        let codecs: &[&str] = if room.video { &["H264"] } else { &[] };
        self.command(json!({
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
            "decodable_codecs": codecs,
            "encodable_codecs": codecs,
            "video_offers": if room.connection == "stream_watch" || !room.video { json!([]) } else { json!([{
                "rid": "100",
                "quality": 100,
                "max_bitrate": 2_500_000,
                "max_framerate": 30,
            }]) },
            "screen_connection": connection + SCREEN_LANE,
            "screen_offers": [{
                "rid": "s100",
                "quality": 100,
                "max_bitrate": 9_000_000,
                "max_framerate": 60,
            }],
        }));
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

    fn talk(&self, packets: &[Vec<u8>]) {
        for packet in packets {
            self.engine
                .routes()
                .send(1, MediaCommand::Opus(packet.clone()));
            thread::sleep(Duration::from_millis(20));
        }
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

#[derive(Clone, Debug, PartialEq, Eq)]
struct Received {
    connection: u32,
    session: String,
    data: Vec<u8>,
    keyframe: bool,
}

#[derive(Default)]
struct Pictures {
    received: Mutex<Vec<Received>>,
    keyframes_asked: AtomicU32,
    bitrate: AtomicU32,
}

extern "C" fn on_frame(
    context: *mut c_void,
    connection: u32,
    session: *const u8,
    session_len: usize,
    data: *const u8,
    data_len: usize,
    keyframe: bool,
) {
    let (pictures, session, data) = unsafe {
        (
            &*context.cast::<Pictures>(),
            slice::from_raw_parts(session, session_len),
            slice::from_raw_parts(data, data_len),
        )
    };
    pictures.received.lock().push(Received {
        connection,
        session: String::from_utf8_lossy(session).into_owned(),
        data: data.to_vec(),
        keyframe,
    });
}

extern "C" fn on_control(
    context: *mut c_void,
    _connection: u32,
    bitrate_bps: u32,
    _max_framerate: u32,
    _max_long_edge: u32,
    _max_pixels: u64,
    _active: bool,
    keyframe: bool,
) {
    let pictures = unsafe { &*context.cast::<Pictures>() };
    pictures.bitrate.store(bitrate_bps, Ordering::SeqCst);
    if keyframe {
        pictures.keyframes_asked.fetch_add(1, Ordering::SeqCst);
    }
}

impl Client {
    fn watch_pictures(&self) -> &'static Pictures {
        let pictures: &'static Pictures = Box::leak(Box::default());
        self.engine.video().set(Some(VideoCallbacks {
            context: ptr::from_ref(pictures).cast_mut().cast(),
            frame: on_frame,
            control: on_control,
        }));
        pictures
    }

    fn publish(&self, published: bool) {
        self.publish_on(1, published);
    }

    fn publish_on(&self, connection: u32, published: bool) {
        self.command(json!({
            "type": "set_video_published",
            "connection": connection,
            "published": published,
        }));
    }

    fn want(&self, other: &Client) {
        self.want_on(1, other);
    }

    fn want_on(&self, connection: u32, other: &Client) {
        self.command(json!({
            "type": "set_video_wants",
            "connection": connection,
            "wants": [{"user_id": other.user, "session_id": other.session, "quality": 100}],
        }));
    }

    fn wait_video(&mut self, live: bool) {
        self.wait_for(
            "the video track",
            |event| matches!(event, Event::ParticipantVideo { active, .. } if *active == live),
        );
    }

    fn stream_unwatched(&self, time: Duration) {
        for index in 0..time.as_millis() as u64 / 33 {
            self.engine
                .routes()
                .send_video(1, picture(index * 33_333, index == 0, index));
            thread::sleep(Duration::from_millis(33));
        }
    }

    fn film(&self, pictures: &Pictures, seen: &Pictures) -> Vec<u8> {
        self.film_on(1, pictures, seen)
    }

    fn film_on(&self, connection: u32, pictures: &Pictures, seen: &Pictures) -> Vec<u8> {
        let deadline = Instant::now() + WAIT;
        let mut asked = 0;
        for index in 0_u64.. {
            let requests = pictures.keyframes_asked.load(Ordering::SeqCst);
            let keyframe = index == 0 || requests != asked;
            asked = requests;
            self.engine
                .routes()
                .send_video(connection, picture(index * 33_333, keyframe, index));
            thread::sleep(Duration::from_millis(33));
            if let Some(frame) = seen
                .received
                .lock()
                .iter()
                .find(|frame| frame.keyframe && frame.connection == connection)
            {
                assert_eq!(frame.session, self.session);
                return frame.data.clone();
            }
            assert!(Instant::now() < deadline, "no picture ever arrived");
        }
        unreachable!()
    }
}

fn picture(captured_us: u64, keyframe: bool, index: u64) -> EncodedFrame {
    EncodedFrame {
        data: access_unit(keyframe, index),
        captured_us,
        width: 640,
        height: 360,
        framerate: 30,
        keyframe,
    }
}

fn access_unit(keyframe: bool, index: u64) -> Vec<u8> {
    let mut data = Vec::new();
    let mut unit = |header: u8, length: usize| {
        data.extend_from_slice(&[0, 0, 0, 1, header]);
        data.extend((0..length).map(|byte| 0x10 | ((byte as u64 + index) % 13) as u8));
    };
    if keyframe {
        unit(0x67, 12);
        unit(0x68, 4);
        unit(0x65, 4_000);
    } else {
        unit(0x41, 700);
    }
    data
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
fn a_camera_reaches_the_member_who_asks_for_it() {
    let Some(server) = Server::start() else {
        return;
    };
    let room = Room::voice("304");
    let (alice, mut bob) = two_members(server.http, &server, &room);
    let camera = alice.watch_pictures();
    let screen = bob.watch_pictures();
    alice.publish(true);
    bob.wait_video(true);
    bob.want(&alice);
    let picture = alice.film(camera, screen);
    assert!(picture.starts_with(&[0, 0, 0, 1, 0x67]));
    assert!(picture.len() > 4_000);
    assert!(camera.bitrate.load(Ordering::SeqCst) > 0);
    alice.publish(false);
    bob.wait_video(false);
}

#[test]
fn a_stream_carries_video_and_shared_audio_to_its_viewer() {
    let Some(server) = Server::start() else {
        return;
    };
    let mut owner = Client::join(
        server.http,
        &Room::stream("305", "201", "9001", true),
        "201",
        "owner-1",
    );
    owner.wait_connected();
    let mut viewer = Client::join(
        server.http,
        &Room::stream("305", "201", "9001", false),
        "202",
        "viewer-1",
    );
    viewer.wait_connected();
    viewer.connect(2, server.http, &Room::voice("305"));
    viewer.wait_connected();
    viewer.wait_joined("201");
    let capture = owner.watch_pictures();
    let screen = viewer.watch_pictures();
    owner.publish(true);
    viewer.wait_video(true);
    viewer.want(&owner);
    let picture = owner.film(capture, screen);
    assert!(picture.starts_with(&[0, 0, 0, 1, 0x67]));
    let samples = tone(20);
    for _ in 0..100 {
        let pcm = ScreenAudioPcm::new(samples.clone(), SCREEN_AUDIO_SAMPLE_RATE_HZ, 2)
            .expect("valid audio");
        owner
            .engine
            .routes()
            .send(1, MediaCommand::ScreenAudio(pcm));
        thread::sleep(Duration::from_millis(20));
    }
    viewer.wait_for("the shared audio", |event| {
        matches!(
            event,
            Event::Speaking { participant, source: AudioSourceName::ScreenAudio, speaking: true, .. }
                if participant.user_id == "201"
        )
    });
    owner.command(json!({"type": "disconnect", "connection": 1}));
    viewer.wait_for("the end of the stream", |event| {
        matches!(event, Event::ParticipantLeft { participant, .. } if participant.user_id == "201")
    });
}

#[test]
fn a_viewer_who_joins_a_running_stream_sees_it() {
    let Some(server) = Server::start() else {
        return;
    };
    let mut owner = Client::join(
        server.http,
        &Room::stream("307", "201", "6148914691236517205", true),
        "201",
        "owner-1",
    );
    owner.wait_connected();
    let capture = owner.watch_pictures();
    owner.publish(true);
    owner.stream_unwatched(Duration::from_secs(2));
    let mut viewer = Client::join(
        server.http,
        &Room::stream("307", "201", "6148914691236517205", false),
        "202",
        "viewer-1",
    );
    let screen = viewer.watch_pictures();
    viewer.wait_video(true);
    viewer.want(&owner);
    let picture = owner.film(capture, screen);
    assert!(picture.starts_with(&[0, 0, 0, 1, 0x67]));
}

#[test]
fn an_account_watches_its_own_stream_from_another_device() {
    let Some(server) = Server::start() else {
        return;
    };
    let mut phone = Client::join(
        server.http,
        &Room::stream("308", "201", "6148914691236517206", true),
        "201",
        "phone-1",
    );
    phone.wait_connected();
    let capture = phone.watch_pictures();
    phone.publish(true);
    let mut laptop = Client::join(
        server.http,
        &Room::stream("308", "201", "6148914691236517206", false),
        "201",
        "laptop-1",
    );
    laptop.wait_connected();
    let screen = laptop.watch_pictures();
    laptop.wait_video(true);
    laptop.want(&phone);
    let picture = phone.film(capture, screen);
    assert!(picture.starts_with(&[0, 0, 0, 1, 0x67]));
}

#[cfg(feature = "desktop-video")]
extern "C" fn on_picture(context: *mut c_void, view: i64) {
    unsafe { &*context.cast::<AtomicU32>() }.store(view as u32, Ordering::SeqCst);
}

#[cfg(feature = "desktop-video")]
#[test]
fn a_captured_screen_is_encoded_sent_and_shown() {
    use crate::desktop::api::{I420, PixelBuffer};
    use crate::desktop::limits::EncoderLimits;

    let Some(server) = Server::start() else {
        return;
    };
    let room = |own| Room::stream("306", "201", "9002", own);
    let mut owner = Client::join(server.http, &room(true), "201", "owner-1");
    owner.wait_connected();
    let mut viewer = Client::join(server.http, &room(false), "202", "viewer-1");
    viewer.wait_connected();
    owner.publish(true);
    viewer.wait_video(true);
    viewer.want(&owner);

    let limits = EncoderLimits {
        max_long_edge: 640,
        max_framerate: 30,
        ..EncoderLimits::default()
    };
    let sending = unsafe { &*owner.engine.video_api() };
    let capture = (sending.start_capture)(sending.desktop, 1, &raw const limits);
    assert!(!capture.is_null());
    let shown: &'static AtomicU32 = Box::leak(Box::default());
    let showing = unsafe { &*viewer.engine.video_api() };
    let session = owner.session;
    let view = (showing.open_view)(
        showing.desktop,
        1,
        session.as_ptr(),
        session.len(),
        ptr::null_mut(),
    );
    assert!(!view.is_null());
    assert!(!(showing.view_has_texture)(view));
    let context = ptr::from_ref(shown).cast_mut().cast();
    assert!((showing.start_view)(view, 7, context, on_picture));
    let mut pixels = PixelBuffer {
        data: ptr::null(),
        width: 0,
        height: 0,
    };
    assert!((showing.view_pixels)(view, &raw mut pixels));
    assert_eq!((pixels.width, pixels.height), (1, 1));

    let luma = vec![82_u8; 1_280 * 720];
    let (blue, red) = (vec![90_u8; 640 * 360], vec![240_u8; 640 * 360]);
    let frame = I420 {
        y: luma.as_ptr(),
        u: blue.as_ptr(),
        v: red.as_ptr(),
        y_stride: 1_280,
        u_stride: 640,
        v_stride: 640,
        width: 1_280,
        height: 720,
    };
    let sound = vec![8_000_i16; 441 * 2];
    let deadline = Instant::now() + WAIT;
    while shown.load(Ordering::SeqCst) != 7 {
        assert!(Instant::now() < deadline, "no picture was ever shown");
        (sending.push_frame)(capture, &raw const frame);
        (sending.push_audio)(capture, sound.as_ptr(), 441, 2, 44_100);
        thread::sleep(Duration::from_millis(10));
    }
    assert!((showing.view_pixels)(view, &raw mut pixels));
    assert_eq!((pixels.width, pixels.height), (640, 360));
    let [red, green, blue, _] = unsafe { pixels.data.cast::<[u8; 4]>().read() };
    assert!(red > 245 && green < 12 && blue < 12, "{red} {green} {blue}");
    viewer.wait_for("the size of the picture", |event| {
        *event
            == Event::ViewSize {
                view: 7,
                width: 640,
                height: 360,
            }
    });
    (sending.stop_capture)(capture);
    (showing.stop_view)(view);
    (showing.free_view)(view);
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
    let samples = tone(20);
    for _ in 0..50 {
        let pcm = ScreenAudioPcm::new(samples.clone(), SCREEN_AUDIO_SAMPLE_RATE_HZ, 2)
            .expect("valid audio");
        alice
            .engine
            .routes()
            .send(lane, MediaCommand::ScreenAudio(pcm));
        thread::sleep(Duration::from_millis(20));
    }
    bob.wait_for("the shared audio", |event| {
        matches!(
            event,
            Event::Speaking { connection, source: AudioSourceName::ScreenAudio, speaking: true, .. }
                if *connection == lane
        )
    });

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
