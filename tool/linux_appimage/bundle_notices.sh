#!/bin/bash
# Usage: bundle_notices.sh BUNDLE_DIR BUNDLED_LIBS WPE_PREFIX MPV_PREFIX
# Writes BUNDLE_DIR/licenses: license texts and corresponding-source information for every
# native library the bundle carries. Run after bundle_wpe.sh and bundle_libs.sh.
set -euo pipefail
HERE=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
B=$1; LIST=$2; WPE=$3; MPV=$4
D=$B/licenses
mkdir -p "$D/ubuntu"
rm -rf "$D/wpewebkit" "$D/libmpv" "$D/common-licenses"
cp "$HERE/licenses_README.txt" "$D/README.txt"
# Debian copyright files refer to these texts instead of including them.
cp -R /usr/share/common-licenses "$D/"
cp -R "$WPE/share/doc/wpewebkit" "$D/wpewebkit"
cp -R "$MPV/share/libmpv-slim" "$D/libmpv"

owner() {
  local real candidate
  real=$(readlink -f "$1")
  for candidate in "$1" "$real" "${real#/usr}" "/usr$real"; do
    dpkg -S "$candidate" 2>/dev/null | sed -n '1s/:.*//p' | grep . && return
  done
  return 1
}
while read -r name path; do
  case $path in "$WPE"/* | "$MPV"/*) continue ;; esac
  pkg=$(owner "$path") || { echo "no package owns $path ($name)"; exit 1; }
  mkdir -p "$D/ubuntu/$pkg"
  cp -L "/usr/share/doc/$pkg/copyright" "$D/ubuntu/$pkg/copyright"
  echo "lib/$name $pkg $(dpkg-query -W -f='${source:Package} ${source:Version}' "$pkg")" >> "$D/ubuntu/packages.txt"
done < "$LIST"
sort -u -o "$D/ubuntu/packages.txt" "$D/ubuntu/packages.txt"
# The FFmpeg tarball's top directory is mode 700, and cp --parents keeps it.
chmod -R a+rX "$D"
find "$D" -type f | wc -l
