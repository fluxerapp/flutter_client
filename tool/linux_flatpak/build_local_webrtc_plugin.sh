#!/usr/bin/env bash
# Build libflutter_webrtc_plugin.so against Ubuntu 22.04 (glibc 2.35) with a
# Wayland fix that avoids creating a duplicate xdg-desktop-portal ScreenCast
# dialog on the first getDisplayMedia() call.
set -euo pipefail

cd "$(dirname "$0")/../.."
root=$PWD
cache_root=${OXYGEN_CACHE_ROOT:-"$HOME/.cache/oxygen-dev"}
flutter_root=${FLUTTER_ROOT:-"$cache_root/flutter"}
engine="$flutter_root/bin/cache/artifacts/engine/linux-x64-release"
lib="$(flatpak info --user --show-location com.fluxer.oxygen.canary)/files/oxygen/lib"
if ! cmp -s "$engine/libflutter_linux_gtk.so" "$lib/libflutter_linux_gtk.so"; then
  echo "The Flutter release engine and installed Canary must match." >&2
  exit 1
fi

mkdir -p build/local "$cache_root"

# Ensure libwebrtc headers matching flutter_webrtc's libwebrtc_version.ini exist.
if [[ ! -f "$cache_root/libwebrtc/include/rtc_desktop_media_list.h" ]]; then
  bash tool/linux_flatpak/build_local_voice_plugin.sh
fi

work=$(mktemp -d "$root/build/local/webrtc.XXXXXXXX")
trap 'rm -rf -- "$work"' EXIT
mkdir -p "$work"/{lib,include/webrtc,include/flutter_linux}
cp -R "$engine/flutter_linux/." "$work/include/flutter_linux/"
cp -R "$cache_root/libwebrtc/include/." "$work/include/webrtc/"
cp "$lib/libflutter_linux_gtk.so" "$lib/libwebrtc.so" "$work/lib/"

python3 - "$work" <<'PY'
import json, pathlib, shutil, sys
from urllib.parse import unquote, urljoin, urlparse

work = pathlib.Path(sys.argv[1])
cfg = pathlib.Path(".dart_tool/package_config.json").resolve()
pkgs = {
    p["name"]: pathlib.Path(unquote(urlparse(urljoin(cfg.as_uri(), p["rootUri"])).path))
    for p in json.loads(cfg.read_text())["packages"]
}
webrtc = pkgs["flutter_webrtc"]
shutil.copytree(webrtc / "common/cpp", work / "common/cpp")
shutil.copytree(webrtc / "linux", work / "linux")
shutil.copytree(webrtc / "third_party/svpng", work / "third_party/svpng")

# Patch common/cpp/src/flutter_screen_capture.cc in the staged copy only
# (never touching ~/.pub-cache) so Wayland getDisplayMedia() with default
# source_id "0" does not instantiate RTCDesktopMediaListImpl (which calls
# capturer_->Start() in its constructor and spawns a second portal dialog).
sc_path = work / "common/cpp/src/flutter_screen_capture.cc"
src = sc_path.read_text()

include_anchor = "#include <chrono>\n#include <stdexcept>\n"
include_patch = """#include <chrono>
#include <cstddef>
#include <cstdlib>
#include <cstring>
#include <stdexcept>
#ifdef __linux__
#include "base/refcountedobject.h"
#endif
"""
assert include_anchor in src, "Expected include anchor in flutter_screen_capture.cc"
src = src.replace(include_anchor, include_patch, 1)

helper_anchor = "namespace {\n"
helper_patch = """namespace {

#ifdef __linux__
bool IsRunningUnderWayland() {
  const char* session = std::getenv("XDG_SESSION_TYPE");
  const char* display = std::getenv("WAYLAND_DISPLAY");
  return session != nullptr && std::strncmp(session, "wayland", 7) == 0 &&
         display != nullptr && display[0] != '\\0';
}

// Placeholder MediaSource for Wayland portal screen share.
// shortcut: relies on MediaSourceImpl::source_.id at offset +8 in bundled
// libwebrtc.so, upgrade when flutter_webrtc skips BuildDesktopSourcesList on
// Wayland.
class WaylandPortalScreenSource : public libwebrtc::MediaSource {
 public:
  int64_t source_id_ = 0;

  libwebrtc::string id() const override { return libwebrtc::string("0"); }
  libwebrtc::string name() const override {
    return libwebrtc::string("Screen");
  }
  portable::vector<unsigned char> thumbnail() const override {
    return portable::vector<unsigned char>();
  }
  libwebrtc::DesktopType type() const override {
    return libwebrtc::DesktopType::kScreen;
  }
  bool UpdateThumbnail() override { return false; }

 protected:
  ~WaylandPortalScreenSource() override = default;
};
#pragma GCC diagnostic push
#pragma GCC diagnostic ignored "-Winvalid-offsetof"
static_assert(offsetof(WaylandPortalScreenSource, source_id_) == sizeof(void*),
              "source_id_ must be at offset +8 to match MediaSourceImpl");
#pragma GCC diagnostic pop
#endif
"""
assert helper_anchor in src, "Expected namespace anchor in flutter_screen_capture.cc"
src = src.replace(helper_anchor, helper_patch, 1)

