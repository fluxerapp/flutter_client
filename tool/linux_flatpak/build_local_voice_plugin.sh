#!/usr/bin/env bash
# Build libfluxer_voice_plugin.so with embedded DeepFilterNet 3 support
# against Ubuntu 22.04 (glibc 2.35) so it matches the Oxygen Canary Flatpak runtime.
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

# 1. Build DeepFilterNet 3 Rust staticlib (if missing or newer sources).
df_lib="$root/build/local/libfnf_deepfilter.a"
if [[ ! -f "$df_lib" || "$root/packages/fluxer_voice/native/deepfilter/src/lib.rs" -nt "$df_lib" || "$root/packages/fluxer_voice/native/deepfilter/Cargo.toml" -nt "$df_lib" ]]; then
  if [[ ! -d "$cache_root/DeepFilterNet/libDF" ]]; then
    git clone --depth 1 https://github.com/Rikorose/DeepFilterNet.git "$cache_root/DeepFilterNet"
  fi
  mkdir -p "$cache_root/cargo-home" "$cache_root/df-target"
  podman run --rm \
    -v "$HOME/.rustup:/rustup:ro" \
    -v "$HOME/.cargo/bin:/rustbin:ro" \
    -v "$cache_root/cargo-home:/cargo:Z" \
    -v "$cache_root/df-target:/target:Z" \
    -v "$cache_root/DeepFilterNet:/deepfilter:ro" \
    -v "$root/packages/fluxer_voice/native/deepfilter:/src:Z" \
    -e RUSTUP_HOME=/rustup \
    -e CARGO_HOME=/cargo \
    -e CARGO_TARGET_DIR=/target \
    -e PATH="/rustbin:/usr/bin:/bin" \
    -e RUSTFLAGS="-C relocation-model=pic" \
    -w /src \
    docker.io/library/ubuntu:22.04 bash -euo pipefail -c '
      export DEBIAN_FRONTEND=noninteractive
      apt-get -o Acquire::ForceIPv4=true -qq update
      apt-get -o Acquire::ForceIPv4=true -qq install -y --no-install-recommends gcc libc6-dev pkg-config ca-certificates >/tmp/apt.log || { tail -40 /tmp/apt.log; exit 1; }
      cargo build --release \
        --config "patch.\"https://github.com/Rikorose/DeepFilterNet.git\".deep_filter.path=\"/deepfilter/libDF\""
    '
  install -C -m 644 "$cache_root/df-target/release/libfnf_deepfilter.a" "$df_lib"
fi

# 2. Ensure libwebrtc headers matching flutter_webrtc's libwebrtc_version.ini exist.
if [[ ! -f "$cache_root/libwebrtc/include/rtc_audio_processing.h" ]]; then
  python3 - "$cache_root" <<'PY'
import json, pathlib, sys, urllib.request, zipfile
from urllib.parse import unquote, urljoin, urlparse

cache_root = pathlib.Path(sys.argv[1])
cfg = pathlib.Path(".dart_tool/package_config.json").resolve()
pkgs = {
    p["name"]: pathlib.Path(unquote(urlparse(urljoin(cfg.as_uri(), p["rootUri"])).path))
    for p in json.loads(cfg.read_text())["packages"]
}
ini = (pkgs["flutter_webrtc"] / "third_party/libwebrtc_version.ini").read_text()
vals = {}
for line in ini.splitlines():
    line = line.strip()
    if "=" in line and not line.startswith("#"):
        k, v = line.split("=", 1)
        vals[k.strip()] = v.strip()
url = f"{vals['download_url'].rstrip('/')}/{vals['binary_version']}/libwebrtc-linux-x64-release.zip"
out = cache_root / "libwebrtc"
out.mkdir(parents=True, exist_ok=True)
zip_path = out / "libwebrtc.zip"
urllib.request.urlretrieve(url, zip_path)
with zipfile.ZipFile(zip_path) as z:
    for m in z.infolist():
        if "/include/" in m.filename or m.filename.startswith("include/"):
            rel = m.filename.split("include/", 1)[1]
            if rel and not m.is_dir():
                dest = out / "include" / rel
                dest.parent.mkdir(parents=True, exist_ok=True)
                dest.write_bytes(z.read(m))
zip_path.unlink(missing_ok=True)
PY
fi

