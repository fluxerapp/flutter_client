// SPDX-License-Identifier: AGPL-3.0-or-later

use super::*;
use crate::identity::tests::{DEVICE, device_key};

impl Client {
    fn wait_identity(&mut self) -> (String, Option<String>) {
        let event = self.wait_for("its identity", |event| {
            matches!(event, Event::LocalIdentity { .. })
        });
        match event {
            Event::LocalIdentity {
                public_key,
                signature,
                ..
            } => (public_key, signature),
            _ => unreachable!(),
        }
    }

    fn wait_peer_key(&mut self, other: &str) -> String {
        let event = self.wait_for("the other identity", |event| {
            matches!(event, Event::PeerIdentity { participant, .. } if participant.user_id == other)
        });
        match event {
            Event::PeerIdentity { public_key, .. } => public_key,
            _ => unreachable!(),
        }
    }

    fn compare(&mut self, own: &str, other: &str, key: &str) -> String {
        self.command(json!({
            "type": "compare_identities",
            "request": 7,
            "user_id": self.user,
            "public_key": own,
            "peer_user_id": other,
            "peer_public_key": key,
        }));
        let event = self.wait_for("the verification code", |event| {
            matches!(event, Event::VerificationCode { request: 7, .. })
        });
        match event {
            Event::VerificationCode {
                code: Some(code), ..
            } => code,
            other => panic!("no code: {other:?}"),
        }
    }
}

#[test]
fn two_members_see_the_same_verification_code() {
    let Some(server) = Server::start() else {
        return;
    };
    let (mut alice, mut bob) = two_members(server.http, &server, &Room::voice("2701"));
    let (alice_key, signature) = alice.wait_identity();
    let (bob_key, _) = bob.wait_identity();
    assert_eq!(signature, None);
    assert_eq!(alice.wait_peer_key("202"), bob_key);
    assert_eq!(bob.wait_peer_key("201"), alice_key);
    let code = alice.compare(&alice_key, "202", &bob_key);
    assert_eq!(code.split(' ').count(), 9);
    assert_eq!(bob.compare(&bob_key, "201", &alice_key), code);
}

#[test]
fn a_saved_identity_keeps_its_key_in_the_next_call() {
    let Some(server) = Server::start() else {
        return;
    };
    let room = Room::voice("2702");
    let mut alice = Client::join(server.http, &room, "201", "alice");
    alice.wait_connected();
    alice.wait_identity();
    let mut keys = Vec::new();
    for session in ["bob-first", "bob-second"] {
        let mut bob = Client::idle("202", session);
        let mut connect = bob.connect_command(1, server.http, &room);
        connect["identity"] = json!({
            "private_key": STANDARD.encode(device_key(3)),
            "session_id": DEVICE,
        });
        bob.command(connect);
        bob.wait_connected();
        let (key, signature) = bob.wait_identity();
        assert!(signature.is_some());
        assert_eq!(alice.wait_peer_key("202"), key);
        keys.push(key);
        bob.command(json!({"type": "disconnect", "connection": 1}));
        alice.wait_for("the other member to leave", |event| {
            matches!(event, Event::ParticipantLeft { .. })
        });
    }
    assert_eq!(keys[0], keys[1]);
}
