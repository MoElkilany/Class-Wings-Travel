// Seeds the local emulators with demo data for development and demos.
// Refuses to run unless it is pointed at the emulators.
//
// Test logins (emulator only):
//   owner@classwings.test / accountant@classwings.test / sales@classwings.test
//   password: Test1234!
import { initializeApp } from "firebase-admin/app";
import { getAuth } from "firebase-admin/auth";
import { FieldValue, getFirestore, Timestamp } from "firebase-admin/firestore";

const PROJECT_ID = process.env.GCLOUD_PROJECT ?? "class-wings-travel";
process.env.FIRESTORE_EMULATOR_HOST ??= "127.0.0.1:8080";
process.env.FIREBASE_AUTH_EMULATOR_HOST ??= "127.0.0.1:9099";
const FS = process.env.FIRESTORE_EMULATOR_HOST;
const AUTH = process.env.FIREBASE_AUTH_EMULATOR_HOST;
const PASSWORD = "Test1234!";

if (!/^(127\.0\.0\.1|localhost|\[::1\]):\d+$/.test(FS) || !/^(127\.0\.0\.1|localhost|\[::1\]):\d+$/.test(AUTH)) {
  console.error("Refusing to seed: emulator hosts must be local.");
  process.exit(1);
}

initializeApp({ projectId: PROJECT_ID });
const db = getFirestore();
const auth = getAuth();

const at = (y: number, m: number, d: number, h = 0) => Timestamp.fromDate(new Date(Date.UTC(y, m - 1, d, h)));
const audit = (uid: string) => ({
  createdBy: uid, createdAt: FieldValue.serverTimestamp(),
  updatedBy: uid, updatedAt: FieldValue.serverTimestamp(),
});

async function clearEmulators(): Promise<void> {
  const fsRes = await fetch(`http://${FS}/emulator/v1/projects/${PROJECT_ID}/databases/(default)/documents`, { method: "DELETE" });
  const authRes = await fetch(`http://${AUTH}/emulator/v1/projects/${PROJECT_ID}/accounts`, { method: "DELETE" });
  if (!fsRes.ok || !authRes.ok) throw new Error(`Could not clear emulators (${fsRes.status}/${authRes.status}). Are they running?`);
}

async function user(uid: string, claims: Record<string, unknown>, extra: { email?: string; displayName?: string } = {}) {
  await auth.createUser({ uid, ...extra, ...(extra.email ? { password: PASSWORD } : {}) });
  await auth.setCustomUserClaims(uid, claims);
}

