# Class Wings Travel — Implementation Plan

Build order for the whole system. Read `CLAUDE.md` first: it holds the rules, roles, colors and out-of-scope list. Do one milestone at a time and finish its acceptance criteria before moving on.

---

## 1. Data model (Firestore)

All timestamps are Firestore `Timestamp`. All money is integer EGP. Every staff-written doc has `createdAt`, `createdBy`, `updatedAt`, `updatedBy`.

### `trips/{tripId}` — readable by everyone signed in + guests (published trips only)
```
type: 'umrah' | 'hajj'
name: string                      // e.g. "عمرة رجب 15 يوم"
status: 'draft' | 'published' | 'ongoing' | 'completed'
startDate, endDate: Timestamp
seats: int
description: string
coverImageUrl: string?
prices: { quad: int, triple: int, double: int }   // selling price per person, EGP
flights: [{ direction: 'outbound'|'return', airline, flightNumber, departAt, arriveAt, fromAirport, toAirport, terminal? }]
hotels: [{ city: 'makkah'|'madinah', name, addressAr, lat, lng, checkIn, checkOut, mapsUrl? }]
program: [{ day: int, date: Timestamp?, title, details }]
supervisorIds: { primary: string, backup: string? }
assemblyPoint: string?            // airport meeting point text
```

### `tripFinance/{tripId}` — owner + accountant ONLY
```
costs: {
  flightPerPerson: int,
  hotelPerPerson: { quad: int, triple: int, double: int },
  visaPerPerson: int,
  transportTotal: int,
  mealsPerPerson: int,
  supervisorTotal: int,
  other: [{ label, amount }]
}
// profit is computed in the dashboard from costs + bookings; optionally cached by a function:
summary?: { revenue: int, totalCost: int, profit: int, profitPerPerson: int, computedAt }
```

### `supervisors/{supervisorId}` — staff read/write; pilgrims of a trip read their supervisors
```
name, photoUrl, egyptPhone, saudiPhone, whatsappPhone: 'egypt'|'saudi', active: bool
authUid: string?                  // set after first login
```

### `bookings/{bookingId}`
```
tripId, roomType: 'quad'|'triple'|'double'
payerName, payerPhone             // phone used to log in (E.164, +20...)
pilgrimIds: [string]
total: int                        // written by staff (price × people, editable for discounts)
paid: int, remaining: int         // written ONLY by Cloud Function
familyToken: string               // random, for the family page link
status: 'active' | 'cancelled'
```

### `bookings/{bookingId}/payments/{paymentId}`
```
amount: int, paidAt: Timestamp, method: 'cash'|'transfer'|'other', note?
receiptPath: string               // Storage path
status: 'pending' | 'approved' | 'rejected', rejectReason?
recordedBy, reviewedBy?, reviewedAt?
```

### `pilgrims/{pilgrimId}`
```
bookingId, tripId
fullNameAr, fullNameEn, gender: 'male'|'female', birthDate
phone?, nationalId?               // sensitive — never shown outside dashboard + own booking
passportNumber, passportExpiry
photoPath?, emergencyContact: { name, phone, relation }
requiredDocumentTypes: [string]   // chosen by staff per pilgrim (age, conscription, etc.)
```

### `pilgrims/{pilgrimId}/documents/{docId}`
```
type: string                      // key from documentTypes
filePath: string                  // Storage path (image or PDF)
status: 'missing'|'pending'|'accepted'|'rejected', rejectReason?
uploadedBy: 'staff'|'pilgrim', uploadedAt
```
The visa is a document with `type: 'visa'` (PDF), uploaded by staff.

### `documentTypes/{typeId}` — staff manage, everyone signed in reads
```
key: 'passport'|'photo'|'vaccination'|'travel_permit'|'birth_certificate'|'guardian_consent'|'visa'|...
nameAr, descriptionAr, acceptsPdf: bool, acceptsImage: bool, order: int
```

### `trips/{tripId}/gatherings/{gatheringId}`
```
title, type: 'visit'|'bus'|'airport'|'hotel_return'|'other'
scheduledAt, locationText
status: 'open'|'closed', createdBy (supervisorId), closedAt?
```
### `trips/{tripId}/gatherings/{gatheringId}/attendance/{pilgrimId}`
```
status: 'present'|'absent'|'excused', markedBy, markedAt
```
One doc per pilgrim avoids write conflicts between two supervisors. On close, a function writes `absent` for anyone without a doc.

