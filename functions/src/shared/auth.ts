import { HttpsError, type CallableRequest } from "firebase-functions/v2/https";

export type Role = "owner" | "accountant" | "sales" | "supervisor" | "pilgrim";
export const STAFF_ROLES = ["owner", "accountant", "sales"] as const;
export type StaffRole = (typeof STAFF_ROLES)[number];

/** Throws unless the caller is signed in with one of [roles]. Returns uid. */
export function requireRole(req: CallableRequest<unknown>, ...roles: Role[]): string {
  const auth = req.auth;
  if (!auth) throw new HttpsError("unauthenticated", "سجّل الدخول الأول.");
  const role = auth.token.role as Role | undefined;
  if (!role || !roles.includes(role)) {
    throw new HttpsError("permission-denied", "مش مسموح لك تعمل العملية دي.");
  }
  return auth.uid;
}

export function requireString(value: unknown, field: string, { min = 1, max = 200 } = {}): string {
  if (typeof value !== "string" || value.trim().length < min || value.trim().length > max) {
    throw new HttpsError("invalid-argument", `قيمة غير صحيحة: ${field}`);
  }
  return value.trim();
}
