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
