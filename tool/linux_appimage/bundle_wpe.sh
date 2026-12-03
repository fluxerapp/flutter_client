#!/bin/bash
# Usage: bundle_wpe.sh BUNDLE_DIR WPE_PREFIX
set -euo pipefail
B=$1
WPE=$2
LIB=$B/lib
nm -D --undefined-only "$LIB/libflutter_inappwebview_linux_plugin.so" | grep wpe_display_headless_new
# The plugin build copies libWPEWebKit without its soname link, so the loader would take the host's.
rm -f "$LIB"/libWPEWebKit-2.0.so*
cp "$WPE"/lib/libWPEWebKit-2.0.so.1.*.* "$LIB/libWPEWebKit-2.0.so.1"
strip --strip-unneeded "$LIB/libWPEWebKit-2.0.so.1"
cp -a "$WPE/lib/wpe-webkit-2.0" "$LIB/"

# WebKit plays Opus through opusparse, which jammy ships only in gstreamer1.0-plugins-bad.
TMP=$(mktemp -d)
(cd "$TMP" && apt-get download gstreamer1.0-plugins-bad && dpkg-deb -x gstreamer1.0-plugins-bad_*.deb x)
mkdir -p "$LIB/gstreamer-1.0"
cp "$TMP/x/usr/lib/x86_64-linux-gnu/gstreamer-1.0/libgstopusparse.so" "$LIB/gstreamer-1.0/"
rm -rf "$TMP"
# shellcheck disable=SC2016
patchelf --set-rpath '$ORIGIN/..' "$LIB/gstreamer-1.0/libgstopusparse.so"
find "$LIB/wpe-webkit-2.0" "$LIB/gstreamer-1.0" -type f
