# Class Wings Travel — Project Context

This file is the standing context for every coding session on this project. Read it fully before writing code. The step-by-step build order lives in `IMPLEMENTATION_PLAN.md`.

## What we are building

A system for **Class Wings Travel (كلاس وينجز للسياحة)**, an Egyptian Umrah travel agency (about one trip per month, 1–2 supervisors per trip, 3–4 sales staff, 2 accountants, 1 owner).

1. **Admin dashboard (Flutter Web)** — owner, accountants and sales manage trips, supervisors, pilgrims, bookings, documents, payments, costs/profit, guide content and offers.
2. **Mobile app (Flutter, iOS + Android)** with three modes:
   - **Guest** (no login): browse all trips, offers, prices per room type, the pilgrim guide, "Ask on WhatsApp" button, login button.
   - **Pilgrim** (phone + access code): everything about their own booking and trip.
   - **Supervisor** (phone + access code): gatherings & attendance, trip milestones, album, broadcast notifications.
3. **Family page (static web on Firebase Hosting)** — relatives open a link and see trip milestones only.
4. **Backend: Firebase only** — Auth, Firestore, Storage, Cloud Functions (TypeScript), FCM, Remote Config, Hosting.

Single company only (no multi-tenancy now). Hajj comes later: every trip has `type: 'umrah' | 'hajj'` from day one.

## Out of scope (do not build)

Booking or payment inside the app · installments · Nusuk integration · reviews · Excel export · Haram gates map · prayer times / qibla · live location tracking · video/audio in the guide · family grouping on the attendance screen · multi-tenant.

## Firebase project

- Project ID: `class-wings-travel`
- Project number: `344269273438`
- Plan: **Blaze** (required for Cloud Functions and Cloud Storage). Set a budget alert in Google Cloud Billing.
- Use the **Firebase Emulator Suite** for all local development and tests.

## Repository layout

```
/apps
  /mobile            # Flutter app: guest + pilgrim + supervisor
  /dashboard         # Flutter Web admin dashboard
/packages
  /core              # shared Dart: models (freezed), enums, repositories, Firebase services, theme tokens
/functions           # Cloud Functions, TypeScript, Node LTS
/family_page         # static HTML/JS page, served by Firebase Hosting
/tests/rules         # Firestore + Storage rules tests (node --test, run via scripts/test-rules.sh)
/scripts             # emulators.sh, test-rules.sh (set JAVA_HOME fallback)
firebase.json
firestore.rules
firestore.indexes.json
storage.rules
remoteconfig.template.json
```

Dart packages form a **pub workspace** (root `pubspec.yaml`); run `flutter pub get` at the root. Mobile bundle id / Android package: `com.classwings.travel`. Apps run against emulators with `--dart-define=USE_EMULATORS=true` (emulator wiring lives in `packages/core` `FirebaseBootstrap`). On web, Auth is connected to the emulator from inside `Firebase.initializeApp` (`auth_emulator_hook`), because a saved session is restored there before `init` returns; emulator builds refuse to start if Auth is not on the emulator. Hosting emulator uses port 5050 (dashboard) / 5055 (family) — 5000 is taken by macOS AirPlay.

## Tech choices

- Flutter stable, Dart 3, null safety.
- State: `flutter_riverpod` 3, **without code generation** (riverpod_generator can't resolve alongside freezed 3 + Flutter's pinned `meta`; use plain `Provider`/`FutureProvider`/`Notifier`). Routing: `go_router`.
- Models: `freezed` + `json_serializable` in `packages/core`; one source of truth for both apps.
- Architecture: feature-first folders; each feature has `data/` (repositories), `domain/` (models/use cases if needed), `presentation/` (screens, widgets, providers). Keep it pragmatic — no empty layers.
- Firebase packages: `firebase_core`, `firebase_auth`, `cloud_firestore`, `firebase_storage`, `cloud_functions`, `firebase_messaging`, `firebase_remote_config`.
- Other: `package_info_plus` (force update), `url_launcher` (calls, WhatsApp, maps, stores), `share_plus`, `cached_network_image`, a PDF viewer (e.g. `pdfx`), `image_picker` / `file_picker`.
- Functions: TypeScript, `firebase-functions` v2 API, `firebase-admin`, Node 24. Region: `europe-west1` everywhere (set via `setGlobalOptions`; apps use `functionsRegion` from core).

