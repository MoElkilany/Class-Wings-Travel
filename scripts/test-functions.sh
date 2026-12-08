#!/usr/bin/env bash
# Run Cloud Functions integration tests against the emulators (demo project).
set -euo pipefail
cd "$(dirname "$0")/.."
source scripts/env.sh
npm --prefix functions run build
# emulators:exec does not export the functions host; the callable tests need it.
export FUNCTIONS_EMULATOR_HOST="127.0.0.1:$((5001 + ${PORT_OFFSET:-0}))"
firebase emulators:exec ${EMULATOR_CONFIG[@]+"${EMULATOR_CONFIG[@]}"} --only auth,firestore,functions --project demo-class-wings \
  "npm --prefix functions run test:run"
