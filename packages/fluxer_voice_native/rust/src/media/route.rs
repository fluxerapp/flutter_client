// SPDX-License-Identifier: AGPL-3.0-or-later

use std::net::{IpAddr, SocketAddr};

use fluxer_voice_client_core::direct::interfaces::default_route_source;

pub struct Route {
    remote: SocketAddr,
    source: Option<IpAddr>,
    next: Option<IpAddr>,
}

impl Route {
    pub fn to(remote: SocketAddr) -> Self {
        Self {
            remote,
            source: default_route_source(remote),
            next: None,
        }
    }

    pub fn moved(&mut self) -> bool {
        self.observe(default_route_source(self.remote))
    }

    fn observe(&mut self, source: Option<IpAddr>) -> bool {
        let next = source.filter(|_| source != self.source);
        let settled = next.is_some() && next == self.next;
        self.next = next;
        if settled {
            self.source = next;
        }
        settled
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    fn route() -> Route {
        Route {
            remote: ([192, 0, 2, 1], 443).into(),
            source: Some([10, 0, 0, 2].into()),
            next: None,
        }
    }

    #[test]
    fn a_new_network_counts_once_it_settles() {
        let mut route = route();
        let cellular = Some([172, 16, 0, 9].into());
        assert!(!route.observe(cellular));
        assert!(route.observe(cellular));
        assert!(!route.observe(cellular));
    }

    #[test]
    fn a_short_outage_on_the_same_network_changes_nothing() {
        let mut route = route();
        let home = route.source;
        assert!(!route.observe(None));
        assert!(!route.observe(None));
        assert!(!route.observe(home));
        assert!(!route.observe(Some([172, 16, 0, 9].into())));
        assert!(!route.observe(home));
        assert!(!route.observe(home));
    }
}
