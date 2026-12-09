#!/usr/bin/env bash
# Prepares a real Firebase project for this repo (M10). Safe to re-run.
#
#   ./scripts/firebase-project-setup.sh <project-id> <alias>
#   e.g. ./scripts/firebase-project-setup.sh class-wings-staging staging
#
# It:
#   1. adds <alias> and the hosting targets (dashboard = <project-id>,
#      family = <project-id>-family) to .firebaserc,
#   2. creates the (default) Firestore database in europe-west1 if missing,
#   3. creates the family hosting site if missing,
#   4. registers the Android, iOS and web apps if missing,
#   5. for any alias other than "production", writes
#      apps/mobile/lib/firebase_options_<alias>.dart and
#      apps/dashboard/lib/firebase_options_<alias>.dart (builds pick them with
#      --dart-define=FIREBASE_ENV=<alias>).
#
# Do these in the console first (the CLI can't): upgrade to Blaze, open
# Storage once ("Get started", same region), enable Authentication →
# Email/Password. See docs/release/RELEASE.md.
set -euo pipefail
cd "$(dirname "$0")/.."

PROJECT="${1:?usage: $0 <project-id> <alias>}"
ALIAS="${2:?usage: $0 <project-id> <alias>}"
FAMILY_SITE="${PROJECT}-family"
REGION="europe-west1"
BUNDLE="com.classwings.travel"
fb() { firebase "$@" --project "$PROJECT"; }

echo "→ .firebaserc: alias '$ALIAS' and hosting targets"
node -e '
  const fs = require("fs");
  const [project, alias, family] = process.argv.slice(1);
  const rc = JSON.parse(fs.readFileSync(".firebaserc", "utf8"));
  rc.projects[alias] = project;
  rc.targets = rc.targets || {};
  rc.targets[project] = { hosting: { dashboard: [project], family: [family] } };
  fs.writeFileSync(".firebaserc", JSON.stringify(rc, null, 2) + "\n");
' "$PROJECT" "$ALIAS" "$FAMILY_SITE"

echo "→ Firestore (default) database in $REGION"
if fb firestore:databases:list 2>/dev/null | grep -q "(default)"; then
  echo "  exists"
else
  fb firestore:databases:create "(default)" --location "$REGION"
fi

echo "→ Hosting site $FAMILY_SITE"
if fb hosting:sites:list 2>/dev/null | grep -q "$FAMILY_SITE"; then
  echo "  exists"
else
  fb hosting:sites:create "$FAMILY_SITE"
fi

echo "→ Apps"
APPS_JSON="$(fb apps:list --json)"
has_app() { node -e 'const r=JSON.parse(process.argv[1]).result||[];process.exit(r.some(a=>a.platform===process.argv[2])?0:1)' "$APPS_JSON" "$1"; }
has_app ANDROID || fb apps:create ANDROID "class_wings_mobile (android)" --package-name "$BUNDLE"
has_app IOS || fb apps:create IOS "class_wings_mobile (ios)" --bundle-id "$BUNDLE"
has_app WEB || fb apps:create WEB "class_wings_dashboard (web)"

if [ "$ALIAS" = "production" ]; then
  echo "Done (production keeps the existing firebase_options.dart files)."
  exit 0
fi

echo "→ firebase_options_${ALIAS}.dart for mobile and dashboard"
APPS_JSON="$(fb apps:list --json)"
app_id() { node -e 'const r=JSON.parse(process.argv[1]).result||[];const a=r.find(a=>a.platform===process.argv[2]);process.stdout.write(a?a.appId:"")' "$APPS_JSON" "$1"; }
ANDROID_CFG="$(fb apps:sdkconfig ANDROID "$(app_id ANDROID)" --json)"
IOS_CFG="$(fb apps:sdkconfig IOS "$(app_id IOS)" --json)"
WEB_CFG="$(fb apps:sdkconfig WEB "$(app_id WEB)" --json)"
node scripts/write-firebase-options.mjs "$ALIAS" "$ANDROID_CFG" "$IOS_CFG" "$WEB_CFG"
echo "Done. Deploy with: firebase deploy -P $ALIAS"
