// SPDX-License-Identifier: AGPL-3.0-or-later

use super::Picture;

pub fn write(
    picture: &Picture,
    (luma, luma_stride): (&mut [u8], usize),
    (chroma, chroma_stride): (&mut [u8], usize),
) {
    let width = picture.width as usize;
    let (source, stride) = picture.plane(0);
    for (from, to) in source.chunks(stride).zip(luma.chunks_mut(luma_stride)) {
        let width = width.min(to.len());
        to[..width].copy_from_slice(&from[..width]);
    }
    let width = width.div_ceil(2);
    let (blue, blue_stride) = picture.plane(1);
    let (red, red_stride) = picture.plane(2);
    let rows = blue.chunks(blue_stride).zip(red.chunks(red_stride));
    for ((blue, red), to) in rows.zip(chroma.chunks_mut(chroma_stride)) {
        let pairs = to.as_chunks_mut::<2>().0.iter_mut();
        for ((pair, blue), red) in pairs.zip(&blue[..width]).zip(&red[..width]) {
            *pair = [*blue, *red];
        }
    }
}
