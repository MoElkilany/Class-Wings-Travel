import { after, before, describe } from "node:test";
import type { RulesTestEnvironment } from "@firebase/rules-unit-testing";
import {
  collection, collectionGroup, deleteDoc, deleteField, doc, getDoc, getDocs, or, query,
  serverTimestamp, setDoc, updateDoc, where,
} from "firebase/firestore";

import { access, stamp, uidOf, type Op, type Persona } from "./helpers/env.ts";
import { createTestEnv } from "./helpers/env.ts";
import { seedFixtures, trip } from "./helpers/fixtures.ts";

let env: RulesTestEnvironment;
let dirty = true;

before(async () => {
  env = await createTestEnv();
});
after(async () => {
  await env.cleanup();
});

async function reseed(): Promise<void> {
  await env.clearFirestore();
  await seedFixtures(env);
}

/** Read-only check: data is seeded once and reused. */
function read(name: string, allowed: Persona[], op: Op): void {
  access(name, allowed, op, {
    env: () => env,
    reset: async () => {
      if (dirty) { await reseed(); dirty = false; }
    },
  });
}

/** Write check: fresh data before every persona. */
function write(name: string, allowed: Persona[], op: Op): void {
  access(name, allowed, op, {
    env: () => env,
    reset: async () => { await reseed(); dirty = true; },
  });
}

const STAFF: Persona[] = ["owner", "accountant", "sales"];
const db = (ctx: { firestore(): unknown }) => ctx.firestore() as ReturnType<typeof import("firebase/firestore").getFirestore>;

// ------------------------------------------------------------------ trips
describe("trips", () => {
  read("read published trip", ["guest", ...STAFF, "supervisor", "otherSupervisor", "pilgrim"],
    (c) => getDoc(doc(db(c), "trips/trip1")));
  read("guest lists published trips", ["guest", ...STAFF, "supervisor", "otherSupervisor", "pilgrim"],
    (c) => getDocs(query(collection(db(c), "trips"), where("status", "==", "published"))));
  read("list all trips (incl. drafts)", STAFF, (c) => getDocs(collection(db(c), "trips")));
  read("read own draft trip (assigned supervisor)", [...STAFF, "supervisor"], (c) => getDoc(doc(db(c), "trips/tripDraft")));
  // The app's "my trips" query (TripRepository.watchForSupervisor) for sup1.
  read("list sup1's trips (primary or backup, drafts too)", [...STAFF, "supervisor"],
    (c) => getDocs(query(collection(db(c), "trips"), or(
      where("supervisorIds.primary", "==", "sup1"),
      where("supervisorIds.backup", "==", "sup1"),
    ))));
  read("list sup3's trips", [...STAFF, "otherSupervisor"],
    (c) => getDocs(query(collection(db(c), "trips"), or(
      where("supervisorIds.primary", "==", "sup3"),
      where("supervisorIds.backup", "==", "sup3"),
    ))));

  write("create trip", ["owner", "sales"],
    (c, who) => setDoc(doc(db(c), `trips/new_${who}`), { ...trip("draft", "sup1"), ...stamp(who) }));
  write("create trip without audit stamp", [],
    (c, who) => setDoc(doc(db(c), `trips/new_${who}`), trip("draft", "sup1")));
  write("create trip with cost fields", [],
    (c, who) => setDoc(doc(db(c), `trips/new_${who}`), {
      ...trip("draft", "sup1"), costs: { flightPerPerson: 1 }, ...stamp(who),
    }));
  write("create trip with bad type", [],
    (c, who) => setDoc(doc(db(c), `trips/new_${who}`), { ...trip("draft", "sup1"), type: "tour", ...stamp(who) }));
  write("update trip (publish)", ["owner", "sales"],
    (c, who) => updateDoc(doc(db(c), "trips/tripDraft"), { status: "published", ...stamp(who, false) }));
  write("delete trip", ["owner"], (c) => deleteDoc(doc(db(c), "trips/trip1")));
});

