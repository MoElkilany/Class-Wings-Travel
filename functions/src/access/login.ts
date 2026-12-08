import { getAuth } from "firebase-admin/auth";
import { getFirestore, Timestamp } from "firebase-admin/firestore";
import { HttpsError, onCall } from "firebase-functions/v2/https";

import { normalizePhone } from "../shared/phone.js";
import { canonicalCode, CODE_ALPHABET, verifyCode } from "./codes.js";
import type { AuthCode } from "./types.js";

/** Wrong codes in a row before the phone is locked. */
export const MAX_FAILED_ATTEMPTS = 5;
/** How long a phone stays locked after [MAX_FAILED_ATTEMPTS] wrong codes. */
export const LOCK_MINUTES = 15;

/**
 * Why a login failed, in `HttpsError.details.reason`. The app shows its own
 * Arabic text for each (packages/core LoginStrings); `message` is a fallback.
 */
export type LoginFailure = "invalid-input" | "wrong-code" | "locked" | "revoked" | "inactive";

interface LoginInput {
  phone?: unknown;
  code?: unknown;
}

const fail = (code: ConstructorParameters<typeof HttpsError>[0], reason: LoginFailure, message: string,
  extra: Record<string, unknown> = {}): never => {
  throw new HttpsError(code, message, { reason, ...extra });
};

type Outcome =
  | { ok: true; subjectType: AuthCode["subjectType"]; subjectId: string }
  | { ok: false; reason: "wrong-code"; attemptsLeft: number | null }
  | { ok: false; reason: "locked"; lockedUntil: number }
  | { ok: false; reason: "revoked" };

/** Claims for a booking (pilgrim) or supervisor, after checking it is still active. */
async function claimsFor(subjectType: AuthCode["subjectType"], subjectId: string, phone: string) {
  const db = getFirestore();
  if (subjectType === "booking") {
    const b = (await db.doc(`bookings/${subjectId}`).get()).data();
    if (!b || b.status === "cancelled" || normalizePhone(String(b.payerPhone ?? "")) !== phone) {
      fail("failed-precondition", "inactive", "الحساب ده متوقف، كلّم الشركة.");
    }
    return { uid: `pilgrim_${subjectId}`, claims: { role: "pilgrim", bookingId: subjectId, tripId: String(b!.tripId) } };
  }
  const s = (await db.doc(`supervisors/${subjectId}`).get()).data();
  if (!s || s.active === false || normalizePhone(String(s.egyptPhone ?? "")) !== phone) {
    fail("failed-precondition", "inactive", "الحساب ده متوقف، كلّم الشركة.");
  }
  const uid = `supervisor_${subjectId}`;
  // IMPLEMENTATION_PLAN.md: supervisors.authUid is "set after first login".
  if (s!.authUid !== uid) await db.doc(`supervisors/${subjectId}`).update({ authUid: uid });
  return { uid, claims: { role: "supervisor", supervisorId: subjectId } };
}

/**
 * Public: phone + access code → custom token. Codes are checked against the
 * scrypt hash in `authCodes/{phone}` (written by issueAccessCode). Five wrong
 * codes in a row lock the phone for 15 minutes; a right code resets the count.
 * The uid is per booking / supervisor, so every device of the same customer
 * shares one account; role claims live on that account.
 */
export const loginWithAccessCode = onCall<LoginInput>(async (req) => {
  const phone = typeof req.data?.phone === "string" ? normalizePhone(req.data.phone) : null;
  const code = typeof req.data?.code === "string" ? canonicalCode(req.data.code) : "";
  if (!phone) fail("invalid-argument", "invalid-input", "رقم الموبايل غير صحيح.");
  if (code.length < 6 || code.length > 12 || [...code].some((c) => !CODE_ALPHABET.includes(c))) {
    fail("invalid-argument", "invalid-input", "الكود غير صحيح.");
  }

  const db = getFirestore();
  const ref = db.doc(`authCodes/${phone}`);
  // The hash check runs outside the transaction (scrypt is slow and a retry
  // would repeat it); the counter update re-reads the doc inside it.
  const snap = await ref.get();
  const stored = snap.data() as AuthCode | undefined;
  if (!stored) fail("permission-denied", "wrong-code", "رقم الموبايل أو الكود غلط.");
  const matches = verifyCode(code, stored!.codeHash);

  const outcome: Outcome = await db.runTransaction(async (tx) => {
    const cur = (await tx.get(ref)).data() as AuthCode | undefined;
    if (!cur) return { ok: false, reason: "wrong-code", attemptsLeft: null };
    const now = Date.now();
    const lockedUntil = cur.lockedUntil?.toMillis() ?? 0;
    if (lockedUntil > now) return { ok: false, reason: "locked", lockedUntil };
    // A new code was issued while we were hashing: judge against that one.
    const sameHash = cur.codeHash === stored!.codeHash;
    const right = sameHash ? matches : verifyCode(code, cur.codeHash);
    // Attempts left over from an expired lock start again from zero.
    const failed = lockedUntil > 0 ? 0 : cur.failedAttempts ?? 0;

    if (!right) {
      const attempts = failed + 1;
      if (attempts >= MAX_FAILED_ATTEMPTS) {
        const until = now + LOCK_MINUTES * 60_000;
        tx.update(ref, { failedAttempts: 0, lockedUntil: Timestamp.fromMillis(until) });
        return { ok: false, reason: "locked", lockedUntil: until };
      }
      tx.update(ref, { failedAttempts: attempts, lockedUntil: null });
      return { ok: false, reason: "wrong-code", attemptsLeft: MAX_FAILED_ATTEMPTS - attempts };
    }
    if (failed !== 0 || cur.lockedUntil) tx.update(ref, { failedAttempts: 0, lockedUntil: null });
    if (cur.revoked) return { ok: false, reason: "revoked" };
    return { ok: true, subjectType: cur.subjectType, subjectId: cur.subjectId };
  });

  if (!outcome.ok) {
    switch (outcome.reason) {
      case "wrong-code":
        return fail("permission-denied", "wrong-code", "رقم الموبايل أو الكود غلط.",
          outcome.attemptsLeft === null ? {} : { attemptsLeft: outcome.attemptsLeft });
      case "locked":
        return fail("resource-exhausted", "locked", "محاولات غلط كتير. حاول تاني بعد شوية.",
          { lockedUntil: outcome.lockedUntil, minutesLeft: Math.ceil((outcome.lockedUntil - Date.now()) / 60_000) });
      case "revoked":
        return fail("permission-denied", "revoked", "الكود ده اتلغى. اطلب كود جديد من الشركة.");
    }
  }

  const { uid, claims } = await claimsFor(outcome.subjectType, outcome.subjectId, phone!);
  const auth = getAuth();
  try {
    await auth.getUser(uid);
  } catch (e) {
    if ((e as { code?: string }).code !== "auth/user-not-found") throw e;
    await auth.createUser({ uid });
  }
  await auth.setCustomUserClaims(uid, claims);
  const token = await auth.createCustomToken(uid);
  return { token, role: claims.role };
});
