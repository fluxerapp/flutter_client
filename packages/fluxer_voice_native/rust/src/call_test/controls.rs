// SPDX-License-Identifier: AGPL-3.0-or-later

use std::thread;
use std::time::{Duration, Instant};

use fluxer_voice_client_core::AudioSource;
use serde_json::{Value, json};

use super::{Client, Gate, Proxy, Room, Server, WAIT, speech, two_members};
use crate::event::Event;
use crate::signalling::peer;

fn microphone(changes: &Value) -> Value {
    let mut settings = json!({
        "type": "set_microphone",
        "enabled": true,
        "noise_suppression": "off",
        "echo_cancellation": false,
    });
    for (key, value) in changes.as_object().into_iter().flatten() {
        settings[key] = value.clone();
    }
    settings
}

impl Client {
    fn hears_at(&self, other: &Client, gain: f32) {
        self.hears(other, AudioSource::Microphone, (gain, 0.0));
    }

    fn hears(&self, other: &Client, source: AudioSource, level: (f32, f32)) {
        let key = (peer(other.user, other.session).expect("a member"), source);
        let deadline = Instant::now() + WAIT;
        while self.engine.hub().level_of(key) != Some(level) {
            assert!(
                Instant::now() < deadline,
                "{} hears {} at {:?}, not {level:?}",
                self.user,
                other.user,
                self.engine.hub().level_of(key)
            );
            thread::sleep(Duration::from_millis(10));
        }
    }

    fn wait_priority(&mut self, other: &Client, expected: bool) {
        self.wait_for("priority speech", |event| {
            matches!(
                event,
                Event::PrioritySpeaking { participant, speaking, .. }
                    if participant.session_id == other.session && *speaking == expected
            )
        });
    }

    fn turn(&self, other: &Client, session: Option<&str>, volume: f32) {
        self.command(json!({
            "type": "set_volume",
            "user_id": other.user,
            "session_id": session,
            "source": "microphone",
            "volume": volume,
        }));
    }
}

#[test]
fn a_priority_speaker_lowers_everyone_else() {
    let Some(server) = Server::start() else {
        return;
    };
    let room = Room::voice("420");
    let mut leader_room = Room::voice("420");
    leader_room.grants["priority_speaker"] = json!(true);
    let mut alice = Client::join(server.http, &leader_room, "201", "alice");
    let mut bob = Client::join(server.http, &room, "202", "bob");
    let mut carol = Client::join(server.http, &room, "203", "carol");
    for client in [&mut alice, &mut bob, &mut carol] {
        client.wait_connected();
    }
    let packets = speech(600);
    carol.talk(&packets);
    bob.wait_heard(&carol);
    bob.hears_at(&carol, 1.0);
    alice.command(microphone(&json!({"priority": true})));
    bob.wait_priority(&alice, true);
    bob.hears_at(&carol, 0.25);
    bob.hears_at(&alice, 1.0);
    alice.command(microphone(&json!({"priority": false})));
    bob.wait_priority(&alice, false);
    bob.hears_at(&carol, 1.0);
    carol.command(microphone(&json!({"priority": true})));
    carol.wait_for("its own speech", |event| {
        matches!(event, Event::LocalSpeaking { speaking: true })
    });
    thread::sleep(Duration::from_millis(500));
    bob.hears_at(&alice, 1.0);
}

#[test]
fn a_volume_can_apply_to_one_device() {
    let Some(server) = Server::start() else {
        return;
    };
    let room = Room::voice("421");
    let mut phone = Client::join(server.http, &room, "201", "phone");
    let mut laptop = Client::join(server.http, &room, "201", "laptop");
    let mut bob = Client::join(server.http, &room, "202", "bob");
    for client in [&mut phone, &mut laptop, &mut bob] {
        client.wait_connected();
    }
    bob.turn(&phone, Some("phone"), 0.1);
    let packets = speech(600);
    phone.talk(&packets);
    laptop.talk(&packets);
    bob.hears_at(&phone, 0.1);
    bob.hears_at(&laptop, 1.0);
    bob.turn(&laptop, None, 0.5);
    bob.hears_at(&laptop, 0.5);
    bob.hears_at(&phone, 0.1);
}

