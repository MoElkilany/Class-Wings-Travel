import type { Timestamp } from "firebase-admin/firestore";

export type AccessSubjectType = "booking" | "supervisor";

/** `authCodes/{phone}` — Cloud Functions only; no client can read or write it. */
export interface AuthCode {
  /** `scrypt$<salt b64>$<hash b64>` — the plain code is never stored. */
  codeHash: string;
  subjectType: AccessSubjectType;
  subjectId: string;
  failedAttempts: number;
  lockedUntil: Timestamp | null;
  revoked: boolean;
  issuedAt: Timestamp;
  issuedBy: string;
}

/**
 * `accessCodeStatus/{subjectType}_{subjectId}` — staff-readable summary for
 * the dashboard (no secret). Written only by issue/revoke.
 */
export interface AccessCodeStatus {
  subjectType: AccessSubjectType;
  subjectId: string;
  phone: string;
  revoked: boolean;
  issuedAt: Timestamp;
  issuedBy: string;
  revokedAt?: Timestamp | null;
  revokedBy?: string | null;
}

export const statusDocId = (type: AccessSubjectType, id: string) => `${type}_${id}`;
