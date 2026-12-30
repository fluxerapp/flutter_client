// SPDX-License-Identifier: AGPL-3.0-or-later

use std::collections::BTreeMap;

use fluxer_voice_client_core::{TemporalLayer, VideoRtpCodec};

use super::*;
use crate::command::EncoderPreference;
use crate::video::codec::{Direction, codec_of};
use crate::video::{EncodedFrame, LayerControl, VideoCallbacks};

#[derive(Clone, Debug, PartialEq, Eq)]
struct Received {
    connection: u32,
    session: String,
    codec: Option<VideoRtpCodec>,
    data: Vec<u8>,
    keyframe: bool,
}

#[derive(Clone, Copy, Debug)]
struct Asked {
    control: LayerControl,
    keyframe: bool,
}

#[derive(Default)]
pub(super) struct Pictures {
    received: Mutex<Vec<Received>>,
    layers: Mutex<BTreeMap<(u32, u8), Asked>>,
    film: Mutex<Film>,
}

extern "C" fn on_frame(
    context: *mut c_void,
    connection: u32,
    session: *const u8,
    session_len: usize,
    codec: u8,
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
        codec: codec_of(codec),
        data: data.to_vec(),
        keyframe,
    });
}

extern "C" fn on_control(
    context: *mut c_void,
    connection: u32,
    layer: u8,
    codec: u8,
    encoder: u8,
    scale_permille: u32,
    bitrate_bps: u32,
    max_framerate: u32,
    max_long_edge: u32,
    max_short_edge: u32,
    max_pixels: u64,
    active: bool,
    keyframe: bool,
) {
    let pictures = unsafe { &*context.cast::<Pictures>() };
    let mut layers = pictures.layers.lock();
    let pending = layers
        .get(&(connection, layer))
        .is_some_and(|asked| asked.keyframe);
    layers.insert(
        (connection, layer),
        Asked {
            control: LayerControl {
                connection,
                layer,
                codec: codec_of(codec).expect("a known codec"),
                encoder: EncoderPreference::of(encoder),
                scale_permille,
                bitrate_bps,
                max_framerate,
                max_long_edge,
                max_short_edge,
                max_pixels,
                active,
            },
            keyframe: pending || keyframe,
        },
    );
}

impl Pictures {
    fn control(&self, layer: u8) -> Option<LayerControl> {
        self.layers
            .lock()
            .get(&(1, layer))
            .map(|asked| asked.control)
    }
}

#[derive(Default)]
struct Film {
    index: u64,
    codecs: BTreeMap<(u32, u8), VideoRtpCodec>,
}

impl Film {
    fn shoot(&mut self, engine: &Engine, connection: u32, pictures: &Pictures) {
        let captured_us = self.index * 33_333;
        for (sender, asked) in pictures
            .layers
            .lock()
            .iter_mut()
            .filter(|((sender, _), asked)| *sender == connection && asked.control.active)
        {
            let codec = asked.control.codec;
            let switched = self.codecs.insert(*sender, codec) != Some(codec);
            let keyframe = std::mem::take(&mut asked.keyframe) || switched;
            engine.routes().send_video(
                connection,
                picture(&asked.control, captured_us, keyframe, self.index),
            );
        }
        self.index += 1;
        thread::sleep(Duration::from_millis(33));
    }
}

