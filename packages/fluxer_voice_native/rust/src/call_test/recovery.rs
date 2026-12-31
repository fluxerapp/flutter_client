// SPDX-License-Identifier: AGPL-3.0-or-later

use std::collections::HashMap;
use std::sync::atomic::AtomicBool;

use super::*;
use crate::event::CloseReason;

struct Relay {
    port: u16,
    paths: Arc<Mutex<Vec<Arc<AtomicBool>>>>,
    stop: Arc<AtomicBool>,
}

impl Relay {
    fn start(target: Arc<Mutex<Option<SocketAddr>>>) -> Self {
        let public = UdpSocket::bind("127.0.0.1:0").expect("a relay port");
        let port = public.local_addr().expect("the relay address").port();
        let paths: Arc<Mutex<Vec<Arc<AtomicBool>>>> = Arc::default();
        let stop = Arc::new(AtomicBool::new(false));
        let (opened, stopping) = (Arc::clone(&paths), Arc::clone(&stop));
        thread::spawn(move || {
            let mut clients: HashMap<SocketAddr, (UdpSocket, Arc<AtomicBool>)> = HashMap::new();
            let mut packet = [0; 2_048];
            while let Ok((length, client)) = public.recv_from(&mut packet) {
                if stopping.load(Ordering::Relaxed) {
                    return;
                }
                let Some(server) = *target.lock() else {
                    continue;
                };
                let (path, works) = clients.entry(client).or_insert_with(|| {
                    let path = UdpSocket::bind("127.0.0.1:0").expect("a relay path");
                    path.connect(server).expect("the server's port");
                    let works = Arc::new(AtomicBool::new(true));
                    opened.lock().push(Arc::clone(&works));
                    let back = path.try_clone().expect("the way back");
                    let public = public.try_clone().expect("the public port");
                    let returns = Arc::clone(&works);
                    thread::spawn(move || {
                        let mut packet = [0; 2_048];
                        while let Ok(length) = back.recv(&mut packet) {
                            if returns.load(Ordering::Relaxed) {
                                let _ = public.send_to(&packet[..length], client);
                            }
                        }
                    });
                    (path, works)
                });
                if works.load(Ordering::Relaxed) {
                    let _ = path.send(&packet[..length]);
                }
            }
        });
        Self { port, paths, stop }
    }

    fn cut_first(&self) {
        self.paths.lock()[0].store(false, Ordering::Relaxed);
    }
}

impl Drop for Relay {
    fn drop(&mut self) {
        self.stop.store(true, Ordering::Relaxed);
        if let Ok(socket) = UdpSocket::bind("127.0.0.1:0") {
            let _ = socket.send_to(&[0], ("127.0.0.1", self.port));
        }
    }
}

fn start_relayed() -> Option<(Server, Relay)> {
    let target = Arc::new(Mutex::new(None));
    let relay = Relay::start(Arc::clone(&target));
    let server = Server::start_behind(Some(relay.port))?;
    *target.lock() = Some(server.quic);
    Some((server, relay))
}

impl Client {
    fn wait_closed(&mut self) -> Option<CloseReason> {
        let event = self.wait_for("the end", |event| {
            matches!(
                event,
                Event::State {
                    state: ConnectionState::Closed,
                    ..
                }
            )
        });
        match event {
            Event::State { reason, .. } => reason,
            _ => None,
        }
    }

    fn saw_nobody_move(&mut self) -> bool {
        self.seen.extend(self.engine.events().drain());
        !self.seen.iter().any(|event| {
            matches!(
                event,
                Event::ParticipantLeft { .. } | Event::ParticipantJoined { .. }
            )
        })
    }

    fn renew(&self, server: &Server, room: &Room) {
        self.renew_with(server, &token(room, self.user, self.session));
    }

    fn renew_with(&self, server: &Server, token: &str) {
        self.command(json!({
            "type": "renew_grant",
            "connection": 1,
            "endpoint": format!("ws://{}", server.http),
            "token": token,
        }));
    }
}

fn settled_members(server: &Server, room: &Room) -> (Client, Client) {
    let (mut alice, mut bob) = two_members(server.http, server, room);
    alice.wait_joined("202");
    bob.wait_joined("201");
    (alice, bob)
}

