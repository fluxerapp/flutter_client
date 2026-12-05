#!/bin/bash
# Usage: [FORCERE=regex] [HOSTFIRST="soname..."] bundle_libs.sh BUNDLE_DIR OUT_LIST [COMPAT_LIB_DIR]
# The closure follows DT_NEEDED only: host-listed libraries are neither copied nor recursed into.
# COMPAT_LIB_DIR is the preferred source for libraries rebuilt outside the system (the slim libmpv).
# FORCERE: sonames bundled even when they match the host-library list (WPE needs libraries stock desktops lack).
# HOSTFIRST: bundled sonames loaded from the host when it has them, since host plugins linking them need the host's version (jammy libgstgl made WebKit abort on GStreamer 1.24+, and host libcurl, loaded by gst-libav and libproxy, needs libnghttp2 symbols jammy's copy lacks).
# libgcrypt and libgpg-error stay on the host: host libsecret links them, and a bundled older libgpg-error broke Arch's libgcrypt (symbol lookup error, gpgrt_add_post_log_func).
# libz and libasound are host libraries (every target ships them); libssl and libcrypto stay bundled (Fedora 45 and Arch ship OpenSSL 4 only).
set -u
B=$1; OUTLIST=$2; COMPAT=${3:-/nonexistent}; LIB=$B/lib
HOSTRE='^(libc|libm|libdl|libpthread|librt|libutil|libresolv|libnsl|libanl|libnss_[a-z]+|ld-linux.*|libstdc\+\+|libgcc_s|libGL|libEGL|libGLX|libGLdispatch|libOpenGL|libGLESv[12](_CM)?|libgbm|libdrm(_[a-z]+)?|libwayland-(client|cursor|egl|server)|libxkbcommon(-x11)?|libX11|libX11-xcb|libXext|libXrender|libXi|libXfixes|libXcursor|libXrandr|libXdamage|libXcomposite|libXinerama|libXxf86vm|libXau|libXdmcp|libxcb|libxcb-(render|shm|dri2|dri3|glx|present|sync|xfixes|randr|xinput|xkb)|libxshmfence|libgtk-3|libgdk-3|libgdk_pixbuf-2\.0|libglib-2\.0|libgio-2\.0|libgobject-2\.0|libgmodule-2\.0|libgthread-2\.0|libpango(cairo|ft2|xft)?-1\.0|libcairo(-gobject|-script-interpreter)?|libharfbuzz(-gobject|-icu|-subset)?|libatk-1\.0|libatk-bridge-2\.0|libatspi|libfontconfig|libfreetype|libdbus-1|libgst[a-z]*-1\.0|libpulse(-simple|-mainloop-glib)?|libpipewire-0\.3|libsecret-1|libgcrypt|libgpg-error|libudev|libsystemd|libepoxy|libz|libasound)\.so'
is_elf() { [ "$(head -c4 "$1" 2>/dev/null | od -An -c | tr -d ' ')" = '177ELF' ]; }
[ -f "$OUTLIST" ] && while read -r n _; do rm -f "$LIB/$n"; done < "$OUTLIST"
: > "$OUTLIST.raw"
queue=(); while IFS= read -r f; do is_elf "$f" && queue+=("$f"); done < <(find "$B" -type f)
declare -A SEEN
while [ ${#queue[@]} -gt 0 ]; do
  f=${queue[0]}; queue=("${queue[@]:1}")
  [ -n "${SEEN[$f]:-}" ] && continue; SEEN[$f]=1
  ldd_out=$(LD_LIBRARY_PATH=$LIB ldd "$f" 2>/dev/null)
  for name in $(readelf -d "$f" | sed -n 's/.*(NEEDED).*\[\(.*\)\]/\1/p'); do
    [[ "$name" =~ $HOSTRE ]] && ! [[ -n "${FORCERE:-}" && "$name" =~ $FORCERE ]] && continue
    [ -e "$LIB/$name" ] && continue
    path=$(awk -v n="$name" '$1==n && $2=="=>" {print $3; exit}' <<< "$ldd_out")
    [ -n "$path" ] && [ "$path" != "not" ] || path=$(ldconfig -p | awk -v s="$name" '$1==s {print $NF; exit}')
    [ -e "$COMPAT/$name" ] && path=$COMPAT/$name
    [ -n "$path" ] && [ -e "$path" ] || { echo "UNRESOLVED $name needed by $f"; continue; }
    cp -L "$path" "$LIB/$name" && chmod 755 "$LIB/$name" || exit 1
    echo "$name $path" >> "$OUTLIST.raw"
    queue+=("$LIB/$name")
  done
done
# Dangling links (host lacks the soname) are skipped by the loader, which then takes the bundled copy from $ORIGIN.
HOSTRPATH=""
for d in x86_64-linux-gnu:/usr/lib/x86_64-linux-gnu lib64:/usr/lib64 lib:/usr/lib; do
  HOSTRPATH+="\$ORIGIN/hostfirst/${d%%:*}:"
  for name in ${HOSTFIRST:-}; do
    mkdir -p "$LIB/hostfirst/${d%%:*}" && ln -sfn "${d#*:}/$name" "$LIB/hostfirst/${d%%:*}/$name" || exit 1
  done
done
for f in "$LIB"/*.so*; do
  [ "$(basename "$f")" = libapp.so ] && continue
  is_elf "$f" || continue
  # shellcheck disable=SC2016
  rpath='$ORIGIN'
  needed=$(readelf -d "$f" | sed -n 's/.*(NEEDED).*\[\(.*\)\]/\1/p')
  for name in ${HOSTFIRST:-}; do
    grep -qxF "$name" <<< "$needed" && rpath="$HOSTRPATH\$ORIGIN"
  done
  patchelf --set-rpath "$rpath" "$f" || { echo "patchelf failed on $f"; exit 1; }
done
sort "$OUTLIST.raw" > "$OUTLIST"; rm "$OUTLIST.raw"
echo "bundled $(wc -l < "$OUTLIST") libraries"
(cd "$LIB" && while read -r n _; do stat -L -c '%s' "$n"; done < "$OUTLIST" | awk '{s+=$1} END {print "added bytes:", s}')
BAD=0
while IFS= read -r f; do
  is_elf "$f" || continue
  nf=$(env -u LD_LIBRARY_PATH ldd "$f" 2>&1 | grep "not found")
  [ -n "$nf" ] && { echo "NOT FOUND in $f: $nf"; BAD=1; }
done < <(find "$B" -type f)
exit $BAD
