// SPDX-License-Identifier: AGPL-3.0-or-later

use std::collections::VecDeque;

use fluxer_voice_protocol::signalling::VoiceOpcode;
use tokio_tungstenite::tungstenite::Message;

const MESSAGES_MAX: usize = 256;

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum DaveSent {
    KeyPackage,
    CommitWelcome,
    TransitionReady,
    InvalidCommitWelcome,
}

impl DaveSent {
    fn answered_by(self, op: VoiceOpcode) -> bool {
        match self {
            Self::KeyPackage => matches!(op, VoiceOpcode::MlsProposals | VoiceOpcode::MlsWelcome),
            Self::CommitWelcome => matches!(
                op,
                VoiceOpcode::MlsAnnounceCommit
                    | VoiceOpcode::MlsWelcome
                    | VoiceOpcode::DaveExecuteTransition
            ),
            Self::TransitionReady => op == VoiceOpcode::DaveExecuteTransition,
            Self::InvalidCommitWelcome => op == VoiceOpcode::DavePrepareEpoch,
        }
    }
}

struct Outgoing {
    message: Message,
    dave: Option<DaveSent>,
}

#[derive(Default)]
pub struct Outbox {
    waiting: VecDeque<Outgoing>,
    unanswered: Vec<DaveSent>,
    commit_settled: bool,
}

impl Outbox {
    pub fn push(&mut self, message: Message, dave: Option<DaveSent>) {
        let dave = dave.filter(|sent| !(self.commit_settled && *sent == DaveSent::CommitWelcome));
        if self.waiting.len() < MESSAGES_MAX {
            self.waiting.push_back(Outgoing { message, dave });
        }
    }

    pub fn pop(&mut self) -> Option<Message> {
        let Outgoing { message, dave } = self.waiting.pop_front()?;
        self.unanswered.extend(dave);
        Some(message)
    }

    pub fn answered(&mut self, op: VoiceOpcode) {
        self.unanswered.retain(|sent| !sent.answered_by(op));
        if op == VoiceOpcode::MlsProposals {
            self.commit_settled = false;
        } else if DaveSent::CommitWelcome.answered_by(op) {
            self.commit_settled = true;
        }
    }

    pub fn awaits_answer(&self) -> bool {
        !self.unanswered.is_empty()
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn only_sent_encryption_messages_await_an_answer() {
        let mut outbox = Outbox::default();
        outbox.push(Message::text("speaking"), None);
        outbox.push(Message::text("commit"), Some(DaveSent::CommitWelcome));
        assert!(outbox.pop().is_some());
        assert!(!outbox.awaits_answer());
        assert!(outbox.pop().is_some());
        assert!(outbox.awaits_answer());
        outbox.answered(VoiceOpcode::MlsProposals);
        assert!(outbox.awaits_answer());
        outbox.answered(VoiceOpcode::MlsWelcome);
        assert!(!outbox.awaits_answer());
    }

    #[test]
    fn a_commit_sent_after_its_answer_is_not_waited_for() {
        let mut outbox = Outbox::default();
        outbox.answered(VoiceOpcode::MlsProposals);
        outbox.answered(VoiceOpcode::MlsWelcome);
        outbox.push(Message::text("late"), Some(DaveSent::CommitWelcome));
        assert!(outbox.pop().is_some());
        assert!(!outbox.awaits_answer());
        outbox.answered(VoiceOpcode::MlsProposals);
        outbox.push(Message::text("commit"), Some(DaveSent::CommitWelcome));
        assert!(outbox.pop().is_some());
        assert!(outbox.awaits_answer());
    }
}