// ------------------------------------------------------------ tripFinance
describe("tripFinance (owner + accountant only)", () => {
  read("read tripFinance", ["owner", "accountant"], (c) => getDoc(doc(db(c), "tripFinance/trip1")));
  read("list tripFinance", ["owner", "accountant"], (c) => getDocs(collection(db(c), "tripFinance")));
  write("update costs", ["owner", "accountant"],
    (c, who) => updateDoc(doc(db(c), "tripFinance/trip1"), { "costs.visaPerPerson": 3000, ...stamp(who, false) }));
  write("create tripFinance", ["owner", "accountant"],
    (c, who) => setDoc(doc(db(c), `tripFinance/new_${who}`), { costs: {}, ...stamp(who) }));
  write("costs without audit stamp", [],
    (c) => updateDoc(doc(db(c), "tripFinance/trip1"), { "costs.visaPerPerson": 3000 }));
  write("costs with a non-integer amount", [],
    (c, who) => updateDoc(doc(db(c), "tripFinance/trip1"), { "costs.visaPerPerson": "3000", ...stamp(who, false) }));
});

// ------------------------------------------------------------ supervisors
describe("supervisors", () => {
  read("read own trip's supervisor (sup1)", [...STAFF, "supervisor", "pilgrim"],
    (c) => getDoc(doc(db(c), "supervisors/sup1")));
  read("read own trip's backup supervisor (sup2)", [...STAFF, "pilgrim"],
    (c) => getDoc(doc(db(c), "supervisors/sup2")));
  read("read unrelated supervisor (sup3)", [...STAFF, "otherSupervisor"],
    (c) => getDoc(doc(db(c), "supervisors/sup3")));
  read("list supervisors", STAFF, (c) => getDocs(collection(db(c), "supervisors")));
  write("create supervisor", ["owner", "sales"],
    (c, who) => setDoc(doc(db(c), `supervisors/new_${who}`), { name: "x", egyptPhone: "+20", active: true, ...stamp(who) }));
  write("update supervisor", ["owner", "sales"],
    (c, who) => updateDoc(doc(db(c), "supervisors/sup1"), { saudiPhone: "+966", ...stamp(who, false) }));
  write("supervisor edits own profile", [],
    (c) => updateDoc(doc(db(c), "supervisors/sup1"), { name: "hacked", updatedBy: "supUid1", updatedAt: serverTimestamp() }));
});

// --------------------------------------------------------------- bookings
const newBooking = (who: Persona) => ({
  tripId: "trip1", roomType: "double", payerName: "x", payerPhone: "+201000000009",
  pilgrimIds: [], total: 58000, familyToken: "t", status: "active", ...stamp(who),
});

describe("bookings", () => {
  read("read own booking", [...STAFF, "pilgrim"], (c) => getDoc(doc(db(c), "bookings/booking1")));
  read("read another booking", STAFF, (c) => getDoc(doc(db(c), "bookings/booking2")));
  read("list bookings of a trip", STAFF,
    (c) => getDocs(query(collection(db(c), "bookings"), where("tripId", "==", "trip1"))));
  write("create booking", ["owner", "sales"], (c, who) => setDoc(doc(db(c), `bookings/new_${who}`), newBooking(who)));
  write("create booking with paid", [],
    (c, who) => setDoc(doc(db(c), `bookings/new_${who}`), { ...newBooking(who), paid: 58000 }));
  write("create booking with remaining", [],
    (c, who) => setDoc(doc(db(c), `bookings/new_${who}`), { ...newBooking(who), remaining: 0 }));
  write("update booking total", ["owner", "sales"],
    (c, who) => updateDoc(doc(db(c), "bookings/booking1"), { total: 95000, ...stamp(who, false) }));
  write("write paid (nobody, not even owner)", [],
    (c, who) => updateDoc(doc(db(c), "bookings/booking1"), { paid: 100000, ...stamp(who, false) }));
  write("write remaining (nobody, not even owner)", [],
    (c, who) => updateDoc(doc(db(c), "bookings/booking1"), { remaining: 0, ...stamp(who, false) }));
  write("delete booking", ["owner"], (c) => deleteDoc(doc(db(c), "bookings/booking1")));
});

