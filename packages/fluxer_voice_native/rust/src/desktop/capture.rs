// SPDX-License-Identifier: AGPL-3.0-or-later

use std::collections::BTreeMap;
use std::sync::Arc;
use std::sync::atomic::{AtomicU32, Ordering};
use std::time::Instant;

use parking_lot::Mutex;

use super::encoder::Frame;
use super::layer::{LayerEncoder, Source};
use super::limits::EncoderLimits;
use super::shared_audio::SharedAudio;
use crate::command::{ConnectionHandle, ConnectionKind};
use crate::engine::Routes;
use crate::media::MediaCommand;
use crate::video::LayerControl;

const FRAMES_MAX: usize = 8;

pub struct Planes<'a> {
    pub y: &'a [u8],
    pub u: &'a [u8],
    pub v: &'a [u8],
    pub strides: [usize; 3],
    pub width: u32,
    pub height: u32,
}

struct State {
    layers: BTreeMap<u8, Arc<LayerEncoder>>,
    requested: EncoderLimits,
    last: Option<Arc<Frame>>,
    stopped: bool,
}

pub struct Capture {
    source: Arc<Source>,
    state: Mutex<State>,
    frames: Mutex<Vec<Arc<Frame>>>,
    audio: Mutex<SharedAudio>,
}

impl Capture {
    pub fn start(
        connection: ConnectionHandle,
        kind: ConnectionKind,
        routes: Routes,
        requested: EncoderLimits,
    ) -> Arc<Self> {
        Arc::new(Self {
            source: Arc::new(Source {
                connection: Arc::new(AtomicU32::new(connection)),
                screen: kind != ConnectionKind::Voice,
                routes,
                started: Instant::now(),
            }),
            state: Mutex::new(State {
                layers: BTreeMap::new(),
                requested,
                last: None,
                stopped: false,
            }),
            frames: Mutex::new(Vec::new()),
            audio: Mutex::new(SharedAudio::default()),
        })
    }

    pub fn connection(&self) -> ConnectionHandle {
        self.source.connection()
    }

    pub fn move_to(&self, connection: ConnectionHandle) {
        self.source.connection.store(connection, Ordering::Release);
        for layer in self.state.lock().layers.values() {
            layer.request_keyframe();
        }
    }

    pub fn request(&self, limits: EncoderLimits) {
        let mut state = self.state.lock();
        state.requested = limits;
        for layer in state.layers.values() {
            layer.request(limits);
        }
    }

    pub fn control(&self, control: LayerControl, keyframe: bool) {
        let mut state = self.state.lock();
        if let Some(layer) = state.layers.get(&control.layer) {
            layer.control(control, keyframe);
        } else if control.active && !state.stopped {
            let started = LayerEncoder::start(
                Arc::clone(&self.source),
                state.requested,
                control,
                state.last.clone(),
            );
            if let Ok(layer) = started {
                state.layers.insert(control.layer, layer);
            }
        }
    }

    pub fn push(&self, planes: &Planes<'_>) {
        {
            let state = self.state.lock();
            let wanted =
                state.last.is_none() || state.layers.values().any(|layer| layer.is_active());
            if state.stopped || !wanted {
                return;
            }
        }
        let mut frames = self.frames.lock();
        let index = match frames
            .iter()
            .position(|frame| Arc::strong_count(frame) == 1)
        {
            Some(index) => index,
            None if frames.len() < FRAMES_MAX => {
                frames.push(Arc::default());
                frames.len() - 1
            }
            None => return,
        };
        if let Some(frame) = Arc::get_mut(&mut frames[index]) {
            fill(frame, planes, self.source.now());
        }
        let mut state = self.state.lock();
        for layer in state.layers.values() {
            layer.offer(&frames[index]);
        }
        state.last = Some(Arc::clone(&frames[index]));
    }

    pub fn push_audio(&self, samples: &[i16], channels: usize, sample_rate: u32) {
        if let Some(pcm) = self.audio.lock().convert(samples, channels, sample_rate) {
            self.source
                .routes
                .send(self.connection(), MediaCommand::ScreenAudio(pcm));
        }
    }

    pub fn stop(&self) {
        let layers = {
            let mut state = self.state.lock();
            state.stopped = true;
            std::mem::take(&mut state.layers)
        };
        for layer in layers.values() {
            layer.stop();
        }
    }
}

fn fill(frame: &mut Frame, planes: &Planes<'_>, captured_us: u64) {
    frame.width = planes.width;
    frame.height = planes.height;
    frame.captured_us = captured_us;
    let (width, height) = (planes.width as usize, planes.height as usize);
    let chroma = (width.div_ceil(2), height.div_ceil(2));
    copy(planes.y, planes.strides[0], (width, height), &mut frame.y);
    copy(planes.u, planes.strides[1], chroma, &mut frame.u);
    copy(planes.v, planes.strides[2], chroma, &mut frame.v);
}

fn copy(source: &[u8], stride: usize, (width, height): (usize, usize), target: &mut Vec<u8>) {
    target.clear();
    target.reserve(width * height);
    for row in source.chunks(stride).take(height) {
        target.extend_from_slice(&row[..width]);
    }
}