## UI rules (mobile and dashboard)

- **iOS style first**: `CupertinoApp`, Cupertino widgets everywhere, same look on Android. Use Material widgets only where Cupertino has no equivalent (e.g. data tables on the dashboard).
- **Arabic only, RTL**: `locale: Locale('ar')`, Global Cupertino/Material/Widgets localization delegates. All UI strings in Arabic, kept in one strings file (no hard-coded strings scattered in widgets).
- **Font: Cairo**, bundled in `packages/core/assets/fonts` (weights 400/600/700, static instances of the OFL variable font; works offline). Use `AppTextStyles` / `AppFonts` from core. Body text ≥ 17pt in the mobile app; tap targets ≥ 48pt.
- **Elderly-friendly**: large text, clear buttons, icons + words, never color alone for status.
- **Light mode only** in v1.
- Mobile pilgrim tabs (`CupertinoTabBar`): الرئيسية · رحلتي · أوراقي · دليلك · حسابي.
- Mobile supervisor tabs: التجمعات · الفوج · الرحلة · حسابي.

### Color tokens (from the Class Wings logo)

| Token | Hex | Use |
|---|---|---|
| primary | #4B1C71 | buttons, tab bar active, titles |
| primaryDark | #2E1A4F | headers, splash, certificate background |
| gold | #B8874A | icons, countdown, certificate accents, borders (not small text) |
| goldText | #8A6230 | gold-colored small text on light backgrounds |
| background | #FAF8F5 | screen background |
| surface | #FFFFFF | cards |
| textPrimary | #1F1A24 | main text |
| textSecondary | #5C5566 | secondary text |
| success | #1E7B4F | accepted / present / approved |
| warning | #9A5B00 | pending review / excused (darkened from #B26A00 in M10 for 4.5:1 text contrast) |
| danger | #B3261E | missing / rejected / absent / emergency |

The emergency button is the only red element on its screen.

## Roles and access

| Role | Auth | Can |
|---|---|---|
| owner | email/password (dashboard) | everything, manage staff |
| accountant | email/password (dashboard) | approve/reject payments, edit trip costs, see profit |
| sales | email/password (dashboard) | create trips, add pilgrims/bookings, upload documents, record payments, manage guide & offers. **Never** sees costs or profit |
| supervisor | phone + access code (mobile) | read pilgrims of assigned trips, gatherings/attendance, milestones, album, broadcast |
| pilgrim | phone + access code (mobile) | read own booking, its pilgrims, own trip; upload own documents |

Roles live in **Firebase Auth custom claims** (`role`, plus `bookingId`/`tripId` for pilgrims, `supervisorId` for supervisors). Security rules enforce everything; the UI hiding things is not security.

## Non-negotiable rules

- **Finance is isolated**: costs and profit live only in `tripFinance/{tripId}`, readable by owner/accountant only. Never put cost fields on `trips`, `bookings` or anything a pilgrim or sales user can read.
- **Money**: all amounts are Egyptian Pounds (EGP), stored as integers (whole pounds). No floating point for money.
- **Booking totals** (`paid`, `remaining`) are computed by a Cloud Function from **approved** payments only — never written by clients.
- **Access codes**: random, ≥ 6 chars (no ambiguous chars like 0/O/1/l), stored hashed, bound to a phone number, rate-limited (e.g. 5 failed attempts → 15-minute lock). Revocable and regenerable from the dashboard.
- **Offline**: Firestore persistence on; trip data, hotel locations, visa PDF and guide files cached so the pilgrim app works without internet in Saudi Arabia.
- **Family page** shows milestones only — no names, phones, passports or money.
- Every write by staff records `updatedBy` and `updatedAt`.
- Write Firestore/Storage rules tests for every collection before shipping a milestone.

## Data layer decisions (M1)