fn reconnect(client: &mut Client) {
    let deadline = Instant::now() + WAIT;
    loop {
        client.seen.extend(client.engine.events().drain());
        let started = client.seen.iter().position(|event| {
            matches!(
                event,
                Event::State {
                    state: ConnectionState::Reconnecting,
                    ..
                }
            )
        });
        if let Some(started) = started {
            client.seen.drain(..=started);
            break;
        }
        assert!(Instant::now() < deadline, "{:?}", client.seen);
        thread::sleep(Duration::from_millis(10));
    }
    let started = Instant::now();
    client.wait_connected();
    let connected = started.elapsed();
    client.wait_code();
    eprintln!(
        "TIMING connected {connected:?} keyed {:?}",
        started.elapsed()
    );
}

fn talk_both_ways(alice: &mut Client, bob: &mut Client) {
    let packets = speech(1_500);
    bob.talk(&packets);
    alice.wait_heard(bob);
    alice.talk(&packets);
    bob.wait_heard(alice);
}

#[test]
fn a_listener_whose_media_died_reconnects_without_leaving() {
    let Some((server, relay)) = start_relayed() else {
        return;
    };
    let room = Room::voice("401");
    let (mut alice, mut bob) = settled_members(&server, &room);
    alice.publish(true);
    bob.wait_video(true);
    talk_both_ways(&mut alice, &mut bob);
    relay.cut_first();
    let packets = speech(11_000);
    bob.talk(&packets);
    reconnect(&mut alice);
    bob.wait_video(true);
    talk_both_ways(&mut alice, &mut bob);
    assert!(alice.saw_nobody_move());
    assert!(bob.saw_nobody_move());
}

#[test]
fn a_talker_whose_media_died_reconnects_without_leaving() {
    let Some((server, relay)) = start_relayed() else {
        return;
    };
    let room = Room::voice("402");
    let (mut alice, mut bob) = settled_members(&server, &room);
    talk_both_ways(&mut alice, &mut bob);
    relay.cut_first();
    alice.talk(&speech(7_000));
    reconnect(&mut alice);
    talk_both_ways(&mut alice, &mut bob);
    assert!(bob.saw_nobody_move());
}

#[test]
fn an_expired_grant_is_renewed_for_the_same_connection() {
    let Some((server, relay)) = start_relayed() else {
        return;
    };
    let mut room = Room::voice("403");
    room.token_seconds = 6;
    let (mut alice, mut bob) = settled_members(&server, &room);
    talk_both_ways(&mut alice, &mut bob);
    relay.cut_first();
    alice.talk(&speech(7_000));
    alice.wait_for("the request for a grant", |event| {
        matches!(event, Event::GrantExpired { connection: 1 })
    });
    alice.seen.clear();
    alice.renew(&server, &room);
    alice.wait_connected();
    alice.wait_code();
    talk_both_ways(&mut alice, &mut bob);
    assert!(bob.saw_nobody_move());
}

#[test]
fn a_new_grant_during_a_call_moves_it_in_place() {
    let Some(server) = Server::start() else {
        return;
    };
    let room = Room::voice("404");
    let (mut alice, mut bob) = settled_members(&server, &room);
    alice.seen.clear();
    alice.renew(&server, &room);
    reconnect(&mut alice);
    talk_both_ways(&mut alice, &mut bob);
    assert!(alice.saw_nobody_move());
    assert!(bob.saw_nobody_move());
}

#[test]
fn a_member_who_leaves_during_the_outage_is_gone_afterwards() {
    let Some(server) = Server::start() else {
        return;
    };
    let proxy = Proxy::start(server.http);
    let room = Room::voice("405");
    let (mut alice, bob) = two_members(proxy.address, &server, &room);
    alice.wait_joined("202");
    proxy.cut(Gate::Refusing);
    alice.wait_reconnecting();
    alice.renew(&server, &room);
    bob.command(json!({"type": "disconnect", "connection": 1}));
    alice.wait_connected();
    alice.wait_for(
        "the other member's end",
        |event| matches!(event, Event::ParticipantLeft { participant, .. } if participant.user_id == "202"),
    );
}

