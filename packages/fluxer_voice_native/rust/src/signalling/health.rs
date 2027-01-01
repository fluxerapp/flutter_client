// SPDX-License-Identifier: AGPL-3.0-or-later

use std::collections::BTreeSet;
use std::time::Duration;

use fluxer_voice_client_core::PeerConnection;
use tokio::time::Instant;

const SILENCE_MAX: Duration = Duration::from_secs(9);
const KEYS_MAX: Duration = Duration::from_secs(30);

#[derive(Default)]
pub struct Silence {
    talking: BTreeSet<PeerConnection>,
    since: Option<Instant>,
    deafened: bool,
    spent: bool,
}

impl Silence {
    pub fn new(deafened: bool) -> Self {
        Self {
            deafened,
            ..Self::default()
        }
    }

    pub fn set_talking(&mut self, peer: PeerConnection, talking: bool) {
        if talking {
            self.talking.insert(peer);
            self.since.get_or_insert_with(Instant::now);
        } else {
            self.talking.remove(&peer);
            if self.talking.is_empty() {
                self.since = None;
            }
        }
    }

    pub fn set_deafened(&mut self, deafened: bool) {
        self.deafened = deafened;
        self.listen_again();
    }

    pub fn heard(&mut self) {
        self.spent = false;
        self.listen_again();
    }

    fn listen_again(&mut self) {
        self.since = (!self.talking.is_empty()).then(Instant::now);
    }

    pub fn due(&self) -> Option<Instant> {
        self.since
            .filter(|_| !self.deafened && !self.spent)
            .map(|since| since + SILENCE_MAX)
    }

    pub fn spend(&mut self) {
        self.spent = true;
    }

    pub fn restart(&mut self) {
        self.talking.clear();
        self.since = None;
    }
}

#[derive(Default)]
pub struct Keys {
    keyed: bool,
    due: Option<Instant>,
    failures: u32,
}

impl Keys {
    pub fn expect(&mut self, expected: bool) {
        if self.keyed || !expected {
            self.due = None;
        } else {
            self.due.get_or_insert_with(|| Instant::now() + KEYS_MAX);
        }
    }

    pub fn keyed(&mut self) {
        *self = Self {
            keyed: true,
            ..Self::default()
        };
    }

    pub fn lost(&mut self) {
        self.keyed = false;
    }

    pub fn due(&self) -> Option<Instant> {
        self.due
    }

    pub fn failed(&mut self) -> bool {
        self.failures += 1;
        self.failures > 1
    }

    pub fn restart(&mut self) {
        self.keyed = false;
        self.due = None;
    }
}

#[cfg(test)]
mod tests {
    use super::*;
    use crate::signalling::roster::peer;

    fn member() -> PeerConnection {
        peer("2", "remote").expect("a member")
    }

    #[tokio::test(start_paused = true)]
    async fn silence_counts_only_while_someone_talks() {
        let mut silence = Silence::new(false);
        assert_eq!(silence.due(), None);
        silence.set_talking(member(), true);
        let first = silence.due().expect("a limit");
        tokio::time::advance(Duration::from_secs(1)).await;
        silence.set_talking(member(), true);
        assert_eq!(silence.due(), Some(first));
        silence.heard();
        assert!(silence.due() > Some(first));
        silence.set_talking(member(), false);
        assert_eq!(silence.due(), None);
    }

    #[tokio::test(start_paused = true)]
    async fn a_deafened_member_expects_no_sound() {
        let mut silence = Silence::new(true);
        silence.set_talking(member(), true);
        assert_eq!(silence.due(), None);
        tokio::time::advance(SILENCE_MAX * 2).await;
        silence.set_deafened(false);
        assert_eq!(silence.due(), Some(Instant::now() + SILENCE_MAX));
    }

    #[tokio::test(start_paused = true)]
    async fn silence_that_a_new_connection_did_not_fix_is_left_alone() {
        let mut silence = Silence::new(false);
        silence.set_talking(member(), true);
        silence.spend();
        silence.restart();
        silence.set_talking(member(), true);
        assert_eq!(silence.due(), None);
        silence.heard();
        assert!(silence.due().is_some());
    }

    #[tokio::test(start_paused = true)]
    async fn missing_keys_are_given_one_more_connection() {
        let mut keys = Keys::default();
        keys.expect(false);
        assert_eq!(keys.due(), None);
        keys.expect(true);
        assert_eq!(keys.due(), Some(Instant::now() + KEYS_MAX));
        assert!(!keys.failed());
        keys.restart();
        keys.expect(true);
        assert!(keys.failed());
        keys.keyed();
        assert_eq!(keys.due(), None);
        keys.expect(true);
        assert_eq!(keys.due(), None);
        keys.lost();
        keys.expect(true);
        assert!(!keys.failed());
    }
}
