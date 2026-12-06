#!/bin/bash
# Usage: bundle_checks.sh BUNDLE_DIR REPORT_FILE BUNDLED_LIBS. Exits 1 if any check fails.
set -u
B=$1
R=$2
LIST=$3
LIB=$B/lib
L=$B/licenses
BAD=0
: > "$R"
note() { echo "$*" | tee -a "$R"; }
fail() { note "FAIL: $*"; BAD=1; }
result() { if [ "$1" -eq 0 ]; then note "ok: $2"; else fail "$2"; fi; }
is_elf() { [ "$(head -c4 "$1" 2>/dev/null | od -An -c | tr -d ' ')" = '177ELF' ]; }
elfs() { find "$B" -type f | while IFS= read -r f; do is_elf "$f" && echo "$f"; done; }

readelf -d "$LIB/libmedia_kit_video_plugin.so" | grep -q 'NEEDED.*libmpv\.so\.2'
result $? "media_kit_video plugin NEEDs libmpv.so.2"
if [ -e "$LIB/libmpv.so.1" ]; then fail "libmpv.so.1 present in the bundle"; else note "ok: no libmpv.so.1 in the bundle"; fi
! readelf -d "$LIB/libmpv.so.2" | grep NEEDED | grep -qE 'libarchive|libbluray|libSDL2|libcaca|libpipewire|liblua|libmujs|libjack|libva'
result $? "libmpv.so.2 closure is slim ($(readelf -d "$LIB/libmpv.so.2" | grep -c NEEDED) NEEDED entries)"
strings "$LIB/libmpv.so.2" | grep -qm1 '0\.42\.0'
result $? "libmpv.so.2 reports 0.42.0"
nm -D --undefined-only "$LIB/libflutter_inappwebview_linux_plugin.so" | grep -q wpe_display_headless_new
result $? "web view plugin imports wpe_display_headless_new"

n=0
while IFS= read -r f; do
  n=$((n + 1))
  nf=$(env -u LD_LIBRARY_PATH ldd "$f" 2>&1 | grep "not found")
  [ -z "$nf" ] || fail "ldd not found in ${f#"$B"/}: $nf"
done < <(elfs)
note "ldd checked $n ELF files"

# Ubuntu 22.04 floors: glibc 2.35 and libstdc++6 12.3.0 (jammy-updates).
for floor in GLIBC_2.35 GLIBCXX_3.4.30 CXXABI_1.3.13; do
  p=${floor%%_*}
  max=$(elfs | while IFS= read -r f; do objdump -T "$f" 2>/dev/null; done | grep -o "${p}_[0-9.]*" | sort -uV | tail -1)
  note "$p max: $max"
  if [ -z "$max" ]; then
    fail "no $p version found"
  elif [ "$(printf '%s\n' "$max" "$floor" | sort -V | tail -1)" != "$floor" ]; then
    fail "$max is above the ubuntu 22.04 floor $floor"
  fi
done
note "NEEDED libpipewire in: $(elfs | while IFS= read -r f; do readelf -d "$f" 2>/dev/null | grep -q 'NEEDED.*libpipewire' && echo "${f#"$B"/}"; done | tr '\n' ' ')"

present() { local m; m=$(compgen -G "$1" | head -1); [ -n "$m" ] && [ -s "$m" ]; }
for f in README.txt common-licenses/LGPL-2 common-licenses/LGPL-2.1 common-licenses/LGPL-3 common-licenses/GPL-3 \
  wpewebkit/build.sh wpewebkit/relocatable.patch wpewebkit/Source/WebCore/LICENSE-LGPL-2.1 \
  wpewebkit/Source/WebCore/LICENSE-APPLE wpewebkit/Source/JavaScriptCore/COPYING.LIB \
  libmpv/build.sh libmpv/checksums.txt libmpv/mpv_configure.txt libmpv/ffmpeg_configure.txt \
  'libmpv/licenses/mpv-*/LICENSE.LGPL' 'libmpv/licenses/ffmpeg-*/COPYING.LGPLv3' 'libmpv/licenses/ffmpeg-*/LICENSE.md' \
  'libmpv/licenses/libplacebo/LICENSE' 'libmpv/licenses/dav1d/COPYING' 'libmpv/licenses/libxml2-*/Copyright'; do
  present "$L/$f" || fail "licenses/$f is missing"
done
for f in linux-wpewebkit.txt linux-libmpv.txt linux-ubuntu.txt; do
  present "$B/data/flutter_assets/assets/licenses/$f" || fail "in-app notice assets/licenses/$f is missing"
done
while read -r name path; do
  case $path in /opt/*) continue ;; esac
  grep -q "^lib/$name " "$L/ubuntu/packages.txt" || fail "licenses/ubuntu/packages.txt does not list lib/$name"
done < "$LIST"
grep -q '^lib/gstreamer-1.0/libgstopusparse.so ' "$L/ubuntu/packages.txt" \
  || fail "licenses/ubuntu/packages.txt does not list lib/gstreamer-1.0/libgstopusparse.so"
while read -r file pkg _; do
  [ -s "$L/ubuntu/$pkg/copyright" ] || fail "licenses/ubuntu/$pkg/copyright is missing ($file)"
done < "$L/ubuntu/packages.txt"
unreadable=$(find "$L" ! -perm -a=r | head -3)
[ -z "$unreadable" ] || fail "not readable by every user: $unreadable"
note "licenses: $(find "$L" -type f | wc -l) files, $(wc -l < "$L/ubuntu/packages.txt") Ubuntu library entries"
exit $BAD
