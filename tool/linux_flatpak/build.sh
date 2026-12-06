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
# Load the runtime's copy of every library it ships: mixing Ubuntu 22.04 copies with runtime libraries
# broke the runtime's libcurl (bundled libssl lacks OPENSSL_3.2.0) and with it GIO's proxy support.
# Kept: our WPE WebKit, the slim libmpv with its FFmpeg, and libharfbuzz-icu, whose runtime copy
# would load the runtime's ICU next to the ICU 70 that WPE links.
RUNTIME=$(sed -n 's/^runtime: //p' "$HERE/$APP_ID.yml")
RUNTIME_VERSION=$(sed -n "s/^runtime-version: '\(.*\)'$/\1/p" "$HERE/$APP_ID.yml")
RUNTIME_LIB=$(flatpak info --show-location "$RUNTIME//$RUNTIME_VERSION")/files/lib/x86_64-linux-gnu
[ -d "$RUNTIME_LIB" ] || { echo "runtime libraries not found: $RUNTIME_LIB" >&2; exit 1; }
KEEP='^lib(WPE[^.]*|mpv|avcodec|avfilter|avformat|avutil|swresample|swscale|harfbuzz-icu)[.-]'
for lib in "$WORK/bundle/lib/"*.so*; do
  name=${lib##*/}
  if ! [[ $name =~ $KEEP ]] && [ -e "$RUNTIME_LIB/$name" ]; then
    rm "$lib"
    echo "runtime copy: $name"
  fi
done
# The runtime has opusparse. Without this directory main.cc leaves GST_PLUGIN_PATH alone.
rm -rf "$WORK/bundle/lib/gstreamer-1.0"
cp "$HERE/licenses_README.txt" "$WORK/bundle/licenses/README.txt"
N=$WORK/bundle/licenses/ubuntu
while read -r line; do
  if [ -e "$WORK/bundle/${line%% *}" ]; then echo "$line"; fi
done < "$N/packages.txt" > "$N/packages.shipped"
mv "$N/packages.shipped" "$N/packages.txt"
for doc in "$N"/*/; do
  doc=${doc%/}
  awk -v p="${doc##*/}" '$2 == p { found = 1 } END { exit !found }' "$N/packages.txt" || rm -r "$doc"
done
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