// --------------------------------------------------------------- payments
const newPayment = (who: Persona, extra: Record<string, unknown> = {}) => ({
  amount: 10000, paidAt: serverTimestamp(), method: "transfer",
  receiptPath: "bookings/booking1/receipts/x.jpg", status: "pending", recordedBy: uidOf(who),
  ...stamp(who), ...extra,
});
const review = (who: Persona, status: string, rejectReason?: string) => ({
  status, reviewedBy: uidOf(who), reviewedAt: serverTimestamp(),
  ...(rejectReason ? { rejectReason } : {}), ...stamp(who, false),
});
const pay1 = (c: Parameters<typeof db>[0]) => doc(db(c), "bookings/booking1/payments/pay1");

describe("payments", () => {
  read("read own booking's payment", [...STAFF, "pilgrim"],
    (c) => getDoc(doc(db(c), "bookings/booking1/payments/pay1")));
  read("read another booking's payment", STAFF,
    (c) => getDoc(doc(db(c), "bookings/booking2/payments/pay2")));
  read("accountant review queue (collection group)", STAFF,
    (c) => getDocs(query(collectionGroup(db(c), "payments"), where("status", "==", "pending"))));
  write("record payment (pending, stamped)", ["owner", "sales"],
    (c, who) => setDoc(doc(db(c), `bookings/booking1/payments/new_${who}`), newPayment(who)));
  write("record payment without audit stamp", [],
    (c, who) => {
      const { createdAt: _a, createdBy: _b, updatedAt: _c, updatedBy: _d, ...rest } = newPayment(who);
      return setDoc(doc(db(c), `bookings/booking1/payments/new_${who}`), rest);
    });
  write("record payment already approved", [],
    (c, who) => setDoc(doc(db(c), `bookings/booking1/payments/new_${who}`), newPayment(who, { status: "approved" })));
  write("record payment for someone else", [],
    (c, who) => setDoc(doc(db(c), `bookings/booking1/payments/new_${who}`), newPayment(who, { recordedBy: "other" })));
  write("record payment with zero / fractional amount", [],
    (c, who) => setDoc(doc(db(c), `bookings/booking1/payments/new_${who}`), newPayment(who, { amount: 0 })));
  write("record payment with unknown method", [],
    (c, who) => setDoc(doc(db(c), `bookings/booking1/payments/new_${who}`), newPayment(who, { method: "card" })));
  write("record payment without receipt", [],
    (c, who) => setDoc(doc(db(c), `bookings/booking1/payments/new_${who}`), newPayment(who, { receiptPath: "" })));
  write("approve payment", ["owner", "accountant"], (c, who) => updateDoc(pay1(c), review(who, "approved")));
  write("approve without audit stamp", [],
    (c, who) => updateDoc(pay1(c), { status: "approved", reviewedBy: uidOf(who), reviewedAt: serverTimestamp() }));
  write("reject payment with reason", ["owner", "accountant"],
    (c, who) => updateDoc(pay1(c), review(who, "rejected", "الإيصال غير واضح")));
  write("reject payment without reason (nobody, not even owner)", [],
    (c, who) => updateDoc(pay1(c), review(who, "rejected")));
  write("accountant changes amount while reviewing", ["owner"],
    (c, who) => updateDoc(pay1(c), { ...review(who, "approved"), amount: 1 }));
  write("accountant corrects an approved payment to rejected", ["owner", "accountant"],
    (c, who) => updateDoc(doc(db(c), "bookings/booking2/payments/payApproved"), review(who, "rejected", "مكرر")));
  write("edit pending payment amount", ["owner", "sales"],
    (c, who) => updateDoc(pay1(c), { amount: 6000, ...stamp(who, false) }));
  write("edit pending payment without audit stamp", [],
    (c) => updateDoc(pay1(c), { amount: 6000 }));
  write("sales edits an approved payment", ["owner"],
    (c, who) => updateDoc(doc(db(c), "bookings/booking2/payments/payApproved"), { amount: 1, ...stamp(who, false) }));
  write("sales self-approves", ["owner"],
    (c, who) => updateDoc(pay1(c), { status: "approved", ...stamp(who, false) }));
  write("delete payment", ["owner"], (c) => deleteDoc(pay1(c)));
});

