// SPDX-License-Identifier: AGPL-3.0-or-later

use std::ffi::c_void;
use std::sync::mpsc::{Receiver, Sender, channel};
use std::time::{Duration, Instant};

use openh264::formats::YUVSource;

use super::capture::{Capture, Planes};
use super::colour::Colour;
use fluxer_voice_client_core::VideoRtpCodec;

use super::encoder::{Encoded, Frame, FrameEncoder, Path, Shape};
use super::limits::EncoderLimits;
use super::surface::Surface;
use super::view::View;
use crate::command::{ConnectionKind, EncoderPreference};
use crate::engine::Routes;
use crate::event::{Event, EventSink};
use crate::video::LayerControl;

const RED_BT709_HIGH: &[u8] = include_bytes!("fixtures/red_bt709_high.h264");
const RED_AV1: &[u8] = include_bytes!("fixtures/red.av1");
const RED_VP9: &[u8] = include_bytes!("fixtures/red.vp9");
const WAIT: Duration = Duration::from_secs(5);

fn grey(width: u32, height: u32, luma: u8) -> Frame {
    let (pixels, chroma) = ((width * height) as usize, (width * height / 4) as usize);
    Frame {
        width,
        height,
        y: vec![luma; pixels],
        u: vec![128; chroma],
        v: vec![128; chroma],
        captured_us: 0,
    }
}

fn camera(width: u32, height: u32) -> Shape {
    Shape {
        codec: VideoRtpCodec::H264,
        width,
        height,
        framerate: 30,
        screen: false,
    }
}

fn control(layer: u8, codec: VideoRtpCodec) -> LayerControl {
    LayerControl {
        connection: 1,
        layer,
        codec,
        encoder: EncoderPreference::Automatic,
        scale_permille: 1_000,
        bitrate_bps: 1_000_000,
        max_framerate: 30,
        max_long_edge: 0,
        max_short_edge: 0,
        max_pixels: 0,
        active: true,
    }
}

extern "C" fn on_picture(context: *mut c_void, view: i64) {
    let _ = unsafe { &*context.cast::<Sender<i64>>() }.send(view);
}

struct Shown {
    view: std::sync::Arc<View>,
    events: EventSink,
    pictures: Receiver<i64>,
    _sender: Box<Sender<i64>>,
}

fn view() -> Shown {
    let (sender, pictures) = channel();
    let sender = Box::new(sender);
    let events = EventSink::new(None);
    let view = View::new(
        1,
        "member".to_owned(),
        Routes::default(),
        events.clone(),
        Surface::pixels(),
    );
    view.start(9, (&raw const *sender).cast_mut().cast(), on_picture)
        .expect("a decoder thread");
    Shown {
        view,
        events,
        pictures,
        _sender: sender,
    }
}

fn pixel(view: &View) -> [u8; 4] {
    let screen = match view.surface() {
        Surface::Pixels(screen) => screen,
        #[cfg(windows)]
        Surface::Texture(_) => unreachable!("the test asked for pixels"),
    };
    screen.front(|picture| {
        let middle = (picture.width * (picture.height / 2) + picture.width / 2) as usize * 4;
        picture.pixels[middle..middle + 4]
            .try_into()
            .expect("a pixel")
    })
}

#[test]
fn high_profile_video_is_shown_in_its_own_colours() {
    let shown = view();
    assert!(shown.view.shows(1, b"member"));
    assert!(!shown.view.shows(1, b"other"));
    shown
        .view
        .receive(VideoRtpCodec::H264, RED_BT709_HIGH, true);
    assert_eq!(shown.pictures.recv_timeout(WAIT), Ok(9));
    let [red, green, blue, alpha] = pixel(&shown.view);
    assert!(red > 250 && green < 5 && blue < 5, "{red} {green} {blue}");
    assert_eq!(alpha, 255);
    assert_eq!(
        shown.events.drain(),
        vec![Event::ViewSize {
            view: 9,
            width: 320,
            height: 180,
        }]
    );
    shown.view.stop();
}

#[test]
fn a_view_waits_for_a_keyframe() {
    let shown = view();
    shown
        .view
        .receive(VideoRtpCodec::H264, RED_BT709_HIGH, false);
    assert!(
        shown
            .pictures
            .recv_timeout(Duration::from_millis(200))
            .is_err()
    );
    shown
        .view
        .receive(VideoRtpCodec::H264, &[0, 0, 0, 1, 0x65, 1, 2, 3], true);
    shown
        .view
        .receive(VideoRtpCodec::H264, RED_BT709_HIGH, true);
    assert_eq!(shown.pictures.recv_timeout(WAIT), Ok(9));
    shown.view.stop();
    shown
        .view
        .receive(VideoRtpCodec::H264, RED_BT709_HIGH, true);
    assert!(
        shown
            .pictures
            .recv_timeout(Duration::from_millis(100))
            .is_err()
    );
}

#[test]
fn encoded_frames_start_with_a_keyframe_and_scale_down() {
    let mut encoder =
        FrameEncoder::open(camera(640, 360), 1_000_000, Path::Software).expect("an encoder");
    let first = encoder
        .encode(&grey(1280, 720, 200), 0, false)
        .expect("a frame")
        .remove(0);
    assert!(first.keyframe);
    let mut decoder = openh264::decoder::Decoder::new().expect("a decoder");
    let decoded = decoder
        .decode(&first.data)
        .expect("valid video")
        .expect("a picture");
    assert_eq!(decoded.dimensions(), (640, 360));
    assert!(decoded.y()[..640].iter().all(|luma| luma.abs_diff(200) < 4));
    let second = grey(1280, 720, 190);
    assert!(!encoder.encode(&second, 33_333, false).expect("a frame")[0].keyframe);
    assert!(encoder.encode(&second, 66_666, true).expect("a frame")[0].keyframe);
}

