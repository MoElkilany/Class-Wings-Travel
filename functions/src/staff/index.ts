import { getAuth } from "firebase-admin/auth";
import { FieldValue, getFirestore } from "firebase-admin/firestore";
import { HttpsError, onCall } from "firebase-functions/v2/https";

import { requireRole, requireString, STAFF_ROLES, type StaffRole } from "../shared/auth.js";

interface CreateStaffInput {
  name: string;
  email: string;
  password: string;
  role: StaffRole;
}

/** Owner creates an email/password staff account with its role claim. */
export const createStaffUser = onCall<CreateStaffInput>(async (req) => {
  const ownerUid = requireRole(req, "owner");
  const name = requireString(req.data?.name, "name");
  const email = requireString(req.data?.email, "email").toLowerCase();
  const password = requireString(req.data?.password, "password", { min: 8, max: 128 });
  const role = req.data?.role;
  if (!STAFF_ROLES.includes(role)) throw new HttpsError("invalid-argument", "الدور غير صحيح.");
  if (!/^[^@\s]+@[^@\s]+\.[^@\s]+$/.test(email)) throw new HttpsError("invalid-argument", "الإيميل غير صحيح.");

  let uid: string;
  try {
    ({ uid } = await getAuth().createUser({ email, password, displayName: name }));
  } catch (e) {
    if ((e as { code?: string }).code === "auth/email-already-exists") {
      throw new HttpsError("already-exists", "الإيميل ده مستخدم قبل كده.");
    }
    throw e;
  }
  await getAuth().setCustomUserClaims(uid, { role });
  await getFirestore().doc(`users/${uid}`).set({
    name, email, role, active: true,
    createdBy: ownerUid, createdAt: FieldValue.serverTimestamp(),
    updatedBy: ownerUid, updatedAt: FieldValue.serverTimestamp(),
  });
  return { uid };
});

interface SetStaffActiveInput {
  uid: string;
  active: boolean;
}

/** Owner disables/enables a staff account (and signs it out everywhere). */
export const setStaffActive = onCall<SetStaffActiveInput>(async (req) => {
  const ownerUid = requireRole(req, "owner");
  const uid = requireString(req.data?.uid, "uid");
  const active = req.data?.active;
  if (typeof active !== "boolean") throw new HttpsError("invalid-argument", "active لازم true أو false.");
  if (uid === ownerUid && !active) throw new HttpsError("failed-precondition", "مينفعش توقف حسابك انت.");

  const profile = await getFirestore().doc(`users/${uid}`).get();
  if (!profile.exists) throw new HttpsError("not-found", "الموظف مش موجود.");

  await getAuth().updateUser(uid, { disabled: !active });
  if (!active) await getAuth().revokeRefreshTokens(uid);
  await profile.ref.update({
    active, updatedBy: ownerUid, updatedAt: FieldValue.serverTimestamp(),
  });
  return { uid, active };
});
