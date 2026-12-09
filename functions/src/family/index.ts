// The family page (family_page/, Hosting target `family`) and the
// end-of-trip certificate push.
import { getFirestore } from "firebase-admin/firestore";
import { onDocumentUpdated } from "firebase-functions/v2/firestore";
import { onRequest } from "firebase-functions/v2/https";

import { sendToTopic, tripTopic } from "../push/send.js";
import { TOKEN_PATTERN, buildTimeline } from "./timeline.js";

/**
 * Public. GET `?token={familyToken}` (Hosting rewrites `/api/timeline` here)
 * → trip name, dates and milestones of that booking's trip, nothing else.
 * Unknown token, cancelled booking or missing trip → 404.
 */
export const getFamilyTimeline = onRequest({ cors: true }, async (req, res) => {
  if (req.method !== "GET") {
    res.status(405).json({ error: "method-not-allowed" });
    return;
  }
  const token = typeof req.query.token === "string" ? req.query.token.trim() : "";
  if (!TOKEN_PATTERN.test(token)) {
    res.status(400).json({ error: "invalid-token" });
    return;
  }
  const db = getFirestore();
  const bookings = await db.collection("bookings").where("familyToken", "==", token).limit(1).get();
  const booking = bookings.docs[0]?.data();
  const trip = booking && booking.status !== "cancelled" && typeof booking.tripId === "string"
    ? await db.doc(`trips/${booking.tripId}`).get()
    : null;
  if (!trip?.exists) {
    res.status(404).json({ error: "not-found" });
    return;
  }
  const milestones = await trip.ref.collection("milestones").get();
  res.set("Cache-Control", "public, max-age=30, s-maxage=30");
  res.json(buildTimeline(trip.data()!, milestones.docs.map((d) => d.data())));
});

/** Trip status → completed: tell its pilgrims the certificate is ready. */
export const onTripCompleted = onDocumentUpdated("trips/{tripId}", async (event) => {
  const before = event.data?.before.data();
  const after = event.data?.after.data();
  if (!after || after.status !== "completed" || before?.status === "completed") return;
  await sendToTopic(tripTopic(event.params.tripId), {
    title: "شهادة العمرة جاهزة",
    body: "تقبّل الله منكم. شهادتك في حسابي ← ذكرياتي، تقدر تحفظها وتبعتها لأهلك.",
    screen: "certificate",
  });
});
