#!/bin/bash
# Usage: make_media.sh OUT_DIR. Writes short clips in the codecs users send, for the runtime probes.
set -euo pipefail
OUT=$1
mkdir -p "$OUT"
V=(-f lavfi -i testsrc2=size=160x90:rate=24:duration=2)
A=(-f lavfi -i sine=frequency=440:duration=2)
ff() { ffmpeg -nostdin -loglevel error -y "$@"; }
ff "${V[@]}" "${A[@]}" -c:v libx264 -pix_fmt yuv420p -c:a aac "$OUT/h264_aac.mp4"
ff "${V[@]}" "${A[@]}" -c:v libvpx-vp9 -c:a libopus "$OUT/vp9_opus.webm"
ff "${V[@]}" -c:v libaom-av1 -cpu-used 8 "$OUT/av1.mp4"
ff "${A[@]}" -c:a libmp3lame "$OUT/sine.mp3"
ff "${A[@]}" -c:a libopus "$OUT/opus.webm"
ls -l "$OUT"