impl Client {
    pub(super) fn watch_pictures(&self) -> &'static Pictures {
        let pictures: &'static Pictures = Box::leak(Box::default());
        self.engine.video().set(Some(VideoCallbacks {
            context: ptr::from_ref(pictures).cast_mut().cast(),
            frame: on_frame,
            control: on_control,
        }));
        pictures
    }

    pub(super) fn publish(&self, published: bool) {
        self.publish_on(1, published);
    }

    pub(super) fn publish_on(&self, connection: u32, published: bool) {
        self.command(json!({
            "type": "set_video_published",
            "connection": connection,
            "published": published,
        }));
    }

    fn want(&self, other: &Client) {
        self.want_on(1, other);
    }

    pub(super) fn want_on(&self, connection: u32, other: &Client) {
        self.want_quality(connection, other, 100);
    }

    fn want_quality(&self, connection: u32, other: &Client, quality: u8) {
        self.command(json!({
            "type": "set_video_wants",
            "connection": connection,
            "wants": [{
                "user_id": other.user,
                "session_id": other.session,
                "quality": quality,
                "pixel_count": 1_280 * 720 * u64::from(quality).pow(2) / 10_000,
                "max_framerate": 30,
            }],
        }));
    }

    pub(super) fn wait_video(&mut self, live: bool) {
        self.wait_for(
            "the video track",
            |event| matches!(event, Event::ParticipantVideo { active, .. } if *active == live),
        );
    }

    fn film(&self, pictures: &Pictures, seen: &Pictures) -> Vec<u8> {
        self.film_on(1, pictures, seen)
    }

    pub(super) fn film_on(&self, connection: u32, pictures: &Pictures, seen: &Pictures) -> Vec<u8> {
        self.film_until(connection, pictures, seen, |frame| frame.keyframe)
            .data
    }

    fn film_until(
        &self,
        connection: u32,
        pictures: &Pictures,
        seen: &Pictures,
        found: impl Fn(&Received) -> bool,
    ) -> Received {
        let mut film = pictures.film.lock();
        let deadline = Instant::now() + WAIT;
        loop {
            film.shoot(&self.engine, connection, pictures);
            let shown = seen
                .received
                .lock()
                .iter()
                .find(|frame| frame.connection == connection && found(frame))
                .cloned();
            if let Some(frame) = shown {
                assert_eq!(frame.session, self.session);
                return frame;
            }
            assert!(
                Instant::now() < deadline,
                "no such picture ever arrived: {:?}",
                pictures.layers.lock()
            );
        }
    }

    pub(super) fn film_frame(&self, pictures: &Pictures) {
        pictures.film.lock().shoot(&self.engine, 1, pictures);
    }

    fn film_while(&self, pictures: &Pictures, what: &str, waiting: impl Fn() -> bool) {
        let mut film = pictures.film.lock();
        let deadline = Instant::now() + WAIT;
        while waiting() {
            film.shoot(&self.engine, 1, pictures);
            assert!(
                Instant::now() < deadline,
                "never saw {what}: {:?}",
                pictures.layers.lock()
            );
        }
    }
}

fn picture(control: &LayerControl, captured_us: u64, keyframe: bool, index: u64) -> EncodedFrame {
    let width = 1_280 * control.scale_permille / 1_000;
    EncodedFrame {
        layer: control.layer,
        codec: control.codec,
        data: access_unit(control, keyframe, index),
        captured_us,
        width,
        height: width * 9 / 16,
        framerate: 30,
        bitrate: control.bitrate_bps,
        encode_us: 2_000,
        temporal: TemporalLayer::SINGLE,
        hardware: true,
        keyframe,
    }
}

fn access_unit(control: &LayerControl, keyframe: bool, index: u64) -> Vec<u8> {
    let mut data = Vec::new();
    let mark = control.layer + 1;
    let filler =
        |length: usize| (0..length).map(move |byte| 0x10 | ((byte as u64 + index) % 13) as u8);
    let mut nal = |header: &[u8], length: usize| {
        data.extend_from_slice(&[0, 0, 0, 1]);
        data.extend_from_slice(header);
        data.push(mark);
        data.extend(filler(length));
    };
    match control.codec {
        VideoRtpCodec::H264 if keyframe => {
            nal(&[0x67], 12);
            nal(&[0x68], 4);
            nal(&[0x65], 4_000);
        }
        VideoRtpCodec::H264 => nal(&[0x41], 700),
        VideoRtpCodec::H265 if keyframe => {
            nal(&[0x40, 0x01], 12);
            nal(&[0x42, 0x01], 12);
            nal(&[0x44, 0x01], 4);
            nal(&[0x26, 0x01], 4_000);
        }
        VideoRtpCodec::H265 => nal(&[0x02, 0x01], 700),
        VideoRtpCodec::Vp8 | VideoRtpCodec::Vp9 => {
            if keyframe {
                data.extend_from_slice(&[
                    0x10, 0x02, 0x00, 0x9d, 0x01, 0x2a, mark, 0x00, 0x05, 0x00,
                ]);
                data.extend(filler(4_000));
            } else {
                data.extend_from_slice(&[0x11, 0x02, 0x00, mark]);
                data.extend(filler(700));
            }
        }
        VideoRtpCodec::Av1 => {
            let mut obu = |kind: u8, length: usize| {
                data.push(kind << 3 | 0b10);
                let size = length + 1;
                data.push((size & 0x7F) as u8 | 0x80);
                data.push((size >> 7) as u8);
                data.push(mark);
                data.extend(filler(length));
            };
            if keyframe {
                obu(1, 12);
                obu(6, 4_000);
            } else {
                obu(6, 700);
            }
        }
    }
    data
}