### `trips/{tripId}/milestones/{milestoneId}`
```
key: 'airport'|'arrived_jeddah'|'hotel_makkah'|'umrah_done'|'to_madinah'|'hotel_madinah'|'return'|'custom'
labelAr, at: Timestamp, createdBy
```

### `trips/{tripId}/photos/{photoId}`
```
path, thumbPath?, uploadedBy, uploadedAt, caption?
```

### `guides/{guideId}` — public read (guest mode)
```
titleAr, coverPath?, contentType: 'images'|'pdf', files: [path], order: int, published: bool
```

### `offers/{offerId}` — public read
```
titleAr, body, imagePath?, tripId?, validUntil?, published: bool, order: int
```

### `settings/app` — public read, owner write
```
salesWhatsapp: string, embassyPhone, ambulancePhone, certificateTemplate: { titleAr, bodyAr }
```

### `users/{uid}` — staff profiles
```
name, email, role: 'owner'|'accountant'|'sales', active: bool
```

### `authCodes/{phone}` — functions only (no client access)
```
codeHash, subjectType: 'booking'|'supervisor', subjectId, failedAttempts, lockedUntil?, revoked: bool
```

### `fcmTokens/{uid}/tokens/{token}` — owner of uid writes
Topics: `trip_{tripId}` (pilgrims + supervisors of a trip), `offers` (everyone incl. guests).

---

## 2. Storage layout

```
pilgrims/{pilgrimId}/documents/{docId}.{jpg|pdf}
pilgrims/{pilgrimId}/photo.jpg
bookings/{bookingId}/receipts/{paymentId}.jpg
trips/{tripId}/photos/{photoId}.jpg
trips/{tripId}/cover.jpg
supervisors/{supervisorId}.jpg
guides/{guideId}/{n}.{jpg|pdf}
offers/{offerId}.jpg
```
Storage rules mirror Firestore: pilgrims read/write only under their own booking's pilgrims; receipts readable by the booking and staff; guides/offers public read.

---

## 3. Security rules matrix

