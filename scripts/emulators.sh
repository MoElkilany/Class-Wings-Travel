#!/usr/bin/env bash
# Start the full Firebase Emulator Suite with local data kept between runs.
set -euo pipefail
cd "$(dirname "$0")/.."
source scripts/env.sh
npm --prefix functions run build
mkdir -p .emulator-data
exec firebase emulators:start \
  --import=.emulator-data --export-on-exit=.emulator-data "$@"
