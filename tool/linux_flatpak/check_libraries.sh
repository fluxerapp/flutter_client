#!/bin/bash
set -euo pipefail
RTLD=/usr/lib/x86_64-linux-gnu/ld-linux-x86-64.so.2
MISSING=""
n=0
while IFS= read -r f; do
  [ "$(head -c4 "$f" | od -An -c | tr -d ' ')" = '177ELF' ] || continue
  n=$((n + 1))
  nf="$("$RTLD" --list "$f" 2>&1 | grep 'not found' || true)"
  [ -z "$nf" ] || MISSING+="${f#/app/oxygen/}: $nf"$'\n'
done < <(find /app/oxygen -type f)
if [ -n "$MISSING" ]; then
  printf '%s' "$MISSING"
  echo "::error::Libraries missing inside the Flatpak sandbox."
  exit 1
fi
echo "The runtime and bundle resolved every library of $n ELF files."
