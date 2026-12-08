import { FieldValue, getFirestore, type Transaction } from "firebase-admin/firestore";
import { HttpsError, onCall } from "firebase-functions/v2/https";

import { requireRole, requireString } from "../shared/auth.js";
import { normalizePhone } from "../shared/phone.js";
import { generateCode, hashCode } from "./codes.js";
import { statusDocId, type AccessCodeStatus, type AccessSubjectType, type AuthCode } from "./types.js";

interface SubjectInput {
  subjectType: AccessSubjectType;
  subjectId: string;
}

interface IssueInput extends SubjectInput {
  /** Move the phone's live code from another booking/supervisor to this one. */
  replace?: boolean;
}

function readSubject(data: Partial<SubjectInput> | undefined): SubjectInput {
  const subjectType = data?.subjectType;
  if (subjectType !== "booking" && subjectType !== "supervisor") {
    throw new HttpsError("invalid-argument", "نوع الحساب غير صحيح.");
  }
  return { subjectType, subjectId: requireString(data?.subjectId, "subjectId") };
}

const sameSubject = (code: AuthCode | undefined, s: SubjectInput) =>
  !!code && code.subjectType === s.subjectType && code.subjectId === s.subjectId;

/** The login phone of a booking (payer) or supervisor (Egypt number). */
async function loginPhone(tx: Transaction, { subjectType, subjectId }: SubjectInput): Promise<string> {
  const db = getFirestore();
  const snap = await tx.get(db.doc(`${subjectType === "booking" ? "bookings" : "supervisors"}/${subjectId}`));
  if (!snap.exists) {
    throw new HttpsError("not-found", subjectType === "booking" ? "الحجز مش موجود." : "المشرف مش موجود.");
  }
  const d = snap.data()!;
  if (subjectType === "booking" && d.status === "cancelled") {
    throw new HttpsError("failed-precondition", "الحجز ده ملغي.");
  }
  if (subjectType === "supervisor" && d.active === false) {
    throw new HttpsError("failed-precondition", "المشرف ده متوقف.");
  }
  const raw = subjectType === "booking" ? d.payerPhone : d.egyptPhone;
  const phone = typeof raw === "string" ? normalizePhone(raw) : null;
  if (!phone) throw new HttpsError("failed-precondition", "رقم الموبايل المسجل غير صحيح.");
  return phone;
}

/**
 * Sales/owner: generate a new access code for a booking or supervisor, bound
 * to its login phone. Stores only the hash; returns the plain code once.
 * Any earlier code of this subject stops working.
 */
export const issueAccessCode = onCall<IssueInput>(async (req) => {
  const uid = requireRole(req, "owner", "sales");
  const subject = readSubject(req.data);
  const db = getFirestore();
  const code = generateCode();
  const codeHash = hashCode(code);

  const phone = await db.runTransaction(async (tx) => {
    const phone = await loginPhone(tx, subject);
    const codeRef = db.doc(`authCodes/${phone}`);
    const statusRef = db.doc(`accessCodeStatus/${statusDocId(subject.subjectType, subject.subjectId)}`);
    const [codeSnap, statusSnap] = await Promise.all([tx.get(codeRef), tx.get(statusRef)]);
    const current = codeSnap.data() as AuthCode | undefined;
    const previous = statusSnap.data() as AccessCodeStatus | undefined;

    // Phone changed since the last code: find the code left on the old phone.
    const oldRef = previous && previous.phone !== phone ? db.doc(`authCodes/${previous.phone}`) : null;
    const old = oldRef ? ((await tx.get(oldRef)).data() as AuthCode | undefined) : undefined;

    // The phone may already carry a live code for someone else.
    const ownedByOther = !!current && !current.revoked && !sameSubject(current, subject);
    if (ownedByOther && !req.data?.replace) {
      throw new HttpsError("already-exists", "الرقم ده عليه كود شغال لحساب تاني.");
    }

    // ---- writes (all reads are done) ----
    if (ownedByOther) {
      tx.set(db.doc(`accessCodeStatus/${statusDocId(current.subjectType, current.subjectId)}`),
        { revoked: true, revokedAt: FieldValue.serverTimestamp(), revokedBy: uid }, { merge: true });
    }
    if (oldRef && sameSubject(old, subject)) tx.update(oldRef, { revoked: true });

    tx.set(codeRef, {
      codeHash, subjectType: subject.subjectType, subjectId: subject.subjectId,
      failedAttempts: 0, lockedUntil: null, revoked: false,
      issuedAt: FieldValue.serverTimestamp(), issuedBy: uid,
    });
    tx.set(statusRef, {
      subjectType: subject.subjectType, subjectId: subject.subjectId, phone, revoked: false,
      issuedAt: FieldValue.serverTimestamp(), issuedBy: uid, revokedAt: null, revokedBy: null,
    });
    return phone;
  });

  return { code, phone };
});

/** Sales/owner: the subject's code stops working (until a new one is issued). */
export const revokeAccessCode = onCall<SubjectInput>(async (req) => {
  const uid = requireRole(req, "owner", "sales");
  const subject = readSubject(req.data);
  const db = getFirestore();
  const statusRef = db.doc(`accessCodeStatus/${statusDocId(subject.subjectType, subject.subjectId)}`);

  await db.runTransaction(async (tx) => {
    const status = (await tx.get(statusRef)).data() as AccessCodeStatus | undefined;
    if (!status) throw new HttpsError("not-found", "مفيش كود للحساب ده.");
    const codeRef = db.doc(`authCodes/${status.phone}`);
    const code = (await tx.get(codeRef)).data() as AuthCode | undefined;
    if (sameSubject(code, subject)) tx.update(codeRef, { revoked: true });
    tx.update(statusRef, { revoked: true, revokedAt: FieldValue.serverTimestamp(), revokedBy: uid });
  });
  return { revoked: true };
});
