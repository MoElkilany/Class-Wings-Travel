// Pure: the Arabic pushes for gatherings, milestones and broadcasts.
import type { PushMessage } from "../push/send.js";

/** Trips happen in Saudi Arabia: times are shown in Makkah time. */
export const TRIP_TIME_ZONE = "Asia/Riyadh";

export function tripTime(date: Date): string {
  return new Intl.DateTimeFormat("ar-EG", {
    timeZone: TRIP_TIME_ZONE,
    weekday: "long",
    hour: "numeric",
    minute: "2-digit",
  }).format(date);
}

export const GATHERING_TYPES: Record<string, string> = {
  visit: "زيارة",
  bus: "أتوبيس",
  airport: "مطار",
  hotel_return: "رجوع للفندق",
  other: "تجمع",
};

interface GatheringLike {
  title?: unknown;
  type?: unknown;
  scheduledAt?: { toDate(): Date } | null;
  locationText?: unknown;
}

const str = (v: unknown): string => (typeof v === "string" ? v.trim() : "");

export function gatheringMessage(g: GatheringLike): PushMessage {
  const title = str(g.title) || GATHERING_TYPES[str(g.type)] || "تجمع";
  const when = g.scheduledAt?.toDate ? tripTime(g.scheduledAt.toDate()) : "";
  const place = str(g.locationText);
  const parts = [when && `الميعاد: ${when}`, place && `المكان: ${place}`].filter(Boolean);
  return {
    title: `تجمع: ${title}`,
    body: parts.length ? parts.join("\n") : "المشرف عمل تجمع جديد، اتأكد من الميعاد معاه.",
    screen: "home",
  };
}

export function milestoneMessage(m: { labelAr?: unknown }): PushMessage | null {
  const label = str(m.labelAr);
  if (!label) return null;
  return { title: "محطة جديدة في الرحلة", body: label, screen: "home" };
}

export const MAX_BROADCAST = 500;

export function broadcastMessage(message: string, from: string): PushMessage {
  return {
    title: from ? `رسالة من ${from}` : "رسالة من كلاس وينجز",
    body: message,
    screen: "home",
  };
}
