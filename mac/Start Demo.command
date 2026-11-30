#!/bin/bash
# Double-click on a Mac to run the Lunar Sleep-Shift app and open it in your browser.
# Keep this window open while you use the app; close it (or press Ctrl+C) to stop.

cd "$(dirname "$0")/.." || exit 1
PORT="${LSST_PORT:-8642}"
URL="http://127.0.0.1:$PORT"

say_and_wait() { echo; echo "$1"; echo; read -r -p "Press Return to close this window." _; exit 1; }

if ! command -v python3 >/dev/null 2>&1; then
  say_and_wait "Python 3 isn't installed. Run 'xcode-select --install' in Terminal, then double-click this again."
fi
if ! python3 -c 'import sys; sys.exit(0 if sys.version_info >= (3, 9) else 1)'; then
  say_and_wait "This needs Python 3.9 or newer; you have $(python3 --version 2>&1)."
fi

open_url() { if command -v open >/dev/null 2>&1; then open "$1"; else echo "Open $1 in your browser."; fi; }
running() { curl -s -m 1 "$URL/api/health" >/dev/null 2>&1; }

if running; then
  echo "The app is already running."
  open_url "$URL"
  exit 0
fi

echo "Building the app..."
python3 web/build.py || say_and_wait "The build failed. Copy the message above to the team chat."

echo "Starting the data service on $URL ..."
(cd service && exec python3 -m lsst_service) &
SERVICE=$!
trap 'kill "$SERVICE" 2>/dev/null; echo; echo "Stopped."' EXIT
trap 'exit 0' INT TERM HUP

for _ in $(seq 1 50); do
  running && break
  kill -0 "$SERVICE" 2>/dev/null || say_and_wait "The service stopped while starting (is port $PORT already in use?)."
  sleep 0.2
done
running || say_and_wait "The service didn't answer on $URL."

open_url "$URL"
[ -f cad/out/viewer.html ] && echo "3D model: open cad/out/viewer.html in the same browser window."
echo
echo "Running. Keep this window open during the demo. Close it or press Ctrl+C to stop."
wait "$SERVICE"
