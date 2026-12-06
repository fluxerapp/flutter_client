#!/bin/bash
# Usage (as root in ubuntu:22.04): build.sh OUT_DIR
set -euo pipefail
HERE=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
OUT=$(realpath -m "$1")
P=/opt/libmpv-slim
W=/tmp/libmpv-build
J=$(nproc)
MPV_V=0.42.0 FFMPEG_V=7.1.6 PLACEBO_V=v7.387.0 DAV1D_V=1.5.5 XML2_V=2.12.9
export PKG_CONFIG_PATH=$P/lib/pkgconfig DEBIAN_FRONTEND=noninteractive

apt-get update -qq
apt-get install -y -qq --no-install-recommends build-essential pkg-config git curl ca-certificates xz-utils \
  python3 python3-pip nasm yasm ninja-build patchelf file binutils libass-dev libfribidi-dev liblcms2-dev \
  libuchardet-dev libasound2-dev libpulse-dev libva-dev libdrm-dev libegl-dev libgl-dev libssl-dev zlib1g-dev
git config --global protocol.version 1
# jammy's git 2.34 intermittently fails GitHub clones (libplacebo submodules) over HTTP/2 with "expected flush after ref listing".
git config --global http.version HTTP/1.1
# jammy has meson 0.61; mpv 0.42 needs 1.3.
pip3 install -q meson==1.12.1 jinja2==3.1.6 glad2==2.0.8 markupsafe==3.0.4

rm -rf "$W" "$P"
mkdir -p "$W" "$P" "$OUT"
cd "$W"
curl -fsSL -o "mpv-$MPV_V.tar.gz" "https://github.com/mpv-player/mpv/archive/refs/tags/v$MPV_V.tar.gz"
curl -fsSL -o "ffmpeg-$FFMPEG_V.tar.xz" "https://ffmpeg.org/releases/ffmpeg-$FFMPEG_V.tar.xz"
curl -fsSL -o "libxml2-$XML2_V.tar.xz" "https://download.gnome.org/sources/libxml2/2.12/libxml2-$XML2_V.tar.xz"
sha256sum -c <<EOF
bcfebbfa2b65a6d88dc97ea18117831072373e38b5785a2afb874ed4df5070dd  mpv-$MPV_V.tar.gz
d1406dea139dba8b99409d78222272fe25fe30cc5dad7e11c70874f45e4ed17f  ffmpeg-$FFMPEG_V.tar.xz
59912db536ab56a3996489ea0299768c7bcffe57169f0235e7f962a91f483590  libxml2-$XML2_V.tar.xz
EOF
sha256sum "mpv-$MPV_V.tar.gz" "ffmpeg-$FFMPEG_V.tar.xz" "libxml2-$XML2_V.tar.xz" > checksums.txt
git clone -q --depth 1 -b "$DAV1D_V" https://code.videolan.org/videolan/dav1d.git
git clone -q --depth 1 --recurse-submodules --shallow-submodules -b "$PLACEBO_V" https://code.videolan.org/videolan/libplacebo.git
[ "$(git -C dav1d rev-parse HEAD)" = 6c7bee685677fd997a431302be4fea8ea4017606 ]
[ "$(git -C libplacebo rev-parse HEAD)" = 275f7dea27924cdd34ab2e6c20e448b6bc4fab65 ]
for f in "mpv-$MPV_V.tar.gz" "ffmpeg-$FFMPEG_V.tar.xz" "libxml2-$XML2_V.tar.xz"; do tar xf "$f"; done

(cd dav1d && meson setup build --prefix="$P" --libdir=lib -Dbuildtype=release -Ddefault_library=static \
  -Denable_tools=false -Denable_tests=false -Denable_examples=false && ninja -C build -j"$J" install)

(cd "libxml2-$XML2_V" && ./configure --prefix="$P" --disable-shared --enable-static --with-pic --without-python \
  --without-icu --without-lzma --without-zlib --without-http --without-ftp --without-legacy --without-modules \
  --without-readline --without-debug --without-docbook --without-schematron --without-regexps CFLAGS=-O2 \
  && make -j"$J" && make install)

