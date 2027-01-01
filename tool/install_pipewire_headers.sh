#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LOCK="${ROOT}/fluxer/fluxer_voice/desktop/third-party/sysroot-debs.lock"

fail() {
  echo "::error::$1" >&2
  exit 1
}

read -r _ NAME SHA256 URL < <(grep '^source pipewire-' "${LOCK}") \
  || fail "No PipeWire source is pinned in ${LOCK}."
VERSION="${NAME#pipewire-}"
IFS=. read -r MAJOR MINOR MICRO <<< "${VERSION}"

has_headers() {
  pkg-config --atleast-version="${VERSION}" libpipewire-0.3
}

if has_headers; then
  echo "PipeWire $(pkg-config --modversion libpipewire-0.3) headers are new enough."
  exit 0
fi

LIBDIR="$(pkg-config --variable=libdir libpipewire-0.3)" \
  || fail "Install libpipewire-0.3-dev first."

sudo=()
if [[ "$(id -u)" -ne 0 ]]; then
  sudo=(sudo)
fi

WORK="$(mktemp -d)"
trap 'rm -rf "${WORK}"' EXIT
ARCHIVE="${WORK}/pipewire.tar.gz"
SOURCE="${WORK}/source"
INCLUDE="${WORK}/include"
PIPEWIRE="${INCLUDE}/pipewire-0.3/pipewire"
PKGCONFIG="${WORK}/pkgconfig"
mkdir -p "${SOURCE}" "${PIPEWIRE}" "${INCLUDE}/spa-0.2" "${PKGCONFIG}"

curl --proto '=https' --tlsv1.2 -fsSL --retry 3 -o "${ARCHIVE}" "${URL}"
echo "${SHA256}  ${ARCHIVE}" | sha256sum --check --quiet
tar -xzf "${ARCHIVE}" -C "${SOURCE}" --strip-components=1

cp -R "${SOURCE}/spa/include/spa" "${INCLUDE}/spa-0.2/"
(
  cd "${SOURCE}/src/pipewire"
  find . -name '*.h' ! -name private.h -exec cp --parents -t "${PIPEWIRE}" {} +
)
sed \
  -e "s/@PIPEWIRE_VERSION_MAJOR@/${MAJOR}/g" \
  -e "s/@PIPEWIRE_VERSION_MINOR@/${MINOR}/g" \
  -e "s/@PIPEWIRE_VERSION_MICRO@/${MICRO}/g" \
  -e 's/@PIPEWIRE_API_VERSION@/"0.3"/g' \
  "${SOURCE}/src/pipewire/version.h.in" > "${PIPEWIRE}/version.h"
if grep -q '@[A-Z_]*@' "${PIPEWIRE}/version.h"; then
  fail "Unsubstituted value in pipewire/version.h."
fi

cat > "${PKGCONFIG}/libpipewire-0.3.pc" <<PC
Name: libpipewire
Description: PipeWire Interface
Version: ${VERSION}
Requires: libspa-0.2
Libs: -L${LIBDIR} -lpipewire-0.3
Cflags: -I/usr/local/include/pipewire-0.3 -D_REENTRANT
PC

cat > "${PKGCONFIG}/libspa-0.2.pc" <<PC
Name: libspa
Description: Simple Plugin API
Version: ${VERSION}
Cflags: -I/usr/local/include/spa-0.2 -D_REENTRANT
PC

DESTINATION="/usr/local/lib/$(basename "${LIBDIR}")/pkgconfig"
"${sudo[@]}" mkdir -p /usr/local/include "${DESTINATION}"
"${sudo[@]}" cp -R "${INCLUDE}/." /usr/local/include/
"${sudo[@]}" cp "${PKGCONFIG}/libspa-0.2.pc" "${DESTINATION}/"
"${sudo[@]}" cp "${PKGCONFIG}/libpipewire-0.3.pc" "${DESTINATION}/"

has_headers || fail "pkg-config does not find the PipeWire ${VERSION} headers in ${DESTINATION}."
echo "Installed PipeWire ${VERSION} headers in /usr/local."
