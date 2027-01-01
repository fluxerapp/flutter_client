#!/usr/bin/env bash
# SPDX-License-Identifier: AGPL-3.0-or-later

set -euo pipefail

[ "$#" = 4 ] || {
	echo "usage: $0 <upstream build-ffmpeg.sh> <triple> <cache> <prefix>" >&2
	exit 2
}

export FLUXER_NATIVE_CACHE_DIR=$3 FFMPEG_OUT=$4 CC=${CC:-clang} CXX=${CXX:-clang++}
work="$3/ffmpeg-build-$2"

# shellcheck disable=SC1090
source "$1"

components() {
	echo ffmpeg nv-codec-headers
}

ffmpeg_flags() {
	flags=(
		--prefix="$ffmpeg_neutral" --pkg-config-flags=--static --cc="$CC" --cxx="$CXX"
		--disable-everything --disable-autodetect --disable-programs --disable-doc --disable-network
		--disable-avdevice --disable-avfilter --disable-avformat --disable-swresample --disable-swscale
		--disable-debug --enable-static --disable-shared --enable-pic --enable-pthreads
		--enable-vaapi --enable-libdrm --enable-ffnvcodec --enable-cuda --enable-nvenc --enable-nvdec
		--enable-encoder=h264_vaapi,hevc_vaapi,av1_vaapi,h264_nvenc,hevc_nvenc,av1_nvenc
		--enable-decoder=vp8,vp9,h264,hevc,av1
		--enable-hwaccel=vp8_vaapi,vp9_vaapi,h264_vaapi,hevc_vaapi,av1_vaapi
		--enable-hwaccel=vp8_nvdec,vp9_nvdec,h264_nvdec,hevc_nvdec,av1_nvdec
		--extra-cflags="$cflags" --extra-ldflags="$ldflags"
	)
	assert_allowed_flags "${flags[@]}"
}

select_triple "$2"
rm -rf "$work"
mkdir -p "$work/logs" "$work/build"
setup_toolchain
build_nv_codec_headers
build_ffmpeg
build_va_loader
install_ffmpeg_prefix
rm -rf "$work"
