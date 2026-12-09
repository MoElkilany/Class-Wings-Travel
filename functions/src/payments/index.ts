// Booking totals: `paid` / `remaining` are owned by these triggers and
// computed from APPROVED payments only (CLAUDE.md). Clients can never write
// them (security rules), so the triggers are the single source of truth.
import { getFirestore } from "firebase-admin/firestore";
import { onDocumentWritten } from "firebase-functions/v2/firestore";

import { paymentApprovedMessage } from "../push/messages.js";
import { pilgrimUid, sendToUser } from "../push/send.js";

export interface BookingTotals {
  paid: number;
  remaining: number;
}

interface PaymentLike {
  amount?: unknown;
  status?: unknown;
}

const isApproved = (p: PaymentLike | undefined): boolean => p?.status === "approved";
const amountOf = (p: PaymentLike): number =>
  typeof p.amount === "number" && Number.isInteger(p.amount) ? p.amount : 0;

/** Pure: sum of approved amounts; remaining may go negative (overpaid). */
export function computeTotals(total: unknown, payments: PaymentLike[]): BookingTotals {
  const t = typeof total === "number" && Number.isInteger(total) ? total : 0;
  const paid = payments.filter(isApproved).reduce((sum, p) => sum + amountOf(p), 0);
  return { paid, remaining: t - paid };
}

/**
 * Recompute in a transaction (concurrent approvals can't lose an update).
 * Writes only when the stored values differ, so the booking trigger below
 * settles after one round instead of looping. Returns null if the booking
 * no longer exists.
 */
export async function recomputeBookingTotals(bookingId: string): Promise<BookingTotals | null> {
  const db = getFirestore();
  const ref = db.doc(`bookings/${bookingId}`);
  return db.runTransaction(async (tx) => {
    const booking = await tx.get(ref);
    if (!booking.exists) return null;
    const approved = await tx.get(ref.collection("payments").where("status", "==", "approved"));
    const totals = computeTotals(booking.get("total"), approved.docs.map((d) => d.data()));
    if (booking.get("paid") !== totals.paid || booking.get("remaining") !== totals.remaining) {
      tx.update(ref, { paid: totals.paid, remaining: totals.remaining });
    }
    return totals;
  });
}

/** True when this payment change can move the approved sum. */
export function affectsTotals(before: PaymentLike | undefined, after: PaymentLike | undefined): boolean {
  if (!isApproved(before) && !isApproved(after)) return false;
  if (isApproved(before) && isApproved(after)) return amountOf(before!) !== amountOf(after!);
  return true;
}

// Approve, reject, edit or delete a payment → recompute its booking; a newly
// approved payment also tells the pilgrim (push, after the totals settle).
export const onPaymentWrite = onDocumentWritten(
  "bookings/{bookingId}/payments/{paymentId}",
  async (event) => {
    const before = event.data?.before.data() as PaymentLike | undefined;
    const after = event.data?.after.data() as PaymentLike | undefined;
    if (!affectsTotals(before, after)) return;
    const { bookingId } = event.params;
    await recomputeBookingTotals(bookingId);
    const msg = paymentApprovedMessage(before, after);
    if (msg) await sendToUser(pilgrimUid(bookingId), msg);
  },
);

// New booking (paid 0, remaining = total) or a changed total (discount).
export const onBookingWrite = onDocumentWritten("bookings/{bookingId}", async (event) => {
  const after = event.data?.after;
  if (!after?.exists) return;
  const total = after.get("total");
  const paid = after.get("paid");
  const remaining = after.get("remaining");
  if (Number.isInteger(paid) && Number.isInteger(total) && remaining === total - paid) return;
  await recomputeBookingTotals(event.params.bookingId);
});
