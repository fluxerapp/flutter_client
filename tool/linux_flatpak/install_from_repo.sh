#!/bin/bash
set -euo pipefail
REPO_ARCHIVE=$1
REPO_DIR=$(mktemp -d)
zstd -dc "$REPO_ARCHIVE" | tar -xf - -C "$REPO_DIR"
flatpak remote-add --if-not-exists --no-gpg-verify oxygen-ci "file://$REPO_DIR/repo"
flatpak remote-ls oxygen-ci
flatpak install -y --noninteractive oxygen-ci com.fluxer.oxygen.canary//stable
