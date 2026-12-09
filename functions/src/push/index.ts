// Pilgrim pushes from document changes (rejected, visa uploaded). The
// payment-approved push is sent from onPaymentWrite (payments/index.ts).
import { getFirestore } from "firebase-admin/firestore";
import { onDocumentWritten } from "firebase-functions/v2/firestore";

import { documentMessage, VISA_TYPE, type DocumentLike } from "./messages.js";
import { pilgrimUid, sendToUser } from "./send.js";

export const onDocumentWrite = onDocumentWritten(
  "pilgrims/{pilgrimId}/documents/{docId}",
  async (event) => {
    const before = event.data?.before.data() as DocumentLike | undefined;
    const after = event.data?.after.data() as DocumentLike | undefined;
    // Cheap pre-check before any reads: only these two cases can push.
    const maybe = after && (after.type === VISA_TYPE || (after.status === "rejected" && before?.status !== "rejected"));
    if (!maybe) return;

    const db = getFirestore();
    const { pilgrimId } = event.params;
    const pilgrim = (await db.doc(`pilgrims/${pilgrimId}`).get()).data();
    const bookingId = pilgrim?.bookingId;
    if (typeof bookingId !== "string" || bookingId === "") return;

    const type = String(after.type ?? "");
    const typeName = type === VISA_TYPE
      ? "التأشيرة"
      : String((await db.doc(`documentTypes/${type}`).get()).get("nameAr") ?? type);
    const msg = documentMessage(before, after, typeName, String(pilgrim?.fullNameAr ?? ""), pilgrimId);
    if (msg) await sendToUser(pilgrimUid(bookingId), msg);
  },
);