fn mark_of(frame: &Received) -> u8 {
    match frame.codec {
        Some(VideoRtpCodec::H264) => frame.data[5],
        _ => 0,
    }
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
    assert!(
        camera
            .control(2)
            .is_some_and(|control| control.bitrate_bps > 0)
    );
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
    let started = Instant::now();
    owner.film_while(capture, "the first seconds", || {
        started.elapsed() < Duration::from_secs(2)
    });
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
fn a_viewer_gets_the_camera_layer_that_fits_its_view() {
    let Some(server) = Server::start() else {
        return;
    };
    let room = Room::voice("320");
    let (alice, mut bob) = two_members(server.http, &server, &room);
    let camera = alice.watch_pictures();
    let screen = bob.watch_pictures();
    alice.publish(true);
    bob.wait_video(true);
    bob.want_quality(1, &alice, 25);
    let low = alice.film_until(1, camera, screen, |frame| frame.keyframe);
    assert_eq!(mark_of(&low), 1);
    let scales: Vec<u32> = (0..3)
        .filter_map(|layer| camera.control(layer))
        .map(|control| control.scale_permille)
        .collect();
    assert_eq!(scales, vec![250, 500, 1_000]);
    screen.received.lock().clear();
    bob.want_quality(1, &alice, 100);
    let high = alice.film_until(1, camera, screen, |frame| mark_of(frame) == 3);
    assert!(high.keyframe);
}

#[test]
fn a_shared_screen_uses_the_best_codec_every_viewer_decodes() {
    let Some(server) = Server::start() else {
        return;
    };
    let room = |own| Room::stream("321", "201", "6148914691236517321", own);
    let mut owner = Client::join_with(
        server.http,
        &room(true),
        "201",
        "owner-1",
        &["H265", "H264", "VP8"],
    );
    owner.wait_connected();
    let mut viewer = Client::join_with(
        server.http,
        &room(false),
        "202",
        "viewer-1",
        &["AV1", "H265", "H264"],
    );
    viewer.wait_connected();
    let capture = owner.watch_pictures();
    let screen = viewer.watch_pictures();
    owner.publish(true);
    viewer.wait_video(true);
    viewer.want(&owner);
    let first = owner.film_until(1, capture, screen, |frame| frame.keyframe);
    assert_eq!(first.codec, Some(VideoRtpCodec::H265));
    let control = capture.control(0).expect("a control");
    assert_eq!(control.scale_permille, 1_000);
    viewer
        .engine
        .routes()
        .codec_failed(1, VideoRtpCodec::H265, Direction::Decode);
    let second = owner.film_until(1, capture, screen, |frame| {
        frame.keyframe && frame.codec != Some(VideoRtpCodec::H265)
    });
    assert_eq!(second.codec, Some(VideoRtpCodec::H264));
    owner
        .engine
        .routes()
        .codec_failed(1, VideoRtpCodec::H264, Direction::Encode);
    owner.film_while(capture, "another codec", || {
        capture
            .control(0)
            .is_none_or(|control| control.codec == VideoRtpCodec::H264)
    });
}

#[test]
fn a_camera_adds_a_backup_for_a_viewer_who_cannot_decode_it() {
    let Some(server) = Server::start() else {
        return;
    };
    let room = Room::voice("322");
    let mut alice = Client::join_with(
        server.http,
        &room,
        "201",
        "alice-1",
        &["AV1", "H264", "VP8"],
    );
    alice.wait_connected();
    let mut bob = Client::join_with(server.http, &room, "202", "bob-1", &["AV1", "H264"]);
    bob.wait_connected();
    let mut carol = Client::join(server.http, &room, "203", "carol-1");
    carol.wait_connected();
    let camera = alice.watch_pictures();
    let bobs = bob.watch_pictures();
    let carols = carol.watch_pictures();
    alice.publish(true);
    bob.wait_video(true);
    carol.wait_video(true);
    bob.want(&alice);
    let main = alice.film_until(1, camera, bobs, |frame| frame.keyframe);
    assert_eq!(main.codec, Some(VideoRtpCodec::Av1));
    carol.want(&alice);
    let backup = alice.film_until(1, camera, carols, |frame| frame.keyframe);
    assert_eq!(backup.codec, Some(VideoRtpCodec::H264));
    assert_eq!(mark_of(&backup), 4);
    assert_eq!(
        camera
            .control(3)
            .map(|control| (control.codec, control.active)),
        Some((VideoRtpCodec::H264, true))
    );
}
