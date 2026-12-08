import { readFileSync } from "node:fs";
import { fileURLToPath } from "node:url";
import { it } from "node:test";
import { setLogLevel, serverTimestamp } from "firebase/firestore";
import {
  assertFails,
  assertSucceeds,
  initializeTestEnvironment,
  type RulesTestContext,
  type RulesTestEnvironment,
} from "@firebase/rules-unit-testing";

const root = fileURLToPath(new URL("../../../../", import.meta.url));

// A "demo-" project id keeps tests fully offline (never touches real Firebase).
export const PROJECT_ID = "demo-class-wings";

function hostPort(envVar: string, fallback: string): { host: string; port: number } {
  const [host, port] = (process.env[envVar] ?? fallback).split(":");
  return { host, port: Number(port) };
}

export async function createTestEnv(): Promise<RulesTestEnvironment> {
  setLogLevel("silent"); // hide expected PERMISSION_DENIED noise
  return initializeTestEnvironment({
    projectId: PROJECT_ID,
    firestore: {
      rules: readFileSync(`${root}firestore.rules`, "utf8"),
      ...hostPort("FIRESTORE_EMULATOR_HOST", "127.0.0.1:8080"),
    },
    storage: {
      rules: readFileSync(`${root}storage.rules`, "utf8"),
      ...hostPort("FIREBASE_STORAGE_EMULATOR_HOST", "127.0.0.1:9199"),
    },
  });
}

/**
 * Custom-claim shapes for every role (see CLAUDE.md "Roles and access").
 * supervisor (sup1) is assigned to trip1; otherSupervisor (sup3) is not.
 * pilgrim belongs to booking1 on trip1.
 */
export const users = {
  owner: { uid: "owner1", claims: { role: "owner" } },
  accountant: { uid: "acc1", claims: { role: "accountant" } },
  sales: { uid: "sales1", claims: { role: "sales" } },
  supervisor: { uid: "supUid1", claims: { role: "supervisor", supervisorId: "sup1" } },
  otherSupervisor: { uid: "supUid3", claims: { role: "supervisor", supervisorId: "sup3" } },
  pilgrim: {
    uid: "pilUid1",
    claims: { role: "pilgrim", bookingId: "booking1", tripId: "trip1" },
  },
} as const;

export type Persona = keyof typeof users | "guest";

export const personas: Persona[] = ["guest", ...(Object.keys(users) as Persona[])];

export function as(env: RulesTestEnvironment, who: Persona): RulesTestContext {
  if (who === "guest") return env.unauthenticatedContext();
  const u = users[who];
  return env.authenticatedContext(u.uid, { ...u.claims });
}

export function uidOf(who: Persona): string {
  return who === "guest" ? "" : users[who].uid;
}

/** Audit fields a staff write must carry. */
export function stamp(who: Persona, isNew = true): Record<string, unknown> {
  const uid = uidOf(who);
  return {
    ...(isNew ? { createdBy: uid, createdAt: serverTimestamp() } : {}),
    updatedBy: uid,
    updatedAt: serverTimestamp(),
  };
}

export type Op = (ctx: RulesTestContext, who: Persona) => Promise<unknown>;

/**
 * One matrix row: [allowed] personas must succeed, every other persona must
 * fail. [reset] runs before each attempt so writes never leak between them.
 */
export function access(
  name: string,
  allowed: Persona[],
  op: Op,
  opts: { env: () => RulesTestEnvironment; reset: () => Promise<void> },
): void {
  it(`${name} — allowed: ${allowed.length ? allowed.join(", ") : "nobody"}`, async () => {
    for (const who of personas) {
      await opts.reset();
      const run = op(as(opts.env(), who), who);
      try {
        if (allowed.includes(who)) await assertSucceeds(run);
        else await assertFails(run);
      } catch (e) {
        throw new Error(
          `${name}: expected ${allowed.includes(who) ? "ALLOW" : "DENY"} for ${who}\n${e}`,
        );
      }
    }
  });
}
