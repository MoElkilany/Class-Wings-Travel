// Family page backend: getFamilyTimeline (public HTTPS) and the
// onTripCompleted push, against the emulators.
import { describe, it, before } from "node:test";
import assert from "node:assert/strict";
import { getApps, initializeApp as adminApp } from "firebase-admin/app";
import { Timestamp, getFirestore } from "firebase-admin/firestore";

import { EMULATOR_PUSH_LOG } from "../lib/push/send.js";
import { MILESTONES, buildTimeline } from "../lib/family/timeline.js";

const PROJECT = process.env.GCLOUD_PROJECT ?? "demo-class-wings";
if (!getApps().length) adminApp({ projectId: PROJECT });
const db = () => getFirestore();

const TRIP = "famTrip";
const TOKEN = "famTokenAbc23456789xyzAB";
const CANCELLED = "famCancelledTok23456789x";
const ts = (iso: string) => Timestamp.fromDate(new Date(iso));

const fnHost = process.env.FUNCTIONS_EMULATOR_HOST ?? "127.0.0.1:5001";
const timeline = (query: string, init?: RequestInit) =>
  fetch(`http://${fnHost}/${PROJECT}/europe-west1/getFamilyTimeline${query}`, init);

/** Certificate pushes to [topic] (the setup's milestones push there too). */
async function certificatePushes(topic: string, count: number, waitMs = 15_000) {
  const deadline = Date.now() + waitMs;
  let docs: FirebaseFirestore.DocumentData[] = [];
  while (Date.now() < deadline) {
    docs = (await db().collection(EMULATOR_PUSH_LOG).where("topic", "==", topic).get()).docs
      .map((d) => d.data())
      .filter((d) => d.data?.screen === "certificate");
    if (docs.length >= count) return docs;
    await new Promise((r) => setTimeout(r, 250));
  }
  return docs;
}

before(async () => {
  await db().doc(`trips/${TRIP}`).set({
    name: "عمرة رجب", type: "umrah", status: "ongoing", seats: 40,
    startDate: ts("2027-01-10T00:00:00Z"), endDate: ts("2027-01-25T00:00:00Z"),
    prices: { quad: 50000, triple: 55000, double: 60000 }, supervisorIds: { primary: "s1" },
  });
  const booking = {
    tripId: TRIP, roomType: "quad", payerName: "محمد علي", payerPhone: "+201011111111",
    pilgrimIds: ["p1"], total: 50000, discount: 0, status: "active",
  };
  await db().doc("bookings/famB1").set({ ...booking, familyToken: TOKEN });
  await db().doc("bookings/famB2").set({ ...booking, familyToken: CANCELLED, status: "cancelled" });
  await db().doc(`trips/${TRIP}/milestones/hotel_makkah`).set({
    key: "hotel_makkah", labelAr: "وصلنا فندق مكة", at: ts("2027-01-10T20:00:00Z"), createdBy: "s1",
  });
  await db().doc(`trips/${TRIP}/milestones/airport`).set({
    key: "airport", labelAr: "في المطار", at: ts("2027-01-10T05:00:00Z"), createdBy: "s1",
  });
  await db().doc(`trips/${TRIP}/milestones/c1`).set({
    key: "custom", labelAr: "زيارة جبل أحد", at: ts("2027-01-18T09:00:00Z"), createdBy: "s1",
  });
});

describe("buildTimeline", () => {
  it("sorts done steps, keeps custom ones, lists the fixed steps left", () => {
    const at = (iso: string) => ({ toDate: () => new Date(iso) });
    const t = buildTimeline({ name: " عمرة ", status: "ongoing" }, [
      { key: "umrah_done", labelAr: "خلصنا العمرة", at: at("2027-01-11T10:00:00Z") },
      { key: "airport", labelAr: "في المطار", at: at("2027-01-10T05:00:00Z") },
      { key: "custom", labelAr: "  ", at: at("2027-01-12T00:00:00Z") }, // no label: dropped
      { key: "custom", labelAr: "زيارة", at: null }, // no time: dropped
    ]);
    assert.equal(t.trip.name, "عمرة");
    assert.deepEqual(t.done.map((d) => d.key), ["airport", "umrah_done"]);
    assert.deepEqual(t.upcoming.map((u) => u.key), ["arrived_jeddah", "hotel_makkah", "to_madinah", "hotel_madinah", "return"]);
    assert.equal(MILESTONES.length, 7);
  });
});

describe("getFamilyTimeline", () => {
  it("returns the trip and milestones only, oldest first", async () => {
    const res = await timeline(`?token=${TOKEN}`);
    assert.equal(res.status, 200);
    const body = await res.json();
    assert.deepEqual(Object.keys(body).sort(), ["done", "trip", "upcoming"]);
    assert.deepEqual(body.trip, {
      name: "عمرة رجب", type: "umrah", status: "ongoing",
      startDate: "2027-01-10T00:00:00.000Z", endDate: "2027-01-25T00:00:00.000Z",
    });
    assert.deepEqual(body.done.map((d: { label: string }) => d.label), ["في المطار", "وصلنا فندق مكة", "زيارة جبل أحد"]);
    assert.equal(body.upcoming[0].key, "arrived_jeddah");
    // No personal data, money or staff ids anywhere in the answer.
    const raw = JSON.stringify(body);
    for (const secret of ["محمد علي", "+2010", "50000", "s1", "famB1", "p1", "pilgrim"]) {
      assert.ok(!raw.includes(secret), `leaked ${secret}`);
    }
    assert.match(res.headers.get("cache-control") ?? "", /max-age=30/);
  });

  it("404 for an unknown token or a cancelled booking", async () => {
    assert.equal((await timeline("?token=unknownToken23456789abcd")).status, 404);
    assert.equal((await timeline(`?token=${CANCELLED}`)).status, 404);
  });

  it("400 for a missing or malformed token; GET only", async () => {
    assert.equal((await timeline("")).status, 400);
    assert.equal((await timeline("?token=short")).status, 400);
    assert.equal((await timeline("?token=has%2Fslash%2Fand.dots.xxxxxxxx")).status, 400);
    assert.equal((await timeline(`?token=${TOKEN}`, { method: "POST" })).status, 405);
  });
});

describe("onTripCompleted", () => {
  it("pushes 'certificate ready' once when the trip becomes completed", async () => {
    await db().doc(`trips/${TRIP}`).update({ name: "عمرة رجب ١٥ يوم" }); // not a completion
    await db().doc(`trips/${TRIP}`).update({ status: "completed" });
    const [p] = await certificatePushes(`trip_${TRIP}`, 1);
    assert.ok(p, "no certificate push");
    assert.equal(p.title, "شهادة العمرة جاهزة");
    assert.equal(p.data.screen, "certificate");
    await db().doc(`trips/${TRIP}`).update({ name: "عمرة رجب" }); // still completed: no repeat
    const again = await certificatePushes(`trip_${TRIP}`, 2, 3000);
    assert.equal(again.length, 1);
  });
});
