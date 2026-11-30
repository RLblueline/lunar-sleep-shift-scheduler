#!/bin/bash
# Double-click on a Mac to start the next demo from the fresh sample mission.
# Moves the saved data to the Trash (so you can get it back), it doesn't delete it.

cd "$(dirname "$0")/.." || exit 1

if curl -s -m 1 "http://127.0.0.1:${LSST_PORT:-8642}/api/health" >/dev/null 2>&1; then
  echo "The app is still running. Close the Start Demo window first, then run this again."
elif [ -d data ]; then
  dest="$HOME/.Trash/lunar-sleep-shift-data-$(date +%Y%m%d-%H%M%S)"
  mv data "$dest" && echo "Moved the old demo data to the Trash. The next start uses the fresh sample mission."
else
  echo "Nothing to reset: the next start already uses the fresh sample mission."
fi
echo
read -r -p "Press Return to close this window." _