- Models: `packages/core/lib/src/models` (freezed + json_serializable; run build_runner after edits). Doc ids are injected as `id` on read and never written. Enums are stored as the snake_case strings from the plan.
- `Booking.paid`/`remaining` are read-only in Dart (`includeToJson: false`); rules reject them from every client, owner included.
- Repositories: `packages/core/lib/src/data`. `CollectionRepository.save/update` add the audit stamp (`updatedBy`/`updatedAt`, plus `created*` on create); rules require it on staff collections.
- Rules choices beyond the matrix: deleting trips, bookings and payments is owner-only; sales may edit a payment only while it is pending; accountant may change only status/review fields and must give a reason to reject; a pilgrim may re-upload a document unless it is accepted; supervisors cannot edit their own profile; guides/offers are public only when `published == true`; draft trips are staff-only.
- Rules tests: `tests/rules` — table-driven, every case checks all 7 personas (guest, owner, accountant, sales, assigned supervisor, unassigned supervisor, pilgrim). Run with `./scripts/test-rules.sh`.
- `authCodes` has no Dart model (functions-only); it gets a TypeScript type with the functions in M3.

## Dashboard decisions (M2)

- Staff accounts are created only through the `createStaffUser` / `setStaffActive` callable functions (owner-only). The **first owner** in production must be bootstrapped by hand (create the user, set `role: owner` claim, write `users/{uid}`).
- Dates on the dashboard use Material's `CalendarDatePicker` in a dialog (mouse-friendly); times are typed as `HH:MM`. Cupertino wheels stay in the mobile app.
- Session/role comes from ID-token claims (`idTokenChanges`); `StaffSession` exposes `canEditTrips`, `canManageSupervisors`, `canManageStaff`, `canSeeFinance`. Accountant sees trips read-only.
- `firebase_options.dart` in both apps was trimmed to the platforms each app ships (mobile: android/ios; dashboard: web).
- Functions tests: `./scripts/test-functions.sh` (runs against the emulators). Seed data: `./scripts/seed.sh` (staff logins `owner@ / accountant@ / sales@classwings.test`, emulator only).
- Deploy note (M10): Flutter web loads Storage images via `Image.network`, so the bucket needs a CORS config allowing the dashboard origin.

## Bookings, documents & access codes (M3)

- Bookings live under trips in the router (`/trips/:id/bookings/...`). "إضافة عميل" writes the booking + its pilgrims in one batch (`BookingRepository.createWithPilgrims`), then issues the access code. Total defaults to room price × people until edited. `canEditBookings` = owner or sales.
- Passport warning: expiry earlier than trip end + 6 months (`PassportRules.expiresTooSoon`).
- Documents: doc id = the `documentTypes` key (one doc per type per pilgrim); files at `pilgrims/{pid}/documents/{type}.{ext}`, max 15 MB. Default required docs are passport + photo. The **visa is always listed**, is PDF-only, and is stored as `accepted` when staff upload it; other staff uploads start `pending`. Staff document writes need the audit stamp; `rejected` needs a non-empty `rejectReason` (rules enforce both).
- Access codes: 6 chars from `ABCDEFGHJKMNPQRSTUVWXYZ23456789`, scrypt-hashed in `authCodes/{phone}` (functions-only, TS type in `functions/src/access/types.ts`). Login phone = booking `payerPhone` / supervisor `egyptPhone`. Callables `issueAccessCode` (also regenerates) and `revokeAccessCode`, owner/sales only. A phone holds one live code: issuing for a phone already bound to another subject fails with `already-exists` unless `replace: true` (the dashboard asks first). If the subject's phone changed, the code on the old phone is revoked. Staff see status (never the hash) in `accessCodeStatus/{type}_{id}` (staff read, functions write). The plain code is shown once, with a wa.me link prefilled with `AccessCodeStrings.whatsappMessage`.
- `AppLinks.appDownload` is a **placeholder** URL until the store links exist (M10).
- `DateField` takes `firstDate`/`lastDate` (birth dates from 1920; passport expiry up to +15 years).
- Running a second emulator suite (e.g. from a worktree): `PORT_OFFSET=20` works for `emulators.sh`, `test-rules.sh` and `test-functions.sh` (shared logic in `scripts/env.sh`; writes the gitignored `.firebase.offset.json`), and apps take `--dart-define=EMULATOR_PORT_OFFSET=20`. Use 20, not 10: Chrome blocks port 5060.

