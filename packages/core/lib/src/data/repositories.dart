import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/access_code.dart';
import '../models/booking.dart';
import '../models/content.dart';
import '../models/enums.dart';
import '../models/pilgrim.dart';
import '../models/supervisor.dart';
import '../models/trip.dart';
import '../models/trip_activity.dart';
import '../models/trip_finance.dart';
import 'firestore_paths.dart';
import 'repository_base.dart';

class TripRepository extends CollectionRepository<Trip> {
  TripRepository(FirebaseFirestore db)
      : super(
          collection: db.collection(FirestorePaths.trips),
          fromJson: Trip.fromJson,
          toJson: (t) => t.toJson(),
        );

  /// Guest + pilgrim view.
  Stream<List<Trip>> watchPublished() => watchQuery(
        ref
            .where('status', isEqualTo: TripStatus.published.name)
            .orderBy('startDate'),
      );

  Stream<List<Trip>> watchByStatus(TripStatus status) => watchQuery(
        ref.where('status', isEqualTo: status.name).orderBy('startDate'),
      );

  /// Trips a supervisor is assigned to (as primary or backup).
  Stream<List<Trip>> watchForSupervisor(String supervisorId) => watchQuery(
        ref.where(
          Filter.or(
            Filter('supervisorIds.primary', isEqualTo: supervisorId),
            Filter('supervisorIds.backup', isEqualTo: supervisorId),
          ),
        ),
      );
}

/// Owner + accountant only (security rules enforce it).
class TripFinanceRepository extends CollectionRepository<TripFinance> {
  TripFinanceRepository(FirebaseFirestore db)
      : super(
          collection: db.collection(FirestorePaths.tripFinance),
          fromJson: TripFinance.fromJson,
          toJson: (f) => f.toJson(),
        );
}

class SupervisorRepository extends CollectionRepository<Supervisor> {
  SupervisorRepository(FirebaseFirestore db)
      : super(
          collection: db.collection(FirestorePaths.supervisors),
          fromJson: Supervisor.fromJson,
          toJson: (s) => s.toJson(),
        );

  Stream<List<Supervisor>> watchActive() =>
      watchQuery(ref.where('active', isEqualTo: true).orderBy('name'));
}

class BookingRepository extends CollectionRepository<Booking> {
  BookingRepository(FirebaseFirestore db)
      : _db = db,
        super(
          collection: db.collection(FirestorePaths.bookings),
          fromJson: Booking.fromJson,
          toJson: (b) => b.toJson(),
        );

  final FirebaseFirestore _db;

  Stream<List<Booking>> watchByTrip(String tripId) =>
      watchQuery(ref.where('tripId', isEqualTo: tripId));

  /// Creates the booking and its pilgrims in one batch (all or nothing),
  /// each with the audit stamp. Pilgrim ids are filled into
  /// `booking.pilgrimIds`. Returns the new booking id.
  Future<String> createWithPilgrims(
    Booking booking,
    List<Pilgrim> pilgrims, {
    required String uid,
  }) async {
    final bookingRef = _bookings.doc();
    final pilgrimsCol = _db.collection(FirestorePaths.pilgrims);
    final pilgrimRefs = [for (final _ in pilgrims) pilgrimsCol.doc()];
    final batch = _db.batch();
    batch.set(bookingRef, {
      ...booking.copyWith(pilgrimIds: [for (final r in pilgrimRefs) r.id]).toJson(),
      ...auditStamp(uid, isNew: true),
    });
    for (var i = 0; i < pilgrims.length; i++) {
      batch.set(pilgrimRefs[i], {
        ...pilgrims[i].copyWith(bookingId: bookingRef.id, tripId: booking.tripId).toJson(),
        ...auditStamp(uid, isNew: true),
      });
    }
    await batch.commit();
    return bookingRef.id;
  }

  /// Adds one pilgrim to an existing booking (pilgrim doc + `pilgrimIds`).
  Future<String> addPilgrim(String bookingId, Pilgrim pilgrim, {required String uid}) async {
    final pilgrimRef = _db.collection(FirestorePaths.pilgrims).doc();
    final batch = _db.batch();
    batch.set(pilgrimRef, {
      ...pilgrim.copyWith(bookingId: bookingId).toJson(),
      ...auditStamp(uid, isNew: true),
    });
    batch.update(_bookings.doc(bookingId), {
      'pilgrimIds': FieldValue.arrayUnion([pilgrimRef.id]),
      ...auditStamp(uid),
    });
    await batch.commit();
    return pilgrimRef.id;
  }

  CollectionReference<Map<String, dynamic>> get _bookings => _db.collection(FirestorePaths.bookings);

