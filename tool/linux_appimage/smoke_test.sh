#!/bin/bash
# Usage: smoke_test.sh APPIMAGE WORK_DIR SANDBOX_STATUS_RE. Env: OXYGEN_MAIN_EXE.
set -euo pipefail
APPIMAGE=$1
SMOKE=$2
SANDBOX_RE=$3
mkdir -p "$SMOKE/home" "$SMOKE/run"
chmod 700 "$SMOKE/run"
# jammy's weston 9 predates --renderer.
XDG_RUNTIME_DIR="$SMOKE/run" weston --backend=headless-backend.so --use-pixman \
  --width=1280 --height=800 --idle-time=0 --socket=smoke > "$SMOKE/weston.log" 2>&1 &
WESTON_PID=$!
for _ in $(seq 1 100); do
  [ -S "$SMOKE/run/smoke" ] && break
  sleep 0.1
done
if [ ! -S "$SMOKE/run/smoke" ]; then
  cat "$SMOKE/weston.log"
  echo "::error::Headless weston did not start."
  exit 1
fi
# Job containers have no /dev/fuse, so the runtime extracts instead of mounting.
APPIMAGE_EXTRACT_AND_RUN=1 HOME="$SMOKE/home" XDG_RUNTIME_DIR="$SMOKE/run" WAYLAND_DISPLAY=smoke \
  dbus-run-session -- "$APPIMAGE" > "$SMOKE/app.log" 2>&1 &
APP_PID=$!
EXPECTED=('startup\.first_frame=' '\[AppStartup\] Completed' "\\[WebView\\] Sandbox probe: ($SANDBOX_RE)\\b")
seen_all() {
  for pattern in "${EXPECTED[@]}"; do
    grep -qE "$pattern" "$SMOKE/app.log" || return 1
  done
}
for _ in $(seq 1 600); do
  seen_all && break
  kill -0 "$APP_PID" 2>/dev/null || break
  sleep 0.1
done
ALIVE=no
kill -0 "$APP_PID" 2>/dev/null && ALIVE=yes
pkill -TERM -x "$OXYGEN_MAIN_EXE" || true
for _ in $(seq 1 100); do
  kill -0 "$APP_PID" 2>/dev/null || break
  sleep 0.1
done
pkill -KILL -x "$OXYGEN_MAIN_EXE" || true
set +e
wait "$APP_PID"
STATUS=$?
set -e
kill "$WESTON_PID" 2>/dev/null || true
grep -E 'first_frame|\[AppStartup\]|\[WebView\] Sandbox probe:|\[Oxygen\]' "$SMOKE/app.log" || true
FAILURES=""
for pattern in "${EXPECTED[@]}"; do
  grep -qE "$pattern" "$SMOKE/app.log" || FAILURES+="missing '$pattern'; "
done
[ "$ALIVE" = yes ] || FAILURES+="exited before the checks (status $STATUS); "
# The AppImage runtime reports any death by signal as 127, so a crash or the KILL above lands there.
case $STATUS in 0 | 143) ;; *) FAILURES+="exit status $STATUS after SIGTERM, expected 0 or 143; " ;; esac
CRASHES="$(grep -E 'Unable to spawn|Failed to fully launch dbus-proxy|bwrap:|Aborted|Segmentation|symbol lookup|error while loading shared libraries|cannot open shared object' "$SMOKE/app.log" || true)"
[ -z "$CRASHES" ] || FAILURES+="crash strings: $CRASHES; "
if [ -n "$FAILURES" ]; then
  tail -n 80 "$SMOKE/app.log"
  echo "::error::Smoke test failed: $FAILURES"
  exit 1
fi
echo "Reached first frame, startup completed and the sandbox probe matched '$SANDBOX_RE'; exit status after SIGTERM: $STATUS"
