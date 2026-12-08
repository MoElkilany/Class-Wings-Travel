#!/usr/bin/env bash
# Source this (or let the other scripts do it) to make sure the Firebase
# emulators find a Java runtime. Falls back to Android Studio's bundled JDK.
if ! /usr/libexec/java_home >/dev/null 2>&1 && [ -z "${JAVA_HOME:-}" ]; then
  AS_JDK="/Applications/Android Studio.app/Contents/jbr/Contents/Home"
  if [ -x "$AS_JDK/bin/java" ]; then
    export JAVA_HOME="$AS_JDK"
    export PATH="$JAVA_HOME/bin:$PATH"
  else
    echo "No Java found. Install JDK 21+ (e.g. 'brew install openjdk@21')." >&2
  fi
fi

# PORT_OFFSET=N (any script): run a second emulator suite next to another one
# (e.g. from a git worktree). Writes .firebase.offset.json with every port
# shifted and fills EMULATOR_CONFIG; use it as
#   firebase ... ${EMULATOR_CONFIG[@]+"${EMULATOR_CONFIG[@]}"}
# (that spelling survives `set -u` on macOS bash 3.2). Use 20, not 10:
# Chrome blocks the hosting port 5060.
EMULATOR_CONFIG=()
if [ -n "${PORT_OFFSET:-}" ]; then
  node -e '
    const fs = require("fs");
    const c = JSON.parse(fs.readFileSync("firebase.json", "utf8"));
    const off = Number(process.argv[1]);
    for (const e of Object.values(c.emulators)) if (e && e.port) e.port += off;
    c.emulators.hub = { port: 4400 + off };
    c.emulators.logging = { port: 4500 + off };
    c.emulators.eventarc = { port: 9299 + off };
    c.emulators.tasks = { port: 9499 + off };
    c.emulators.firestore.websocketPort = 9150 + off;
    fs.writeFileSync(".firebase.offset.json", JSON.stringify(c, null, 2));
  ' "$PORT_OFFSET"
  EMULATOR_CONFIG=(--config .firebase.offset.json)
fi