  CollectionRepository<Payment> payments(String bookingId) =>
      CollectionRepository<Payment>(
        collection: _db
            .collection(FirestorePaths.bookings)
            .doc(bookingId)
            .collection(FirestorePaths.payments),
        fromJson: Payment.fromJson,
        toJson: (p) => p.toJson(),
      );

  /// Accountant review queue across all bookings, oldest first.
  /// (Collection-group index on `payments.status`: firestore.indexes.json.)
  Stream<List<BookingPayment>> watchPendingPayments() => _db
      .collectionGroup(FirestorePaths.payments)
      .where('status', isEqualTo: PaymentStatus.pending.name)
      .snapshots()
      .map((s) {
        final list = [
          for (final d in s.docs)
            BookingPayment(
              bookingId: d.reference.parent.parent!.id,
              payment: Payment.fromJson({...d.data(), 'id': d.id}),
            ),
        ]..sort((a, b) => a.payment.paidAt.compareTo(b.payment.paidAt));
        return list;
      });

  /// Bookings that still owe money (all trips). Cancelled ones are left to
  /// the caller to filter (keeps this a single-field, auto-indexed query).
  Stream<List<Booking>> watchWithBalance() =>
      watchQuery(ref.where('remaining', isGreaterThan: 0));
}

class PilgrimRepository extends CollectionRepository<Pilgrim> {
  PilgrimRepository(FirebaseFirestore db)
      : _db = db,
        super(
          collection: db.collection(FirestorePaths.pilgrims),
          fromJson: Pilgrim.fromJson,
          toJson: (p) => p.toJson(),
        );

  final FirebaseFirestore _db;

  Stream<List<Pilgrim>> watchByBooking(String bookingId) =>
      watchQuery(ref.where('bookingId', isEqualTo: bookingId));

  Stream<List<Pilgrim>> watchByTrip(String tripId) => watchQuery(
        ref.where('tripId', isEqualTo: tripId).orderBy('fullNameAr'),
      );

  CollectionRepository<PilgrimDocument> documents(String pilgrimId) =>
      CollectionRepository<PilgrimDocument>(
        collection: _db
            .collection(FirestorePaths.pilgrims)
            .doc(pilgrimId)
            .collection(FirestorePaths.documents),
        fromJson: PilgrimDocument.fromJson,
        toJson: (d) => d.toJson(),
      );

  /// A pilgrim's own upload (mobile app), written in exactly the shape the
  /// rules allow: back to `pending`, by `pilgrim`, no audit stamp, and any
  /// old reject reason removed. [exists] = the document doc already exists.
  Future<void> submitDocument(
    String pilgrimId, {
    required String type,
    required String filePath,
    required bool exists,
  }) {
    final doc = _db
        .collection(FirestorePaths.pilgrims)
        .doc(pilgrimId)
        .collection(FirestorePaths.documents)
        .doc(type);
    final data = <String, Object>{
      'filePath': filePath,
      'status': DocumentStatus.pending.name,
      'uploadedBy': UploadedBy.pilgrim.name,
      'uploadedAt': FieldValue.serverTimestamp(),
    };
    return exists
        ? doc.update({...data, 'rejectReason': FieldValue.delete()})
        : doc.set({'type': type, ...data});
  }
}

class DocumentTypeRepository extends CollectionRepository<DocumentType> {
  DocumentTypeRepository(FirebaseFirestore db)
      : super(
          collection: db.collection(FirestorePaths.documentTypes),
          fromJson: DocumentType.fromJson,
          toJson: (d) => d.toJson(),
        );

  Stream<List<DocumentType>> watchOrdered() => watchQuery(ref.orderBy('order'));
}

/// Read-only view of access-code state (functions write it).
class AccessCodeStatusRepository extends CollectionRepository<AccessCodeStatus> {
  AccessCodeStatusRepository(FirebaseFirestore db)
      : super(
          collection: db.collection(FirestorePaths.accessCodeStatus),
          fromJson: AccessCodeStatus.fromJson,
          toJson: (s) => s.toJson(),
        );

  Stream<AccessCodeStatus?> watchFor(AccessSubjectType type, String subjectId) =>
      watch(AccessCodeStatus.docId(type, subjectId));
}

/// Gatherings, attendance, milestones and photos under one trip.
class TripActivityRepository {
  TripActivityRepository(this._db);

  final FirebaseFirestore _db;

  DocumentReference<Map<String, dynamic>> _trip(String tripId) =>
      _db.collection(FirestorePaths.trips).doc(tripId);