FFMPEG_ARGS=(
 --prefix="$P" --libdir="$P"/lib
 --disable-gpl --disable-nonfree --enable-version3
 --enable-shared --disable-static --enable-pic
 --disable-autodetect --pkg-config-flags=--static
 --disable-muxers --disable-decoders --disable-encoders --disable-demuxers --disable-parsers --disable-protocols --disable-filters
 --disable-doc --disable-postproc --disable-programs --disable-gray --disable-swscale-alpha --disable-avdevice
 --enable-bsfs
 --disable-bsf=mjpeg2jpeg --disable-bsf=mjpega_dump_header --disable-bsf=mov2textsub --disable-bsf=text2movsub --disable-bsf=eac3_core
 --disable-vulkan --disable-iconv --disable-bzlib --disable-lzma --disable-linux-perf
 --enable-small --enable-hwaccels --enable-optimizations --enable-runtime-cpudetect --enable-network
 --disable-vaapi --enable-openssl --enable-libdav1d --enable-libxml2 --enable-zlib
 --enable-avutil --enable-avcodec --enable-avfilter --enable-avformat --enable-swscale --enable-swresample
 --enable-decoder=flv --enable-decoder=h263 --enable-decoder=h263i --enable-decoder=h263p --enable-decoder=h264 --enable-decoder=mpeg1video
 --enable-decoder=mpeg2video --enable-decoder=mpeg4 --enable-decoder=vp6 --enable-decoder=vp6a --enable-decoder=vp6f --enable-decoder=vp8
 --enable-decoder=vp9 --enable-decoder=hevc --enable-decoder=av1 --enable-decoder=libdav1d --enable-decoder=theora --enable-decoder=msmpeg4v1
 --enable-decoder=msmpeg4v2 --enable-decoder=msmpeg4v3 --enable-decoder=mjpeg --enable-decoder=wmv1 --enable-decoder=wmv2 --enable-decoder=wmv3 --enable-decoder=wmv3image
 --enable-decoder=aac --enable-decoder=aac_latm --enable-decoder=aac_fixed --enable-decoder=ac3 --enable-decoder=alac --enable-decoder=als --enable-decoder=ape
 --enable-decoder=atrac1 --enable-decoder=atrac3 --enable-decoder=atrac3al --enable-decoder=atrac3p --enable-decoder=atrac3pal --enable-decoder=atrac9
 --enable-decoder=eac3 --enable-decoder=flac --enable-decoder=gsm --enable-decoder=gsm_ms --enable-decoder=mp1 --enable-decoder=mp1float
 --enable-decoder=mp2 --enable-decoder=mp2float --enable-decoder=mp3 --enable-decoder=mp3float --enable-decoder=mp3adu --enable-decoder=mp3adufloat
 --enable-decoder=mpc7 --enable-decoder=mpc8 --enable-decoder=opus --enable-decoder=ralf --enable-decoder=shorten --enable-decoder=tak --enable-decoder=tta
 --enable-decoder=vorbis --enable-decoder=wavpack --enable-decoder=wmalossless --enable-decoder=wmapro --enable-decoder=wmav1 --enable-decoder=wmav2 --enable-decoder=wmavoice
 --enable-decoder=dca --enable-decoder=cook --enable-decoder=sipr --enable-decoder=ra_144 --enable-decoder=ra_288
 --enable-decoder=dsd_lsbf --enable-decoder=dsd_lsbf_planar --enable-decoder=dsd_msbf --enable-decoder=dsd_msbf_planar
 --enable-decoder=ssa --enable-decoder=ass --enable-decoder=dvbsub --enable-decoder=dvdsub --enable-decoder=srt --enable-decoder=stl --enable-decoder=subrip
 --enable-decoder=subviewer --enable-decoder=subviewer1 --enable-decoder=text --enable-decoder=vplayer --enable-decoder=webvtt --enable-decoder=movtext
 --enable-decoder=ljpeg --enable-decoder=jpegls --enable-decoder=jpeg2000 --enable-decoder=png --enable-decoder=apng --enable-decoder=gif --enable-decoder=bmp
 --enable-decoder=tiff --enable-decoder=webp
 --enable-decoder=pcm_s16le --enable-decoder=pcm_s16be --enable-decoder=pcm_s24le --enable-decoder=pcm_s24be --enable-decoder=pcm_s32le --enable-decoder=pcm_s32be
 --enable-decoder=pcm_u8 --enable-decoder=pcm_s8 --enable-decoder=pcm_f32le --enable-decoder=pcm_f32be --enable-decoder=pcm_f64le --enable-decoder=pcm_alaw
 --enable-decoder=pcm_mulaw --enable-decoder=pcm_s16le_planar --enable-decoder=pcm_u16le --enable-decoder=pcm_u16be --enable-decoder=pcm_s64le
 --enable-demuxer=concat --enable-demuxer=data --enable-demuxer=flv --enable-demuxer=hls --enable-demuxer=latm --enable-demuxer=live_flv --enable-demuxer=loas
 --enable-demuxer=m4v --enable-demuxer=mov --enable-demuxer=mpegps --enable-demuxer=mpegts --enable-demuxer=mpegvideo --enable-demuxer=hevc --enable-demuxer=h264
 --enable-demuxer=rtsp --enable-demuxer=mpeg4 --enable-demuxer=mjpeg --enable-demuxer=avi --enable-demuxer=av1 --enable-demuxer=matroska
 --enable-demuxer=dash --enable-demuxer=webm_dash_manifest
 --enable-demuxer=aac --enable-demuxer=ac3 --enable-demuxer=aiff --enable-demuxer=ape --enable-demuxer=asf --enable-demuxer=au --enable-demuxer=flac
 --enable-demuxer=mp3 --enable-demuxer=mpc --enable-demuxer=mpc8 --enable-demuxer=ogg --enable-demuxer=rm --enable-demuxer=shorten --enable-demuxer=tak
 --enable-demuxer=tta --enable-demuxer=wav --enable-demuxer=wv --enable-demuxer=xwma --enable-demuxer=dsf --enable-demuxer=truehd --enable-demuxer=dts --enable-demuxer=dtshd
 --enable-demuxer=pcm_s16le --enable-demuxer=pcm_s16be --enable-demuxer=pcm_s24le --enable-demuxer=pcm_s32le --enable-demuxer=pcm_u8 --enable-demuxer=pcm_alaw --enable-demuxer=pcm_mulaw
 --enable-demuxer=ass --enable-demuxer=srt --enable-demuxer=stl --enable-demuxer=webvtt --enable-demuxer=subviewer --enable-demuxer=subviewer1 --enable-demuxer=vplayer
 --enable-demuxer=gif --enable-demuxer=apng --enable-demuxer=image2 --enable-demuxer=image_png_pipe --enable-demuxer=image_jpeg_pipe --enable-demuxer=image_bmp_pipe
 --enable-demuxer=image_webp_pipe --enable-demuxer=image_gif_pipe
 --enable-parser=h263 --enable-parser=h264 --enable-parser=hevc --enable-parser=mpeg4video --enable-parser=mpegvideo
 --enable-parser=aac --enable-parser=aac_latm --enable-parser=ac3 --enable-parser=cook --enable-parser=flac --enable-parser=gsm --enable-parser=mpegaudio
 --enable-parser=tak --enable-parser=vorbis --enable-parser=dca
 --enable-parser=vp8 --enable-parser=vp9 --enable-parser=opus --enable-parser=av1 --enable-parser=png --enable-parser=mjpeg --enable-parser=webp --enable-parser=gif
 --enable-filter=overlay --enable-filter=equalizer
 --enable-filter=scale --enable-filter=format --enable-filter=aformat --enable-filter=aresample --enable-filter=null --enable-filter=anull --enable-filter=volume --enable-filter=atempo
 --enable-protocol=async --enable-protocol=cache --enable-protocol=crypto --enable-protocol=data --enable-protocol=ffrtmphttp --enable-protocol=file --enable-protocol=ftp
 --enable-protocol=hls --enable-protocol=http --enable-protocol=httpproxy --enable-protocol=https --enable-protocol=pipe --enable-protocol=rtmp --enable-protocol=rtmps
 --enable-protocol=rtmpt --enable-protocol=rtmpts --enable-protocol=rtp --enable-protocol=subfile --enable-protocol=tcp --enable-protocol=tls --enable-protocol=udp
 --enable-encoder=mjpeg --enable-encoder=ljpeg --enable-encoder=jpegls --enable-encoder=jpeg2000 --enable-encoder=png
)
echo "./configure ${FFMPEG_ARGS[*]}" > ffmpeg_configure.txt
(cd "ffmpeg-$FFMPEG_V" && ./configure "${FFMPEG_ARGS[@]}" && make -j"$J" && make install)

