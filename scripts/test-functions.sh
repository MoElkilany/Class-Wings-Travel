#!/usr/bin/env bash
# Run Cloud Functions integration tests against the emulators (demo project).
set -euo pipefail
cd "$(dirname "$0")/.."
source scripts/env.sh
npm --prefix functions run build
firebase emulators:exec --only auth,firestore,functions --project demo-class-wings \
  "npm --prefix functions run test:run"
