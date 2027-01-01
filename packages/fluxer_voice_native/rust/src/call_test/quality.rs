// SPDX-License-Identifier: AGPL-3.0-or-later

use std::thread;

use fluxer_voice_client_core::VideoRtpCodec;

use super::video::Pictures;
use super::{Client, Room, Server, speech, two_members};
use crate::event::{CallQuality, Event, VideoStatus};
use crate::video::DecodeReport;
use crate::video::codec::Direction;

impl Client {
    fn wait_quality(&mut self, what: &str, found: impl Fn(&CallQuality) -> bool) -> CallQuality {
        let event = self.wait_for(
            what,
            |event| matches!(event, Event::Stats { quality, .. } if found(quality)),
        );
        match event {
            Event::Stats { quality, .. } => quality,
            _ => unreachable!(),
        }
    }

    fn wait_status(&mut self, other: &Client, expected: VideoStatus) {
        self.wait_for("the video status", |event| {
            matches!(
                event,
                Event::ParticipantVideoStatus { participant, status, .. }
                    if participant.session_id == other.session && *status == expected
            )
        });
    }

    fn show_picture_of(&self, other: &Client) {
        self.engine.routes().send_decoded(
            1,
            DecodeReport {
                session: other.session.to_owned(),
                width: 1_280,
                height: 720,
                decode_us: 2_000,
                hardware: true,
                needs_keyframe: false,
            },
        );
    }

    fn film_and_show(&self, viewer: &Client, camera: &Pictures, frames: usize) {
        for _ in 0..frames {
            self.film_frame(camera);
            viewer.show_picture_of(self);
        }
    }
}

#[test]
fn a_listener_learns_how_the_call_sounds() {
    let Some(server) = Server::start() else {
        return;
    };
    let room = Room::voice("440");
    let (alice, mut bob) = two_members(server.http, &server, &room);
    let packets = speech(3_500);
    thread::scope(|scope| {
        scope.spawn(|| alice.talk(&packets));
        let quality = bob.wait_quality("the call quality", |quality| {
            quality.audio.packet_loss.is_some()
                && quality.audio.audio_dropouts.is_some()
                && quality.audio.audio_delay_ms.is_some()
        });
        assert!(quality.rtt_ms.is_some());
        assert!(quality.audio.packet_loss.is_some_and(|loss| loss < 20.0));
        assert!(
            quality
                .audio
                .audio_delay_ms
                .is_some_and(|delay| (47..1_000).contains(&delay))
        );
        assert_eq!(quality.video, None);
    });
    bob.wait_quality("a quiet call", |quality| {
        quality.audio.packet_loss.is_none()
    });
}

#[test]
fn a_viewer_learns_why_a_picture_stands_still() {
    let Some(server) = Server::start() else {
        return;
    };
    let room = Room::voice("441");
    let (alice, mut bob) = two_members(server.http, &server, &room);
    let camera = alice.watch_pictures();
    let screen = bob.watch_pictures();
    alice.publish(true);
    bob.wait_video(true);
    bob.want_on(1, &alice);
    alice.film_on(1, camera, screen);
    alice.film_and_show(&bob, camera, 60);
    let quality = bob.wait_quality("the frame rate", |quality| {
        quality.video.is_some_and(|video| video.squared_delay > 0.0)
    });
    let video = quality.video.expect("a video");
    let rate = video.delay_us as f64 * 1e6 / video.squared_delay;
    assert!((5.0..40.0).contains(&rate), "{rate}");
    for _ in 0..25 {
        alice.film_frame(camera);
    }
    bob.wait_status(&alice, VideoStatus::Frozen);
    alice.film_and_show(&bob, camera, 2);
    bob.wait_status(&alice, VideoStatus::Playing);
    bob.engine
        .routes()
        .codec_failed(1, VideoRtpCodec::H264, Direction::Decode);
    bob.wait_status(&alice, VideoStatus::Undecodable);
    bob.show_picture_of(&alice);
    bob.wait_status(&alice, VideoStatus::Playing);
}

#[test]
fn a_camera_without_any_encoder_left_is_reported() {
    let Some(server) = Server::start() else {
        return;
    };
    let room = Room::voice("442");
    let mut alice = Client::join_with(server.http, &room, "201", "alice", &["H264", "VP8"]);
    alice.wait_connected();
    alice.publish(true);
    let failed = |event: &Event| matches!(event, Event::EncodeFailed { connection: 1 });
    let routes = alice.engine.routes();
    routes.codec_failed(1, VideoRtpCodec::Vp8, Direction::Encode);
    routes.codec_failed(1, VideoRtpCodec::H264, Direction::Encode);
    alice.wait_for("the failed encoder", failed);
    thread::sleep(std::time::Duration::from_millis(100));
    assert!(!alice.engine.events().drain().iter().any(failed));
}
