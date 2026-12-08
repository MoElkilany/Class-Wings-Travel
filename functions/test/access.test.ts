// Integration tests: run inside `firebase emulators:exec` (see scripts/test-functions.sh).
import { after, before, describe, it } from "node:test";
import assert from "node:assert/strict";
import { getApps, initializeApp as adminApp } from "firebase-admin/app";
import { getAuth as adminAuth } from "firebase-admin/auth";
import { getFirestore as adminDb } from "firebase-admin/firestore";
import { initializeApp, deleteApp, type FirebaseApp } from "firebase/app";
import { connectAuthEmulator, getAuth, signInWithEmailAndPassword, signOut } from "firebase/auth";
import { connectFunctionsEmulator, getFunctions, httpsCallable } from "firebase/functions";

import { CODE_ALPHABET, CODE_LENGTH, generateCode, hashCode, verifyCode } from "../lib/access/codes.js";
import { normalizePhone } from "../lib/shared/phone.js";

const PROJECT = process.env.GCLOUD_PROJECT ?? "demo-class-wings";
if (!getApps().length) adminApp({ projectId: PROJECT });

let app: FirebaseApp;
const PASSWORD = "Test1234!";

async function makeUser(email: string, role: string): Promise<void> {
  try {
    const { uid } = await adminAuth().createUser({ email, password: PASSWORD });
    await adminAuth().setCustomUserClaims(uid, { role });
  } catch (e) {
    if ((e as { code?: string }).code !== "auth/email-already-exists") throw e;
  }
}

async function signInAs(email: string): Promise<void> {
  await signOut(getAuth(app));
  await signInWithEmailAndPassword(getAuth(app), email, PASSWORD);
}

const code = (c: string) => (e: unknown) => {
  assert.equal((e as { code?: string }).code, `functions/${c}`);
  return true;
};

const call = <T>(name: string) =>
  httpsCallable<T, Record<string, unknown>>(getFunctions(app, "europe-west1"), name);
const issue = (subjectType: string, subjectId: string, replace?: boolean) =>
  call("issueAccessCode")({ subjectType, subjectId, ...(replace ? { replace } : {}) });
const revoke = (subjectType: string, subjectId: string) =>
  call("revokeAccessCode")({ subjectType, subjectId });

const db = () => adminDb();
const authCode = async (phone: string) => (await db().doc(`authCodes/${phone}`).get()).data();
const status = async (id: string) => (await db().doc(`accessCodeStatus/${id}`).get()).data();

const booking = (payerPhone: string, extra: Record<string, unknown> = {}) => ({
  tripId: "trip1", roomType: "double", payerName: "أحمد", payerPhone, pilgrimIds: [],
  total: 58000, familyToken: "f", status: "active", ...extra,
});

before(async () => {
  app = initializeApp({ projectId: PROJECT, apiKey: "fake" }, "access-tests");
  connectAuthEmulator(getAuth(app), `http://${process.env.FIREBASE_AUTH_EMULATOR_HOST}`, { disableWarnings: true });
  const [host, port] = (process.env.FUNCTIONS_EMULATOR_HOST ?? "127.0.0.1:5001").split(":");
  connectFunctionsEmulator(getFunctions(app, "europe-west1"), host, Number(port));
  await makeUser("owner-ac@t.test", "owner");
  await makeUser("sales-ac@t.test", "sales");
  await makeUser("acc-ac@t.test", "accountant");
  await db().doc("bookings/b1").set(booking("+201011111111"));
  await db().doc("bookings/b2").set(booking("+201022222222"));
  await db().doc("bookings/b3").set(booking("+201022222222")); // same payer as b2
  await db().doc("bookings/bCancelled").set(booking("+201044444444", { status: "cancelled" }));
  await db().doc("supervisors/s1").set({ name: "مشرف", egyptPhone: "+201055555555", active: true });
  await db().doc("supervisors/sOff").set({ name: "متوقف", egyptPhone: "+201066666666", active: false });
});

after(async () => {
  await deleteApp(app);
});

describe("access code helpers", () => {
  it("codes use the unambiguous alphabet and length", () => {
    for (let i = 0; i < 200; i++) {
      const c = generateCode();
      assert.equal(c.length, CODE_LENGTH);
      assert.ok(CODE_LENGTH >= 6);
      for (const ch of c) assert.ok(CODE_ALPHABET.includes(ch), ch);
    }
    for (const bad of ["0", "O", "1", "I", "L", "l"]) assert.ok(!CODE_ALPHABET.includes(bad));
  });

  it("hash verifies the right code only (case/space-insensitive), salted", () => {
    const h = hashCode("ABC234");
    assert.ok(!h.includes("ABC234"));
    assert.ok(verifyCode("ABC234", h));
    assert.ok(verifyCode("abc 234", h));
    assert.ok(!verifyCode("ABC235", h));
    assert.notEqual(hashCode("ABC234"), h);
    assert.ok(!verifyCode("ABC234", "garbage"));
  });

  it("normalizes phones like the Dart helper", () => {
    assert.equal(normalizePhone("01011111111"), "+201011111111");
    assert.equal(normalizePhone("٠١٠١١١١١١١١"), "+201011111111");
    assert.equal(normalizePhone("0501234567", "saudi"), "+966501234567");
    assert.equal(normalizePhone("123"), null);
  });
});