// --------------------------------------------------------------- pilgrims
const newPilgrim = (who: Persona) => ({
  bookingId: "booking1", tripId: "trip1", fullNameAr: "x", fullNameEn: "x", gender: "female",
  birthDate: serverTimestamp(), passportNumber: "B1", passportExpiry: serverTimestamp(),
  requiredDocumentTypes: [], ...stamp(who),
});

describe("pilgrims", () => {
  read("read pilgrim of own booking", [...STAFF, "pilgrim", "supervisor"], (c) => getDoc(doc(db(c), "pilgrims/p1")));
  read("read pilgrim of another booking, same trip", [...STAFF, "supervisor"], (c) => getDoc(doc(db(c), "pilgrims/p2")));
  read("read pilgrim of another trip", [...STAFF, "otherSupervisor"], (c) => getDoc(doc(db(c), "pilgrims/p3")));
  read("pilgrim lists own booking's pilgrims", [...STAFF, "pilgrim"],
    (c) => getDocs(query(collection(db(c), "pilgrims"), where("bookingId", "==", "booking1"))));
  read("supervisor lists assigned trip's pilgrims", [...STAFF, "supervisor"],
    (c) => getDocs(query(collection(db(c), "pilgrims"), where("tripId", "==", "trip1"))));
  read("list all pilgrims", STAFF, (c) => getDocs(collection(db(c), "pilgrims")));
  write("create pilgrim", ["owner", "sales"], (c, who) => setDoc(doc(db(c), `pilgrims/new_${who}`), newPilgrim(who)));
  write("update pilgrim", ["owner", "sales"],
    (c, who) => updateDoc(doc(db(c), "pilgrims/p1"), { passportNumber: "Z9", ...stamp(who, false) }));
});

// -------------------------------------------------------------- documents
const pilgrimUpload = { filePath: "pilgrims/p1/documents/passport.jpg", status: "pending", uploadedBy: "pilgrim", uploadedAt: serverTimestamp() };

const staffDoc = (who: Persona, extra: Record<string, unknown> = {}) => ({
  type: "photo", filePath: "pilgrims/p1/documents/photo.jpg", status: "pending", uploadedBy: "staff",
  uploadedAt: serverTimestamp(), ...stamp(who), ...extra,
});

