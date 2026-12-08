#!/usr/bin/env bash
# Load demo data into the RUNNING emulators (start them with ./scripts/emulators.sh).
# Clears emulator Firestore + Auth first, so it is safe to re-run.
set -euo pipefail
cd "$(dirname "$0")/.."
[ -d scripts/seed/node_modules ] || npm --prefix scripts/seed install --no-fund --no-audit
npm --prefix scripts/seed run --silent seed
