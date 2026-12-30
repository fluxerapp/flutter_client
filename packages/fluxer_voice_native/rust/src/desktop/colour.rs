// SPDX-License-Identifier: AGPL-3.0-or-later

use yuv::{YuvRange, YuvStandardMatrix};

const NAL_SEQUENCE_PARAMETERS: u8 = 7;
const HD_HEIGHT: usize = 720;
const EXTENDED_SAMPLE_ASPECT_RATIO: u32 = 255;
const HIGH_PROFILES: [u32; 13] = [44, 83, 86, 100, 110, 118, 122, 128, 134, 135, 138, 139, 244];

#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Colour {
    full_range: bool,
    matrix: Option<u32>,
}

impl Colour {
    pub const UNSPECIFIED: Self = Self {
        full_range: false,
        matrix: None,
    };

    pub fn from_picture(full_range: bool, matrix: Option<u8>) -> Self {
        Self {
            full_range,
            matrix: matrix.map(u32::from),
        }
    }

    pub fn of(access_unit: &[u8]) -> Option<Self> {
        openh264::nal_units(access_unit).find_map(|unit| {
            let start = unit.iter().position(|byte| *byte == 1)? + 1;
            let (header, payload) = unit.get(start..)?.split_first()?;
            (header & 0x1F == NAL_SEQUENCE_PARAMETERS)
                .then(|| signalled(&mut Bits::new(payload)).unwrap_or(Self::UNSPECIFIED))
        })
    }

    pub fn range(self) -> YuvRange {
        if self.full_range {
            YuvRange::Full
        } else {
            YuvRange::Limited
        }
    }

    #[cfg(windows)]
    pub fn is_full_range(self) -> bool {
        self.full_range
    }

    #[cfg(windows)]
    pub fn is_709(self, height: usize) -> bool {
        !matches!(self.matrix(height), YuvStandardMatrix::Bt601)
    }

    pub fn matrix(self, height: usize) -> YuvStandardMatrix {
        match self.matrix {
            Some(1) => YuvStandardMatrix::Bt709,
            Some(5 | 6) => YuvStandardMatrix::Bt601,
            Some(9 | 10) => YuvStandardMatrix::Bt2020,
            _ if height >= HD_HEIGHT => YuvStandardMatrix::Bt709,
            _ => YuvStandardMatrix::Bt601,
        }
    }
}

struct Bits {
    bytes: Vec<u8>,
    position: usize,
}

impl Bits {
    fn new(payload: &[u8]) -> Self {
        let mut bytes = Vec::with_capacity(payload.len());
        let mut zeros = 0;
        for byte in payload {
            if zeros >= 2 && *byte == 3 {
                zeros = 0;
                continue;
            }
            zeros = if *byte == 0 { zeros + 1 } else { 0 };
            bytes.push(*byte);
        }
        Self { bytes, position: 0 }
    }

    fn bit(&mut self) -> Option<bool> {
        let byte = *self.bytes.get(self.position / 8)?;
        let bit = byte >> (7 - self.position % 8) & 1;
        self.position += 1;
        Some(bit == 1)
    }

    fn bits(&mut self, count: u32) -> Option<u32> {
        (0..count).try_fold(0, |value, _| Some(value << 1 | u32::from(self.bit()?)))
    }

    fn unsigned(&mut self) -> Option<u32> {
        let mut zeros = 0;
        while !self.bit()? {
            zeros += 1;
            if zeros > 31 {
                return None;
            }
        }
        Some((1 << zeros) - 1 + self.bits(zeros)?)
    }

    fn signed(&mut self) -> Option<i64> {
        let value = i64::from(self.unsigned()?);
        Some(if value % 2 == 0 {
            -(value / 2)
        } else {
            value / 2 + 1
        })
    }
}

fn signalled(bits: &mut Bits) -> Option<Colour> {
    let profile = bits.bits(8)?;
    bits.bits(16)?;
    bits.unsigned()?;
    if HIGH_PROFILES.contains(&profile) {
        let chroma = bits.unsigned()?;
        if chroma == 3 {
            bits.bit()?;
        }
        bits.unsigned()?;
        bits.unsigned()?;
        bits.bit()?;
        if bits.bit()? {
            for list in 0..if chroma == 3 { 12 } else { 8 } {
                if bits.bit()? {
                    skip_scaling_list(bits, if list < 6 { 16 } else { 64 })?;
                }
            }
        }
    }
    bits.unsigned()?;
    match bits.unsigned()? {
        0 => {
            bits.unsigned()?;
        }
        1 => {
            bits.bit()?;
            bits.signed()?;
            bits.signed()?;
            for _ in 0..bits.unsigned()?.min(255) {
                bits.signed()?;
            }
        }
        _ => {}
    }
    bits.unsigned()?;
    bits.bit()?;
    bits.unsigned()?;
    bits.unsigned()?;
    if !bits.bit()? {
        bits.bit()?;
    }
    bits.bit()?;
    if bits.bit()? {
        for _ in 0..4 {
            bits.unsigned()?;
        }
    }
    if !bits.bit()? {
        return None;
    }
    if bits.bit()? && bits.bits(8)? == EXTENDED_SAMPLE_ASPECT_RATIO {
        bits.bits(32)?;
    }
    if bits.bit()? {
        bits.bit()?;
    }
    if !bits.bit()? {
        return None;
    }
    bits.bits(3)?;
    let full_range = bits.bit()?;
    let matrix = if bits.bit()? {
        bits.bits(16)?;
        Some(bits.bits(8)?)
    } else {
        None
    };
    Some(Colour { full_range, matrix })
}

fn skip_scaling_list(bits: &mut Bits, size: usize) -> Option<()> {
    let mut last = 8;
    let mut next = 8;
    for _ in 0..size {
        if next != 0 {
            next = (last + bits.signed()? + 256) % 256;
        }
        last = if next == 0 { last } else { next };
    }
    Some(())
}
