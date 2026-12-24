#!/usr/bin/env bash
# Build an independent Flatpak using the native dependencies and assets of
# the installed Oxygen Canary. No files in the original deployment are edited.
set -euo pipefail
cd "$(dirname "$0")/../.."
root=$PWD
export FLUTTER_ROOT=${FLUTTER_ROOT:-"$HOME/.cache/oxygen-dev/flutter"}
export PATH="$FLUTTER_ROOT/bin:$PATH" FLUTTER_SUPPRESS_ANALYTICS=true
id=com.fluxer.oxygen.custom
base=com.fluxer.oxygen.canary
source_dir="$(flatpak info --user --show-location "$base")"
engine="$FLUTTER_ROOT/bin/cache/artifacts/engine/linux-x64-release"
if ! cmp -s "$engine/libflutter_linux_gtk.so" "$source_dir/files/oxygen/lib/libflutter_linux_gtk.so"; then
  echo "The local Flutter engine must match the installed Oxygen Canary." >&2
  exit 1
fi
if [[ $(flatpak info --user --show-commit "$base") != 75cdc8af7b7fc462fdf036bea2171cadfac58ebc4ebbbb480fd10c74356bc06c ]]; then
  echo "Verify the new Canary assets and plugin versions before updating this build recipe." >&2
  exit 1
fi
test "$(cat .dart_tool/fluxer_build_profile)" = oss
out="$root/build/local"
mkdir -p "$out"
if [[ ! -x "$out/fluxer_oxygen" || ! -f "$out/libflutter_secure_storage_linux_plugin.so" || linux/runner/my_application.cc -nt "$out/fluxer_oxygen" || tool/linux_flatpak/build_local_runner.sh -nt "$out/fluxer_oxygen" ]]; then
  bash tool/linux_flatpak/build_local_runner.sh
fi
if [[ ! -f "$out/libfluxer_voice_plugin.so" || packages/fluxer_voice/native/src/noise_filter.cc -nt "$out/libfluxer_voice_plugin.so" ]]; then
  bash tool/linux_flatpak/build_local_voice_plugin.sh
fi
if [[ ! -f "$out/libflutter_webrtc_plugin.so" || tool/linux_flatpak/build_local_webrtc_plugin.sh -nt "$out/libflutter_webrtc_plugin.so" ]]; then
  bash tool/linux_flatpak/build_local_webrtc_plugin.sh
fi

# The checkout already contains the generated localizations and Riverpod files.
# Assemble in a separate tree to avoid regenerating all 41 locales and to keep
# the rest of the Flutter project's caches intact.
work=$(mktemp -d "$out/pack.XXXXXXXX")
trap 'rm -rf -- "$work"' EXIT
mkdir -p "$work/project/.dart_tool"
for entry in lib packages assets dart_sdk pubspec.yaml pubspec.lock .metadata; do
  ln -s "$root/$entry" "$work/project/$entry"
done
cp .dart_tool/{package_config.json,package_graph.json} "$work/project/.dart_tool/"
define_args=()
for setting in \
  APP_ENVIRONMENT=canary \
  OXYGEN_LOCAL_LINUX=true \
  OBSERVABILITY_REPORTING=false \
  "BUILD_TIMESTAMP=$(date -u +%Y-%m-%dT%H:%M:%SZ)"; do
  define_args+=("--dart-define=$(printf '%s' "$setting" | base64 -w0)")
done
(
  cd "$work/project"
  flutter assemble --output=artifacts -dTargetPlatform=linux-x64 \
    -dBuildMode=release -dTargetFile=lib/main.dart \
    "${define_args[@]}" \
    kernel_snapshot_program
  dill=".dart_tool/flutter_build/$(cat artifacts/.last_build_id)/app.dill"
  test -s "$dill"
  "$engine/gen_snapshot" --deterministic --snapshot_kind=app-aot-elf \
    --elf="$work/libapp.so" --strip "$dill"
  # Guard against Flutter CLI dart-define regressions silently falling back to stable.
  strings "$work/libapp.so" > "$work/libapp.strings"
  grep -Fq "$id" "$work/libapp.strings"
  grep -Fq 'Fluxer Oxygen Local' "$work/libapp.strings"
)

app="$work/app"
files="$app/files"
mkdir -p "$files"/{bin,share/applications,share/icons/hicolor/512x512/apps,share/metainfo}
cp -a --reflink=auto "$source_dir/files/oxygen" "$files/"
install -m755 "$out/fluxer_oxygen" "$files/oxygen/"
install -m644 "$work/libapp.so" "$out/libflutter_secure_storage_linux_plugin.so" "$out/libfluxer_voice_plugin.so" "$out/libflutter_webrtc_plugin.so" "$files/oxygen/lib/"
ln -s ../oxygen/fluxer_oxygen "$files/bin/fluxer_oxygen"
sed "s/^name=$base$/name=$id/" "$source_dir/metadata" > "$app/metadata"
# Cap glibc malloc arenas to prevent 90+ WebRTC/Flutter threads from holding
# dozens of fragmented 64 MiB arenas in RSS.
printf 'MALLOC_ARENA_MAX=2\n' >> "$app/metadata"
# Leave the user's fluxer:// protocol handler untouched.
sed -e "s/@APPLICATION_ID@/$id/g" -e 's/@APPLICATION_NAME@/Fluxer Oxygen Local/g' \
    -e '/^MimeType=/d' -e 's/ %u$//' linux/runner/resources/application.desktop.in > "$files/share/applications/$id.desktop"
rm "$files/oxygen/data/$base.desktop"
cp "$files/share/applications/$id.desktop" "$files/oxygen/data/"
cp "$files/oxygen/data/app_icon.png" "$files/share/icons/hicolor/512x512/apps/$id.png"
version="$(sed -n 's/^version: \([^+]*\).*/\1/p' pubspec.yaml)-local.$(date -u +%Y%m%d%H%M)"
cat > "$files/share/metainfo/$id.metainfo.xml" <<META
<?xml version="1.0" encoding="UTF-8"?>
<component type="desktop-application">
  <id>$id</id>
  <launchable type="desktop-id">$id.desktop</launchable>
  <name>Fluxer Oxygen Local</name>
  <summary>Local build with voice and Wayland screen sharing changes</summary>
  <summary xml:lang="pt_BR">Versão local com ajustes nas chamadas e no compartilhamento de tela no Wayland</summary>
  <metadata_license>CC0-1.0</metadata_license>
  <project_license>AGPL-3.0-or-later</project_license>
  <icon type="stock">$id</icon>
  <description><p>Personal build of the open-source Fluxer Oxygen client for Linux.</p></description>
  <releases><release version="$version" date="$(date -u +%F)"/></releases>
</component>
META
desktop-file-validate "$files/share/applications/$id.desktop"
flatpak build-finish "$app"
flatpak build-export --subject="Oxygen Local $version" "$work/repo" "$app" stable
flatpak build-bundle "$work/repo" "$work/Oxygen-Local.flatpak" "$id" stable
mv "$work/Oxygen-Local.flatpak" "$out/Oxygen-Local.flatpak"
echo "$out/Oxygen-Local.flatpak"