target_anchor = """#ifdef __linux__
  // If the caller didn't specify a source (source_id == "0"), fall back to"""
target_patch = """#ifdef __linux__
  if (!source.get() && source_id == "0" && IsRunningUnderWayland()) {
    source = new libwebrtc::RefCountedObject<WaylandPortalScreenSource>();
  }
  // If the caller didn't specify a source (source_id == "0"), fall back to"""
assert target_anchor in src, "Expected GetDisplayMedia linux anchor in flutter_screen_capture.cc"
src = src.replace(target_anchor, target_patch, 1)

sc_path.write_text(src)
PY

podman run --rm -i -v "$work:/work:Z" -w /work \
  docker.io/library/ubuntu:22.04 bash -euo pipefail <<'CONTAINER'
export DEBIAN_FRONTEND=noninteractive
apt-get -o Acquire::ForceIPv4=true -qq update
apt-get -o Acquire::ForceIPv4=true -qq install -y --no-install-recommends \
  g++ pkg-config libgtk-3-dev libpulse-dev > /tmp/apt.log || { tail -50 /tmp/apt.log; exit 1; }

read -ra cflags <<<"$(pkg-config --cflags gtk+-3.0 libpulse libpulse-simple)"
read -ra libs <<<"$(pkg-config --libs gtk+-3.0 libpulse libpulse-simple)"

srcs=(
  common/cpp/src/flutter_data_channel.cc
  common/cpp/src/flutter_data_packet_cryptor.cc
  common/cpp/src/flutter_frame_cryptor.cc
  common/cpp/src/flutter_media_stream.cc
  common/cpp/src/flutter_utf8_sanitize.cc
  common/cpp/src/flutter_peerconnection.cc
  common/cpp/src/flutter_frame_capturer.cc
  common/cpp/src/flutter_video_renderer.cc
  common/cpp/src/flutter_screen_capture.cc
  common/cpp/src/flutter_webrtc.cc
  common/cpp/src/flutter_webrtc_base.cc
  common/cpp/src/flutter_common.cc
  linux/loopback_capturer_factory.cc
  linux/pulse_loopback_capturer.cc
  linux/flutter_webrtc_plugin.cc
  linux/flutter/core_implementations.cc
  linux/flutter/standard_codec.cc
  linux/flutter/plugin_registrar.cc
  linux/task_runner_linux.cc
)

mkdir -p obj
objs=()
for s in "${srcs[@]}"; do
  o="obj/$(basename "$s" .cc).o"
  objs+=("$o")
  g++ -std=c++17 -O3 -DNDEBUG -fPIC -fvisibility=hidden \
    -DRTC_DESKTOP_DEVICE -DFLUTTER_PLUGIN_IMPL -DHAVE_LIBPULSE \
    -include cstdint \
    -Iinclude -Ilinux -Ilinux/flutter/include -Icommon/cpp/include \
    -Iinclude/webrtc -Ithird_party/svpng \
    "${cflags[@]}" -c "$s" -o "$o"
done

g++ -shared "${objs[@]}" \
  -o lib/libflutter_webrtc_plugin.so \
  -Wl,-soname,libflutter_webrtc_plugin.so \
  -Wl,-z,noexecstack \
  -Wl,-rpath,'$ORIGIN' \
  -Llib -lwebrtc -lflutter_linux_gtk "${libs[@]}" -lm -lpthread

nm -D --defined-only lib/libflutter_webrtc_plugin.so > /tmp/webrtc.syms
grep -q ' T flutter_web_r_t_c_plugin_register_with_registrar$' /tmp/webrtc.syms
grep -q ' T flutter_webrtc_plugin_get_shared_instance$' /tmp/webrtc.syms
nm -D -u lib/libflutter_webrtc_plugin.so | grep -q 'pa_simple_new'
readelf -lW lib/libflutter_webrtc_plugin.so | grep 'GNU_STACK' | grep -vq 'RWE'
ls -lh lib/libflutter_webrtc_plugin.so
CONTAINER

install -C -m 644 "$work/lib/libflutter_webrtc_plugin.so" build/local/
echo "$root/build/local/libflutter_webrtc_plugin.so"
