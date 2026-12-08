import 'package:cloud_firestore/cloud_firestore.dart';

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

  CollectionRepository<Payment> payments(String bookingId) =>
      CollectionRepository<Payment>(
        collection: _db
            .collection(FirestorePaths.bookings)
            .doc(bookingId)
            .collection(FirestorePaths.payments),
        fromJson: Payment.fromJson,
        toJson: (p) => p.toJson(),
      );

  /// Accountant review queue across all bookings.
  Stream<List<Payment>> watchPendingPayments() => _db
      .collectionGroup(FirestorePaths.payments)
      .where('status', isEqualTo: PaymentStatus.pending.name)
      .snapshots()
      .map(
        (s) => s.docs
            .map((d) => Payment.fromJson({...d.data(), 'id': d.id}))
            .toList(),
      );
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
        fromJson: Attendance.fromJson,
        toJson: (a) => a.toJson(),
        idField: 'pilgrimId',
      );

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
}
