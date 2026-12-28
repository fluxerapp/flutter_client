#!/usr/bin/env bash
set -euo pipefail

case "$(uname -s)" in
  Linux)
    sudo=()
    if [[ "$(id -u)" -ne 0 ]]; then
      sudo=(sudo)
    fi
    "${sudo[@]}" apt-get update
    "${sudo[@]}" apt-get install -y --no-install-recommends \
      clang cmake libasound2-dev libclang-dev libpipewire-0.3-dev make nasm perl pkg-config
    ;;
  Darwin)
    if ! command -v cmake >/dev/null 2>&1; then
      brew install cmake
    fi
    ;;
  MINGW* | MSYS*)
    if [[ ! -x "/c/Program Files/NASM/nasm.exe" ]]; then
      choco install nasm --yes --no-progress
    fi
    ;;
esac