## Payments & finance (M4)

- Booking totals: `onPaymentWrite` (payment approve/reject/edit/delete) and `onBookingWrite` (new booking, changed `total`) both call `recomputeBookingTotals`, a transaction that sums **approved** payments and writes `paid`/`remaining` only when they differ (so the booking trigger settles and doesn't loop). `remaining` may go negative (overpaid, shown as "مدفوع زيادة"). Bookings that existed before these triggers get totals on their next write.
- Payment rules: create needs owner/sales, `pending`, own `recordedBy`, int amount > 0, known method, receipt path, audit stamp. Updates always need the stamp and a valid payment; a reason is required for `rejected` (owner too). Sales edit only pending payments; the accountant changes only status/review fields (may also correct approved ↔ rejected). Delete is owner-only. Receipts are images (`bookings/{id}/receipts/{paymentId}.jpg`, ≤ 10 MB) and required.
- `tripFinance` rules also check that cost fields are ints/maps/lists.
- Review queue = collection-group query on `payments.status == pending` (field override in `firestore.indexes.json`), sorted client-side by `paidAt`; rows carry `bookingId` from the doc path (`BookingPayment`).
- Outstanding balances = `bookings where remaining > 0` (single-field index), with cancelled bookings filtered client-side; visible to all staff (no costs on it).
- Profit (`TripProfit` in core, unit-tested): per-person variable cost = flight + hotel[room] + visa + meals; group costs (transport, supervisors, other) are split over the people sold, or over the seats before anyone books (a projection). Revenue = booking totals after discounts. Total cost counts group costs in full. Per-room "ربح الفرد" uses the list price.
- UI: `/payments` (owner + accountant), `/balances?trip=`, `/finance` and `/trips/:id/finance` (owner + accountant; the router redirects sales, rules deny the data). The shared `askReason` dialog serves document and payment rejects.
- **Not done in M4:** notifying the pilgrim when a payment is approved (part of `onPaymentWrite` in the plan) waits for FCM tokens in M7.

## Content & settings (M5)

- Dashboard: `/guides`, `/offers`, `/settings` (side nav for all staff). `StaffSession.canManageContent` (owner + sales) edits guides/offers; accountant sees them read-only. `canEditSettings` = owner only; others see settings read-only.
- Rules validate shapes: guide (`titleAr` non-empty, `contentType` images|pdf, `files` list, a PDF guide holds ≤ 1 file, int `order`, bool `published`, optional string `coverPath`); offer (`titleAr`, string `body`, int `order`, bool `published`, optional string `imagePath`/`tripId`, `validUntil` timestamp or absent); settings (string phones, map `certificateTemplate`). Anything except `settings/app` under `settings` is denied; nobody deletes `settings/app`.
- Docs store Storage **paths**, not URLs (`coverPath`, `files`, `imagePath`); the dashboard resolves them through `storageUrlProvider` (core providers). Guide pages, PDF and cover all use `guides/{id}/{n}.{ext}` with the next free `n` (`ContentHelpers.nextGuideFileIndex`), so files are never overwritten; files dropped by an edit or a delete are removed afterwards (best effort). Offer image stays at `offers/{id}.jpg` (overwritten on change).
- Guide/offer files are public-read in Storage even while the doc is a draft (plan section 2); the doc itself is public only when `published == true`.
- A guide can't be published without files (dashboard check). Offers link only to published trips (guests can't read drafts). `validUntil` is a calendar day; `Offer.isExpired/isLive` (core) treat it as valid through the end of that day — the app (M6) should show only `isLive` offers. Lists sort by `order`, then title (`ContentHelpers.compareGuides/compareOffers`). Composite indexes `published + order` exist for the app's published queries.
- Settings: sales WhatsApp is an Egyptian mobile (E.164); embassy/ambulance accept any dialable number (`PhoneNumbers.dialable`, e.g. `997`). Certificate text may use `{name}` and `{trip}` placeholders (to be filled in M9).