describe("pilgrim documents", () => {
  read("read own booking's document", [...STAFF, "pilgrim"], (c) => getDoc(doc(db(c), "pilgrims/p1/documents/visa")));
  read("read another booking's document", STAFF, (c) => getDoc(doc(db(c), "pilgrims/p2/documents/passport")));
  read("list a pilgrim's documents", [...STAFF, "pilgrim"], (c) => getDocs(collection(db(c), "pilgrims/p1/documents")));
  write("pilgrim uploads new document (pending)", ["pilgrim"],
    (c) => setDoc(doc(db(c), "pilgrims/p1/documents/photo"), { type: "photo", ...pilgrimUpload }));
  write("pilgrim uploads as already accepted", [],
    (c) => setDoc(doc(db(c), "pilgrims/p1/documents/photo"), { type: "photo", ...pilgrimUpload, status: "accepted" }));
  write("pilgrim uploads to another booking's pilgrim", [],
    (c) => setDoc(doc(db(c), "pilgrims/p2/documents/photo"), { type: "photo", ...pilgrimUpload }));
  write("re-upload rejected document", ["pilgrim"],
    (c) => updateDoc(doc(db(c), "pilgrims/p1/documents/passport"), pilgrimUpload));
  // Exactly what the app's PilgrimRepository.submitDocument writes on a re-upload.
  write("re-upload rejected document, clearing the reason (app shape)", ["pilgrim"],
    (c) => updateDoc(doc(db(c), "pilgrims/p1/documents/passport"), { ...pilgrimUpload, rejectReason: deleteField() }));
  write("pilgrim re-upload that changes the type", [],
    (c) => updateDoc(doc(db(c), "pilgrims/p1/documents/passport"), { ...pilgrimUpload, type: "visa" }));
  write("pilgrim re-upload with an audit stamp field", [],
    (c) => updateDoc(doc(db(c), "pilgrims/p1/documents/passport"), { ...pilgrimUpload, updatedBy: "pilUid1" }));
  write("pilgrim re-uploads accepted document (visa)", [],
    (c) => updateDoc(doc(db(c), "pilgrims/p1/documents/visa"), { ...pilgrimUpload, filePath: "x.pdf" }));
  write("staff uploads a document (stamped)", ["owner", "sales"],
    (c, who) => setDoc(doc(db(c), "pilgrims/p2/documents/photo"), staffDoc(who)));
  write("staff uploads the visa as accepted", ["owner", "sales"],
    (c, who) => setDoc(doc(db(c), "pilgrims/p2/documents/visa"),
      staffDoc(who, { type: "visa", filePath: "pilgrims/p2/documents/visa.pdf", status: "accepted" })));
  write("staff uploads without audit stamp", [],
    (c, who) => {
      const { createdAt: _a, createdBy: _b, updatedAt: _c, updatedBy: _d, ...rest } = staffDoc(who);
      return setDoc(doc(db(c), "pilgrims/p2/documents/photo"), rest);
    });
  write("staff uploads with unknown status", [],
    (c, who) => setDoc(doc(db(c), "pilgrims/p2/documents/photo"), staffDoc(who, { status: "approved" })));
  write("accept document", ["owner", "sales"],
    (c, who) => updateDoc(doc(db(c), "pilgrims/p1/documents/passport"), { status: "accepted", ...stamp(who, false) }));
  write("accept document without audit stamp", [],
    (c) => updateDoc(doc(db(c), "pilgrims/p1/documents/passport"), { status: "accepted" }));
  write("reject document with reason", ["owner", "sales"],
    (c, who) => updateDoc(doc(db(c), "pilgrims/p2/documents/passport"), { status: "rejected", rejectReason: "الصورة مش واضحة", ...stamp(who, false) }));
  write("reject document without reason", [],
    (c, who) => updateDoc(doc(db(c), "pilgrims/p2/documents/passport"), { status: "rejected", ...stamp(who, false) }));
  write("delete document", ["owner", "sales"], (c) => deleteDoc(doc(db(c), "pilgrims/p1/documents/passport")));
});

// ------------------------------------------------------- accessCodeStatus
describe("accessCodeStatus (functions write, staff read)", () => {
  read("read code status", STAFF, (c) => getDoc(doc(db(c), "accessCodeStatus/booking_booking1")));
  write("write code status (nobody)", [],
    (c) => setDoc(doc(db(c), "accessCodeStatus/booking_booking1"), { phone: "+201000000001", revoked: false }));
  write("revoke via status doc (nobody)", [],
    (c) => updateDoc(doc(db(c), "accessCodeStatus/booking_booking1"), { revoked: true }));
});

// ---------------------------------------------------------- documentTypes
describe("documentTypes", () => {
  read("read document types", [...STAFF, "supervisor", "otherSupervisor", "pilgrim"],
    (c) => getDoc(doc(db(c), "documentTypes/passport")));
  write("create document type", ["owner", "sales"],
    (c, who) => setDoc(doc(db(c), `documentTypes/new_${who}`), { key: "x", nameAr: "x", order: 9, ...stamp(who) }));
});

