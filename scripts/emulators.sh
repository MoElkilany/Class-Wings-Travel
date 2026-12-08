#!/usr/bin/env bash
# Start the full Firebase Emulator Suite with local data kept between runs.
#
# PORT_OFFSET=20 ./scripts/emulators.sh runs a second suite next to another
# one (e.g. from another git worktree) with every port shifted by 20 (not 10: Chrome blocks hosting port 5060). Point
# the apps at it with --dart-define=EMULATOR_PORT_OFFSET=20, and the seed
# script with FIRESTORE_EMULATOR_HOST / FIREBASE_AUTH_EMULATOR_HOST.
set -euo pipefail
cd "$(dirname "$0")/.."
source scripts/env.sh
npm --prefix functions run build
mkdir -p .emulator-data

config=()
if [ -n "${PORT_OFFSET:-}" ]; then
  # Same config, shifted ports (written next to firebase.json so relative paths work).
  node -e '
    const c = JSON.parse(require("fs").readFileSync("firebase.json", "utf8"));
    const off = Number(process.argv[1]);
    for (const e of Object.values(c.emulators)) if (e && e.port) e.port += off;
    c.emulators.hub = { port: 4400 + off };
    c.emulators.logging = { port: 4500 + off };
    c.emulators.eventarc = { port: 9299 + off };
    c.emulators.tasks = { port: 9499 + off };
    c.emulators.firestore.websocketPort = 9150 + off;
    require("fs").writeFileSync(".firebase.offset.json", JSON.stringify(c, null, 2));
  ' "$PORT_OFFSET"
  config=(--config .firebase.offset.json)
fi

exec firebase emulators:start "${config[@]}" \
  --import=.emulator-data --export-on-exit=.emulator-data "$@"
