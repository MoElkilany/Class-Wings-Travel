/// Collection names and document paths — one place, used by repositories,
/// rules tests and the seed script (keep in sync with firestore.rules).
abstract final class FirestorePaths {
  static const trips = 'trips';
  static const tripFinance = 'tripFinance';
  static const supervisors = 'supervisors';
  static const bookings = 'bookings';
  static const payments = 'payments';
  static const pilgrims = 'pilgrims';
  static const documents = 'documents';
  static const documentTypes = 'documentTypes';
  static const gatherings = 'gatherings';
  static const attendance = 'attendance';
  static const milestones = 'milestones';
  static const photos = 'photos';
  static const guides = 'guides';
  static const offers = 'offers';
  static const settings = 'settings';
  static const appSettingsDoc = 'settings/app';
  static const users = 'users';
  static const fcmTokens = 'fcmTokens';
  static const tokens = 'tokens';
  static const accessCodeStatus = 'accessCodeStatus';
}

/// Storage paths (see IMPLEMENTATION_PLAN.md section 2).
abstract final class StoragePaths {
  static String pilgrimDocument(String pilgrimId, String docId, String ext) =>
      'pilgrims/$pilgrimId/documents/$docId.$ext';
  static String pilgrimPhoto(String pilgrimId) => 'pilgrims/$pilgrimId/photo.jpg';
  static String receipt(String bookingId, String paymentId) =>
      'bookings/$bookingId/receipts/$paymentId.jpg';
  static String tripPhoto(String tripId, String photoId) =>
      'trips/$tripId/photos/$photoId.jpg';
  static String tripCover(String tripId) => 'trips/$tripId/cover.jpg';
  static String supervisorPhoto(String supervisorId) =>
      'supervisors/$supervisorId.jpg';
  /// Guide pages, PDF and cover all use the next free `{n}` (never
  /// overwritten, so a cached copy in the app is never stale).
  static String guideFile(String guideId, int n, String ext) =>
      'guides/$guideId/$n.$ext';
  static String offerImage(String offerId) => 'offers/$offerId.jpg';
}

/// FCM topics (IMPLEMENTATION_PLAN.md section 1, fcmTokens).
abstract final class PushTopics {
  /// Everyone, guests included.
  static const offers = 'offers';

  /// Pilgrims and supervisors of one trip.
  static String trip(String tripId) => 'trip_$tripId';
}
