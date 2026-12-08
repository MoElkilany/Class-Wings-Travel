import { after, before, describe } from "node:test";
import type { RulesTestEnvironment } from "@firebase/rules-unit-testing";
import { deleteObject, getBytes, ref, uploadString } from "firebase/storage";

import { access, createTestEnv, type Op, type Persona } from "./helpers/env.ts";
import { seedFixtures } from "./helpers/fixtures.ts";

let env: RulesTestEnvironment;

before(async () => {
  env = await createTestEnv();
  await env.clearFirestore();
  await seedFixtures(env); // storage rules read trips/pilgrims via firestore.get
});
after(async () => {
  await env.cleanup();
});

const FILES = [
  "pilgrims/p1/documents/passport.jpg",
  "pilgrims/p2/documents/passport.jpg",
  "pilgrims/p1/photo.jpg",
  "pilgrims/p3/photo.jpg",
  "bookings/booking1/receipts/pay1.jpg",
  "bookings/booking2/receipts/pay2.jpg",
  "trips/trip1/photos/ph1.jpg",
  "trips/trip3/photos/ph3.jpg",
  "trips/trip1/cover.jpg",
  "supervisors/sup1.jpg",
  "guides/g1/1.pdf",
  "offers/o1.jpg",
];

async function resetFiles(): Promise<void> {
  await env.clearStorage();
  await env.withSecurityRulesDisabled(async (ctx) => {
    const s = ctx.storage();
    await Promise.all(FILES.map((p) => uploadString(ref(s, p), "x", "raw", { contentType: "image/jpeg" })));
  });
}

let dirty = true;
const opts = (fresh: boolean) => ({
  env: () => env,
  reset: async () => {
    if (fresh || dirty) { await resetFiles(); dirty = fresh; }
  },
});
const read = (name: string, allowed: Persona[], path: string) =>
  access(name, allowed, (c) => getBytes(ref(c.storage(), path)), opts(false));
const upload = (name: string, allowed: Persona[], path: string, contentType = "image/jpeg") =>
  access(name, allowed, (c) => uploadString(ref(c.storage(), path), "data", "raw", { contentType }), opts(true));
const remove = (name: string, allowed: Persona[], op: Op) => access(name, allowed, op, opts(true));

const STAFF: Persona[] = ["owner", "accountant", "sales"];
const everyone: Persona[] = ["guest", ...STAFF, "supervisor", "otherSupervisor", "pilgrim"];
const signedIn: Persona[] = [...STAFF, "supervisor", "otherSupervisor", "pilgrim"];

describe("storage: pilgrim documents", () => {
  read("read own booking's document", [...STAFF, "pilgrim"], "pilgrims/p1/documents/passport.jpg");
  read("read another booking's document", STAFF, "pilgrims/p2/documents/passport.jpg");
  upload("upload own document (image)", ["owner", "sales", "pilgrim"], "pilgrims/p1/documents/new.jpg");
  upload("upload own document (pdf)", ["owner", "sales", "pilgrim"], "pilgrims/p1/documents/new.pdf", "application/pdf");
  upload("upload executable", [], "pilgrims/p1/documents/new.exe", "application/x-msdownload");
  upload("upload to another booking's pilgrim", ["owner", "sales"], "pilgrims/p2/documents/new.jpg");
  remove("delete document", ["owner", "sales"], (c) => deleteObject(ref(c.storage(), "pilgrims/p1/documents/passport.jpg")));
});

describe("storage: pilgrim photo", () => {
  read("read photo of assigned trip's pilgrim", [...STAFF, "pilgrim", "supervisor"], "pilgrims/p1/photo.jpg");
  read("read photo of another trip's pilgrim", [...STAFF, "otherSupervisor"], "pilgrims/p3/photo.jpg");
  upload("upload pilgrim photo", ["owner", "sales"], "pilgrims/p1/photo.jpg");
});

describe("storage: receipts", () => {
  read("read own booking's receipt", [...STAFF, "pilgrim"], "bookings/booking1/receipts/pay1.jpg");
  read("read another booking's receipt", STAFF, "bookings/booking2/receipts/pay2.jpg");
  upload("upload receipt", ["owner", "sales"], "bookings/booking1/receipts/new.jpg");
});

describe("storage: trip album + cover", () => {
  read("read own trip's album photo", [...STAFF, "pilgrim", "supervisor"], "trips/trip1/photos/ph1.jpg");
  read("read another trip's album photo", [...STAFF, "otherSupervisor"], "trips/trip3/photos/ph3.jpg");
  upload("upload album photo", ["owner", "supervisor"], "trips/trip1/photos/new.jpg");
  upload("upload album pdf", [], "trips/trip1/photos/new.pdf", "application/pdf");
  read("read trip cover", everyone, "trips/trip1/cover.jpg");
  upload("upload trip cover", ["owner", "sales"], "trips/trip1/cover.jpg");
});

describe("storage: supervisors, guides, offers, unknown", () => {
  read("read supervisor photo", signedIn, "supervisors/sup1.jpg");
  upload("upload supervisor photo", ["owner", "sales"], "supervisors/sup2.jpg");
  read("read guide file", everyone, "guides/g1/1.pdf");
  upload("upload guide pdf", ["owner", "sales"], "guides/g1/2.pdf", "application/pdf");
  upload("upload guide image", ["owner", "sales"], "guides/g1/3.jpg");
  upload("upload guide cover", ["owner", "sales"], "guides/g1/cover.jpg");
  upload("upload guide video", [], "guides/g1/4.mp4", "video/mp4");
  remove("delete guide file", ["owner", "sales"], (c) => deleteObject(ref(c.storage(), "guides/g1/1.pdf")));
  read("read offer image", everyone, "offers/o1.jpg");
  upload("upload offer image", ["owner", "sales"], "offers/o2.jpg");
  upload("upload offer pdf", [], "offers/o3.pdf", "application/pdf");
  remove("delete offer image", ["owner", "sales"], (c) => deleteObject(ref(c.storage(), "offers/o1.jpg")));
  upload("upload to unknown path", [], "random/file.jpg");
});
