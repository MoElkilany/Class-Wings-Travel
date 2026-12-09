// Supervisor trip work: gathering/milestone pushes, closeGathering and
// broadcastToTrip, against the emulators (topic pushes land in
// `emulatorPushLog` with a `topic` field — see src/push/send.ts).
import { after, before, describe, it } from "node:test";
import assert from "node:assert/strict";
import { getApps, initializeApp as adminApp } from "firebase-admin/app";
import { getAuth as adminAuth } from "firebase-admin/auth";
import { Timestamp, getFirestore } from "firebase-admin/firestore";
import { deleteApp, initializeApp, type FirebaseApp } from "firebase/app";
import { connectAuthEmulator, getAuth, signInWithCustomToken, signOut } from "firebase/auth";
import { connectFunctionsEmulator, getFunctions, httpsCallable } from "firebase/functions";

import { broadcastMessage, gatheringMessage, milestoneMessage, tripTime } from "../lib/activity/messages.js";
import { EMULATOR_PUSH_LOG } from "../lib/push/send.js";

const PROJECT = process.env.GCLOUD_PROJECT ?? "demo-class-wings";
if (!getApps().length) adminApp({ projectId: PROJECT });
const db = () => getFirestore();
let app: FirebaseApp;

const TRIP = "actTrip";
const OTHER = "actOther";

async function signInAs(claims: Record<string, unknown>, uid: string): Promise<void> {
  await signOut(getAuth(app));
  await signInWithCustomToken(getAuth(app), await adminAuth().createCustomToken(uid, claims));
}
const asSupervisor = (id: string) => signInAs({ role: "supervisor", supervisorId: id }, `supervisor_${id}`);

const call = (name: string) => httpsCallable<Record<string, unknown>, Record<string, unknown>>(getFunctions(app, "europe-west1"), name);
const close = (tripId: string, gatheringId: string) => call("closeGathering")({ tripId, gatheringId });
const broadcast = (tripId: string, message: string) => call("broadcastToTrip")({ tripId, message });

const code = (c: string) => (e: unknown) => {
  assert.equal((e as { code?: string }).code, `functions/${c}`);
  return true;
};

/** Topic log entries, waiting until there are at least [count]. */
async function topicPushes(topic: string, count: number): Promise<FirebaseFirestore.DocumentData[]> {
  const deadline = Date.now() + 15_000;
  let docs: FirebaseFirestore.DocumentData[] = [];
  while (Date.now() < deadline) {
    docs = (await db().collection(EMULATOR_PUSH_LOG).where("topic", "==", topic).get()).docs.map((d) => d.data());
    if (docs.length >= count) return docs;
    await new Promise((r) => setTimeout(r, 250));
  }
  assert.fail(`want ${count} push(es) to ${topic}, got ${docs.length}`);
}

const pilgrim = (id: string, tripId = TRIP) =>
  db().doc(`pilgrims/${id}`).set({ bookingId: "bx", tripId, fullNameAr: id, fullNameEn: id, gender: "male",
    birthDate: Timestamp.now(), passportNumber: "P", passportExpiry: Timestamp.now() });

const gathering = (id: string, extra: Record<string, unknown> = {}) =>
  db().doc(`trips/${TRIP}/gatherings/${id}`).set({
    title: "زيارة أحد", type: "visit", scheduledAt: Timestamp.now(), locationText: "باب الفندق",
    status: "open", createdBy: "s1", ...extra,
  });

const attendance = async (gid: string) =>
  Object.fromEntries((await db().collection(`trips/${TRIP}/gatherings/${gid}/attendance`).get()).docs.map((d) => [d.id, d.data()]));

