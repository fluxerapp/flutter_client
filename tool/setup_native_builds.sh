#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

case "$(uname -s)" in
  Linux)
    sudo=()
    if [[ "$(id -u)" -ne 0 ]]; then
      sudo=(sudo)
    fi
    "${sudo[@]}" apt-get update
    "${sudo[@]}" apt-get install -y --no-install-recommends \
      clang cmake curl libasound2-dev libclang-dev libdrm-dev libpipewire-0.3-dev \
      libva-dev make nasm perl pkg-config xz-utils
    bash "${ROOT}/tool/install_pipewire_headers.sh"
    ;;
  Darwin)
    for tool in cmake nasm; do
      if ! command -v "$tool" >/dev/null 2>&1; then
        brew install "$tool"
      fi
    done
    ;;
  MINGW* | MSYS*)
    if [[ ! -x "/c/Program Files/NASM/nasm.exe" ]]; then
      choco install nasm --yes --no-progress
    fi
    ;;
esac

if ! command -v rustup >/dev/null 2>&1; then
  curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs \
    | sh -s -- -y --profile minimal --default-toolchain none
  export PATH="$HOME/.cargo/bin:$PATH"
  if [[ -n "${GITHUB_PATH:-}" ]]; then
    echo "$HOME/.cargo/bin" >> "$GITHUB_PATH"
  fi
fi

bash "${ROOT}/tool/install_rust_toolchain.sh" "${ROOT}/fluxer" "$@"
flutter config --enable-native-assets
