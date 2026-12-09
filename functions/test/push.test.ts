// Pilgrim pushes: pure message rules + the triggers end to end. Inside the
// Functions emulator, sendToUser writes to `emulatorPushLog` instead of FCM,
// so these tests read that log (see src/push/send.ts).
import { before, describe, it } from "node:test";
import assert from "node:assert/strict";
import { getApps, initializeApp as adminApp } from "firebase-admin/app";
import { Timestamp, getFirestore } from "firebase-admin/firestore";

import { documentMessage, paymentApprovedMessage } from "../lib/push/messages.js";
import { EMULATOR_PUSH_LOG } from "../lib/push/send.js";

const PROJECT = process.env.GCLOUD_PROJECT ?? "demo-class-wings";
if (!getApps().length) adminApp({ projectId: PROJECT });
const db = () => getFirestore();

const ts = (ms: number) => Timestamp.fromMillis(ms);

describe("push messages", () => {
  it("payment: only the move to approved pushes, with the amount", () => {
    assert.equal(paymentApprovedMessage(undefined, { amount: 5, status: "pending" }), null);
    assert.equal(paymentApprovedMessage({ status: "approved" }, { amount: 5, status: "approved" }), null);
    assert.equal(paymentApprovedMessage({ status: "pending" }, { amount: 5, status: "rejected" }), null);
    const m = paymentApprovedMessage({ status: "pending" }, { amount: 12500, status: "approved" });
    assert.equal(m?.screen, "payments");
    assert.match(m!.body, /12,500 ج\.م/);
  });

  it("documents: rejected once, with the reason; pending/accepted are silent", () => {
    const rej = documentMessage({ type: "passport", status: "pending" },
      { type: "passport", status: "rejected", rejectReason: "الصورة مش واضحة" }, "جواز السفر", "أحمد", "p1");
    assert.equal(rej?.screen, "documents");
    assert.equal(rej?.data?.pilgrimId, "p1");
    assert.match(rej!.body, /جواز السفر/);
    assert.match(rej!.body, /الصورة مش واضحة/);
    assert.equal(documentMessage({ type: "passport", status: "rejected" },
      { type: "passport", status: "rejected", rejectReason: "x" }, "n", "a", "p1"), null);
    assert.equal(documentMessage(undefined, { type: "passport", status: "pending" }, "n", "a", "p1"), null);
    assert.equal(documentMessage({ type: "photo", status: "pending" }, { type: "photo", status: "accepted" }, "n", "a", "p1"), null);
    assert.equal(documentMessage({ type: "photo" }, undefined, "n", "a", "p1"), null);
  });

  it("visa: a new or replaced file pushes; other edits don't", () => {
    const path = "pilgrims/p1/documents/visa.pdf";
    const v1 = { type: "visa", status: "accepted", filePath: path, uploadedAt: ts(1000) };
    assert.equal(documentMessage(undefined, v1, "التأشيرة", "أحمد", "p1")?.screen, "visa");
    assert.equal(documentMessage(v1, { ...v1, uploadedAt: ts(2000) }, "التأشيرة", "أحمد", "p1")?.data?.pilgrimId, "p1");
    assert.equal(documentMessage(v1, { ...v1 }, "التأشيرة", "أحمد", "p1"), null);
    assert.equal(documentMessage(undefined, { ...v1, filePath: "" }, "التأشيرة", "أحمد", "p1"), null);
  });
});

/** Log entries for [uid], waiting until there are at least [count]. */
async function pushesFor(uid: string, count: number): Promise<FirebaseFirestore.DocumentData[]> {
  const deadline = Date.now() + 15_000;
  let docs: FirebaseFirestore.DocumentData[] = [];
  while (Date.now() < deadline) {
    docs = (await db().collection(EMULATOR_PUSH_LOG).where("uid", "==", uid).get()).docs.map((d) => d.data());
    if (docs.length >= count) return docs;
    await new Promise((r) => setTimeout(r, 250));
  }
  assert.fail(`want ${count} push(es) for ${uid}, got ${docs.length}`);
}

/** Triggers are async; give them time to (not) run before counting. */
const settle = () => new Promise((r) => setTimeout(r, 2500));

describe("push triggers", () => {
  before(async () => {
    await db().doc("documentTypes/passport").set({ key: "passport", nameAr: "جواز السفر", order: 1 });
  });

  it("an approved payment pushes to the booking's pilgrim account", async () => {
    const b = "pushBooking1";
    await db().doc(`bookings/${b}`).set({
      tripId: "trip1", roomType: "double", payerName: "أحمد", payerPhone: "+201077777771",
      pilgrimIds: [], total: 50000, familyToken: "f", status: "active",
    });
    const pay = db().doc(`bookings/${b}/payments/p1`);
    await pay.set({
      amount: 20000, paidAt: new Date(), method: "cash", receiptPath: "r.jpg", status: "pending", recordedBy: "s",
    });
    await pay.update({ status: "approved" });
    const [push] = await pushesFor(`pilgrim_${b}`, 1);
    assert.equal(push.data.screen, "payments");
    assert.match(push.body, /20,000/);
    // A note edit on the approved payment pushes nothing more.
    await pay.update({ note: "تم" });
    await settle();
    assert.equal((await pushesFor(`pilgrim_${b}`, 1)).length, 1);
  });

  it("a rejected document and a new visa push; a pending upload does not", async () => {
    const b = "pushBooking2";
    const p = "pushPilgrim2";
    await db().doc(`pilgrims/${p}`).set({ bookingId: b, tripId: "trip1", fullNameAr: "منى علي" });
    const passport = db().doc(`pilgrims/${p}/documents/passport`);
    await passport.set({ type: "passport", status: "pending", uploadedBy: "pilgrim", filePath: "x.jpg" });
    await passport.update({ status: "rejected", rejectReason: "الصفحة مقطوعة" });
    const [rej] = await pushesFor(`pilgrim_${b}`, 1);
    assert.equal(rej.data.screen, "documents");
    assert.equal(rej.data.pilgrimId, p);
    assert.match(rej.body, /جواز السفر/);
    assert.match(rej.body, /منى علي/);

    await db().doc(`pilgrims/${p}/documents/visa`).set({
      type: "visa", status: "accepted", uploadedBy: "staff", filePath: `pilgrims/${p}/documents/visa.pdf`,
      uploadedAt: Timestamp.now(),
    });
    const pushes = await pushesFor(`pilgrim_${b}`, 2);
    assert.ok(pushes.some((x) => x.data.screen === "visa" && x.data.pilgrimId === p));

    await passport.update({ status: "pending", rejectReason: null });
    await settle();
    assert.equal((await pushesFor(`pilgrim_${b}`, 2)).length, 2);
  });
});
