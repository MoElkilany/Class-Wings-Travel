/// Every route of the mobile app. Each mode lives under its own prefix; the
/// router keeps a session inside its mode's prefix.
abstract final class Routes {
  static const splash = '/';
  static const update = '/update';

  // Guest
  static const guest = '/guest';
  static const guestTrips = '/guest/trips';
  static String guestTrip(String id) => '/guest/trips/$id';
  static const guestOffers = '/guest/offers';
  static String guestOfferTrip(String id) => '/guest/offers/trip/$id';
  static const guestGuide = '/guest/guide';
  static const guestLogin = '/guest/login';

  // Pilgrim
  static const pilgrim = '/pilgrim';
  static const pilgrimHome = '/pilgrim/home';
  static const pilgrimEmergency = '/pilgrim/home/emergency';
  static const pilgrimTrip = '/pilgrim/trip';
  static const pilgrimDocuments = '/pilgrim/documents';
  static String pilgrimVisa(String pilgrimId) => '/pilgrim/documents/visa/$pilgrimId';
  static const pilgrimGuide = '/pilgrim/guide';
  static const pilgrimAccount = '/pilgrim/account';
  static const pilgrimData = '/pilgrim/account/data';
  static const pilgrimPayments = '/pilgrim/account/payments';
  static const pilgrimMemories = '/pilgrim/account/memories';
  static String pilgrimCertificate(String pilgrimId) => '/pilgrim/account/memories/certificate/$pilgrimId';

  // Supervisor
  static const supervisor = '/supervisor';
  static const supervisorGatherings = '/supervisor/gatherings';
  static const supervisorHome = supervisorGatherings;
  static const supervisorNewGathering = '/supervisor/gatherings/new';
  static String supervisorGathering(String id) => '/supervisor/gatherings/$id';
  static const supervisorGroup = '/supervisor/group';
  static const supervisorTrip = '/supervisor/trip';
  static const supervisorAccount = '/supervisor/account';

  /// A guide topic under [guideBase] (guest or pilgrim guide tab).
  static String guide(String guideBase, String id) => '$guideBase/$id';
}
