// Integration tests for the booking-totals triggers (run inside
// `firebase emulators:exec`, see scripts/test-functions.sh). Writes go
// through the Admin SDK; the triggers run in the functions emulator, so
// every check waits until the booking settles on the expected values.
import { before, describe, it } from "node:test";
import assert from "node:assert/strict";
import { getApps, initializeApp as adminApp } from "firebase-admin/app";
import { getFirestore } from "firebase-admin/firestore";

import { affectsTotals, computeTotals } from "../lib/payments/index.js";

const PROJECT = process.env.GCLOUD_PROJECT ?? "demo-class-wings";
if (!getApps().length) adminApp({ projectId: PROJECT });
const db = () => getFirestore();

const booking = (total: number) => ({
  tripId: "trip1", roomType: "double", payerName: "أحمد", payerPhone: "+201077777777",
  pilgrimIds: [], total, familyToken: "f", status: "active",
});
const payment = (amount: number, status = "pending") => ({
  amount, paidAt: new Date(), method: "cash", receiptPath: "bookings/x/receipts/y.jpg",
  status, recordedBy: "sales",
});

/** Wait until the booking shows [paid, remaining] (triggers are async). */
async function settles(bookingId: string, paid: number, remaining: number): Promise<void> {
  const deadline = Date.now() + 15_000;
  let last: FirebaseFirestore.DocumentData | undefined;
  while (Date.now() < deadline) {
    last = (await db().doc(`bookings/${bookingId}`).get()).data();
    if (last?.paid === paid && last?.remaining === remaining) return;
    await new Promise((r) => setTimeout(r, 250));
  }
  assert.fail(`bookings/${bookingId}: want paid=${paid} remaining=${remaining}, got paid=${last?.paid} remaining=${last?.remaining}`);
}

const pay = (bookingId: string, id: string) => db().doc(`bookings/${bookingId}/payments/${id}`);

describe("totals helpers", () => {
  it("sums approved payments only; remaining can go negative", () => {
    assert.deepEqual(computeTotals(100, []), { paid: 0, remaining: 100 });
    assert.deepEqual(
      computeTotals(100, [payment(30, "approved"), payment(50, "pending"), payment(20, "rejected"), payment(90, "approved")]),
      { paid: 120, remaining: -20 },
    );
    assert.deepEqual(computeTotals(100, [{ amount: 1.5, status: "approved" }, { status: "approved" }]), { paid: 0, remaining: 100 });
    assert.deepEqual(computeTotals(undefined, []), { paid: 0, remaining: 0 });
  });

  it("only changes that touch an approved amount recompute", () => {
    assert.equal(affectsTotals(undefined, payment(10)), false);
    assert.equal(affectsTotals(payment(10), payment(20)), false);
    assert.equal(affectsTotals(payment(10), payment(10, "rejected")), false);
    assert.equal(affectsTotals(payment(10), payment(10, "approved")), true);
    assert.equal(affectsTotals(payment(10, "approved"), payment(10, "rejected")), true);
    assert.equal(affectsTotals(payment(10, "approved"), payment(20, "approved")), true);
    assert.equal(affectsTotals(payment(10, "approved"), { ...payment(10, "approved"), note: "x" }), false);
    assert.equal(affectsTotals(payment(10, "approved"), undefined), true);
  });
});

describe("onBookingWrite / onPaymentWrite", () => {
  before(async () => {
    await db().doc("bookings/pt1").set(booking(60000));
  });

  it("a new booking starts at paid 0, remaining = total", async () => {
    await settles("pt1", 0, 60000);
  });

  it("a pending payment does not count", async () => {
    await pay("pt1", "a").set(payment(20000));
    await new Promise((r) => setTimeout(r, 1500));
    await settles("pt1", 0, 60000);
  });

  it("approve counts the payment", async () => {
    await pay("pt1", "a").update({ status: "approved", reviewedBy: "acc", reviewedAt: new Date() });
    await settles("pt1", 20000, 40000);
  });

  it("a second approved payment adds up", async () => {
    await pay("pt1", "b").set(payment(15000));
    await pay("pt1", "b").update({ status: "approved" });
    await settles("pt1", 35000, 25000);
  });

  it("reject (after approval) removes it again", async () => {
    await pay("pt1", "b").update({ status: "rejected", rejectReason: "مكرر" });
    await settles("pt1", 20000, 40000);
  });

  it("editing an approved amount follows the new amount", async () => {
    await pay("pt1", "a").update({ amount: 25000 });
    await settles("pt1", 25000, 35000);
  });

  it("changing the booking total (discount) recomputes remaining", async () => {
    await db().doc("bookings/pt1").update({ total: 55000 });
    await settles("pt1", 25000, 30000);
  });

  it("deleting an approved payment removes it", async () => {
    await pay("pt1", "a").delete();
    await settles("pt1", 0, 55000);
  });

  it("overpayment shows as negative remaining", async () => {
    await pay("pt1", "c").set(payment(60000, "approved"));
    await settles("pt1", 60000, -5000);
  });

  it("clients' stale values are corrected (the booking trigger owns them)", async () => {
    await db().doc("bookings/pt1").update({ paid: 1, remaining: 2 });
    await settles("pt1", 60000, -5000);
  });

  it("concurrent approvals on one booking are all counted", async () => {
    await db().doc("bookings/pt2").set(booking(100000));
    await settles("pt2", 0, 100000);
    const ids = ["c1", "c2", "c3", "c4", "c5"];
    await Promise.all(ids.map((id) => pay("pt2", id).set(payment(10000))));
    await Promise.all(ids.map((id) => pay("pt2", id).update({ status: "approved" })));
    await settles("pt2", 50000, 50000);
  });
});