#[test]
fn the_input_level_follows_the_microphone() {
    let Some(server) = Server::start() else {
        return;
    };
    let mut alice = Client::join(server.http, &Room::voice("422"), "201", "alice");
    alice.wait_connected();
    alice.command(json!({"type": "set_input_meter", "enabled": true}));
    alice.command(microphone(&json!({})));
    alice.wait_for(
        "a loud microphone",
        |event| matches!(event, Event::InputLevel { level } if *level > 0.5),
    );
    alice.command(microphone(&json!({"muted": true})));
    alice.wait_for(
        "a silent microphone",
        |event| matches!(event, Event::InputLevel { level } if *level == 0.0),
    );
    alice.seen.clear();
    alice.command(json!({"type": "set_input_meter", "enabled": false}));
    alice.command(microphone(&json!({"muted": false})));
    alice.wait_for("its own speech", |event| {
        matches!(event, Event::LocalSpeaking { speaking: true })
    });
    assert!(
        !alice
            .seen
            .iter()
            .any(|event| matches!(event, Event::InputLevel { .. }))
    );
}

#[test]
fn a_member_can_be_moved_to_one_side() {
    let Some(server) = Server::start() else {
        return;
    };
    let (alice, mut bob) = two_members(server.http, &server, &Room::voice("423"));
    let balance =
        |balance: f32| json!({"type": "set_balance", "user_id": alice.user, "balance": balance});
    bob.command(balance(-0.5));
    alice.talk(&speech(600));
    bob.wait_heard(&alice);
    bob.hears(&alice, AudioSource::Microphone, (1.0, -0.5));
    bob.turn(&alice, None, 6.0);
    bob.hears(&alice, AudioSource::Microphone, (6.0, -0.5));
    bob.command(balance(0.0));
    bob.hears(&alice, AudioSource::Microphone, (6.0, 0.0));
}

#[test]
fn switching_to_stereo_keeps_the_microphone_on() {
    let Some(server) = Server::start() else {
        return;
    };
    let (mut alice, mut bob) = two_members(server.http, &server, &Room::voice("424"));
    let direct = json!({"auto_gain": false, "music": true});
    let stereo = json!({"auto_gain": false, "music": true, "stereo": true});
    for settings in [&direct, &stereo, &direct] {
        alice.command(microphone(settings));
        bob.wait_heard(&alice);
        alice.command(microphone(&json!({"enabled": false})));
        bob.wait_quiet(&alice);
    }
    alice.command(microphone(&direct));
    bob.wait_heard(&alice);
    alice.seen.clear();
    alice.command(microphone(&stereo));
    thread::sleep(Duration::from_secs(1));
    alice.seen.extend(alice.engine.events().drain());
    assert!(
        !alice
            .seen
            .iter()
            .any(|event| matches!(event, Event::AudioFault { .. }))
    );
}

fn muted_speech(client: &mut Client, expected: bool) {
    client.wait_for(
        "the speech while muted",
        |event| matches!(event, Event::MutedSpeech { speaking } if *speaking == expected),
    );
}

