#!/usr/bin/env bash
# Run the Firestore + Storage security rules tests against the emulators.
set -euo pipefail
cd "$(dirname "$0")/.."
source scripts/env.sh
[ -d tests/rules/node_modules ] || npm --prefix tests/rules install
firebase emulators:exec ${EMULATOR_CONFIG[@]+"${EMULATOR_CONFIG[@]}"} --only firestore,storage --project demo-class-wings \
  "npm --prefix tests/rules run test:run"