async function main(): Promise<void> {
  await clearEmulators();
  const batch = db.batch();
  const set = (path: string, data: Record<string, unknown>) => batch.set(db.doc(path), data);

  // ---- staff (3) ----
  const staff = [
    { uid: "owner1", name: "صاحب الشركة", email: "owner@classwings.test", role: "owner" },
    { uid: "accountant1", name: "المحاسب", email: "accountant@classwings.test", role: "accountant" },
    { uid: "sales1", name: "موظف المبيعات", email: "sales@classwings.test", role: "sales" },
  ];
  for (const s of staff) {
    await user(s.uid, { role: s.role }, { email: s.email, displayName: s.name });
    set(`users/${s.uid}`, { name: s.name, email: s.email, role: s.role, active: true, ...audit("owner1") });
  }
  const by = audit("sales1");

  // ---- supervisors (2) ----
  const supervisors = [
    { id: "sup1", name: "الشيخ محمود عبد الرحمن", egyptPhone: "+201001112233", saudiPhone: "+966501112233", whatsappPhone: "saudi" },
    { id: "sup2", name: "أ. خالد إبراهيم", egyptPhone: "+201004445566", saudiPhone: "+966504445566", whatsappPhone: "egypt" },
  ];
  for (const s of supervisors) {
    const authUid = `supervisor_${s.id}`;
    await user(authUid, { role: "supervisor", supervisorId: s.id });
    const { id, ...data } = s;
    set(`supervisors/${id}`, { ...data, active: true, authUid, ...by });
  }

  // ---- trips (2) + finance ----
  const trips = [
    {
      id: "trip1", name: "عمرة رجب ١٥ يوم", status: "published", start: at(2027, 1, 10), end: at(2027, 1, 25),
      prices: { quad: 45000, triple: 50000, double: 58000 }, sup: { primary: "sup1", backup: "sup2" },
    },
    {
      id: "trip2", name: "عمرة شعبان ١٠ أيام", status: "published", start: at(2027, 2, 5), end: at(2027, 2, 15),
      prices: { quad: 40000, triple: 44000, double: 52000 }, sup: { primary: "sup2" },
    },
  ];
  for (const t of trips) {
    set(`trips/${t.id}`, {
      type: "umrah", name: t.name, status: t.status, startDate: t.start, endDate: t.end, seats: 40,
      description: "رحلة عمرة شاملة الطيران والفنادق والانتقالات والمزارات.",
      prices: t.prices,
      flights: [
        { direction: "outbound", airline: "مصر للطيران", flightNumber: "MS 671", departAt: t.start, arriveAt: t.start, fromAirport: "CAI", toAirport: "JED", terminal: "3" },
        { direction: "return", airline: "مصر للطيران", flightNumber: "MS 672", departAt: t.end, arriveAt: t.end, fromAirport: "MED", toAirport: "CAI" },
      ],
      hotels: [
        { city: "makkah", name: "فندق دار التوحيد", addressAr: "مكة المكرمة، شارع إبراهيم الخليل", lat: 21.4195, lng: 39.8256, checkIn: t.start, checkOut: t.start },
        { city: "madinah", name: "فندق المدينة موفنبيك", addressAr: "المدينة المنورة، المنطقة المركزية", lat: 24.4686, lng: 39.6112, checkIn: t.end, checkOut: t.end },
      ],
      program: [
        { day: 1, title: "السفر والوصول إلى مكة", details: "التجمع في المطار ثم أداء العمرة" },
        { day: 2, title: "راحة وصلاة في الحرم", details: "" },
      ],
      supervisorIds: t.sup,
      assemblyPoint: "مطار القاهرة، صالة ٣، أمام بوابة ٥",
      ...by,
    });
    set(`tripFinance/${t.id}`, {
      costs: {
        flightPerPerson: 15000, hotelPerPerson: { quad: 12000, triple: 15000, double: 21000 },
        visaPerPerson: 4000, transportTotal: 30000, mealsPerPerson: 2500, supervisorTotal: 20000,
        other: [{ label: "هدايا وشنط", amount: 5000 }],
      },
      ...audit("accountant1"),
    });
  }

  // ---- bookings (3) with 6 pilgrims ----
  const bookings = [
    { id: "booking1", trip: "trip1", room: "triple", payer: "أحمد السيد", phone: "+201011111111", total: 100000, paid: 40000 },
    { id: "booking2", trip: "trip1", room: "double", payer: "سعاد محمود", phone: "+201022222222", total: 116000, paid: 0 },
    { id: "booking3", trip: "trip2", room: "quad", payer: "حسن علي", phone: "+201033333333", total: 80000, paid: 80000 },
  ];
  const names = [
    ["أحمد السيد", "Ahmed Elsayed", "male"], ["فاطمة حسن", "Fatma Hassan", "female"],
    ["سعاد محمود", "Soad Mahmoud", "female"], ["محمود عادل", "Mahmoud Adel", "male"],
    ["حسن علي", "Hassan Ali", "male"], ["منى حسن", "Mona Hassan", "female"],
  ];
  let n = 0;
  for (const b of bookings) {
    const pilgrimIds = [`p${n + 1}`, `p${n + 2}`];
    await user(`pilgrim_${b.id}`, { role: "pilgrim", bookingId: b.id, tripId: b.trip });
    set(`bookings/${b.id}`, {
      tripId: b.trip, roomType: b.room, payerName: b.payer, payerPhone: b.phone, pilgrimIds,
      total: b.total, paid: b.paid, remaining: b.total - b.paid, // normally written by Cloud Functions
      familyToken: `fam_${b.id}_demo`, status: "active", ...by,
    });
    for (const pid of pilgrimIds) {
      const [ar, en, gender] = names[n++];
      set(`pilgrims/${pid}`, {
        bookingId: b.id, tripId: b.trip, fullNameAr: ar, fullNameEn: en, gender,
        birthDate: at(1965 + n, 3, 1), phone: b.phone, passportNumber: `A${1000000 + n}`,
        passportExpiry: at(n === 2 ? 2027 : 2030, 4, 1),
        emergencyContact: { name: "ابن المعتمر", phone: "+201099999999", relation: "ابن" },
        requiredDocumentTypes: ["passport", "photo", "vaccination"],
        ...by,
      });
      set(`pilgrims/${pid}/documents/passport`, { type: "passport", status: n % 2 ? "accepted" : "pending", uploadedBy: "staff", filePath: `pilgrims/${pid}/documents/passport.jpg`, uploadedAt: at(2026, 12, 1), ...by });
      set(`pilgrims/${pid}/documents/photo`, { type: "photo", status: "missing", ...by });
    }
    if (b.paid > 0) {
      set(`bookings/${b.id}/payments/pay_${b.id}`, {
        amount: b.paid, paidAt: at(2026, 12, 1), method: "cash", receiptPath: `bookings/${b.id}/receipts/pay_${b.id}.jpg`,
        status: "approved", recordedBy: "sales1", reviewedBy: "accountant1", reviewedAt: at(2026, 12, 2), ...by,
      });
    }
  }
  set("bookings/booking2/payments/pay_pending", {
    amount: 30000, paidAt: at(2026, 12, 5), method: "transfer", receiptPath: "bookings/booking2/receipts/pay_pending.jpg",
    status: "pending", recordedBy: "sales1", ...by,
  });

  // ---- document types ----
  const docTypes = [
    ["passport", "جواز السفر", "صورة واضحة لصفحة البيانات", true, true],
    ["photo", "صورة شخصية", "خلفية بيضاء", false, true],
    ["vaccination", "شهادة التطعيم", "", true, true],
    ["travel_permit", "تصريح السفر", "للمطلوبين للتجنيد", true, true],
    ["birth_certificate", "شهادة الميلاد", "لمن هم أقل من ١٨ سنة", true, true],
    ["guardian_consent", "موافقة ولي الأمر", "للقُصّر", true, true],
    ["visa", "التأشيرة", "ترفعها الشركة بصيغة PDF", true, false],
  ] as const;
  docTypes.forEach(([key, nameAr, descriptionAr, acceptsPdf, acceptsImage], order) =>
    set(`documentTypes/${key}`, { key, nameAr, descriptionAr, acceptsPdf, acceptsImage, order, ...by }));

  // ---- content + settings ----
  set("guides/umrah_steps", { titleAr: "خطوات العمرة", contentType: "images", files: [], order: 1, published: true, ...by });
  set("offers/early_bird", { titleAr: "خصم الحجز المبكر", body: "خصم ٢٠٠٠ جنيه على عمرة شعبان", tripId: "trip2", published: true, order: 1, ...by });
  set("settings/app", {
    salesWhatsapp: "+201000000000", embassyPhone: "+966112345678", ambulancePhone: "997",
    certificateTemplate: { titleAr: "شهادة أداء العمرة", bodyAr: "أدّى مناسك العمرة بفضل الله ضمن رحلة {trip}، تقبّل الله منا ومنكم." },
    ...audit("owner1"),
  });

  await batch.commit();
  console.log(`Seeded project ${PROJECT_ID}: 3 staff, 2 supervisors, 2 trips, 3 bookings, 6 pilgrims, ${docTypes.length} document types.`);
  console.log(`Staff logins: ${staff.map((s) => s.email).join(", ")} / ${PASSWORD}`);
}

main().catch((e) => {
  console.error(e);
  process.exit(1);
});