before(async () => {
  app = initializeApp({ projectId: PROJECT, apiKey: "fake" }, "activity-tests");
  connectAuthEmulator(getAuth(app), `http://${process.env.FIREBASE_AUTH_EMULATOR_HOST}`, { disableWarnings: true });
  const [host, port] = (process.env.FUNCTIONS_EMULATOR_HOST ?? "127.0.0.1:5001").split(":");
  connectFunctionsEmulator(getFunctions(app, "europe-west1"), host, Number(port));
  const trip = { name: "عمرة", status: "published", type: "umrah", seats: 40, prices: { quad: 1, triple: 1, double: 1 } };
  await db().doc(`trips/${TRIP}`).set({ ...trip, supervisorIds: { primary: "s1", backup: "s2" } });
  await db().doc(`trips/${OTHER}`).set({ ...trip, supervisorIds: { primary: "s9" } });
  await db().doc("supervisors/s1").set({ name: "الشيخ خالد", egyptPhone: "+201055555555", active: true });
  await Promise.all(["pa", "pb", "pc", "pd"].map((id) => pilgrim(id)));
  await pilgrim("pOther", OTHER);
});

after(async () => {
  await deleteApp(app);
});

describe("activity messages", () => {
  it("gathering: title, Makkah-time and place; falls back to the type", () => {
    const at = new Date(Date.UTC(2027, 0, 12, 14, 30)); // 17:30 in Makkah
    const m = gatheringMessage({ title: "زيارة أحد", type: "visit", scheduledAt: { toDate: () => at }, locationText: "باب الفندق" });
    assert.equal(m.title, "تجمع: زيارة أحد");
    assert.match(m.body, /باب الفندق/);
    assert.ok(m.body.includes(tripTime(at)));
    assert.match(tripTime(at), /٥:٣٠|5:30/);
    assert.equal(m.screen, "home");
    assert.equal(gatheringMessage({ type: "bus" }).title, "تجمع: أتوبيس");
  });

  it("milestone needs a label; broadcast names the sender", () => {
    assert.equal(milestoneMessage({ labelAr: "  " }), null);
    assert.equal(milestoneMessage({ labelAr: "وصلنا جدة" })?.body, "وصلنا جدة");
    assert.equal(broadcastMessage("اتجمعوا", "الشيخ خالد").title, "رسالة من الشيخ خالد");
    assert.equal(broadcastMessage("اتجمعوا", "").title, "رسالة من كلاس وينجز");
  });
});

describe("triggers", () => {
  it("a new gathering pushes its time and place to the trip topic, once", async () => {
    await gathering("gPush");
    const [p] = await topicPushes(`trip_${TRIP}`, 1);
    assert.equal(p.title, "تجمع: زيارة أحد");
    assert.match(p.body, /باب الفندق/);
    assert.equal(p.data.screen, "home");
    // Updates (marks, closing) don't push again.
    await db().doc(`trips/${TRIP}/gatherings/gPush`).update({ status: "closed" });
    await new Promise((r) => setTimeout(r, 2500));
    const after = await topicPushes(`trip_${TRIP}`, 1);
    assert.equal(after.filter((x) => x.title === "تجمع: زيارة أحد").length, 1);
  });

  it("a new milestone pushes its label; the second supervisor's write of it doesn't", async () => {
    const ref = db().doc(`trips/${OTHER}/milestones/arrived_jeddah`);
    await ref.set({ key: "arrived_jeddah", labelAr: "وصلنا جدة", at: Timestamp.now(), createdBy: "s9" });
    const [p] = await topicPushes(`trip_${OTHER}`, 1);
    assert.equal((p.title as string).length > 0, true);
    assert.equal(p.body, "وصلنا جدة");
    await ref.set({ key: "arrived_jeddah", labelAr: "وصلنا جدة", at: Timestamp.now(), createdBy: "s9" });
    await new Promise((r) => setTimeout(r, 2500));
    const all = await topicPushes(`trip_${OTHER}`, 1);
    assert.equal(all.filter((x) => x.body === "وصلنا جدة").length, 1);
  });
});

