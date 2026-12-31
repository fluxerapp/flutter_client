// SPDX-License-Identifier: AGPL-3.0-or-later

use std::time::Duration;

use tokio::time::Instant;

const WINDOW: Duration = Duration::from_secs(30);
const DROPS_WINDOW: Duration = Duration::from_secs(120);
const DROPS_MAX: usize = 5;
const FIRST_ATTEMPTS_MAX: usize = 4;
const RENEWALS_MAX: usize = 2;
const DELAYS_MS: [u64; 5] = [0, 500, 1_000, 2_000, 4_000];

pub struct Recovery {
    established: bool,
    deadline: Instant,
    attempts: usize,
    renewals: usize,
    drops: Vec<Instant>,
}

impl Recovery {
    pub fn new() -> Self {
        Self {
            established: false,
            deadline: Instant::now() + WINDOW,
            attempts: 1,
            renewals: 0,
            drops: Vec::new(),
        }
    }

    pub fn was_established(&self) -> bool {
        self.established
    }

    pub fn established(&mut self) {
        self.established = true;
        self.renewals = 0;
    }

    pub fn dropped(&mut self) -> bool {
        let now = Instant::now();
        self.drops
            .retain(|at| now.duration_since(*at) < DROPS_WINDOW);
        self.drops.push(now);
        self.start_over(now);
        self.drops.len() <= DROPS_MAX
    }

    pub fn moved(&mut self) {
        self.start_over(Instant::now());
    }

    pub fn renew(&mut self) -> bool {
        self.renewals += 1;
        self.start_over(Instant::now());
        self.renewals <= RENEWALS_MAX
    }

    fn start_over(&mut self, now: Instant) {
        self.attempts = 0;
        self.deadline = now + WINDOW;
    }

    pub fn next_delay(&mut self) -> Option<Duration> {
        if !self.established && self.attempts > FIRST_ATTEMPTS_MAX {
            return None;
        }
        let delay = Duration::from_millis(DELAYS_MS[self.attempts.min(DELAYS_MS.len() - 1)]);
        self.attempts += 1;
        (Instant::now() + delay < self.deadline).then_some(delay)
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[tokio::test(start_paused = true)]
    async fn a_first_connection_is_tried_a_few_times() {
        let mut recovery = Recovery::new();
        let delays: Vec<u128> = std::iter::from_fn(|| recovery.next_delay())
            .map(|delay| delay.as_millis())
            .collect();
        assert_eq!(delays, vec![500, 1_000, 2_000, 4_000]);
    }

    #[tokio::test(start_paused = true)]
    async fn a_dropped_call_is_retried_at_once_and_for_half_a_minute() {
        let mut recovery = Recovery::new();
        recovery.established();
        assert!(recovery.dropped());
        assert_eq!(recovery.next_delay(), Some(Duration::ZERO));
        assert_eq!(recovery.next_delay(), Some(Duration::from_millis(500)));
        tokio::time::advance(WINDOW).await;
        assert_eq!(recovery.next_delay(), None);
    }

    #[tokio::test(start_paused = true)]
    async fn a_call_that_keeps_dropping_is_given_up() {
        let mut recovery = Recovery::new();
        recovery.established();
        assert!((0..DROPS_MAX).all(|_| recovery.dropped()));
        assert!(!recovery.dropped());
        tokio::time::advance(DROPS_WINDOW).await;
        assert!(recovery.dropped());
    }

    #[tokio::test(start_paused = true)]
    async fn a_new_network_is_no_drop_and_starts_the_attempts_over() {
        let mut recovery = Recovery::new();
        recovery.established();
        for _ in 0..DROPS_MAX * 2 {
            recovery.moved();
            assert_eq!(recovery.next_delay(), Some(Duration::ZERO));
        }
        assert!(recovery.dropped());
        while recovery.next_delay().is_some() {
            tokio::time::advance(Duration::from_secs(1)).await;
        }
        recovery.moved();
        assert_eq!(recovery.next_delay(), Some(Duration::ZERO));
    }

    #[tokio::test(start_paused = true)]
    async fn new_grants_that_never_connect_run_out() {
        let mut recovery = Recovery::new();
        assert!(recovery.renew());
        assert!(recovery.renew());
        assert!(!recovery.renew());
        recovery.established();
        assert!(recovery.renew());
    }
}
