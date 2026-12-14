#!/usr/bin/env bash
if [ -z "${BASH_VERSION:-}" ]; then
  exec bash "$0" "$@"
fi
case ":${SHELLOPTS:-}:" in
  *:posix:*)
    exec bash "$0" "$@"
    ;;
esac
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${ROOT}"

TSX_VERSION="4.23.15"
FLUXER_DIR="${ROOT}/fluxer"
OUT="lib/core/generated/limit_defaults.dart"

die() {
  echo "$*" >&2
  exit 1
}

check=false
case "${1:-}" in
  "") ;;
  --check) check=true ;;
  *)
    echo "usage: $0 [--check]" >&2
    exit 64
    ;;
esac

[[ -f "${FLUXER_DIR}/fluxer_common/js/fluxer-limits/package.json" ]] \
  || die "fluxer/fluxer_common/js/fluxer-limits is missing; run: git submodule update --init fluxer"
command -v npx >/dev/null 2>&1 || die "npx is required; install Node.js"

tmp="$(mktemp -d)"
trap 'rm -rf "${tmp}"' EXIT

cat > "${tmp}/tsconfig.json" <<JSON
{
  "compilerOptions": {
    "paths": {
      "@fluxer/constants/*": ["${FLUXER_DIR}/fluxer_common/js/fluxer-constants/*"],
      "@fluxer/limits/*": ["${FLUXER_DIR}/fluxer_common/js/fluxer-limits/*"]
    }
  }
}
JSON

npx --yes "tsx@${TSX_VERSION}" --tsconfig "${tmp}/tsconfig.json" tool/generate_limit_defaults.ts > "${tmp}/limit_defaults.dart"
dart format "${tmp}/limit_defaults.dart" >/dev/null

if [[ "${check}" == false ]]; then
  mkdir -p "$(dirname "${OUT}")"
  cp "${tmp}/limit_defaults.dart" "${OUT}"
  exit 0
fi

status=0
diff -u "${OUT}" "${tmp}/limit_defaults.dart" || status=$?
case "${status}" in
  0) echo "Generated limit defaults are up to date." ;;
  1) die "${OUT} is out of date with fluxer/fluxer_common/js/fluxer-limits; run: bash tool/generate_limit_defaults.sh" ;;
  *) die "diff failed with exit code ${status}" ;;
esac