(cd libplacebo && meson setup build --prefix="$P" --libdir=lib -Dbuildtype=release -Ddefault_library=static \
  -Dvulkan=disabled -Dd3d11=disabled -Dopengl=enabled -Dglslang=disabled -Dshaderc=disabled -Dlcms=enabled \
  -Dlibdovi=disabled -Dunwind=disabled -Ddemos=false -Dtests=false -Dxxhash=disabled && ninja -C build -j"$J" install)
# The static libplacebo needs its private libs and libstdc++ on mpv's link line.
python3 - "$P/lib/pkgconfig/libplacebo.pc" <<'PY'
import re, sys
p = sys.argv[1]
s = open(p).read()
m = re.search(r'^Libs\.private:(.*)$', s, re.M)
if m:
    s = re.sub(r'^Libs:(.*)$', lambda x: 'Libs:' + x.group(1) + ' ' + m.group(1).strip(), s, count=1, flags=re.M)
    s = re.sub(r'^Libs\.private:.*\n', '', s, flags=re.M)
s = re.sub(r'^Libs:(.*)$', lambda x: 'Libs:' + x.group(1) + ' -lstdc++', s, count=1, flags=re.M)
open(p, 'w').write(s)
PY

MPV_ARGS=(setup build --prefix="$P" --libdir=lib --buildtype=release -Dstrip=true --default-library=shared
 -Dgpl=false -Dlibmpv=true -Dcplayer=true -Dtests=false -Dbuild-date=false
 -Dlua=disabled -Djavascript=disabled -Dcdda=disabled -Ddvdnav=disabled -Ddvbin=disabled -Ddvda=disabled -Dlibbluray=disabled -Dlibarchive=disabled
 -Dsdl2-audio=disabled -Dsdl2-video=disabled -Dsdl2-gamepad=disabled -Dcaca=disabled -Dsixel=disabled -Dcplugins=disabled
 -Dpipewire=disabled -Djack=disabled -Dopenal=disabled -Dsndio=disabled -Doss-audio=disabled -Dalsa=enabled -Dpulse=enabled
 -Dx11=disabled -Dwayland=disabled -Dxv=disabled -Dx11-clipboard=disabled -Dgl-x11=disabled -Degl-x11=disabled -Degl-wayland=disabled -Degl-drm=disabled
 -Ddrm=disabled -Dgbm=disabled -Dvdpau=disabled -Dvdpau-gl-x11=disabled
 -Dvaapi=disabled -Dvaapi-drm=disabled -Dvaapi-x11=disabled -Dvaapi-wayland=disabled
 -Dvulkan=disabled -Dshaderc=disabled -Dspirv-cross=disabled
 -Dgl=enabled -Degl=enabled -Dplain-gl=enabled
 -Dlcms2=enabled -Duchardet=enabled -Djpeg=disabled -Dzlib=enabled -Diconv=enabled
 -Dlibavdevice=disabled -Dlibcurl=disabled -Drubberband=disabled -Dzimg=disabled -Dvapoursynth=disabled
 -Dmanpage-build=disabled -Dhtml-build=disabled -Dpdf-build=disabled)
