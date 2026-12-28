// SPDX-License-Identifier: AGPL-3.0-or-later

use std::ffi::c_void;
use std::sync::mpsc::{Receiver, Sender, channel};
use std::time::{Duration, Instant};

use openh264::formats::YUVSource;

use super::capture::{Capture, Planes};
use super::colour::Colour;
use super::encoder::{Frame, FrameEncoder, Shape};
use super::limits::{EncoderLimits, Granted};
use super::surface::Surface;
use super::view::View;
use crate::command::ConnectionKind;
use crate::engine::Routes;
use crate::event::{Event, EventSink};

const RED_BT709_HIGH: &[u8] = include_bytes!("fixtures/red_bt709_high.h264");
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
        width,
        height,
        framerate: 30,
        screen: false,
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
    shown.view.receive(RED_BT709_HIGH, true);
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
    shown.view.receive(RED_BT709_HIGH, false);
    assert!(
        shown
            .pictures
            .recv_timeout(Duration::from_millis(200))
            .is_err()
    );
    shown.view.receive(&[0, 0, 0, 1, 0x65, 1, 2, 3], true);
    shown.view.receive(RED_BT709_HIGH, true);
    assert_eq!(shown.pictures.recv_timeout(WAIT), Ok(9));
    shown.view.stop();
    shown.view.receive(RED_BT709_HIGH, true);
    assert!(
        shown
            .pictures
            .recv_timeout(Duration::from_millis(100))
            .is_err()
    );
}

#[test]
fn encoded_frames_start_with_a_keyframe_and_scale_down() {
    let mut encoder = FrameEncoder::open(camera(640, 360), 1_000_000, true).expect("an encoder");
    let first = encoder
        .encode(&grey(1280, 720, 200), false)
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
    let mut second = grey(1280, 720, 190);
    second.captured_us = 33_333;
    assert!(!encoder.encode(&second, false).expect("a frame")[0].keyframe);
    second.captured_us = 66_666;
    assert!(encoder.encode(&second, true).expect("a frame")[0].keyframe);
}

#[test]
fn the_bitrate_follows_its_limit() {
    let mut encoder = FrameEncoder::open(camera(640, 360), 2_000_000, true).expect("an encoder");
    let mut send = |bitrate: u32, from: u64| -> usize {
        encoder.set_bitrate(bitrate);
        (from..from + 60)
            .map(|index| {
                let mut frame = grey(640, 360, 0);
                frame.captured_us = index * 33_333;
                let mut noise = index.wrapping_mul(0x9E37_79B9_7F4A_7C15) | 1;
                for luma in &mut frame.y {
                    noise ^= noise << 13;
                    noise ^= noise >> 7;
                    noise ^= noise << 17;
                    *luma = 64 + (noise % 128) as u8;
                }
                encoder.encode(&frame, false).map_or(0, |encoded| {
                    encoded.iter().map(|output| output.data.len()).sum()
                })
            })
            .sum()
    };
    let high = send(2_000_000, 0);
    let low = send(300_000, 60);
    assert!(low * 3 < high, "{low} is not well below {high}");
}

#[test]
fn colours_are_read_from_the_stream() {
    assert_eq!(
        format!("{:?}", Colour::of(RED_BT709_HIGH)),
        "Some(Colour { full_range: false, matrix: Some(1) })"
    );
    let mut encoder = FrameEncoder::open(camera(320, 180), 0, true).expect("an encoder");
    let encoded = encoder
        .encode(&grey(320, 180, 90), true)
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
    let capture = Capture::start(1, ConnectionKind::Voice, Routes::default(), limits)
        .expect("an encoder thread");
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
    capture.grant(Granted {
        limits,
        active: false,
        keyframe: false,
    });
    let started = Instant::now();
    capture.stop();
    assert!(started.elapsed() < Duration::from_millis(500));
}
