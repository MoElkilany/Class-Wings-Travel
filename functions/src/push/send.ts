// Push notifications to one user's devices (`fcmTokens/{uid}/tokens/{token}`,
// written by the mobile app) or to a topic (`trip_{tripId}`, `offers`).
//
// FCM has no emulator: inside the Functions emulator every message is written
// to `emulatorPushLog` instead of being sent, so tests can check what would go
// out. Security rules deny that collection to every client.
import { FieldValue, getFirestore } from "firebase-admin/firestore";
import { getMessaging } from "firebase-admin/messaging";
import { logger } from "firebase-functions";

/** What a tap opens in the app (apps/mobile push routing). */
export type PushScreen = "home" | "trip" | "documents" | "visa" | "payments" | "certificate";

export interface PushMessage {
  title: string;
  body: string;
  screen: PushScreen;
  /** Extra string data, e.g. `pilgrimId` for the visa screen. */
  data?: Record<string, string>;
}

export const EMULATOR_PUSH_LOG = "emulatorPushLog";

const inEmulator = (): boolean => process.env.FUNCTIONS_EMULATOR === "true";

/** Tokens FCM says will never work again; they are deleted. */
const DEAD_TOKEN_CODES = new Set([
  "messaging/registration-token-not-registered",
  "messaging/invalid-registration-token",
]);

/** The account a booking's pilgrims share (see access/login.ts). */
export const pilgrimUid = (bookingId: string): string => `pilgrim_${bookingId}`;

/**
 * Sends [msg] to every registered device of [uid]. Never throws: a failed
 * push must not fail the trigger that sent it. Returns the number delivered.
 */
export async function sendToUser(uid: string, msg: PushMessage): Promise<number> {
  const data = { screen: msg.screen, ...(msg.data ?? {}) };
  try {
    const db = getFirestore();
    if (inEmulator()) {
      await db.collection(EMULATOR_PUSH_LOG).add({
        uid, title: msg.title, body: msg.body, data, at: FieldValue.serverTimestamp(),
      });
      return 0;
    }
    const snap = await db.collection(`fcmTokens/${uid}/tokens`).get();
    const tokens = snap.docs.map((d) => d.id);
    if (tokens.length === 0) return 0;
    const res = await getMessaging().sendEachForMulticast({
      tokens,
      notification: { title: msg.title, body: msg.body },
      data,
      android: { priority: "high", notification: { sound: "default" } },
      apns: { payload: { aps: { sound: "default" } } },
    });
    const dead = tokens.filter((_, i) => {
      const r = res.responses[i];
      return !r.success && DEAD_TOKEN_CODES.has(r.error?.code ?? "");
    });
    await Promise.all(dead.map((t) => db.doc(`fcmTokens/${uid}/tokens/${t}`).delete()));
    return res.successCount;
  } catch (e) {
    logger.warn("push failed", { uid, screen: msg.screen, error: String(e) });
    return 0;
  }
}

/** Whole pounds with thousands separators, e.g. `10,000 ج.م`. */
export const egp = (amount: number): string => `${amount.toLocaleString("en-US")} ج.م`;

/**
 * Sends [msg] to everyone subscribed to [topic] (e.g. `trip_{tripId}`).
 * Never throws. Returns whether FCM accepted it.
 */
export async function sendToTopic(topic: string, msg: PushMessage): Promise<boolean> {
  const data = { screen: msg.screen, ...(msg.data ?? {}) };
  try {
    if (inEmulator()) {
      await getFirestore().collection(EMULATOR_PUSH_LOG).add({
        topic, title: msg.title, body: msg.body, data, at: FieldValue.serverTimestamp(),
      });
      return true;
    }
    await getMessaging().send({
      topic,
      notification: { title: msg.title, body: msg.body },
      data,
      android: { priority: "high", notification: { sound: "default" } },
      apns: { payload: { aps: { sound: "default" } } },
    });
    return true;
  } catch (e) {
    logger.warn("topic push failed", { topic, screen: msg.screen, error: String(e) });
    return false;
  }
}

/** The topic every pilgrim of a trip subscribes to (core PushTopics.trip). */
export const tripTopic = (tripId: string): string => `trip_${tripId}`;
