// Integration tests: run inside `firebase emulators:exec` (see scripts/test-functions.sh).
import { after, before, describe, it } from "node:test";
import assert from "node:assert/strict";
import { getApps, initializeApp as adminApp } from "firebase-admin/app";
import { getAuth as adminAuth } from "firebase-admin/auth";
import { getFirestore as adminDb, Timestamp } from "firebase-admin/firestore";
import { initializeApp, deleteApp, type FirebaseApp } from "firebase/app";
import { connectAuthEmulator, getAuth, signInWithCustomToken, signOut } from "firebase/auth";
import { connectFunctionsEmulator, getFunctions, httpsCallable } from "firebase/functions";

import { hashCode } from "../lib/access/codes.js";

const PROJECT = process.env.GCLOUD_PROJECT ?? "demo-class-wings";
if (!getApps().length) adminApp({ projectId: PROJECT });

let app: FirebaseApp;
const db = () => adminDb();

const login = (phone: unknown, code: unknown) =>
  httpsCallable<unknown, { token: string; role: string }>(getFunctions(app, "europe-west1"), "loginWithAccessCode")(
    { phone, code },
  );

/** Asserts an HttpsError with [code] and details.reason [reason]; returns details. */
async function rejectsWith(p: Promise<unknown>, code: string, reason: string): Promise<Record<string, unknown>> {
  try {
    await p;
  } catch (e) {
    const err = e as { code?: string; details?: Record<string, unknown> };
    assert.equal(err.code, `functions/${code}`);
    assert.equal(err.details?.reason, reason);
    return err.details ?? {};
  }
  assert.fail("expected the call to fail");
}

/** Writes `authCodes/{phone}` the way issueAccessCode does. */
async function seedCode(phone: string, plain: string, subjectType: string, subjectId: string,
  extra: Record<string, unknown> = {}) {
  await db().doc(`authCodes/${phone}`).set({
    codeHash: hashCode(plain), subjectType, subjectId,
    failedAttempts: 0, lockedUntil: null, revoked: false,
    issuedAt: Timestamp.now(), issuedBy: "test", ...extra,
  });
}

const authCode = async (phone: string) => (await db().doc(`authCodes/${phone}`).get()).data();

async function claimsAfterSignIn(token: string) {
  const cred = await signInWithCustomToken(getAuth(app), token);
  const res = await cred.user.getIdTokenResult();
  await signOut(getAuth(app));
  return { uid: cred.user.uid, claims: res.claims };
}

const booking = (payerPhone: string, extra: Record<string, unknown> = {}) => ({
  tripId: "tripL", roomType: "double", payerName: "أحمد", payerPhone, pilgrimIds: [],
  total: 58000, familyToken: "f", status: "active", ...extra,
});

before(async () => {
  app = initializeApp({ projectId: PROJECT, apiKey: "fake" }, "login-tests");
  connectAuthEmulator(getAuth(app), `http://${process.env.FIREBASE_AUTH_EMULATOR_HOST}`, { disableWarnings: true });
  const [host, port] = (process.env.FUNCTIONS_EMULATOR_HOST ?? "127.0.0.1:5001").split(":");
  connectFunctionsEmulator(getFunctions(app, "europe-west1"), host, Number(port));
  await db().doc("bookings/bL1").set(booking("+201111111111"));
  await db().doc("bookings/bL2").set(booking("+201122222222"));
  await db().doc("bookings/bLCancel").set(booking("+201133333333", { status: "cancelled" }));
  await db().doc("bookings/bLMoved").set(booking("+201144444444"));
  await db().doc("supervisors/sL1").set({ name: "مشرف", egyptPhone: "+201155555555", active: true });
  await db().doc("supervisors/sLOff").set({ name: "متوقف", egyptPhone: "+201166666666", active: false });
});

after(async () => {
  await deleteApp(app);
});

