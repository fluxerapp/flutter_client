// SPDX-License-Identifier: AGPL-3.0-or-later

use std::future::pending;
use std::sync::LazyLock;

use tokio::sync::watch;

static CHANGES: LazyLock<watch::Sender<()>> = LazyLock::new(|| watch::Sender::new(()));

#[cfg(any(target_os = "android", test))]
pub fn changed() {
    CHANGES.send_modify(|()| {});
}

pub struct Network(watch::Receiver<()>);

impl Network {
    pub fn follow() -> Self {
        Self(CHANGES.subscribe())
    }

    pub async fn changed(&mut self) {
        if self.0.changed().await.is_err() {
            pending::<()>().await;
        }
    }

    pub fn settle(&mut self) {
        self.0.mark_unchanged();
    }
}