# 3. Stage plugin + native sources + headers into an isolated build tree.
work=$(mktemp -d "$root/build/local/voice.XXXXXXXX")
trap 'rm -rf -- "$work"' EXIT
mkdir -p "$work"/{lib,include/webrtc,include/flutter_webrtc}
cp -R packages/fluxer_voice/{linux,desktop,native} "$work/"
cp -R "$engine/flutter_linux" "$work/include/"
cp -R "$cache_root/libwebrtc/include/." "$work/include/webrtc/"
cp "$lib/libflutter_linux_gtk.so" "$lib/libflutter_webrtc_plugin.so" "$work/lib/"
cp "$df_lib" "$work/lib/libfnf_deepfilter.a"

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
shutil.copytree(webrtc / "common/cpp/include", work / "include/flutter_webrtc_common")
shutil.copytree(webrtc / "linux/flutter/include", work / "include/flutter_webrtc_linux_flutter")
PY

podman run --rm -i -v "$work:/work:Z" -w /work \
  docker.io/library/ubuntu:22.04 bash -euo pipefail <<'CONTAINER'
export DEBIAN_FRONTEND=noninteractive
apt-get -o Acquire::ForceIPv4=true -qq update
apt-get -o Acquire::ForceIPv4=true -qq install -y --no-install-recommends \
  gcc g++ cmake ninja-build pkg-config libgtk-3-dev > /tmp/apt.log || { tail -50 /tmp/apt.log; exit 1; }

# Build and run the native noise filter test suite (including DeepFilterNet 3).
cmake -S native/test -B build-test -G Ninja \
  -DCMAKE_BUILD_TYPE=Release \
  -DFLUXER_DEEPFILTER_STATIC_LIB=/work/lib/libfnf_deepfilter.a
cmake --build build-test -j
./build-test/noise_filter_test

# Link libfluxer_voice_plugin.so against the exact fluxer_noise_filter static lib.
read -ra cflags <<<"$(pkg-config --cflags gtk+-3.0)"
read -ra libs <<<"$(pkg-config --libs gtk+-3.0)"

# Avoid speculative devirtualization of FlutterWebRTCBase::audio_processing(),
# whose inline body calls a hidden symbol inside libflutter_webrtc_plugin.so.
g++ -std=c++17 -O3 -fno-devirtualize -DNDEBUG -fPIC -fvisibility=hidden -DRTC_DESKTOP_DEVICE \
  -include cstdint \
  -Iinclude -Iinclude/flutter_webrtc_common -Iinclude/flutter_webrtc_linux_flutter \
  -Iinclude/webrtc -Inative/include -Idesktop \
  "${cflags[@]}" -c desktop/webrtc_noise_filter.cc -o webrtc_noise_filter.o

g++ -std=c++17 -O3 -DNDEBUG -fPIC -fvisibility=hidden -DFLUTTER_PLUGIN_IMPL \
  -Iinclude -Ilinux -Ilinux/include -Idesktop -Inative/include \
  "${cflags[@]}" \
  -shared linux/fluxer_voice_plugin.cc linux/noise_filter.g.cc webrtc_noise_filter.o \
  build-test/libfluxer_noise_filter.a lib/libfnf_deepfilter.a \
  -o lib/libfluxer_voice_plugin.so \
  -Wl,-soname,libfluxer_voice_plugin.so \
  -Wl,--exclude-libs,ALL \
  -Wl,-z,noexecstack \
  -Wl,-rpath,'$ORIGIN' -Wl,--allow-shlib-undefined \
  -Llib -lflutter_webrtc_plugin -lflutter_linux_gtk "${libs[@]}" -lm -ldl -lpthread

nm -D --defined-only lib/libfluxer_voice_plugin.so > /tmp/voice.syms
grep -q 'fluxer_voice_plugin_register_with_registrar' /tmp/voice.syms
nm -D -u lib/libfluxer_voice_plugin.so > /tmp/voice.undef
if grep -q 'EnsureWebRTCInitialized' /tmp/voice.undef; then
  echo "Unexpected devirtualized WebRTC symbol in libfluxer_voice_plugin.so" >&2
  exit 1
fi
readelf -lW lib/libfluxer_voice_plugin.so > /tmp/voice.phdrs
grep 'GNU_STACK' /tmp/voice.phdrs
grep 'GNU_STACK' /tmp/voice.phdrs | grep -vq 'RWE'
ls -lh lib/libfluxer_voice_plugin.so
CONTAINER

install -C -m 644 "$work/lib/libfluxer_voice_plugin.so" build/local/
echo "$root/build/local/libfluxer_voice_plugin.so"