fn noise(encoder: &mut FrameEncoder, bitrate: u32, from: u64) -> usize {
    encoder.set_bitrate(bitrate);
    (from..from + 60)
        .map(|index| {
            let mut frame = grey(640, 360, 0);
            let mut noise = index.wrapping_mul(0x9E37_79B9_7F4A_7C15) | 1;
            for luma in &mut frame.y {
                noise ^= noise << 13;
                noise ^= noise >> 7;
                noise ^= noise << 17;
                *luma = 64 + (noise % 128) as u8;
            }
            encoder
                .encode(&frame, index * 33_333, false)
                .map_or(0, |encoded| {
                    encoded.iter().map(|output| output.data.len()).sum()
                })
        })
        .sum()
}

#[test]
fn the_bitrate_follows_its_limit() {
    let mut encoder =
        FrameEncoder::open(camera(640, 360), 2_000_000, Path::Software).expect("an encoder");
    let high = noise(&mut encoder, 2_000_000, 0);
    let low = noise(&mut encoder, 300_000, 60);
    assert!(low * 3 < high, "{low} is not well below {high}");
    let mut encoder =
        FrameEncoder::open(camera(640, 360), 300_000, Path::Software).expect("an encoder");
    let recovered = noise(&mut encoder, 2_000_000, 0);
    assert!(low * 3 < recovered, "{recovered} did not rise above {low}");
}

#[test]
fn colours_are_read_from_the_stream() {
    assert_eq!(
        format!("{:?}", Colour::of(RED_BT709_HIGH)),
        "Some(Colour { full_range: false, matrix: Some(1) })"
    );
    let mut encoder = FrameEncoder::open(camera(320, 180), 0, Path::Software).expect("an encoder");
    let encoded = encoder
        .encode(&grey(320, 180, 90), 0, true)
        .expect("a frame")
        .remove(0);
    assert_eq!(
        format!("{:?}", Colour::of(&encoded.data)),
        "Some(Colour { full_range: false, matrix: Some(6) })"
    );
    assert_eq!(Colour::of(&[0, 0, 0, 1, 0x65, 0]), None);
    assert_eq!(
        Colour::of(&[0, 0, 0, 1, 0x67, 0x64]),
        Some(Colour::UNSPECIFIED)
    );
}

#[test]
fn a_capture_that_cannot_encode_stops_at_once() {
    let limits = EncoderLimits::default();
    let capture = Capture::start(1, ConnectionKind::Voice, Routes::default(), limits);
    capture.control(control(0, VideoRtpCodec::H264), true);
    let line = vec![0; 20_000];
    let planes = Planes {
        y: &line,
        u: &line,
        v: &line,
        strides: [20_000, 10_000, 10_000],
        width: 20_000,
        height: 1,
    };
    capture.push(&planes);
    std::thread::sleep(Duration::from_millis(100));
    capture.control(
        LayerControl {
            active: false,
            ..control(0, VideoRtpCodec::H264)
        },
        false,
    );
    let started = Instant::now();
    capture.stop();
    assert!(started.elapsed() < Duration::from_millis(500));
}

#[test]
fn software_codecs_round_trip_through_a_view() {
    let shown = view();
    for (index, codec) in [VideoRtpCodec::Vp8, VideoRtpCodec::H264, VideoRtpCodec::Vp8]
        .into_iter()
        .enumerate()
    {
        let shape = Shape {
            codec,
            ..camera(320, 180)
        };
        let mut encoder = FrameEncoder::open(shape, 1_000_000, Path::Software).expect("an encoder");
        let luma = 60 + 60 * index as u8;
        let units: Vec<Encoded> = (0..3)
            .flat_map(|time| {
                encoder
                    .encode(&grey(320, 180, luma), time * 33_333, time == 0)
                    .expect("a frame")
            })
            .collect();
        for unit in &units {
            shown.view.receive(codec, &unit.data, unit.keyframe);
            assert_eq!(shown.pictures.recv_timeout(WAIT), Ok(9));
        }
        let level = (f32::from(luma) - 16.0) * 255.0 / 219.0;
        let [red, green, blue, _] = pixel(&shown.view);
        for channel in [red, green, blue] {
            assert!(
                (f32::from(channel) - level).abs() < 8.0,
                "{codec:?} {channel} {level}"
            );
        }
    }
    shown.view.stop();
}

#[test]
fn untagged_high_definition_video_is_read_as_bt709() {
    let shown = view();
    for (codec, unit) in [(VideoRtpCodec::Vp9, RED_VP9), (VideoRtpCodec::Av1, RED_AV1)] {
        shown.view.receive(codec, unit, true);
        assert_eq!(shown.pictures.recv_timeout(WAIT), Ok(9));
        let [red, green, blue, _] = pixel(&shown.view);
        for (channel, expected) in [(red, 205_u8), (green, 61), (blue, 30)] {
            assert!(
                channel.abs_diff(expected) < 4,
                "{codec:?} {red} {green} {blue}"
            );
        }
    }
    shown.view.stop();
}
