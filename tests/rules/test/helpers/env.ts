import { readFileSync } from "node:fs";
import { fileURLToPath } from "node:url";
import { setLogLevel } from "firebase/firestore";
import {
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

/** Custom-claim shapes for every role (see CLAUDE.md "Roles and access"). */
export const users = {
  owner: { uid: "owner1", claims: { role: "owner" } },
  accountant: { uid: "acc1", claims: { role: "accountant" } },
  sales: { uid: "sales1", claims: { role: "sales" } },
  supervisor: { uid: "sup1", claims: { role: "supervisor", supervisorId: "sup1" } },
  pilgrim: {
    uid: "pil1",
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