#[test]
fn speech_while_muted_is_noticed_and_never_sent() {
    let Some(server) = Server::start() else {
        return;
    };
    let (mut alice, mut bob) = two_members(server.http, &server, &Room::voice("425"));
    let muted =
        |detects: bool| microphone(&json!({"muted": true, "detects_muted_speech": detects}));
    alice.command(json!({"type": "set_input_meter", "enabled": true}));
    alice.command(microphone(&json!({"detects_muted_speech": true})));
    bob.wait_heard(&alice);
    alice.command(muted(true));
    bob.wait_quiet(&alice);
    alice.wait_for(
        "a silent microphone",
        |event| matches!(event, Event::InputLevel { level } if *level == 0.0),
    );
    muted_speech(&mut alice, true);
    alice.seen.clear();
    bob.seen.clear();
    thread::sleep(Duration::from_secs(1));
    alice.seen.extend(alice.engine.events().drain());
    bob.seen.extend(bob.engine.events().drain());
    for event in alice.seen.iter().chain(&bob.seen) {
        assert!(
            !matches!(
                event,
                Event::Speaking { speaking: true, .. }
                    | Event::LocalSpeaking { speaking: true }
                    | Event::InputLevel { .. }
            ),
            "{event:?}"
        );
    }
    alice.command(json!({"type": "set_deafened", "deafened": true}));
    muted_speech(&mut alice, false);
    alice.command(json!({"type": "set_deafened", "deafened": false}));
    muted_speech(&mut alice, true);
    alice.command(muted(false));
    muted_speech(&mut alice, false);
    thread::sleep(Duration::from_secs(1));
    alice.seen.extend(alice.engine.events().drain());
    assert!(
        !alice
            .seen
            .iter()
            .any(|event| matches!(event, Event::MutedSpeech { .. }))
    );
    alice.command(microphone(&json!({"detects_muted_speech": true})));
    bob.wait_heard(&alice);
}

#[test]
fn speech_from_a_muted_outage_is_never_sent() {
    let Some(server) = Server::start() else {
        return;
    };
    let proxy = Proxy::start(server.http);
    let room = Room::stage("427");
    let mut alice = Client::join(proxy.address, &room, "201", "alice");
    let mut bob = Client::join(server.http, &room, "202", "bob");
    alice.wait_connected();
    bob.wait_connected();
    let silent = |muted: bool| {
        microphone(&json!({"muted": muted, "detects_muted_speech": true, "gain": 0.0}))
    };
    alice.command(microphone(&json!({"detects_muted_speech": true})));
    bob.wait_heard(&alice);
    alice.command(microphone(
        &json!({"muted": true, "detects_muted_speech": true}),
    ));
    bob.wait_quiet(&alice);
    proxy.cut(Gate::Refusing);
    crate::network::changed();
    alice.wait_reconnecting();
    thread::sleep(Duration::from_millis(1_500));
    alice.command(silent(true));
    thread::sleep(Duration::from_millis(300));
    alice.seen.extend(alice.engine.events().drain());
    alice.seen.clear();
    alice.command(silent(false));
    proxy.open();
    alice.wait_connected();
    thread::sleep(Duration::from_secs(1));
    alice.seen.extend(alice.engine.events().drain());
    assert!(
        !alice
            .seen
            .iter()
            .any(|event| matches!(event, Event::LocalSpeaking { speaking: true }))
    );
    alice.command(microphone(&json!({"detects_muted_speech": true})));
    bob.wait_heard(&alice);
}

#[test]
fn a_restarted_microphone_is_heard_again() {
    let Some(server) = Server::start() else {
        return;
    };
    let (mut alice, mut bob) = two_members(server.http, &server, &Room::voice("426"));
    let restart = json!({"type": "restart_microphone"});
    alice.command(restart.clone());
    thread::sleep(Duration::from_millis(500));
    alice.seen.extend(alice.engine.events().drain());
    assert!(
        !alice
            .seen
            .iter()
            .any(|event| matches!(event, Event::LocalSpeaking { .. }))
    );
    alice.command(microphone(&json!({})));
    bob.wait_heard(&alice);
    alice.command(restart);
    thread::sleep(Duration::from_millis(500));
    alice.command(microphone(&json!({"muted": true})));
    bob.wait_quiet(&alice);
    alice.command(microphone(&json!({})));
    bob.wait_heard(&alice);
    alice.seen.extend(alice.engine.events().drain());
    assert!(
        !alice
            .seen
            .iter()
            .any(|event| matches!(event, Event::AudioFault { .. }))
    );
}
