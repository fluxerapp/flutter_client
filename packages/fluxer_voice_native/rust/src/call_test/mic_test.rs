// SPDX-License-Identifier: AGPL-3.0-or-later

use std::thread;
use std::time::Duration;

use serde_json::{Value, json};

use super::{Client, Engine};
use super::{INTERFACE, ONE_CALL_AT_A_TIME, VIRTUAL_AUDIO, install_virtual_audio, speaker_frames};
use crate::event::Event;

const MONITORED: Duration = Duration::from_millis(1_800);

fn client() -> Client {
    VIRTUAL_AUDIO.call_once(install_virtual_audio);
    Client {
        engine: Engine::new(None).expect("engine"),
        user: "201",
        session: "test",
        codecs: &[],
        seen: Vec::new(),
    }
}

fn test_with(changes: &Value) -> Value {
    let mut microphone = json!({
        "noise_suppression": "off",
        "echo_cancellation": false,
        "auto_gain": false,
        "music": true,
    });
    for (key, value) in changes.as_object().into_iter().flatten() {
        microphone[key] = value.clone();
    }
    json!({"type": "set_mic_test", "microphone": microphone, "monitor_gain": 1.0})
}

fn peak(frames: &[[f32; 2]], side: usize) -> f32 {
    frames
        .iter()
        .map(|frame| frame[side].abs())
        .fold(0.0, f32::max)
}

impl Client {
    fn use_interface(&self, channels: &str) {
        self.command(json!({
            "type": "set_input_device",
            "device": INTERFACE,
            "channels": channels,
        }));
    }

    fn wait_level(&mut self, what: &str, fits: impl Fn(f32) -> bool) {
        self.seen.clear();
        self.wait_for(
            what,
            |event| matches!(event, Event::InputLevel { level } if fits(*level)),
        );
    }
}

#[test]
fn a_mic_test_measures_and_plays_the_microphone_without_a_call() {
    let _turn = ONE_CALL_AT_A_TIME.lock();
    let earlier = speaker_frames().len();
    let mut alice = client();
    alice.command(json!({"type": "set_input_meter", "enabled": true}));
    alice.command(test_with(&json!({})));
    alice.wait_level("a loud microphone", |level| level > 0.5);
    thread::sleep(MONITORED);
    alice.command(json!({"type": "stop_mic_test"}));
    alice.wait_level("the end of the test", |level| level == 0.0);
    let heard = speaker_frames().split_off(earlier);
    assert!(peak(&heard, 0) > 0.2 && peak(&heard, 1) > 0.2);
}

#[test]
fn only_the_chosen_input_channel_is_used() {
    let _turn = ONE_CALL_AT_A_TIME.lock();
    let mut alice = client();
    alice.command(json!({"type": "count_input_channels", "device": INTERFACE}));
    alice.wait_for("the channel count", |event| {
        matches!(
            event,
            Event::InputChannels {
                channels: Some(4),
                ..
            }
        )
    });
    alice.command(json!({"type": "count_input_channels", "device": "unplugged"}));
    alice.wait_for("no channel count", |event| {
        matches!(event, Event::InputChannels { channels: None, .. })
    });
    alice.command(json!({"type": "set_input_meter", "enabled": true}));
    alice.use_interface("first");
    alice.command(test_with(&json!({})));
    alice.wait_level("the first channel", |level| level > 0.5);
    alice.use_interface("second");
    alice.wait_level("the silent second channel", |level| level < 0.1);
}

#[test]
fn a_stereo_microphone_keeps_its_sides_apart() {
    let _turn = ONE_CALL_AT_A_TIME.lock();
    let earlier = speaker_frames().len();
    let mut alice = client();
    alice.command(json!({"type": "set_input_meter", "enabled": true}));
    alice.use_interface("first_two");
    alice.command(test_with(&json!({"stereo": true})));
    alice.wait_level("the stereo microphone", |level| level > 0.4);
    thread::sleep(MONITORED);
    drop(alice);
    let heard = speaker_frames().split_off(earlier);
    assert!(peak(&heard, 0) > 0.2);
    assert!(peak(&heard, 1) < 0.02, "{}", peak(&heard, 1));
}
