// Pure: what the family page may see. Milestones only: no names, phones,
// passports, money, or who recorded a step.

/** Fixed milestones in trip order, with the labels the apps use
 *  (keep in sync with MilestoneStrings in packages/core). */
export const MILESTONES: readonly { key: string; label: string }[] = [
  { key: "airport", label: "في المطار" },
  { key: "arrived_jeddah", label: "وصلنا جدة" },
  { key: "hotel_makkah", label: "وصلنا فندق مكة" },
  { key: "umrah_done", label: "خلصنا العمرة" },
  { key: "to_madinah", label: "في الطريق للمدينة" },
  { key: "hotel_madinah", label: "وصلنا فندق المدينة" },
  { key: "return", label: "راجعين مصر" },
];

/** familyToken: RandomTokens makes 24 letters/digits; seeds and older links may use _ or -. */
export const TOKEN_PATTERN = /^[A-Za-z0-9_-]{8,64}$/;

type Stamp = { toDate(): Date } | null | undefined;

export interface TripLike {
  name?: unknown;
  type?: unknown;
  status?: unknown;
  startDate?: Stamp;
  endDate?: Stamp;
}

export interface MilestoneLike {
  key?: unknown;
  labelAr?: unknown;
  at?: Stamp;
}

export interface FamilyTimeline {
  trip: { name: string; type: string; status: string; startDate: string | null; endDate: string | null };
  /** Steps that happened, oldest first. */
  done: { key: string; label: string; at: string }[];
  /** Fixed steps not reached yet, in trip order. */
  upcoming: { key: string; label: string }[];
}

const str = (v: unknown): string => (typeof v === "string" ? v.trim() : "");
const iso = (s: Stamp): string | null => (s?.toDate ? s.toDate().toISOString() : null);

export function buildTimeline(trip: TripLike, milestones: MilestoneLike[]): FamilyTimeline {
  const done = milestones
    .map((m) => ({ key: str(m.key) || "custom", label: str(m.labelAr), at: iso(m.at) }))
    .filter((m): m is { key: string; label: string; at: string } => !!m.label && !!m.at)
    .sort((a, b) => a.at.localeCompare(b.at));
  const reached = new Set(done.map((m) => m.key));
  return {
    trip: {
      name: str(trip.name),
      type: str(trip.type) || "umrah",
      status: str(trip.status),
      startDate: iso(trip.startDate),
      endDate: iso(trip.endDate),
    },
    done,
    upcoming: MILESTONES.filter((m) => !reached.has(m.key)),
  };
}
