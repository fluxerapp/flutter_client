#!/bin/bash
# Usage (as root in ubuntu:22.04): build.sh OUT_DIR. Env: JOBS.
set -euo pipefail
HERE=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
OUT=$(realpath -m "$1")
V=2.54.3
PREFIX=/opt/wpe-$V
WORK=/tmp/wpe-build
export DEBIAN_FRONTEND=noninteractive

apt-get update
apt-get install -y --no-install-recommends \
  build-essential g++-12 libstdc++-12-dev cmake ninja-build pkg-config ruby perl python3 gperf unifdef bison flex \
  ca-certificates curl gnupg xz-utils file patchelf \
  libglib2.0-dev libharfbuzz-dev libicu-dev libjpeg-dev libepoxy-dev libgcrypt20-dev \
  libsoup-3.0-dev libtasn1-6-dev libxkbcommon-dev libxml2-dev libpng-dev libsqlite3-dev \
  libwebp-dev zlib1g-dev libfreetype-dev libfontconfig-dev libexpat1-dev libwoff-dev \
  libgstreamer1.0-dev libgstreamer-plugins-base1.0-dev libgstreamer-plugins-bad1.0-dev \
  libdrm-dev libgbm-dev libegl-dev libgles-dev libseccomp-dev libwayland-dev wayland-protocols \
  libgtk-3-dev libsecret-1-dev bubblewrap xdg-dbus-proxy

# WebKit 2.54 needs a newer compiler than jammy's GCC 11 and clang 14. clang 21
# builds against libstdc++ 12 headers, whose runtime (GLIBCXX_3.4.30) ships in stock 22.04.
curl -fsSL -o /tmp/llvm.key https://apt.llvm.org/llvm-snapshot.gpg.key
echo "8b2a587ffd672c4687e7581dad4b2f6c1bb2ad6b480cd9771ba2ff48e0b8c75d  /tmp/llvm.key" | sha256sum -c
gpg --dearmor < /tmp/llvm.key > /usr/share/keyrings/llvm.gpg
echo "deb [signed-by=/usr/share/keyrings/llvm.gpg] http://apt.llvm.org/jammy/ llvm-toolchain-jammy-21 main" > /etc/apt/sources.list.d/llvm.list
apt-get update
apt-get install -y --no-install-recommends clang-21 lld-21
export CC=clang-21 CXX=clang++-21
"$CXX" -v 2>&1 | grep -E 'clang version|Selected GCC'

# About 3 GB peak per compiler process, so cap the parallelism by RAM as well as by cores.
MEM_JOBS=$(awk '/MemTotal/ { print int($2 / 3000000) }' /proc/meminfo)
JOBS=${JOBS:-$(( MEM_JOBS < $(nproc) ? MEM_JOBS : $(nproc) ))}
JOBS=$(( JOBS > 0 ? JOBS : 1 ))
echo "jobs: $JOBS"

rm -rf "$WORK"
mkdir -p "$WORK/build" "$OUT"
cd "$WORK"
curl -fsSL -o wpewebkit.tar.xz "https://wpewebkit.org/releases/wpewebkit-$V.tar.xz"
echo "787afd32ae23eac061621465390f44a462e874a9ebaba0b65521d7237fa8a5e4  wpewebkit.tar.xz" | sha256sum -c
tar -xJf wpewebkit.tar.xz
rm wpewebkit.tar.xz
patch -d "wpewebkit-$V" -p1 < "$HERE/relocatable.patch"

cd build
# shellcheck disable=SC2016
cmake -G Ninja "../wpewebkit-$V" \
  -DPORT=WPE \
  -DCMAKE_BUILD_TYPE=Release \
  -DCMAKE_INSTALL_PREFIX="$PREFIX" \
  -DCMAKE_INSTALL_LIBDIR=lib \
  -DCMAKE_INSTALL_LIBEXECDIR=lib \
  '-DCMAKE_INSTALL_RPATH=$ORIGIN:$ORIGIN/..:$ORIGIN/../..' \
  -DENABLE_DOCUMENTATION=OFF -DENABLE_INTROSPECTION=OFF \
  -DENABLE_WEBDRIVER=OFF -DENABLE_MINIBROWSER=OFF \
  -DENABLE_WPE_LEGACY_API=OFF -DENABLE_WPE_QT_API=OFF \
  -DENABLE_WPE_PLATFORM=ON -DENABLE_WPE_PLATFORM_HEADLESS=ON \
  -DENABLE_WPE_PLATFORM_DRM=OFF -DENABLE_WPE_PLATFORM_WAYLAND=OFF \
  -DENABLE_SPEECH_SYNTHESIS=OFF -DUSE_FLITE=OFF -DENABLE_SPELLCHECK=OFF \
  -DUSE_AVIF=OFF -DUSE_JPEGXL=OFF -DUSE_LCMS=OFF -DUSE_LIBHYPHEN=OFF \
  -DENABLE_XSLT=OFF -DENABLE_PDFJS=OFF -DENABLE_JOURNALD_LOG=OFF \
  -DUSE_LIBBACKTRACE=OFF -DUSE_SYSPROF_CAPTURE=OFF -DUSE_ATK=OFF \
  -DENABLE_GAMEPAD=OFF -DENABLE_BUBBLEWRAP_SANDBOX=ON \
  -DBWRAP_EXECUTABLE=/usr/bin/bwrap -DDBUS_PROXY_EXECUTABLE=/usr/bin/xdg-dbus-proxy
# 2.54.3 race: WebKitNetworkProcess sources include the generated
# WebKitDirectoryInputStreamData.h without depending on its rule
# (PlatformWPE.cmake:156), so generate it first.
ninja -j"$JOBS" DerivedSources/WebKit/WebKitDirectoryInputStreamData.h > /dev/null
ninja -j"$JOBS"
DESTDIR="$WORK/dest" ninja install > /dev/null
# The AppImage ships the recipe, the patch and the upstream license texts (LGPL-2.1 section 6).
DOC="$WORK/dest$PREFIX/share/doc/wpewebkit"
mkdir -p "$DOC"
cp "$HERE/build.sh" "$HERE/relocatable.patch" "$DOC/"
(cd "../wpewebkit-$V" && find Source -type f -regextype posix-extended -iregex '.*/(license|copying)[^/]*' \
  -exec cp --parents -t "$DOC" {} +)

tar -C "$WORK/dest/opt" -I 'xz -T0' -cf "$OUT/wpe-$V-ubuntu2204.tar.xz" "wpe-$V"
rm -rf "$WORK"
ls -l "$OUT/wpe-$V-ubuntu2204.tar.xz"