  CollectionRepository<Gathering> gatherings(String tripId) =>
      CollectionRepository<Gathering>(
        collection: _trip(tripId).collection(FirestorePaths.gatherings),
        fromJson: Gathering.fromJson,
        toJson: (g) => g.toJson(),
      );

  CollectionRepository<Attendance> attendance(String tripId, String gatheringId) =>
      CollectionRepository<Attendance>(
        collection: _trip(tripId)
            .collection(FirestorePaths.gatherings)
            .doc(gatheringId)
            .collection(FirestorePaths.attendance),
        // A mark made offline has no server time yet: show it as "now".
        fromJson: (j) => Attendance.fromJson({...j, 'markedAt': j['markedAt'] ?? DateTime.now()}),
        toJson: (a) => a.toJson(),
        idField: 'pilgrimId',
      );

  /// Marks one pilgrim (rules: `markedBy` = the supervisor, server time).
  /// Not awaited by callers: offline, the future only completes on sync,
  /// while the local snapshot updates at once.
  Future<void> mark(
    String tripId,
    String gatheringId,
    String pilgrimId, {
    required AttendanceStatus status,
    required String supervisorId,
  }) =>
      _trip(tripId)
          .collection(FirestorePaths.gatherings)
          .doc(gatheringId)
          .collection(FirestorePaths.attendance)
          .doc(pilgrimId)
          .set({
            'status': status.name,
            'markedBy': supervisorId,
            'markedAt': FieldValue.serverTimestamp(),
          });

  /// Undo: the pilgrim goes back to "not marked".
  Future<void> unmark(String tripId, String gatheringId, String pilgrimId) =>
      attendance(tripId, gatheringId).delete(pilgrimId);

  CollectionRepository<Milestone> milestones(String tripId) =>
      CollectionRepository<Milestone>(
        collection: _trip(tripId).collection(FirestorePaths.milestones),
        fromJson: Milestone.fromJson,
        toJson: (m) => m.toJson(),
      );

  CollectionRepository<TripPhoto> photos(String tripId) =>
      CollectionRepository<TripPhoto>(
        collection: _trip(tripId).collection(FirestorePaths.photos),
        fromJson: TripPhoto.fromJson,
        toJson: (p) => p.toJson(),
      );
}

class GuideRepository extends CollectionRepository<Guide> {
  GuideRepository(FirebaseFirestore db)
      : super(
          collection: db.collection(FirestorePaths.guides),
          fromJson: Guide.fromJson,
          toJson: (g) => g.toJson(),
        );

  Stream<List<Guide>> watchPublished() => watchQuery(
        ref.where('published', isEqualTo: true).orderBy('order'),
      );
}

class OfferRepository extends CollectionRepository<Offer> {
  OfferRepository(FirebaseFirestore db)
      : super(
          collection: db.collection(FirestorePaths.offers),
          fromJson: Offer.fromJson,
          toJson: (o) => o.toJson(),
        );

  Stream<List<Offer>> watchPublished() => watchQuery(
        ref.where('published', isEqualTo: true).orderBy('order'),
      );
}

class StaffUserRepository extends CollectionRepository<StaffUser> {
  StaffUserRepository(FirebaseFirestore db)
      : super(
          collection: db.collection(FirestorePaths.users),
          fromJson: StaffUser.fromJson,
          toJson: (u) => u.toJson(),
        );
}

class SettingsRepository {
  SettingsRepository(this._db);

  final FirebaseFirestore _db;

  DocumentReference<Map<String, dynamic>> get _doc =>
      _db.doc(FirestorePaths.appSettingsDoc);

  Stream<AppSettings> watch() => _doc.snapshots().map(
        (s) => s.exists ? AppSettings.fromJson(s.data()!) : const AppSettings(),
      );

  Future<void> save(AppSettings settings, {required String uid}) =>
      _doc.set({...settings.toJson(), ...auditStamp(uid)}, SetOptions(merge: true));
}

/// Device push tokens for the signed-in user.
class FcmTokenRepository {
  FcmTokenRepository(this._db);

  final FirebaseFirestore _db;

  Future<void> register(String uid, FcmToken token) => _db
      .collection(FirestorePaths.fcmTokens)
      .doc(uid)
      .collection(FirestorePaths.tokens)
      .doc(token.token)
      .set(token.toJson());

  /// Forget a device (on logout), so its pushes stop.
  Future<void> remove(String uid, String token) => _db
      .collection(FirestorePaths.fcmTokens)
      .doc(uid)
      .collection(FirestorePaths.tokens)
      .doc(token)
      .delete();
}

/// A payment plus the booking it belongs to (collection-group results).
class BookingPayment {
  const BookingPayment({required this.bookingId, required this.payment});

  final String bookingId;
  final Payment payment;
}
