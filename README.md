# Class Wings Travel

Umrah agency system: Flutter mobile app (guest / pilgrim / supervisor), Flutter Web admin dashboard, static family page, Firebase backend.
Read [`CLAUDE.md`](CLAUDE.md) for rules and [`IMPLEMENTATION_PLAN.md`](IMPLEMENTATION_PLAN.md) for the build order.

## Layout

| Path | What |
|---|---|
| `apps/mobile` | Flutter app (iOS + Android), bundle id `com.classwings.travel` |
| `apps/dashboard` | Flutter Web admin dashboard |
| `packages/core` | Shared Dart: theme tokens, Cairo font, Arabic strings, app shell, Firebase bootstrap |
| `functions` | Cloud Functions, TypeScript, Node 24, region `europe-west1` |
| `family_page` | Static page for relatives (Firebase Hosting, target `family`) |
| `tests/rules` | Firestore + Storage rules tests (`@firebase/rules-unit-testing`, `node --test`) |
| `scripts` | Emulator, rules-test and seed helpers (`scripts/seed` loads demo data) |

The Dart packages form a [pub workspace](https://dart.dev/tools/pub/workspaces): run `flutter pub get` once at the repo root.

## Requirements

Flutter 3.41+ (Dart 3.11), Node 24+, Firebase CLI, Java 21+ for the emulators (the scripts fall back to Android Studio's bundled JDK), CocoaPods for iOS.

## First-time setup

```bash
flutter pub get
npm --prefix functions install
npm --prefix tests/rules install
```

### Connect the real Firebase project (once, needs your Firebase login)

```bash
firebase login
dart pub global activate flutterfire_cli
cd apps/mobile && flutterfire configure --project=class-wings-travel --platforms=android,ios --android-package-name=com.classwings.travel --ios-bundle-id=com.classwings.travel
cd ../dashboard && flutterfire configure --project=class-wings-travel --platforms=web
firebase hosting:sites:create class-wings-family   # site for the family page
```

Done on 2026-12-08: Android, iOS and Web apps are registered; generated config files are committed (Firebase client API keys are public identifiers, protected by security rules + App Check).

## Daily development

```bash
./scripts/emulators.sh                 # auth, firestore, storage, functions, hosting; UI at http://localhost:4000
```

```bash
cd apps/mobile && flutter run --dart-define=USE_EMULATORS=true
```

```bash
cd apps/dashboard && flutter run -d chrome --dart-define=USE_EMULATORS=true
```

Load demo data into the running emulators (clears emulator Firestore + Auth first):

```bash
./scripts/seed.sh
```

Staff logins (emulator only): `owner@classwings.test`, `accountant@classwings.test`, `sales@classwings.test`, password `Test1234!`.

After changing a model in `packages/core/lib/src/models`, regenerate code:

```bash
cd packages/core && dart run build_runner build --delete-conflicting-outputs
```

Android emulator reaches the host at `10.0.2.2` automatically. On a real phone add `--dart-define=EMULATOR_HOST=<your LAN IP>`.

Emulator ports: Auth 9099 · Firestore 8080 · Storage 9199 · Functions 5001 · Hosting 5050 (dashboard) / 5055 (family) · UI 4000.
(Port 5000 is avoided because macOS AirPlay Receiver uses it.)

## Checks (run before closing a milestone)

```bash
flutter analyze
```

```bash
(cd packages/core && flutter test) && (cd apps/mobile && flutter test) && (cd apps/dashboard && flutter test)
```

```bash
./scripts/test-rules.sh
```

```bash
npm --prefix functions run build
```