describe("loginWithAccessCode", () => {
  it("a pilgrim code returns a token with role, bookingId and tripId claims", async () => {
    await seedCode("+201111111111", "ABC234", "booking", "bL1");
    const res = await login("01111111111", "abc 234"); // local format, lower case, space
    assert.equal(res.data.role, "pilgrim");
    const { uid, claims } = await claimsAfterSignIn(res.data.token);
    assert.equal(uid, "pilgrim_bL1");
    assert.equal(claims.role, "pilgrim");
    assert.equal(claims.bookingId, "bL1");
    assert.equal(claims.tripId, "tripL");
    assert.equal(claims.supervisorId, undefined);
    // Claims are stored on the account too (they survive a new sign-in).
    const user = await adminAuth().getUser("pilgrim_bL1");
    assert.equal(user.customClaims?.bookingId, "bL1");
  });

  it("a supervisor code returns a token with role and supervisorId claims", async () => {
    await seedCode("+201155555555", "SUP234", "supervisor", "sL1");
    const res = await login("+201155555555", "SUP234");
    assert.equal(res.data.role, "supervisor");
    const { uid, claims } = await claimsAfterSignIn(res.data.token);
    assert.equal(uid, "supervisor_sL1");
    assert.equal(claims.role, "supervisor");
    assert.equal(claims.supervisorId, "sL1");
    assert.equal(claims.bookingId, undefined);
    assert.equal((await db().doc("supervisors/sL1").get()).data()?.authUid, "supervisor_sL1");
  });

  it("logging in twice reuses the same account", async () => {
    await seedCode("+201111111111", "ABC234", "booking", "bL1");
    const a = await claimsAfterSignIn((await login("01111111111", "ABC234")).data.token);
    const b = await claimsAfterSignIn((await login("01111111111", "ABC234")).data.token);
    assert.equal(a.uid, b.uid);
  });

  it("a wrong code counts down the attempts; a right code resets the count", async () => {
    await seedCode("+201122222222", "RGHT22", "booking", "bL2");
    const d1 = await rejectsWith(login("01122222222", "WRNG22"), "permission-denied", "wrong-code");
    assert.equal(d1.attemptsLeft, 4);
    const d2 = await rejectsWith(login("01122222222", "WRNG33"), "permission-denied", "wrong-code");
    assert.equal(d2.attemptsLeft, 3);
    assert.equal((await authCode("+201122222222"))?.failedAttempts, 2);
    await login("01122222222", "RGHT22");
    assert.equal((await authCode("+201122222222"))?.failedAttempts, 0);
  });

  it("5 wrong codes lock the phone for 15 minutes, even for the right code", async () => {
    await seedCode("+201122222222", "RGHT22", "booking", "bL2");
    for (let i = 0; i < 4; i++) {
      await rejectsWith(login("01122222222", "WRNG22"), "permission-denied", "wrong-code");
    }
    const locked = await rejectsWith(login("01122222222", "WRNG22"), "resource-exhausted", "locked");
    assert.equal(locked.minutesLeft, 15);
    const stored = await authCode("+201122222222");
    const until = (stored?.lockedUntil as Timestamp).toMillis();
    assert.ok(until > Date.now() + 14 * 60_000 && until <= Date.now() + 15 * 60_000);
    await rejectsWith(login("01122222222", "RGHT22"), "resource-exhausted", "locked");
  });

  it("after the lock expires, the right code works and the count starts over", async () => {
    await seedCode("+201122222222", "RGHT22", "booking", "bL2",
      { failedAttempts: 0, lockedUntil: Timestamp.fromMillis(Date.now() - 1000) });
    const d = await rejectsWith(login("01122222222", "WRNG22"), "permission-denied", "wrong-code");
    assert.equal(d.attemptsLeft, 4);
    const res = await login("01122222222", "RGHT22");
    assert.equal(res.data.role, "pilgrim");
    const stored = await authCode("+201122222222");
    assert.equal(stored?.failedAttempts, 0);
    assert.equal(stored?.lockedUntil, null);
  });

  it("a revoked code is refused (and says so only for the right code)", async () => {
    await seedCode("+201111111111", "ABC234", "booking", "bL1", { revoked: true });
    await rejectsWith(login("01111111111", "ABC234"), "permission-denied", "revoked");
    await rejectsWith(login("01111111111", "XYZ234"), "permission-denied", "wrong-code");
  });

  it("an unknown phone is a plain wrong-code error", async () => {
    const d = await rejectsWith(login("01199999999", "ABC234"), "permission-denied", "wrong-code");
    assert.equal(d.attemptsLeft, undefined);
  });

  it("refuses cancelled bookings, inactive supervisors and codes left on an old phone", async () => {
    await seedCode("+201133333333", "CAN234", "booking", "bLCancel");
    await rejectsWith(login("01133333333", "CAN234"), "failed-precondition", "inactive");
    await seedCode("+201166666666", "FFF234", "supervisor", "sLOff");
    await rejectsWith(login("01166666666", "FFF234"), "failed-precondition", "inactive");
    // The booking's payer phone changed but the old code was not revoked.
    await seedCode("+201177777777", "MVE234", "booking", "bLMoved");
    await rejectsWith(login("01177777777", "MVE234"), "failed-precondition", "inactive");
  });

  it("rejects malformed input without touching the counter", async () => {
    await seedCode("+201111111111", "ABC234", "booking", "bL1");
    await rejectsWith(login("123", "ABC234"), "invalid-argument", "invalid-input");
    await rejectsWith(login("01111111111", "AB"), "invalid-argument", "invalid-input");
    await rejectsWith(login("01111111111", "ABC10O"), "invalid-argument", "invalid-input");
    await rejectsWith(login(42, null), "invalid-argument", "invalid-input");
    assert.equal((await authCode("+201111111111"))?.failedAttempts, 0);
  });

  it("works with a code issued by issueAccessCode", async () => {
    // Issue as sales through the real function, then log in with the plain code.
    await adminAuth().createUser({ uid: "sales-login", email: "sales-login@t.test", password: "Test1234!" })
      .catch(() => undefined);
    await adminAuth().setCustomUserClaims("sales-login", { role: "sales" });
    const { signInWithEmailAndPassword } = await import("firebase/auth");
    await signInWithEmailAndPassword(getAuth(app), "sales-login@t.test", "Test1234!");
    const issued = await httpsCallable<unknown, { code: string; phone: string }>(
      getFunctions(app, "europe-west1"), "issueAccessCode")({ subjectType: "supervisor", subjectId: "sL1" });
    await signOut(getAuth(app));
    const res = await login(issued.data.phone, issued.data.code);
    assert.equal(res.data.role, "supervisor");
  });
});
