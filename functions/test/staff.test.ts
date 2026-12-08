// Integration tests: run inside `firebase emulators:exec` (see scripts/test-functions.sh).
import { after, before, describe, it } from "node:test";
import assert from "node:assert/strict";
import { initializeApp as adminApp } from "firebase-admin/app";
import { getAuth as adminAuth } from "firebase-admin/auth";
import { getFirestore as adminDb } from "firebase-admin/firestore";
import { initializeApp, deleteApp, type FirebaseApp } from "firebase/app";
import { connectAuthEmulator, getAuth, signInWithEmailAndPassword, signOut } from "firebase/auth";
import { connectFunctionsEmulator, getFunctions, httpsCallable } from "firebase/functions";

const PROJECT = process.env.GCLOUD_PROJECT ?? "demo-class-wings";
adminApp({ projectId: PROJECT });

let app: FirebaseApp;
const PASSWORD = "Test1234!";

async function makeUser(email: string, role: string): Promise<void> {
  const { uid } = await adminAuth().createUser({ email, password: PASSWORD });
  await adminAuth().setCustomUserClaims(uid, { role });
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

before(async () => {
  app = initializeApp({ projectId: PROJECT, apiKey: "fake" });
  connectAuthEmulator(getAuth(app), `http://${process.env.FIREBASE_AUTH_EMULATOR_HOST}`, { disableWarnings: true });
  const [host, port] = (process.env.FUNCTIONS_EMULATOR_HOST ?? "127.0.0.1:5001").split(":");
  connectFunctionsEmulator(getFunctions(app, "europe-west1"), host, Number(port));
  await makeUser("owner@t.test", "owner");
  await makeUser("sales@t.test", "sales");
});

after(async () => {
  await deleteApp(app);
});

describe("createStaffUser", () => {
  it("owner creates an accountant with role claim and profile", async () => {
    await signInAs("owner@t.test");
    const res = await call("createStaffUser")({
      name: "محاسب", email: "Acc@T.test", password: "secret123", role: "accountant",
    });
    const uid = res.data.uid as string;
    const user = await adminAuth().getUser(uid);
    assert.equal(user.customClaims?.role, "accountant");
    assert.equal(user.email, "acc@t.test");
    const profile = (await adminDb().doc(`users/${uid}`).get()).data();
    assert.equal(profile?.role, "accountant");
    assert.equal(profile?.active, true);
  });

  it("rejects duplicate email", async () => {
    await signInAs("owner@t.test");
    await assert.rejects(
      call("createStaffUser")({ name: "x", email: "sales@t.test", password: "secret123", role: "sales" }),
      code('already-exists'),
    );
  });

  it("rejects bad role and short password", async () => {
    await signInAs("owner@t.test");
    await assert.rejects(call("createStaffUser")({ name: "x", email: "a@b.cd", password: "secret123", role: "pilgrim" }), code('invalid-argument'));
    await assert.rejects(call("createStaffUser")({ name: "x", email: "a@b.cd", password: "123", role: "sales" }), code('invalid-argument'));
  });

  it("sales cannot create staff", async () => {
    await signInAs("sales@t.test");
    await assert.rejects(
      call("createStaffUser")({ name: "x", email: "z@t.test", password: "secret123", role: "owner" }),
      code('permission-denied'),
    );
  });
});

describe("setStaffActive", () => {
  it("owner disables and re-enables a staff account", async () => {
    await signInAs("owner@t.test");
    const { data } = await call("createStaffUser")({ name: "م", email: "s2@t.test", password: "secret123", role: "sales" });
    const uid = data.uid as string;
    await call("setStaffActive")({ uid, active: false });
    assert.equal((await adminAuth().getUser(uid)).disabled, true);
    assert.equal((await adminDb().doc(`users/${uid}`).get()).data()?.active, false);
    await call("setStaffActive")({ uid, active: true });
    assert.equal((await adminAuth().getUser(uid)).disabled, false);
  });

  it("owner cannot disable self; sales cannot call it", async () => {
    await signInAs("owner@t.test");
    const ownerUid = getAuth(app).currentUser!.uid;
    await adminDb().doc(`users/${ownerUid}`).set({ name: "o", email: "owner@t.test", role: "owner", active: true });
    await assert.rejects(call("setStaffActive")({ uid: ownerUid, active: false }), code('failed-precondition'));
    await signInAs("sales@t.test");
    await assert.rejects(call("setStaffActive")({ uid: ownerUid, active: false }), code('permission-denied'));
  });
});
