#!/usr/bin/env bash
set -euo pipefail

MAX_ATTEMPTS=5

dir="$1"
shift

install() {
  cd "${dir}" && rustup toolchain install || return 1
  (($# == 0)) || rustup target add "$@"
}

for ((attempt = 1; attempt <= MAX_ATTEMPTS; attempt++)); do
  if (install "$@"); then
    exit 0
  fi
  if ((attempt < MAX_ATTEMPTS)); then
    sleep $((attempt * 15))
  fi
done
echo "::error::Could not install the Rust toolchain pinned in ${dir}/rust-toolchain.toml." >&2
exit 1