describe("issueAccessCode", () => {
  it("sales issues a booking code: hash stored, bound to the payer phone, plain code returned once", async () => {
    await signInAs("sales-ac@t.test");
    const res = await issue("booking", "b1");
    const plain = res.data.code as string;
    assert.match(plain, new RegExp(`^[${CODE_ALPHABET}]{${CODE_LENGTH}}$`));
    assert.equal(res.data.phone, "+201011111111");
    const stored = await authCode("+201011111111");
    assert.equal(stored?.subjectType, "booking");
    assert.equal(stored?.subjectId, "b1");
    assert.equal(stored?.revoked, false);
    assert.equal(stored?.failedAttempts, 0);
    assert.ok(!JSON.stringify(stored).includes(plain), "plain code must not be stored");
    assert.ok(verifyCode(plain, stored?.codeHash));
    const st = await status("booking_b1");
    assert.equal(st?.phone, "+201011111111");
    assert.equal(st?.revoked, false);
    assert.ok(!JSON.stringify(st).includes(plain));
  });

  it("regenerating replaces the hash: the old code stops working", async () => {
    await signInAs("sales-ac@t.test");
    const first = (await issue("booking", "b1")).data.code as string;
    const second = (await issue("booking", "b1")).data.code as string;
    const stored = await authCode("+201011111111");
    assert.ok(verifyCode(second, stored?.codeHash));
    if (first !== second) assert.ok(!verifyCode(first, stored?.codeHash));
  });

  it("owner issues a supervisor code bound to the Egypt number", async () => {
    await signInAs("owner-ac@t.test");
    const res = await issue("supervisor", "s1");
    assert.equal(res.data.phone, "+201055555555");
    const stored = await authCode("+201055555555");
    assert.equal(stored?.subjectType, "supervisor");
    assert.ok(verifyCode(res.data.code as string, stored?.codeHash));
  });

  it("a phone with a live code for another booking needs replace", async () => {
    await signInAs("sales-ac@t.test");
    await issue("booking", "b2");
    await assert.rejects(issue("booking", "b3"), code("already-exists"));
    assert.equal((await authCode("+201022222222"))?.subjectId, "b2");
    await issue("booking", "b3", true);
    assert.equal((await authCode("+201022222222"))?.subjectId, "b3");
    assert.equal((await status("booking_b2"))?.revoked, true);
    assert.equal((await status("booking_b3"))?.revoked, false);
  });

  it("after the payer phone changes, the code on the old phone is revoked", async () => {
    await signInAs("sales-ac@t.test");
    await db().doc("bookings/bMove").set(booking("+201077777777"));
    await issue("booking", "bMove");
    await db().doc("bookings/bMove").update({ payerPhone: "+201088888888" });
    await issue("booking", "bMove");
    assert.equal((await authCode("+201077777777"))?.revoked, true);
    assert.equal((await authCode("+201088888888"))?.subjectId, "bMove");
    assert.equal((await status("booking_bMove"))?.phone, "+201088888888");
  });

  it("refuses cancelled bookings, inactive supervisors, unknown subjects, bad types", async () => {
    await signInAs("sales-ac@t.test");
    await assert.rejects(issue("booking", "bCancelled"), code("failed-precondition"));
    await assert.rejects(issue("supervisor", "sOff"), code("failed-precondition"));
    await assert.rejects(issue("booking", "nope"), code("not-found"));
    await assert.rejects(issue("pilgrim", "b1"), code("invalid-argument"));
  });

  it("accountant and signed-out callers cannot issue", async () => {
    await signInAs("acc-ac@t.test");
    await assert.rejects(issue("booking", "b1"), code("permission-denied"));
    await signOut(getAuth(app));
    await assert.rejects(issue("booking", "b1"), code("unauthenticated"));
  });
});

describe("revokeAccessCode", () => {
  it("sales revokes: code and status marked revoked; a new code works again", async () => {
    await signInAs("sales-ac@t.test");
    await db().doc("bookings/bRev").set(booking("+201099999999"));
    await issue("booking", "bRev");
    await revoke("booking", "bRev");
    assert.equal((await authCode("+201099999999"))?.revoked, true);
    const st = await status("booking_bRev");
    assert.equal(st?.revoked, true);
    assert.ok(st?.revokedBy);
    const again = await issue("booking", "bRev");
    const stored = await authCode("+201099999999");
    assert.equal(stored?.revoked, false);
    assert.ok(verifyCode(again.data.code as string, stored?.codeHash));
  });

  it("revoking without a code is not-found; accountant cannot revoke", async () => {
    await signInAs("sales-ac@t.test");
    await assert.rejects(revoke("supervisor", "sOff"), code("not-found"));
    await signInAs("acc-ac@t.test");
    await assert.rejects(revoke("booking", "b1"), code("permission-denied"));
  });
});
