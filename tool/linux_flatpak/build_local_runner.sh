#!/usr/bin/env bash
# Rebuild the GTK runner and the libsecret plugin under a separate application
# ID. All other plugin binaries belong to the matching installed Canary build.
set -euo pipefail

cd "$(dirname "$0")/../.."
flutter_root=${FLUTTER_ROOT:-"$HOME/.cache/oxygen-dev/flutter"}
engine="$flutter_root/bin/cache/artifacts/engine/linux-x64-release"
lib="$(flatpak info --user --show-location com.fluxer.oxygen.canary)/files/oxygen/lib"
if ! cmp -s "$engine/libflutter_linux_gtk.so" "$lib/libflutter_linux_gtk.so"; then
  echo "The Flutter release engine and installed Canary must match." >&2
  exit 1
fi

mkdir -p build/local
work=$(mktemp -d "$PWD/build/local/runner.XXXXXXXX")
trap 'rm -rf -- "$work"' EXIT
mkdir "$work"/{lib,flutter,include}
cp -R linux/runner "$work/"
cp linux/flutter/generated_plugin_registrant.{cc,h} "$work/flutter/"
cp -R "$engine/flutter_linux" "$work/include/"
cp "$lib/libflutter_linux_gtk.so" "$work/lib/"
# Use the exact plugin sources resolved by flutter pub get. Flutter WebRTC
# keeps its public headers directly under linux/ rather than linux/include/.
python3 - "$work" "$lib" <<'PY'
import json
from pathlib import Path
import re
import shutil
import sys
from urllib.parse import unquote, urljoin, urlparse

work, lib = map(Path, sys.argv[1:])
config = Path(".dart_tool/package_config.json").resolve()
if not config.is_file():
    sys.exit("Run flutter pub get first.")
packages = {
    package["name"]: Path(unquote(urlparse(urljoin(config.as_uri(), package["rootUri"])).path))
    for package in json.loads(config.read_text())["packages"]
}
registrant_path = work / "flutter/generated_plugin_registrant.cc"
registrant = registrant_path.read_text()
# Lazy-load flutter_inappwebview_linux via dlopen in my_application.cc so WPE
# WebKit and WPENetworkProcess (~58 MiB PSS) are not loaded until a WebView opens.
lazy_plugins = {"flutter_inappwebview_linux"}
for header in re.findall(r"^#include <([\w/]+\.h)>", registrant, re.MULTILINE):
    plugin = header.split("/")[0]
    if plugin in lazy_plugins:
        continue
    linux = packages[plugin] / "linux"
    include = linux if plugin == "flutter_webrtc" else linux / "include"
    target = work / "include" / header
    target.parent.mkdir(parents=True, exist_ok=True)
    shutil.copyfile(include / header, target)
    if plugin == "flutter_secure_storage_linux":
        # This plugin uses APPLICATION_ID for both the secret schema and account.
        shutil.copytree(linux, work / "secure")
    else:
        shutil.copyfile(lib / f"lib{plugin}_plugin.so", work / "lib" / f"lib{plugin}_plugin.so")
registrant = re.sub(
    r"^#include <flutter_inappwebview_linux/[^>]+>\n",
    "",
    registrant,
    flags=re.MULTILINE,
)
registrant = re.sub(
    r"^\s*g_autoptr\(FlPluginRegistrar\) flutter_inappwebview_linux_registrar =\n"
    r"\s*fl_plugin_registry_get_registrar_for_plugin\([^\n]+\n"
    r"\s*flutter_inappwebview_linux_plugin_register_with_registrar\([^\n]+\n",
    "",
    registrant,
    flags=re.MULTILINE,
)
registrant_path.write_text(registrant)
PY

# Use the same Ubuntu release as the upstream Linux job. Only the temporary
# staging directory is visible to the build container.
podman run --rm -i -v "$work:/work:Z" -w /work \
  docker.io/library/ubuntu:22.04 bash -euo pipefail <<'CONTAINER'
export DEBIAN_FRONTEND=noninteractive
apt-get -o Acquire::ForceIPv4=true -qq update
apt-get -o Acquire::ForceIPv4=true -qq install -y --no-install-recommends \
  g++ pkg-config libgtk-3-dev libsecret-1-dev > /tmp/apt.log || { tail -50 /tmp/apt.log; exit 1; }
flags=(-std=c++17 -O3 -DNDEBUG -I. -Iinclude -Llib '-DAPPLICATION_ID="com.fluxer.oxygen.custom"')
read -ra cflags <<<"$(pkg-config --cflags gtk+-3.0 libsecret-1)"
read -ra libs <<<"$(pkg-config --libs gtk+-3.0 libsecret-1)"
storage=libflutter_secure_storage_linux_plugin.so
g++ "${flags[@]}" "${cflags[@]}" -fPIC -fvisibility=hidden -DFLUTTER_PLUGIN_IMPL \
  -shared secure/flutter_secure_storage_linux_plugin.cc -o "lib/$storage" \
  -Wl,-soname,"$storage" -Wl,-rpath,'$ORIGIN' -lflutter_linux_gtk "${libs[@]}"

# Bind libgcc_s before Flutter's LLVM unwinder, as in linux/runner/CMakeLists.txt.
# Other transitive dependencies (WebKit, mpv, WebRTC) live in the final bundle.
g++ "${flags[@]}" "${cflags[@]}" '-DAPPLICATION_NAME="Fluxer Oxygen Local"' \
  runner/main.cc runner/launcher_badge.cc runner/my_application.cc flutter/generated_plugin_registrant.cc \
  -o fluxer_oxygen -Wl,--push-state,--no-as-needed,-lgcc_s,--pop-state \
  -Wl,-rpath,'$ORIGIN/lib' -Wl,--allow-shlib-undefined \
  lib/*_plugin.so -lflutter_linux_gtk "${libs[@]}" -ldl
CONTAINER

install -C -m 755 "$work/fluxer_oxygen" build/local/
install -C -m 644 "$work/lib/libflutter_secure_storage_linux_plugin.so" build/local/
