import { Timestamp } from "firebase/firestore";
import type { RulesTestEnvironment } from "@firebase/rules-unit-testing";
import { doc, setDoc } from "firebase/firestore";

const day = (d: number) => Timestamp.fromDate(new Date(Date.UTC(2027, 0, d)));

export const trip = (status: string, primary: string, backup?: string) => ({
  type: "umrah",
  name: "عمرة رجب",
  status,
  startDate: day(10),
  endDate: day(25),
  seats: 40,
  description: "",
  prices: { quad: 45000, triple: 50000, double: 58000 },
  flights: [],
  hotels: [],
  program: [],
  supervisorIds: backup ? { primary, backup } : { primary },
});

/** Baseline data every test starts from (written with rules disabled). */
export const fixtures: Record<string, Record<string, unknown>> = {
  "trips/trip1": trip("published", "sup1", "sup2"),
  "trips/tripDraft": trip("draft", "sup1"),
  "trips/trip3": trip("published", "sup3"),
  "tripFinance/trip1": { costs: { flightPerPerson: 12000 } },
  "supervisors/sup1": { name: "مشرف ١", egyptPhone: "+201000000011", active: true },
  "supervisors/sup2": { name: "مشرف ٢", egyptPhone: "+201000000012", active: true },
  "supervisors/sup3": { name: "مشرف ٣", egyptPhone: "+201000000013", active: true },
  "bookings/booking1": {
    tripId: "trip1", roomType: "triple", payerName: "أحمد", payerPhone: "+201000000001",
    pilgrimIds: ["p1"], total: 100000, paid: 0, remaining: 100000, familyToken: "fam1", status: "active",
  },
  "bookings/booking2": {
    tripId: "trip1", roomType: "quad", payerName: "سعيد", payerPhone: "+201000000002",
    pilgrimIds: ["p2"], total: 90000, paid: 0, remaining: 90000, familyToken: "fam2", status: "active",
  },
  "bookings/booking1/payments/pay1": {
    amount: 5000, paidAt: day(1), method: "cash", receiptPath: "bookings/booking1/receipts/pay1.jpg",
    status: "pending", recordedBy: "sales1",
  },
  "bookings/booking2/payments/pay2": {
    amount: 5000, paidAt: day(1), method: "cash", receiptPath: "bookings/booking2/receipts/pay2.jpg",
    status: "pending", recordedBy: "sales1",
  },
  "bookings/booking2/payments/payApproved": {
    amount: 7000, paidAt: day(1), method: "transfer", receiptPath: "bookings/booking2/receipts/payApproved.jpg",
    status: "approved", recordedBy: "sales1", reviewedBy: "accountant1",
  },
  "pilgrims/p1": {
    bookingId: "booking1", tripId: "trip1", fullNameAr: "محمد", fullNameEn: "Mohamed",
    gender: "male", birthDate: day(1), passportNumber: "A1", passportExpiry: day(1), requiredDocumentTypes: ["passport"],
  },
  "pilgrims/p2": {
    bookingId: "booking2", tripId: "trip1", fullNameAr: "علي", fullNameEn: "Ali",
    gender: "male", birthDate: day(1), passportNumber: "A2", passportExpiry: day(1), requiredDocumentTypes: [],
  },
  "pilgrims/p3": {
    bookingId: "booking3", tripId: "trip3", fullNameAr: "حسن", fullNameEn: "Hassan",
    gender: "male", birthDate: day(1), passportNumber: "A3", passportExpiry: day(1), requiredDocumentTypes: [],
  },
  "pilgrims/p1/documents/passport": { type: "passport", status: "rejected", rejectReason: "غير واضح", uploadedBy: "pilgrim" },
  "pilgrims/p1/documents/visa": { type: "visa", status: "accepted", uploadedBy: "staff", filePath: "pilgrims/p1/documents/visa.pdf" },
  "pilgrims/p2/documents/passport": { type: "passport", status: "pending", uploadedBy: "staff" },
  "documentTypes/passport": { key: "passport", nameAr: "جواز السفر", order: 1 },
  "trips/trip1/gatherings/g1": { title: "تجمع", type: "bus", scheduledAt: day(11), status: "open", createdBy: "sup1" },
  "trips/trip1/gatherings/g1/attendance/p1": { status: "present", markedBy: "sup1", markedAt: day(11) },
  "trips/trip3/gatherings/g3": { title: "تجمع", type: "bus", scheduledAt: day(11), status: "open", createdBy: "sup3" },
  "trips/trip1/milestones/m1": { key: "airport", labelAr: "في المطار", at: day(10), createdBy: "sup1" },
  "trips/trip3/milestones/m3": { key: "airport", labelAr: "في المطار", at: day(10), createdBy: "sup3" },
  "trips/trip1/photos/ph1": { path: "trips/trip1/photos/ph1.jpg", uploadedBy: "sup1", uploadedAt: day(12) },
  "guides/published": { titleAr: "دليل", contentType: "pdf", files: [], order: 1, published: true },
  "guides/draft": { titleAr: "مسودة", contentType: "pdf", files: [], order: 2, published: false },
  "offers/published": { titleAr: "عرض", body: "", published: true, order: 1 },
  "offers/draft": { titleAr: "مسودة", body: "", published: false, order: 2 },
  "settings/app": { salesWhatsapp: "+201000000000" },
  "users/sales1": { name: "مبيعات", email: "sales@test", role: "sales", active: true },
  "users/acc1": { name: "محاسب", email: "acc@test", role: "accountant", active: true },
  "authCodes/+201000000001": { codeHash: "x", subjectType: "booking", subjectId: "booking1" },
  "accessCodeStatus/booking_booking1": { subjectType: "booking", subjectId: "booking1", phone: "+201000000001", revoked: false },
  "fcmTokens/pilUid1/tokens/tok1": { platform: "ios" },
};

export async function seedFixtures(env: RulesTestEnvironment): Promise<void> {
  await env.withSecurityRulesDisabled(async (ctx) => {
    const db = ctx.firestore();
    await Promise.all(
      Object.entries(fixtures).map(([path, data]) => setDoc(doc(db, path), data)),
    );
  });
}