describe("closeGathering", () => {
  it("marks every unmarked pilgrim of the trip absent, keeps marks, closes", async () => {
    await gathering("gClose");
    const marks = db().collection(`trips/${TRIP}/gatherings/gClose/attendance`);
    // Two supervisors marking the same gathering: one doc per pilgrim.
    await marks.doc("pa").set({ status: "present", markedBy: "s1", markedAt: Timestamp.now() });
    await marks.doc("pb").set({ status: "excused", markedBy: "s2", markedAt: Timestamp.now() });
    await asSupervisor("s2"); // the backup may close too
    const res = await close(TRIP, "gClose");
    assert.deepEqual(res.data, { absent: 2, present: 1, total: 4 });
    const a = await attendance("gClose");
    assert.deepEqual(Object.keys(a).sort(), ["pa", "pb", "pc", "pd"]);
    assert.equal(a.pa.status, "present");
    assert.equal(a.pb.status, "excused");
    assert.equal(a.pc.status, "absent");
    assert.equal(a.pc.markedBy, "s2");
    assert.ok(!("pOther" in a)); // other trips' pilgrims are left alone
    const g = (await db().doc(`trips/${TRIP}/gatherings/gClose`).get()).data()!;
    assert.equal(g.status, "closed");
    assert.ok(g.closedAt);
    // Again: nothing new to mark, closedAt kept.
    const again = await close(TRIP, "gClose");
    assert.equal(again.data.absent, 0);
    const g2 = (await db().doc(`trips/${TRIP}/gatherings/gClose/`).get()).data()!;
    assert.equal(g2.closedAt.toMillis(), g.closedAt.toMillis());
  });

  it("only an assigned supervisor or the owner; bad input and missing docs fail", async () => {
    await gathering("gGuard");
    await asSupervisor("s9");
    await assert.rejects(close(TRIP, "gGuard"), code("permission-denied"));
    await signInAs({ role: "pilgrim", bookingId: "bx", tripId: TRIP }, "pilgrim_bx");
    await assert.rejects(close(TRIP, "gGuard"), code("permission-denied"));
    await signInAs({ role: "sales" }, "sales-act");
    await assert.rejects(close(TRIP, "gGuard"), code("permission-denied"));
    await signOut(getAuth(app));
    await assert.rejects(close(TRIP, "gGuard"), code("unauthenticated"));
    await asSupervisor("s1");
    await assert.rejects(close(TRIP, "nope"), code("not-found"));
    await assert.rejects(close("noTrip", "gGuard"), code("not-found"));
    await assert.rejects(call("closeGathering")({ tripId: TRIP }), code("invalid-argument"));
    await signInAs({ role: "owner" }, "owner-act");
    assert.equal((await close(TRIP, "gGuard")).data.absent, 4);
  });
});

describe("broadcastToTrip", () => {
  it("sends the text to the trip topic under the supervisor's name", async () => {
    await asSupervisor("s1");
    await broadcast(TRIP, "الأتوبيس هيتحرك الساعة ٥");
    const pushes = await topicPushes(`trip_${TRIP}`, 1);
    const p = pushes.find((x) => x.body === "الأتوبيس هيتحرك الساعة ٥");
    assert.ok(p);
    assert.equal(p.title, "رسالة من الشيخ خالد");
  });

  it("staff may broadcast; unassigned supervisors, pilgrims and empty or long text can't", async () => {
    await signInAs({ role: "sales" }, "sales-act");
    await broadcast(TRIP, "تنبيه من الشركة");
    const p = (await topicPushes(`trip_${TRIP}`, 1)).find((x) => x.body === "تنبيه من الشركة");
    assert.equal(p?.title, "رسالة من كلاس وينجز");
    await signInAs({ role: "accountant" }, "acc-act");
    await assert.rejects(broadcast(TRIP, "x"), code("permission-denied"));
    await asSupervisor("s9");
    await assert.rejects(broadcast(TRIP, "x"), code("permission-denied"));
    await signInAs({ role: "pilgrim", bookingId: "bx", tripId: TRIP }, "pilgrim_bx");
    await assert.rejects(broadcast(TRIP, "x"), code("permission-denied"));
    await asSupervisor("s1");
    await assert.rejects(broadcast(TRIP, "   "), code("invalid-argument"));
    await assert.rejects(broadcast(TRIP, "ا".repeat(501)), code("invalid-argument"));
  });
});
