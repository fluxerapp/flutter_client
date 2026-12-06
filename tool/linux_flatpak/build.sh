#!/bin/bash
set -euo pipefail
BUNDLE_ARCHIVE=$1
VERSION=$2
OUT=$3
APP_ID=com.fluxer.oxygen.canary
HERE=$(cd "$(dirname "$0")" && pwd)
WORK=$(mktemp -d)
mkdir "$WORK/bundle"
tar -xzf "$BUNDLE_ARCHIVE" -C "$WORK/bundle"
cp "$HERE/$APP_ID.yml" "$WORK/"
sed -e "s/@VERSION@/$VERSION/" -e "s/@DATE@/$(date -u +%F)/" \
  "$HERE/$APP_ID.metainfo.xml" > "$WORK/$APP_ID.metainfo.xml"
flatpak-builder \
  --disable-rofiles-fuse \
  --state-dir="$WORK/.fb-state" \
  --repo="$WORK/repo" \
  "$WORK/build" "$WORK/$APP_ID.yml"
rm -rf "$WORK/repo/tmp" "$WORK/repo/state" "$WORK/repo/extensions" "$WORK/repo/.lock"
mkdir -p "$(dirname "$OUT")"
tar --sort=name --owner=0 --group=0 --numeric-owner -C "$WORK" -cf - repo | zstd -q -T0 -o "$OUT"
zstd -q -t "$OUT"
rm -rf "$WORK"
ls -la "$OUT"