// ---------------------------------------------- gatherings + attendance
describe("gatherings and attendance", () => {
  read("read gathering of own trip", [...STAFF, "pilgrim", "supervisor"],
    (c) => getDoc(doc(db(c), "trips/trip1/gatherings/g1")));
  read("read gathering of another trip", [...STAFF, "otherSupervisor"],
    (c) => getDoc(doc(db(c), "trips/trip3/gatherings/g3")));
  read("list gatherings of trip1", [...STAFF, "pilgrim", "supervisor"],
    (c) => getDocs(collection(db(c), "trips/trip1/gatherings")));
  write("create gathering", ["owner", "supervisor"],
    (c) => setDoc(doc(db(c), "trips/trip1/gatherings/new"), {
      title: "زيارة", type: "visit", scheduledAt: serverTimestamp(), status: "open", createdBy: "sup1",
    }));
  write("create gathering as someone else", ["owner"],
    (c) => setDoc(doc(db(c), "trips/trip1/gatherings/new"), {
      title: "زيارة", type: "visit", scheduledAt: serverTimestamp(), status: "open", createdBy: "sup2",
    }));
  write("mark attendance", ["owner", "supervisor"],
    (c) => setDoc(doc(db(c), "trips/trip1/gatherings/g1/attendance/p2"), {
      status: "present", markedBy: "sup1", markedAt: serverTimestamp(),
    }));
  write("mark attendance (owner, any marker)", ["owner"],
    (c) => setDoc(doc(db(c), "trips/trip1/gatherings/g1/attendance/p2"), {
      status: "present", markedBy: "owner", markedAt: serverTimestamp(),
    }));
  write("mark attendance with bad status", ["owner"],
    (c) => setDoc(doc(db(c), "trips/trip1/gatherings/g1/attendance/p2"), {
      status: "late", markedBy: "sup1", markedAt: serverTimestamp(),
    }));
  write("undo attendance (delete)", ["owner", "supervisor"],
    (c) => deleteDoc(doc(db(c), "trips/trip1/gatherings/g1/attendance/p1")));
  write("mark excused", ["owner", "supervisor"],
    (c) => setDoc(doc(db(c), "trips/trip1/gatherings/g1/attendance/p2"), {
      status: "excused", markedBy: "sup1", markedAt: serverTimestamp(),
    }));
  write("mark with a client clock (not server time)", ["owner"],
    (c) => setDoc(doc(db(c), "trips/trip1/gatherings/g1/attendance/p2"), {
      status: "present", markedBy: "sup1", markedAt: new Date(),
    }));
  write("mark attendance on another trip", ["owner"],
    (c) => setDoc(doc(db(c), "trips/trip3/gatherings/g3/attendance/p3"), {
      status: "present", markedBy: "sup1", markedAt: serverTimestamp(),
    }));
  read("read attendance of own trip", [...STAFF, "pilgrim", "supervisor"],
    (c) => getDocs(collection(db(c), "trips/trip1/gatherings/g1/attendance")));
});

// ------------------------------------------------------ milestones + photos
describe("milestones and photos", () => {
  read("read milestone of own trip", [...STAFF, "pilgrim", "supervisor"],
    (c) => getDoc(doc(db(c), "trips/trip1/milestones/m1")));
  read("read milestone of another trip", [...STAFF, "otherSupervisor"],
    (c) => getDoc(doc(db(c), "trips/trip3/milestones/m3")));
  write("add milestone", ["owner", "supervisor"],
    (c) => setDoc(doc(db(c), "trips/trip1/milestones/new"), {
      key: "arrived_jeddah", labelAr: "وصلنا جدة", at: serverTimestamp(), createdBy: "sup1",
    }));
  write("record a fixed milestone by its key id (second supervisor rewrites it)", ["owner", "supervisor"],
    (c) => setDoc(doc(db(c), "trips/trip1/milestones/m1"), {
      key: "airport", labelAr: "في المطار", at: serverTimestamp(), createdBy: "sup1",
    }));
  write("remove milestone", ["owner", "supervisor"], (c) => deleteDoc(doc(db(c), "trips/trip1/milestones/m1")));
  write("add milestone to another trip", ["owner"],
    (c) => setDoc(doc(db(c), "trips/trip3/milestones/new"), {
      key: "airport", labelAr: "في المطار", at: serverTimestamp(), createdBy: "sup1",
    }));
  read("read album photo", [...STAFF, "pilgrim", "supervisor"],
    (c) => getDoc(doc(db(c), "trips/trip1/photos/ph1")));
  write("add album photo", ["owner", "supervisor"],
    (c) => setDoc(doc(db(c), "trips/trip1/photos/new"), {
      path: "trips/trip1/photos/new.jpg", uploadedBy: "sup1", uploadedAt: serverTimestamp(),
    }));
});

