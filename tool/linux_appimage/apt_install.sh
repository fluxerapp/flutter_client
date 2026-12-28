#!/bin/bash
set -euo pipefail
export DEBIAN_FRONTEND=noninteractive
apt-get update
MPV_RUNTIME=(libasound2 libass9 libfribidi0 liblcms2-2 libuchardet0)
ICU=$(apt-cache --names-only search '^libicu[0-9]+$' | awk '{print $1}' | sort -V | tail -1)
apt-get install -y --no-install-recommends \
  build-essential ca-certificates clang cmake curl file git jq lld llvm nasm ninja-build pkg-config procps python3 \
  squashfs-tools zstd unzip xz-utils zip patchelf binutils libssl3 zlib1g "$ICU" \
  libepoxy-dev libgstreamer1.0-dev libgstreamer-plugins-base1.0-dev libgtk-3-dev \
  libicu-dev liblzma-dev "${MPV_RUNTIME[@]}" libpulse-dev libsecret-1-dev libwayland-dev dbus \
  libasound2-dev libclang-dev libpipewire-0.3-dev \
  libacl1-dev libbz2-dev liblz4-dev libzstd-dev libxml2-dev libssl-dev libexpat1-dev \
  libsoup-3.0-dev libseccomp2 libwebpmux3 libwebpdemux2 libharfbuzz-icu0 libjpeg-turbo8 libgbm1 libsqlite3-0 \
  libtasn1-6 libgstreamer-gl1.0-0 libopus0
# The image digest does not freeze the apt mirror, so record what this run linked against.
dpkg-query -W -f='${Package} ${Version}\n' clang "${MPV_RUNTIME[@]}" libgtk-3-dev libsoup-3.0-dev libgstreamer1.0-dev
ldd --version | sed -n 1p