#[test]
fn a_removed_member_does_not_come_back() {
    let Some(server) = Server::start() else {
        return;
    };
    let room = Room::voice("406");
    let (mut alice, _bob) = settled_members(&server, &room);
    server.control(
        "remove_participant",
        &json!({
            "room": room.name,
            "identity": format!("user_{}_{}", alice.user, alice.session),
            "reason": "removed",
        }),
    );
    assert_eq!(alice.wait_closed(), Some(CloseReason::Removed));
    assert!(!alice.seen.iter().any(|event| matches!(
        event,
        Event::State {
            state: ConnectionState::Reconnecting,
            ..
        }
    )));
}

#[test]
fn a_first_connection_survives_a_server_that_does_not_answer_yet() {
    let Some(server) = Server::start() else {
        return;
    };
    let proxy = Proxy::start(server.http);
    proxy.cut(Gate::Refusing);
    let room = Room::voice("407");
    let mut alice = Client::join(proxy.address, &room, "201", "alice");
    thread::sleep(Duration::from_millis(700));
    proxy.open();
    alice.wait_connected();
}

#[test]
fn a_server_that_never_answers_ends_the_first_connection() {
    let _turn = ONE_CALL_AT_A_TIME.lock();
    let room = Room::voice("408");
    let mut alice = Client::join(free_tcp(), &room, "201", "alice");
    assert_eq!(alice.wait_closed(), Some(CloseReason::Rejoin));
}

#[test]
fn grants_that_are_always_refused_end_the_call() {
    let Some(server) = Server::start() else {
        return;
    };
    let room = Room::voice("409");
    let (mut alice, _bob) = settled_members(&server, &room);
    alice.renew_with(&server, "a.b.0");
    for refused in ["a.b.1", "a.b.2"] {
        alice.wait_for("the request for a grant", |event| {
            matches!(event, Event::GrantExpired { .. })
        });
        alice.renew_with(&server, refused);
    }
    assert_eq!(alice.wait_closed(), Some(CloseReason::Rejoin));
}

#[test]
fn a_camera_turned_on_before_the_first_connection_works_is_seen() {
    let Some(server) = Server::start() else {
        return;
    };
    let proxy = Proxy::start(server.http);
    proxy.cut(Gate::Refusing);
    let room = Room::voice("410");
    let mut bob = Client::join(server.http, &room, "202", "bob");
    bob.wait_connected();
    let seen = bob.watch_pictures();
    let mut alice = Client::join(proxy.address, &room, "201", "alice");
    let pictures = alice.watch_pictures();
    alice.publish(true);
    thread::sleep(Duration::from_millis(700));
    proxy.open();
    alice.wait_connected();
    bob.wait_video(true);
    bob.want_on(1, &alice);
    alice.film_on(1, pictures, seen);
}

#[test]
fn moving_between_networks_often_keeps_the_call() {
    let Some(server) = Server::start() else {
        return;
    };
    let room = Room::voice("411");
    let (mut alice, mut bob) = settled_members(&server, &room);
    for _ in 0..7 {
        crate::network::changed();
        reconnect(&mut alice);
        reconnect(&mut bob);
    }
    talk_both_ways(&mut alice, &mut bob);
    assert!(alice.saw_nobody_move());
    assert!(bob.saw_nobody_move());
}

#[test]
fn a_new_network_ends_the_wait_for_the_next_attempt() {
    let Some(server) = Server::start() else {
        return;
    };
    for (gate, outage) in [(Gate::Refusing, 4_000), (Gate::Stalled, 1_000)] {
        let proxy = Proxy::start(server.http);
        let mut alice = Client::join(proxy.address, &Room::voice("412"), "201", "alice");
        alice.wait_connected();
        proxy.cut(gate);
        alice.wait_reconnecting();
        thread::sleep(Duration::from_millis(outage));
        proxy.open();
        let started = Instant::now();
        crate::network::changed();
        alice.wait_connected();
        assert!(started.elapsed() < Duration::from_secs(1));
        alice.seen.clear();
        thread::sleep(Duration::from_millis(500));
        alice.seen.extend(alice.engine.events().drain());
        assert!(
            !alice
                .seen
                .iter()
                .any(|event| matches!(event, Event::State { .. }))
        );
    }
}