## Mobile: guest, login, force update (M6)

- Startup: splash waits for both `startupProvider` (update check, 8 s cap → no update) and `sessionProvider`; `redirectFor` (app/router.dart, unit-tested) then sends a required update to `/update`, otherwise keeps the user inside their mode's area (`/guest/...`, `/pilgrim/...`, `/supervisor/...`; paths in `app/routes.dart`). Each mode is a `StatefulShellRoute.indexedStack` with its tab bar (`ModeTabs`); pilgrim and supervisor tabs are placeholders until M7/M8, except the pilgrim دليلك tab, which reuses the guest guide screens. The guest tabs are الرحلات · العروض · دليلك · دخول.
- Force update: Remote Config keys `min_version_{ios,android}` (blocking `UpdateScreen`, no way back), `latest_version_*` (dismissible dialog, once per launch), `update_message_ar`, `app_store_url`/`play_store_url` (empty until M10, so the screen tells the user to search the store instead of showing a button). `VersionPolicy` downgrades "required" to "optional" when the fetch wasn't fresh, so a pilgrim offline in Saudi Arabia is never locked out. Remote Config has no emulator: test with `--dart-define=FORCE_UPDATE=required|optional`.
- Login: callable `loginWithAccessCode` (functions/src/access/login.ts) takes `{phone, code}`. It verifies the scrypt hash outside a transaction and counts failures inside one: 5 wrong codes → `lockedUntil` +15 min (`MAX_FAILED_ATTEMPTS`/`LOCK_MINUTES`); a right code resets the count. Errors carry `details.reason`: `wrong-code` (+ `attemptsLeft`, omitted for an unknown phone), `locked` (+ `minutesLeft`), `revoked`, `inactive` (cancelled booking, inactive supervisor, or the phone no longer matches), `invalid-input`; the app maps them to Arabic in `FirebaseAccessCodeLogin.messageFor`. On success it sets claims and returns a custom token for uid `pilgrim_{bookingId}` / `supervisor_{supervisorId}`, and writes `supervisors.authUid` on supervisor login.
- Session: `MobileSession.fromClaims` over `idTokenChanges()`; the last claims are cached in shared_preferences (`SessionCache`) so a signed-in user keeps their mode offline when the token can't refresh.
- Core additions: `AccessCodeRules` (alphabet, length, canonical form; mirrors the functions), `PushTopics` (`offers`, `trip_{id}`). Every install subscribes to the `offers` topic after startup (iOS waits briefly for the APNs token; failures are logged, never shown).
- Guest data: published trips, `isLive` offers, published guides that have files; prices show the lowest room price on the card and all room types in details. "استفسر على WhatsApp" opens wa.me with `GuestStrings.whatsappTripMessage` (trip name) / offer / general text, using `settings/app.salesWhatsapp`; an empty number shows an explanation instead.
- Riverpod 3 pauses a stream provider nobody watches, so `ref.read(p.future)` can hang: widgets that read a stream provider on tap (e.g. `WhatsappButton` → `appSettingsProvider`) also `ref.watch` it in `build`.
- iOS: `Runner.entitlements` (aps-environment development) is wired into all three Runner configs and `UIBackgroundModes` has `remote-notification`. Switch aps-environment to production for release (M10).
- **Not done in M6:** revoking or regenerating a code does not end sessions already signed in (needs a claims/refresh-token revoke in `revokeAccessCode`).

## Mobile: pilgrim mode (M7)

