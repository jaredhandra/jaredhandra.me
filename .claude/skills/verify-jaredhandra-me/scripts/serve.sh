#!/usr/bin/env bash
# Serve the repo root for verification. Usage: serve.sh start|stop|doctor
set -u
ROOT="$(cd "$(dirname "$0")/../../../.." && pwd)"
PORT="${VERIFY_PORT:-8765}"
PIDF="$ROOT/.verify.pid"
URL="http://127.0.0.1:$PORT"
case "${1:-}" in
  start)
    if [ -f "$PIDF" ] && kill -0 "$(cat "$PIDF")" 2>/dev/null; then echo "already running pid $(cat "$PIDF")"; echo "ready $URL/"; exit 0; fi
    if curl -s -o /dev/null "$URL/"; then echo "port $PORT busy (not ours); set VERIFY_PORT" >&2; exit 1; fi
    python3 -m http.server "$PORT" --bind 127.0.0.1 --directory "$ROOT" >/dev/null 2>&1 &
    echo $! > "$PIDF"
    for _ in $(seq 1 25); do curl -s -o /dev/null "$URL/" && { echo "ready $URL/"; exit 0; }; sleep 0.2; done
    echo "server did not start" >&2; exit 1 ;;
  stop)
    [ -f "$PIDF" ] && kill "$(cat "$PIDF")" 2>/dev/null; rm -f "$PIDF"; echo stopped ;;
  doctor)
    [ -f "$PIDF" ] && kill -0 "$(cat "$PIDF")" 2>/dev/null || { echo "FAIL not running (run start)"; exit 1; }
    bad=0
    for p in / /resume_jared_handra.html /style.css /printroom/tokens.css /printroom/printroom.css /img/face-halftone.png; do
      c=$(curl -s -o /dev/null -w '%{http_code}' "$URL$p"); echo "$c $p"; [ "$c" = 200 ] || bad=1
    done
    [ $bad = 0 ] && echo OK || { echo FAIL; exit 1; } ;;
  *) echo "usage: $0 start|stop|doctor" >&2; exit 2 ;;
esac
