// Supervisor work on a trip: gathering + milestone pushes, closing a
// gathering (unmarked → absent), and free-text broadcasts to the trip topic.
import { FieldValue, getFirestore } from "firebase-admin/firestore";
import { onDocumentCreated } from "firebase-functions/v2/firestore";
import { HttpsError, onCall, type CallableRequest } from "firebase-functions/v2/https";

import { sendToTopic, tripTopic } from "../push/send.js";
import { requireRole, requireString } from "../shared/auth.js";
import { MAX_BROADCAST, broadcastMessage, gatheringMessage, milestoneMessage } from "./messages.js";

export const onGatheringCreate = onDocumentCreated("trips/{tripId}/gatherings/{gatheringId}", async (event) => {
  const g = event.data?.data();
  if (!g) return;
  await sendToTopic(tripTopic(event.params.tripId), gatheringMessage(g));
});

export const onMilestoneCreate = onDocumentCreated("trips/{tripId}/milestones/{milestoneId}", async (event) => {
  const msg = event.data ? milestoneMessage(event.data.data()) : null;
  if (msg) await sendToTopic(tripTopic(event.params.tripId), msg);
});

interface TripInput {
  tripId?: unknown;
}

/**
 * Loads the trip and checks the caller may act on it: an assigned
 * supervisor (primary or backup), or one of [staff]. Returns who acts
 * (`supervisorId` for supervisors, uid for staff) and the role.
 */
async function authorizeTrip(req: CallableRequest<TripInput>, ...staff: ("owner" | "sales")[]) {
  const uid = requireRole(req, "supervisor", ...staff);
  const tripId = requireString(req.data?.tripId, "tripId");
  const trip = (await getFirestore().doc(`trips/${tripId}`).get()).data();
  if (!trip) throw new HttpsError("not-found", "الرحلة مش موجودة.");
  const role = req.auth!.token.role as string;
  if (role !== "supervisor") return { tripId, actor: uid, supervisorId: null as string | null };
  const supervisorId = String(req.auth!.token.supervisorId ?? "");
  const sup = trip.supervisorIds ?? {};
  if (!supervisorId || (sup.primary !== supervisorId && sup.backup !== supervisorId)) {
    throw new HttpsError("permission-denied", "الرحلة دي مش متسجلة باسمك.");
  }
  return { tripId, actor: supervisorId, supervisorId };
}

/**
 * Supervisor (assigned) or owner: closes a gathering. In one transaction,
 * every pilgrim of the trip without a mark gets `absent`, and the gathering
 * becomes `closed`. Marks already there (present/excused, or a mark that
 * lands first) are never overwritten. Calling it again is harmless.
 */
export const closeGathering = onCall<TripInput & { gatheringId?: unknown }>(async (req) => {
  const { tripId, actor } = await authorizeTrip(req, "owner");
  const gatheringId = requireString(req.data?.gatheringId, "gatheringId");
  const db = getFirestore();
  const gRef = db.doc(`trips/${tripId}/gatherings/${gatheringId}`);
  return db.runTransaction(async (tx) => {
    const g = await tx.get(gRef);
    if (!g.exists) throw new HttpsError("not-found", "التجمع مش موجود.");
    const pilgrims = await tx.get(db.collection("pilgrims").where("tripId", "==", tripId));
    const marks = await tx.get(gRef.collection("attendance"));
    const marked = new Set(marks.docs.map((d) => d.id));
    let absent = 0;
    for (const p of pilgrims.docs) {
      if (marked.has(p.id)) continue;
      tx.set(gRef.collection("attendance").doc(p.id), {
        status: "absent",
        markedBy: actor,
        markedAt: FieldValue.serverTimestamp(),
      });
      absent++;
    }
    tx.update(gRef, {
      status: "closed",
      ...(g.get("closedAt") ? {} : { closedAt: FieldValue.serverTimestamp() }),
    });
    const present = marks.docs.filter((d) => d.get("status") === "present").length;
    return { absent, present, total: pilgrims.size };
  });
});

/**
 * Supervisor (assigned), owner or sales: a free-text push to the whole trip.
 */
export const broadcastToTrip = onCall<TripInput & { message?: unknown }>(async (req) => {
  const { tripId, supervisorId } = await authorizeTrip(req, "owner", "sales");
  const message = requireString(req.data?.message, "message", { max: MAX_BROADCAST });
  let from = "";
  if (supervisorId) {
    const name = (await getFirestore().doc(`supervisors/${supervisorId}`).get()).get("name");
    from = typeof name === "string" ? name.trim() : "";
  }
  const sent = await sendToTopic(tripTopic(tripId), broadcastMessage(message, from));
  if (!sent) throw new HttpsError("internal", "الرسالة متبعتتش، حاول تاني.");
  return { sent: true };
});
