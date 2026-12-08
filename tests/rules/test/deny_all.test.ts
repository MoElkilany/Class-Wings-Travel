import { after, before, beforeEach, describe, it } from "node:test";
import { assertFails, type RulesTestEnvironment } from "@firebase/rules-unit-testing";
import { doc, getDoc, setDoc } from "firebase/firestore";
import { ref, uploadString, getBytes } from "firebase/storage";

import { as, createTestEnv, personas } from "./helpers/env.ts";

// M0 baseline: every collection and path is closed to every role.
// M1 replaces this file with per-collection tests from the security matrix.
let env: RulesTestEnvironment;

before(async () => {
  env = await createTestEnv();
});

after(async () => {
  await env.cleanup();
});

beforeEach(async () => {
  await env.clearFirestore();
  await env.clearStorage();
});

describe("firestore denies everything", () => {
  for (const who of personas) {
    it(`${who} cannot read or write trips/tripFinance/authCodes`, async () => {
      const db = as(env, who).firestore();
      for (const path of ["trips/trip1", "tripFinance/trip1", "authCodes/+201000000000"]) {
        await assertFails(getDoc(doc(db, path)));
        await assertFails(setDoc(doc(db, path), { x: 1 }));
      }
    });
  }
});

describe("storage denies everything", () => {
  for (const who of personas) {
    it(`${who} cannot read or upload files`, async () => {
      const storage = as(env, who).storage();
      const file = ref(storage, "pilgrims/p1/photo.jpg");
      await assertFails(uploadString(file, "data"));
      await assertFails(getBytes(file));
    });
  }
});