- Feature folder `apps/mobile/lib/features/pilgrim`: `pilgrim_providers.dart` (booking, its pilgrims, trip, supervisors, documents, payments, photos — all Firestore streams, so they work offline from the persisted cache), `domain/pilgrim_logic.dart` (`PilgrimLogic`: trip phase, countdown, day of trip, current hotel, next step; unit-tested), `data/` (document picker: camera / gallery / files, and the uploader), `presentation/` (home, trip, documents, visa, emergency, account screens; `pilgrim_shell.dart` holds the five tabs).
- Document rules shared with the dashboard live in core `DocumentRules` (`utils/documents.dart`): required types, visa always listed, status → icon + Arabic word.
- SOS (emergency screen, the only red element) calls the primary supervisor's Saudi number, else their Egyptian number, else the backup supervisor's. Embassy/ambulance come from `settings/app`. On the Simulator the call fails and shows "مقدرناش نفتح الاتصال".
- Offline files: `core/file_cache.dart` `StorageFileCache` downloads a Storage path once into app-support `files/`, keyed by path + a version (the doc's `updatedAt` millis), so a re-uploaded visa downloads again. Old versions are not cleaned up yet. Parallel requests share one download. Careful: `get` uses a block body in `whenComplete`, because returning `_inFlight.remove(key)` makes the future wait on itself. `cachedFileProvider` is `autoDispose.family` + `keepAlive()` on success (failures are forgotten, so a retry button works), with `retry: null` (Riverpod 3 otherwise retries throwing providers ~10× while staying in loading). Storage's download retry is capped at 20 s. Visa PDF, guide files, receipts and album photos all go through it; mobile no longer uses `storageUrlProvider`.
- Visa: pdfx `PdfViewPinch` on the cached file; "احفظ على الموبايل" uses the system save dialog, "مشاركة" the share sheet.
- Push: on login, `PushService.startSession` registers the FCM registration token in `fcmTokens/{uid}/tokens/{token}` (the deprecated `getToken` is kept on purpose: functions send to tokens with `sendEachForMulticast`), follows token refresh, and subscribes pilgrims to `trip_{tripId}`; logout unsubscribes and removes the token. Tap data `screen` = `home|trip|documents|visa|payments` (+ `pilgrimId` for visa) routes inside the pilgrim area, both for cold-start (`getInitialMessage`) and background taps. Android foreground notifications are not shown (no local-notifications plugin).
- Server pushes (`functions/src/push`): `sendToUser` never throws and deletes dead tokens. Payment approved (from `onPaymentWrite`), document rejected and visa uploaded (`onDocumentWrite`). FCM has no emulator: inside the Functions emulator messages go to `emulatorPushLog` (rules deny it to clients) and tests assert on it.
- `PhotoViewer` (core/widgets.dart): zoomable full-screen viewer with its own close button (no implied back). `InfoRow` takes icon + label + value.
- `file_picker` is on 13.x (file_picker_darwin 2.7.0) for the iOS build.
- Memories and the certificate on حسابي arrived in M9 (see below). The family-link share uses `AppLinks.familyPage(booking.familyToken)`.
- Functions tests: `PORT_OFFSET=60` currently fails `issueAccessCode` with `internal` (Auth emulator "emulation error"); offset 40 passes (47/47). Use 40 when 20 is busy.

## Mobile: supervisor mode (M8)

- Feature folder `apps/mobile/lib/features/supervisor`: `supervisor_providers.dart` (my profile, assigned trips via `watchForSupervisor` = primary OR backup, selected trip, the trip's pilgrims, gatherings, attendance per gathering, milestones, photos — all Firestore streams), `domain/supervisor_logic.dart` (`SupervisorLogic`: trip pick, Arabic name normalising/search/sort, tap cycle, attendance summary, ordering; unit-tested), `data/supervisor_actions.dart` (`SupervisorActions` + photo picker), `presentation/` (gatherings list + new gathering, gathering attendance, الفوج, الرحلة, حسابي, shell). Placeholder screens are gone.
- Current trip: the one live today, else the next upcoming, else the last ended; the supervisor can switch on حسابي. Rule `leadsTrip` lets an assigned supervisor read their trips, drafts included (needed for the OR query).
- Offline: Firestore writes are fire-and-forget (`catchError` logs) — the local snapshot updates at once and the write syncs on reconnect; never `await` a write before updating UI. Attendance `markedAt` is `serverTimestamp` (rules require `== request.time`); the repository reads a pending mark with `DateTime.now()`. Tap = present, tap again = remove the doc; معتذر = `excused`. Two supervisors marking different pilgrims never conflict (one doc per pilgrim); the same pilgrim is last-write-wins.
- `closeGathering` (callable, supervisor of the trip or owner) runs a transaction: pilgrims of the trip without an attendance doc get `absent`; existing marks are kept; `closedAt` is set once (repeat calls are no-ops). Returns `{absent, present, total}`. `broadcastToTrip` (supervisor/owner/sales, ≤ 500 chars) is titled with the supervisor's name. Both need internet (the app says so on `unavailable`/`deadline-exceeded`, 20 s timeout).
- Milestones: fixed ones use their key as doc id (`airport`, `arrived_jeddah`, …, `return`) so two supervisors write one doc and `onMilestoneCreate` pushes once; custom ones get random ids. `onGatheringCreate` / `onMilestoneCreate` push to topic `trip_{id}` via `sendToTopic`; in the emulator these land in `emulatorPushLog` with a `topic` field. Push times are formatted in Asia/Riyadh (`ar-EG`).
- Shared bits moved/added: `clockProvider` lives in `core/providers.dart`; `confirmAction` in `core/widgets.dart`; `AlbumGrid` is public; core `TripActivityRules` (gathering/milestone labels, milestone order and ids); strings in `SupervisorModeStrings` / `MilestoneStrings`.
- Logout caps push cleanup (`PushService.endSession`) at 4 s so it never hangs offline; the token delete stays queued.
- **Known limits:** supervisors can't read bookings, so pilgrims of a cancelled booking still appear in lists and are marked absent on close. Album upload was checked in widget tests only (the Simulator has no photos/camera).
- Dev tip: stopping the emulators via a task kill can skip `--export-on-exit` (export fails), losing that session's data; stop them with Ctrl-C in a terminal.

## Family page & certificate (M9)

- Family page (`family_page/index.html`, plain HTML/JS, Cairo 400/700 bundled in `family_page/fonts`): the token is the first path segment (`/{familyToken}`) or `?token=`. It fetches `/api/timeline?token=` — a Hosting rewrite (family target, before `**`) to the HTTP function `getFamilyTimeline` (`functions/src/family`). The function looks the booking up by `familyToken` (404 for unknown or cancelled bookings), and returns only `{trip:{name,type,status,startDate,endDate}, done:[{key,label,at}], upcoming:[{key,label}]}` — no names, phones, passports or money. `Cache-Control: public, max-age=30`. Token pattern `^[A-Za-z0-9_-]{8,64}$` (real tokens are 24 letters/digits; seeds use `_`). The page refreshes every 60 s and on tab focus, keeps the last timeline on screen when offline, shows times in Egypt time (Africa/Cairo) and writes text with `textContent` only. Local test: `--only …,hosting:family` and open `http://localhost:<hosting port from the emulator log>/{token}` (with only the family target running it takes the first hosting port).
- Fixed milestone keys/labels are duplicated in `functions/src/family/timeline.ts` (`MILESTONES`); keep them in sync with core `MilestoneStrings`/`TripActivityRules`.
- Certificate: core `CertificateRules` (ready only when `trip.status == completed`; template title/body from `settings/app.certificateTemplate` with `{name}`/`{trip}`; an empty body falls back to a gendered default; Umrah date = earliest `umrah_done` milestone, else trip start; file name `umrah-certificate-<english-name-slug>.png`). `CertificateView` is a fixed 360×450 widget (text scaling off) captured with `RepaintBoundary.toImage(pixelRatio: 3)` → 1080×1350 PNG, shared via share_plus as `image/png` (WhatsApp shows it as a photo) or saved with the system save dialog. The name is printed large above the body, so a custom body should read as a continuation. The logo is a text wordmark (`CertificateStrings.wordmark`) until a logo file exists.
- ذكرياتي (`/pilgrim/account/memories`) shows this booking's trip only, once it is completed or past its end date: one certificate button per pilgrim on the booking and the trip album. حسابي rows stay disabled ("بعد الرحلة") before that. No cross-booking history (would need claims/login changes).
- `onTripCompleted` (status → `completed`) pushes "شهادة العمرة جاهزة" to topic `trip_{id}` with `screen: certificate`, which opens ذكرياتي.
- Tests override `certificateCaptureProvider`, `tempImageFileProvider` and `saveImageProvider` (no raster in widget tests). Show result dialogs only after clearing the busy spinner, or `pumpAndSettle` times out.
- iOS: `NSPhotoLibraryAddUsageDescription` is set (the share sheet's "حفظ الصورة" crashes without it).

## Hardening & release (M10)

- Release steps, console-only setup (Blaze budget alert, Storage, Auth, App Check registration, CORS, first owner) and the staging end-to-end script: `docs/release/RELEASE.md`. Store texts, asset list and data-safety answers: `docs/release/store-listing.md`.
- Projects: production `class-wings-travel` (alias `default`), staging `class-wings-staging` (alias `staging`). `./scripts/firebase-project-setup.sh <project-id> <alias>` (idempotent) adds the alias + hosting targets (`<id>` dashboard, `<id>-family` family), creates the Firestore DB in europe-west1, the family site and the three apps, and generates `apps/{mobile,dashboard}/lib/firebase_options_<alias>.dart` (`scripts/write-firebase-options.mjs`). Builds pick the project with `--dart-define=FIREBASE_ENV=staging` (core `firebaseEnvironment` / `isStagingBuild`); `EnvironmentBadge` shows emulators / staging / production.
- App Check (core `FirebaseBootstrap._activateAppCheck`): skipped on emulators; debug providers in debug builds (`APP_CHECK_DEBUG_TOKEN` optional); release uses App Attest with DeviceCheck fallback, Play Integrity, and reCAPTCHA v3 on web only if `RECAPTCHA_SITE_KEY` is set. Activation failures are logged, never block startup. **Enforcement stays off** until console metrics are clean (decision: wire, don't enforce).
- Telemetry (mobile only, `lib/core/telemetry.dart`): Crashlytics + Analytics collection is off in emulator and debug builds. `analyticsProvider` (`AppAnalytics`; `NoopAnalytics` in tests, `RecordingAnalytics` in the harness). Events carry no personal data: `login` (+ `mode` user property), `whatsapp_tap`, `document_uploaded {type}`, `certificate_shared`, `certificate_saved`, `family_link_shared`, `gathering_created {type}`, `milestone_recorded {key}`, `broadcast_sent`. `AccessCodeLogin.signIn` returns the `MobileRole` (callable returns `role`). The dashboard (web) has no Crashlytics.
- Native: Android applies the Crashlytics Gradle plugin and signs release with `android/key.properties` when present (else the debug key). iOS `Release` uses `Runner/RunnerRelease.entitlements` (aps-environment production, App Attest production); Debug/Profile keep development. A `[Crashlytics] Upload dSYMs` phase runs on Release only.
- **CocoaPods:** Firebase stopped publishing pods after Oct 2026, so FlutterFire's 12.19.3 isn't available for every pod; `ios/Podfile` pins `$FirebaseSDKVersion = '12.19.0'`. Move iOS to Swift Package Manager before the next Firebase upgrade. `pod install` needs `LANG=en_US.UTF-8`.
- Privacy policy: `family_page/privacy.html`, served at `/privacy` on the family site (rewrite before `**`), linked in-app by `PrivacyPolicyLink` (login tab, both حسابي screens) via `AppLinks.privacyPolicy`. Company details are `[placeholders]` until the owner provides them.
- Storage CORS for the dashboard: `storage.cors.json` (apply with `gcloud storage buckets update … --cors-file`).
- UI audit: body text ≥ 17 everywhere (tab labels 12 are the iOS convention); `warning` darkened to #9A5B00 for 4.5:1 text contrast; the milestone delete button got a word next to its icon. Counts and money use Western digits while dates use Arabic-Indic (left as is).

## Working agreement

- Work one milestone (from `IMPLEMENTATION_PLAN.md`) at a time. At the start, restate the milestone's tasks; at the end, check every acceptance criterion and list anything left.
- Run `flutter analyze`, tests, and rules tests before calling a milestone done.
- Do not add features from the out-of-scope list. If something is unclear, ask instead of guessing.
- Keep this file updated when a decision changes.