// ------------------------------------------------------ guides + offers
describe("guides and offers", () => {
  const everyone: Persona[] = ["guest", ...STAFF, "supervisor", "otherSupervisor", "pilgrim"];
  read("read published guide", everyone, (c) => getDoc(doc(db(c), "guides/published")));
  read("read draft guide", STAFF, (c) => getDoc(doc(db(c), "guides/draft")));
  read("list published guides", everyone,
    (c) => getDocs(query(collection(db(c), "guides"), where("published", "==", true))));
  read("read published offer", everyone, (c) => getDoc(doc(db(c), "offers/published")));
  read("read draft offer", STAFF, (c) => getDoc(doc(db(c), "offers/draft")));
  read("list all guides (incl. drafts)", STAFF, (c) => getDocs(collection(db(c), "guides")));
  read("list published offers", everyone,
    (c) => getDocs(query(collection(db(c), "offers"), where("published", "==", true))));
  read("list all offers (incl. drafts)", STAFF, (c) => getDocs(collection(db(c), "offers")));

  const guide = { titleAr: "x", contentType: "images", files: ["guides/g/1.jpg", "guides/g/2.jpg"], order: 3, published: false };
  write("create guide", ["owner", "sales"],
    (c, who) => setDoc(doc(db(c), `guides/new_${who}`), { ...guide, coverPath: "guides/g/cover.jpg", ...stamp(who) }));
  write("create guide without audit stamp", [],
    (c, who) => setDoc(doc(db(c), `guides/new_${who}`), guide));
  write("create guide with bad content type", [],
    (c, who) => setDoc(doc(db(c), `guides/new_${who}`), { ...guide, contentType: "video", ...stamp(who) }));
  write("create pdf guide with two files", [],
    (c, who) => setDoc(doc(db(c), `guides/new_${who}`), { ...guide, contentType: "pdf", ...stamp(who) }));
  write("create guide with empty title", [],
    (c, who) => setDoc(doc(db(c), `guides/new_${who}`), { ...guide, titleAr: "", ...stamp(who) }));
  write("create guide with string order", [],
    (c, who) => setDoc(doc(db(c), `guides/new_${who}`), { ...guide, order: "1", ...stamp(who) }));
  write("publish guide", ["owner", "sales"],
    (c, who) => updateDoc(doc(db(c), "guides/draft"), { published: true, ...stamp(who, false) }));
  write("unpublish guide without audit stamp", [],
    (c) => updateDoc(doc(db(c), "guides/published"), { published: false }));
  write("delete guide", ["owner", "sales"], (c) => deleteDoc(doc(db(c), "guides/published")));

  const offer = { titleAr: "x", body: "تفاصيل", published: true, order: 3 };
  write("create offer", ["owner", "sales"],
    (c, who) => setDoc(doc(db(c), `offers/new_${who}`), {
      ...offer, imagePath: "offers/o.jpg", tripId: "trip1", validUntil: serverTimestamp(), ...stamp(who),
    }));
  write("create offer without audit stamp", [],
    (c, who) => setDoc(doc(db(c), `offers/new_${who}`), offer));
  write("create offer with text validity", [],
    (c, who) => setDoc(doc(db(c), `offers/new_${who}`), { ...offer, validUntil: "next week", ...stamp(who) }));
  write("create offer with non-bool published", [],
    (c, who) => setDoc(doc(db(c), `offers/new_${who}`), { ...offer, published: "yes", ...stamp(who) }));
  write("publish offer", ["owner", "sales"],
    (c, who) => updateDoc(doc(db(c), "offers/draft"), { published: true, ...stamp(who, false) }));
  write("delete offer", ["owner", "sales"], (c) => deleteDoc(doc(db(c), "offers/published")));
});

