#!/usr/bin/env bash
set -euo pipefail

shim="$RUNNER_TEMP/unzip-shim"
mkdir -p "$shim"
cat > "$shim/unzip" <<'SHIM'
#!/usr/bin/env bash
set -eu
if [ "$#" -ne 5 ] || [ "$1 $2 $4" != "-q -o -d" ]; then
  echo "unzip shim only supports: unzip -q -o <archive> -d <directory>" >&2
  exit 2
fi
exec "$(cygpath --sysdir)/tar.exe" -xf "$3" -C "$5"
SHIM
chmod +x "$shim/unzip"
printf '%s\\unzip-shim\n' "$RUNNER_TEMP" >> "$GITHUB_PATH"
