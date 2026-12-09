// Pure: which pilgrim pushes a change should trigger, and their Arabic text.
// Kept free of Firebase so the unit tests cover every branch.
import { egp, type PushMessage } from "./send.js";

interface PaymentLike {
  amount?: unknown;
  status?: unknown;
}

/** Push when a payment becomes approved (not on edits of an approved one). */
export function paymentApprovedMessage(
  before: PaymentLike | undefined,
  after: PaymentLike | undefined,
): PushMessage | null {
  if (after?.status !== "approved" || before?.status === "approved") return null;
  const amount = typeof after.amount === "number" ? after.amount : 0;
  return {
    title: "تم تأكيد دفعتك",
    body: `استلمنا دفعة ${egp(amount)} وتم تأكيدها. شوف التفاصيل في حسابي.`,
    screen: "payments",
  };
}

export interface DocumentLike {
  type?: unknown;
  status?: unknown;
  rejectReason?: unknown;
  filePath?: unknown;
  uploadedAt?: { toMillis(): number } | null;
}

export const VISA_TYPE = "visa";

const millis = (d: DocumentLike | undefined): number | null => d?.uploadedAt?.toMillis?.() ?? null;

/**
 * Push for a pilgrim document change: rejected (with the reason), or a new
 * visa file (first upload or replaced). [typeName] / [pilgrimName] label it.
 */
export function documentMessage(
  before: DocumentLike | undefined,
  after: DocumentLike | undefined,
  typeName: string,
  pilgrimName: string,
  pilgrimId: string,
): PushMessage | null {
  if (!after) return null;
  if (after.type === VISA_TYPE) {
    const isNewFile = typeof after.filePath === "string" && after.filePath !== "" &&
      (after.filePath !== before?.filePath || millis(after) !== millis(before));
    if (after.status === "accepted" && isNewFile) {
      return {
        title: "التأشيرة وصلت",
        body: `تأشيرة ${pilgrimName} جاهزة. افتحها من أوراقي واحفظها على الموبايل.`,
        screen: "visa",
        data: { pilgrimId },
      };
    }
    return null;
  }
  if (after.status === "rejected" && before?.status !== "rejected") {
    const reason = typeof after.rejectReason === "string" ? after.rejectReason.trim() : "";
    return {
      title: "ورقة محتاجة تتعدل",
      body: `ورقة «${typeName}» لـ ${pilgrimName} اترفضت${reason ? `: ${reason}` : ""}. ارفعها تاني من أوراقي.`,
      screen: "documents",
      data: { pilgrimId },
    };
  }
  return null;
}