// ------------------------------------------------- settings, users, codes
describe("settings, users, authCodes, fcmTokens", () => {
  read("read settings", ["guest", ...STAFF, "supervisor", "otherSupervisor", "pilgrim"],
    (c) => getDoc(doc(db(c), "settings/app")));
  write("update settings", ["owner"],
    (c, who) => setDoc(doc(db(c), "settings/app"), { salesWhatsapp: "+2011", ...stamp(who, false) }, { merge: true }));
  write("save full settings", ["owner"],
    (c, who) => setDoc(doc(db(c), "settings/app"), {
      salesWhatsapp: "+201000000000", embassyPhone: "+966126605000", ambulancePhone: "997",
      certificateTemplate: { titleAr: "شهادة", bodyAr: "تقبل الله" }, ...stamp(who, false),
    }));
  write("update settings without audit stamp", [],
    (c) => setDoc(doc(db(c), "settings/app"), { salesWhatsapp: "+2011" }, { merge: true }));
  write("settings with numeric phone", [],
    (c, who) => setDoc(doc(db(c), "settings/app"), { ambulancePhone: 997, ...stamp(who, false) }, { merge: true }));
  write("settings with text certificate", [],
    (c, who) => setDoc(doc(db(c), "settings/app"), { certificateTemplate: "x", ...stamp(who, false) }, { merge: true }));
  write("write another settings doc", [],
    (c, who) => setDoc(doc(db(c), "settings/other"), { a: 1, ...stamp(who, false) }));
  write("delete settings", [], (c) => deleteDoc(doc(db(c), "settings/app")));
  read("read own staff profile (sales1)", ["owner", "sales"], (c) => getDoc(doc(db(c), "users/sales1")));
  read("list staff", ["owner"], (c) => getDocs(collection(db(c), "users")));
  write("create staff profile", ["owner"],
    (c) => setDoc(doc(db(c), "users/new"), { name: "x", email: "x@y", role: "sales", active: true }));
  write("change a staff role", ["owner"],
    (c) => updateDoc(doc(db(c), "users/sales1"), { role: "owner" }));
  read("read authCodes", [], (c) => getDoc(doc(db(c), "authCodes/+201000000001")));
  write("write authCodes", [], (c) => setDoc(doc(db(c), "authCodes/+201000000002"), { codeHash: "x" }));
  read("read own fcm tokens", ["pilgrim"], (c) => getDocs(collection(db(c), "fcmTokens/pilUid1/tokens")));
  write("register own fcm token", ["owner", "accountant", "sales", "supervisor", "otherSupervisor", "pilgrim"],
    (c, who) => setDoc(doc(db(c), `fcmTokens/${uidOf(who) || "guest"}/tokens/t`), { platform: "ios" }));
  write("remove own fcm token (logout)", ["pilgrim"],
    (c) => deleteDoc(doc(db(c), "fcmTokens/pilUid1/tokens/tok1")));
  read("read another user's fcm tokens", [], (c) => getDocs(collection(db(c), "fcmTokens/someoneElse/tokens")));
  write("remove another user's fcm token", [],
    (c) => deleteDoc(doc(db(c), "fcmTokens/someoneElse/tokens/x")));
  write("unknown collection", [], (c) => setDoc(doc(db(c), "random/x"), { a: 1 }));
});