| Collection | guest | pilgrim | supervisor | sales | accountant | owner |
|---|---|---|---|---|---|---|
| trips (published) | R | R | R | RW | R | RW |
| tripFinance | – | – | – | – | RW | RW |
| supervisors | – | R (own trip's) | R (self) | RW | R | RW |
| bookings | – | R (own) | – | RW (not paid/remaining) | R | RW |
| payments | – | R (own booking) | – | create (status=pending) | update status | RW |
| pilgrims | – | R (own booking) | R (assigned trips) | RW | R | RW |
| documents | – | R + create (own, status=pending) | – | RW | R | RW |
| documentTypes | – | R | R | RW | R | RW |
| gatherings/attendance | – | R (own trip) | RW (assigned trips) | R | R | RW |
| milestones | – | R | RW (assigned trips) | R | R | RW |
| photos | – | R (own trip) | RW (assigned trips) | R | R | RW |
| guides, offers | R | R | R | RW | R | RW |
| settings/app | R | R | R | R | R | RW |
| users | – | – | – | R (self) | R (self) | RW |
| authCodes | – | – | – | – | – | – (functions only) |

Write rules tests (`@firebase/rules-unit-testing`) for every row, including the **negative** cases: sales cannot read `tripFinance`, pilgrim cannot read another booking, nobody can write `paid`/`remaining`.

---

## 4. Cloud Functions

| Function | Type | What it does |
|---|---|---|
| `createStaffUser` | callable, owner | create email/password user, set `role` claim, write `users/{uid}` |
| `setStaffActive` | callable, owner | disable/enable a staff account |
| `issueAccessCode` | callable, sales/owner | generate code for a booking or supervisor, store hash in `authCodes/{phone}`, return plain code once (dashboard shows it + WhatsApp share button) |
| `revokeAccessCode` | callable, sales/owner | mark revoked |
| `loginWithAccessCode` | callable, public | verify phone + code, rate limit, return custom token with claims (`role`, `bookingId`/`tripId` or `supervisorId`) |
| `onPaymentWrite` | Firestore trigger | recompute booking `paid`/`remaining` from approved payments; notify pilgrim when approved |
| `onDocumentWrite` | Firestore trigger | notify pilgrim when a document is rejected or the visa is uploaded |
| `onGatheringCreate` | Firestore trigger | push to `trip_{tripId}`: time and place |
| `closeGathering` | callable, supervisor | set status closed, write `absent` for unmarked pilgrims |
| `onMilestoneCreate` | Firestore trigger | push to `trip_{tripId}` |
| `broadcastToTrip` | callable, supervisor/staff | push a free-text message to `trip_{tripId}` |
| `getFamilyTimeline` | HTTPS, public | input `familyToken` → trip name, dates, milestones only |
| `dailyReminders` | scheduled (daily) | airport reminder the day before departure; passport expiry warnings to staff |
| `onTripCompleted` | Firestore trigger | when trip status → completed, notify pilgrims that the certificate is ready |
| `onOfferPublished` | Firestore trigger | push to `offers` topic |

Phone numbers are normalized to E.164 (`+20…` / `+966…`) in one shared helper.

---

## 5. Remote Config keys (force update)

```
min_version_ios, min_version_android       // below → blocking screen
latest_version_ios, latest_version_android // below → dismissible prompt
update_message_ar
app_store_url, play_store_url
```
On launch: read version with `package_info_plus`, fetch Remote Config (short timeout). If offline, use last fetched values; never block a pilgrim offline.

---

## 6. Milestones

Each milestone ends with: `flutter analyze` clean, tests passing, rules tests passing (where relevant), and a short demo checklist run against the emulators.

### M0 — Project setup
- Create monorepo layout from `CLAUDE.md`. Flutter apps `apps/mobile`, `apps/dashboard`; package `packages/core`; `functions` (TypeScript); `family_page`.
- `flutterfire configure` for project `class-wings-travel` (iOS, Android, Web).
- `firebase.json` with emulators (auth, firestore, storage, functions, hosting) and hosting targets: `dashboard`, `family`.
- `packages/core`: theme tokens (colors from `CLAUDE.md`), Cairo font, Arabic strings file, shared `CupertinoApp` config (RTL, localization delegates).
- Empty security rules that deny everything + a rules test harness.
- **Done when**: both apps run against emulators showing an Arabic RTL Cupertino screen in Cairo font; rules test suite runs.

### M1 — Data layer & security
- `freezed` models for every collection in section 1; repositories in `packages/core`.
- Full `firestore.rules` and `storage.rules` per the matrix in section 3.
- Rules tests for every row (positive + negative).
- Seed script for the emulator: 1 owner, 1 accountant, 1 sales, 2 supervisors, 2 trips, 3 bookings, 6 pilgrims, document types.
- **Done when**: all rules tests pass, seed loads, models round-trip JSON.

### M2 — Dashboard: auth, staff, trips, supervisors
- Email/password login; route guard by role claim; Cupertino-style layout with side navigation.
- Owner: staff management via `createStaffUser` / `setStaffActive`.
- Supervisors: list, add/edit with photo, Egypt + Saudi numbers, WhatsApp number choice.
- Trips: list + filters by status; create/edit form (type, dates, seats, prices per room type, flights, hotels with lat/lng and map preview link, daily program, primary/backup supervisor); publish/complete actions.
- **Done when**: sales can create and publish a full trip; accountant can't edit trips; supervisor list shows photos and both numbers.

### M3 — Dashboard: bookings, pilgrims, documents
- Inside a trip: "إضافة عميل" → booking (payer, phone, room type, total) + one or more pilgrims.
- Pilgrim profile: personal data, passport + expiry warning (< 6 months before trip end), photo, emergency contact.
- Required documents chosen per pilgrim from `documentTypes` (multi-select); document list with status, upload (image/PDF), accept/reject with reason. Visa upload as PDF.
- Access code: `issueAccessCode` on booking creation, show code once, "ابعت على WhatsApp" button (prefilled message with app link + code), revoke/regenerate.
- Same access-code flow for supervisors.
- **Done when**: a booking with 3 pilgrims can be created, documents uploaded/reviewed, and a code sent via WhatsApp link.

### M4 — Dashboard: payments & finance
- Sales: record payment (amount, date, method, receipt image) → `pending`.
- Accountant: review queue, approve/reject with reason.
- `onPaymentWrite` keeps `paid`/`remaining` correct (test: approve, reject, edit, delete).
- Outstanding balances list per trip and overall.
- Accountant/owner: trip costs form (`tripFinance`), profit per trip and per person (by room type), totals.
- **Done when**: sales never sees costs (verified by rules tests and UI); totals stay correct across all payment state changes.

### M5 — Dashboard: content & settings
- Guide items: title, cover, images or one PDF, order, publish.
- Offers: title, body, image, optional linked trip, validity, publish.
- Settings: sales WhatsApp, emergency numbers, certificate template text.
- **Done when**: content created here appears in the mobile app (M6) without an app update.

### M6 — Mobile: guest mode, login, force update
- Splash → force-update check (section 5) → guest home.
- Guest: published trips list + details (program, hotels, prices per room type), offers, guide, "استفسر على WhatsApp" with prefilled trip name, login button.
- Login: phone + access code (and QR scan optional later) → `loginWithAccessCode` → custom token → route by role claim. Clear error messages in Arabic, lockout message.
- Subscribe guests to `offers` topic.
- **Done when**: guest can browse everything without login; a pilgrim and a supervisor code each land in the right mode; blocking update screen works with Remote Config.

### M7 — Mobile: pilgrim mode
- Tabs: الرئيسية · رحلتي · أوراقي · دليلك · حسابي.
- Home: countdown, next step, supervisors (photo, both numbers, call + WhatsApp each), emergency button, offers.
- رحلتي: flights, hotels ("افتح في الخريطة", "ابعت اللوكيشن"), daily program, album.
- أوراقي: per pilgrim in the booking — required documents with status icon + word, reject reason, upload from camera/gallery/files; visa PDF viewer + download + share.
- Emergency screen: SOS, embassy, ambulance, hotel card in big Arabic text + location share.
- حسابي: my data (all pilgrims in the booking), payments (total, paid, remaining, history with receipt images), memories, certificate, logout, family link share button.
- Offline: Firestore persistence, cache visa PDF, hotel data and guide files; app opens to last data without internet.
- FCM: subscribe to `trip_{tripId}`, handle taps to the right screen.
- **Done when**: with network off after first load, home, trip, documents, visa, emergency and guide all open.

### M8 — Mobile: supervisor mode
- Tabs: التجمعات · الفوج · الرحلة · حسابي.
- Gatherings: create (type, title, time, place) → push to trip; attendance list (photo + name, alphabetical, search), tap = present, tap again = undo, "معتذر" option, counter "موجود X من Y", "الغايبين بس" filter, call/WhatsApp per absent pilgrim, "إنهاء التجمع" → `closeGathering`. Works offline and syncs; backup supervisor sees the same live state.
- الفوج: pilgrims list with phones and emergency contacts.
- الرحلة: milestone buttons (one tap each, confirm dialog), photo upload to album, broadcast message.
- **Done when**: two supervisor devices mark the same gathering without conflicts; offline marks sync after reconnect; closing marks the rest absent.

### M9 — Family page, certificate, memories
- `family_page`: static page `/{familyToken}` calls `getFamilyTimeline`; shows trip name, dates, milestone timeline in Arabic RTL with Class Wings branding; no personal data.
- Certificate: when trip is `completed`, generate in-app (widget → image) with pilgrim name, Umrah date, logo, template text; save + share.
- ذكرياتي: past trips with album and certificate, kept after the trip ends.
- **Done when**: family link works on a phone browser without the app; certificate shares as an image to WhatsApp.

### M10 — Hardening & release
- Audit: every screen against `CLAUDE.md` UI rules (font size, contrast, icons + words, RTL).
- Rules tests re-run; App Check enabled for mobile and web.
- Crash reporting (Crashlytics), basic analytics events.
- Budget alert on the Blaze plan; Firestore indexes deployed.
- App Store / Play Store assets under the Class Wings name and logo; privacy policy page (passport and personal data handling).
- Deploy: rules, indexes, functions, dashboard hosting, family hosting, Remote Config template.
- **Done when**: a full trip runs end-to-end on staging: create trip → add bookings → documents → payments approved → pilgrim app → supervisor gatherings → milestones on family page → trip completed → certificates.

---

## 7. How to run this with Claude Code

1. Put `CLAUDE.md` and `IMPLEMENTATION_PLAN.md` in the repo root.
2. Start each session with: "Read CLAUDE.md and IMPLEMENTATION_PLAN.md. We are on milestone M_. Restate its tasks, then start."
3. One milestone per session (split M7 into two sessions if it gets long: home/trip/emergency first, documents/payments/offline second).
4. Ask Claude to run analyze, tests and rules tests before closing a milestone, and to tick the "Done when" line.
5. When a decision changes, update `CLAUDE.md` in the same session.
