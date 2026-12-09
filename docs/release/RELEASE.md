# Release checklist (M10)

Projects: **staging** = `class-wings-staging` (alias `staging`), **production** = `class-wings-travel` (alias `default`). Everything is rehearsed on staging first.

## 1. Console-only steps (once per project)

The CLI can't do these. Do them in order:

1. **Blaze plan** + **budget alert**: Google Cloud console → Billing → Budgets & alerts → *Create budget* for the project (e.g. 25 USD/month; alerts at 50 %, 90 %, 100 % to the owner's email). A budget only warns; it doesn't stop spending.
2. **Storage**: Firebase console → Storage → *Get started* (production mode, region `europe-west1` or the closest multi-region offered). Creates `<project>.firebasestorage.app`.
3. **Authentication** → Sign-in method → enable **Email/Password** (staff). Pilgrims/supervisors use custom tokens and need nothing.
4. Run `./scripts/firebase-project-setup.sh <project-id> <alias>` (alias, Firestore database in europe-west1, family site, the three apps, `firebase_options_<alias>.dart` for non-production aliases).
5. **App Check** (Firebase console → App Check → Apps), register:
   - iOS: **App Attest** (needs the Apple Team ID); DeviceCheck as fallback (needs a DeviceCheck key `.p8`).
   - Android: **Play Integrity** (link the Play Console app; add the release **SHA-256** from Play App Signing and the upload key).
   - Web: **reCAPTCHA v3** — create a site key for the dashboard domains, paste the secret in the console, build the dashboard with `--dart-define=RECAPTCHA_SITE_KEY=<site key>`.
   - Debug builds print a debug token in the log (or pass `--dart-define=APP_CHECK_DEBUG_TOKEN=…`); add it under *Manage debug tokens*.
   - Leave **enforcement off**. Watch *App Check → Metrics* for a week of real traffic; enforce Firestore, Storage, Functions only when unverified requests are ~0.
6. **Crashlytics**: open Crashlytics once in the console so it accepts reports. iOS release builds upload dSYMs from the `[Crashlytics] Upload dSYMs` build phase.
7. **Storage CORS** (dashboard images): `gcloud storage buckets update gs://<project>.firebasestorage.app --cors-file=storage.cors.json` (needs the Google Cloud CLI; add the domain to the file first if it isn't listed).
8. **First owner**: create the user in Authentication, set the claim `{ "role": "owner" }` (e.g. with a one-off admin script), write `users/{uid}` with `role: owner`, `active: true`.

## 2. Deploy

```bash
# tests first
./scripts/test-rules.sh && ./scripts/test-functions.sh

# dashboard (add the reCAPTCHA key for App Check)
(cd apps/dashboard && flutter build web --release --dart-define=FIREBASE_ENV=staging --dart-define=RECAPTCHA_SITE_KEY=…)

firebase deploy -P staging --only firestore,storage,functions,hosting,remoteconfig
```

For production drop `FIREBASE_ENV` and use `-P default`. Only deploy production after the staging run below passes and the owner says go.

## 3. Staging end-to-end run (M10 "done when")

Mobile against staging: `flutter run --dart-define=FIREBASE_ENV=staging` (the حسابي badge says "متصل بنسخة التجربة").

1. Dashboard: owner logs in, creates sales/accountant, sets settings (WhatsApp, embassy, ambulance, certificate text), creates a trip, publishes it.
2. Sales: adds a supervisor + issues their code; adds two bookings with pilgrims; issues the pilgrim code.
3. Pilgrim app: guest browses the trip → logs in with the code → uploads passport and photo.
4. Sales: accepts/rejects documents; uploads the visa PDF (pilgrim gets the push, opens the visa offline).
5. Sales records a payment with a receipt → accountant approves → booking `paid/remaining` update → pilgrim gets the push.
6. Supervisor app: logs in, creates a gathering, marks attendance, closes it (absent count), records milestones, uploads an album photo, sends a broadcast.
7. Family page `https://<project>-family.web.app/<familyToken>` shows the milestones (no personal data).
8. Owner sets the trip to **completed** → certificate push → pilgrim opens ذكرياتي, shares the certificate as an image.
9. Check Crashlytics and Analytics (DebugView) receive data from a **release** build.

## 4. Store release

- iOS: Xcode → Runner → Signing (team, automatic). Capabilities: Push Notifications, App Attest. `Release` uses `Runner/RunnerRelease.entitlements` (aps-environment **production**). `flutter build ipa --release`.
- Android: create the upload keystore once (`keytool -genkey -v -keystore ~/class-wings-upload.jks -keyalg RSA -keysize 2048 -validity 10000 -alias upload`), then `apps/mobile/android/key.properties` (gitignored):
  ```properties
  storeFile=/Users/<you>/class-wings-upload.jks
  storePassword=…
  keyAlias=upload
  keyPassword=…
  ```
  `flutter build appbundle --release`. Keep the keystore and passwords in the company password manager.
- Listing texts and the asset list: `docs/release/store-listing.md`. Privacy policy URL: `https://class-wings-family.web.app/privacy` (fill the placeholders first).
- After the apps are live: set `app_store_url` / `play_store_url` in Remote Config, point `AppLinks.appDownload` at a real page, and bump `min_version_*` only when an old version must stop working.
- iOS dependencies: Firebase stopped publishing to CocoaPods after Oct 2026; the Podfile pins `$FirebaseSDKVersion = '12.19.0'`. Moving the iOS app to Swift Package Manager is needed before the next Firebase upgrade.
