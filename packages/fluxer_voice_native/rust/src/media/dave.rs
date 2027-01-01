// SPDX-License-Identifier: AGPL-3.0-or-later

use fluxer_voice_client_core::DaveInbound;

const PRIVACY_CODE_GROUPS: usize = 6;
const CODE_GROUP_BYTES: usize = 5;

pub enum DaveMessage {
    ExternalSender(Vec<u8>),
    Proposals(Vec<u8>),
    Commit {
        transition_id: u16,
        bytes: Vec<u8>,
    },
    Welcome {
        transition_id: u16,
        bytes: Vec<u8>,
    },
    PrepareEpoch {
        transition_id: u16,
        epoch: u64,
        protocol_version: u16,
    },
    Execute {
        transition_id: u16,
    },
}

impl DaveMessage {
    pub fn as_inbound(&self) -> DaveInbound<'_> {
        match self {
            Self::ExternalSender(bytes) => DaveInbound::ExternalSenderPackage(bytes),
            Self::Proposals(bytes) => DaveInbound::Proposals(bytes),
            Self::Commit {
                transition_id,
                bytes,
            } => DaveInbound::AnnounceCommit {
                transition_id: *transition_id,
                commit: bytes,
            },
            Self::Welcome {
                transition_id,
                bytes,
            } => DaveInbound::Welcome {
                transition_id: *transition_id,
                welcome: bytes,
            },
            Self::PrepareEpoch {
                transition_id,
                epoch,
                protocol_version,
            } => DaveInbound::PrepareEpoch {
                transition_id: *transition_id,
                epoch_id: *epoch,
                protocol_version: *protocol_version,
            },
            Self::Execute { transition_id } => DaveInbound::ExecuteTransition {
                transition_id: *transition_id,
            },
        }
    }
}

pub fn privacy_code(authenticator: &[u8]) -> Option<String> {
    displayable_code(authenticator, PRIVACY_CODE_GROUPS)
}

pub fn displayable_code(bytes: &[u8], groups: usize) -> Option<String> {
    let groups: Vec<String> = bytes
        .get(..groups * CODE_GROUP_BYTES)?
        .as_chunks::<CODE_GROUP_BYTES>()
        .0
        .iter()
        .map(|group| {
            let value = group
                .iter()
                .fold(0_u64, |value, byte| (value << 8) | u64::from(*byte));
            format!("{:05}", value % 100_000)
        })
        .collect();
    Some(groups.join(" "))
}