echo "meson ${MPV_ARGS[*]}" > mpv_configure.txt
(cd "mpv-$MPV_V" && meson "${MPV_ARGS[@]}" && ninja -C build -j"$J" && ninja -C build install)

cd "$P"
find lib bin -type f \( -name '*.so*' -o -name mpv \) -exec strip --strip-unneeded {} +
# shellcheck disable=SC2016
for f in lib/*.so*; do [ -L "$f" ] || patchelf --set-rpath '$ORIGIN' "$f"; done
# shellcheck disable=SC2016
patchelf --set-rpath '$ORIGIN/../lib:$ORIGIN/lib' bin/mpv
rm -rf lib/*.a lib/*.la lib/cmake lib/xml2Conf.sh share/man share/doc share/aclocal share/gtk-doc \
  lib/pkgconfig/libxml-2.0.pc lib/pkgconfig/dav1d.pc lib/pkgconfig/libplacebo.pc \
  bin/xml2-config bin/xmlcatalog bin/xmllint include/libxml2 include/dav1d include/libplacebo
sed -i "/^Requires.private:/d" lib/pkgconfig/mpv.pc
# shellcheck disable=SC2016
for pc in lib/pkgconfig/*.pc; do sed -i -E 's|^prefix=.*|prefix=${pcfiledir}/../..|' "$pc"; done
# The AppImage ships the recipe, the configure lines and the upstream license texts (LGPL section 6).
mkdir -p share/libmpv-slim/licenses
cp "$HERE/build.sh" "$W/mpv_configure.txt" "$W/ffmpeg_configure.txt" "$W/checksums.txt" share/libmpv-slim/
(cd "$W" && find "mpv-$MPV_V" "ffmpeg-$FFMPEG_V" "libxml2-$XML2_V" dav1d libplacebo -path '*/.git' -prune -o \
  -type f -regextype posix-extended -iregex '.*/(license|copying|copyright)[^/]*' -exec cp --parents -t "$P/share/libmpv-slim/licenses" {} +)
tar -C /opt -I 'xz -T0' -cf "$OUT/libmpv-slim-jammy.tar.xz" libmpv-slim
rm -rf "$W"
ls -l "$OUT/libmpv-slim-jammy.tar.xz"
