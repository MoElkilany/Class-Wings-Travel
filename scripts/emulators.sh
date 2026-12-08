#!/usr/bin/env bash
# Start the full Firebase Emulator Suite with local data kept between runs.
#
# PORT_OFFSET=20 ./scripts/emulators.sh runs a second suite next to another
# one (see scripts/env.sh). Point the apps at it with
# --dart-define=EMULATOR_PORT_OFFSET=20, and the seed script with
# FIRESTORE_EMULATOR_HOST / FIREBASE_AUTH_EMULATOR_HOST.
set -euo pipefail
cd "$(dirname "$0")/.."
source scripts/env.sh
npm --prefix functions run build
mkdir -p .emulator-data

exec firebase emulators:start ${EMULATOR_CONFIG[@]+"${EMULATOR_CONFIG[@]}"} \
  --import=.emulator-data --export-on-exit=.emulator-data "$@"
