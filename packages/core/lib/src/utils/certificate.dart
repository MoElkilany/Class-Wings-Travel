import '../models/content.dart';
import '../models/enums.dart';
import '../models/pilgrim.dart';
import '../models/trip.dart';
import '../models/trip_activity.dart';
import '../strings/app_strings.dart';

/// The text on a pilgrim's Umrah certificate (M9), from the owner's template
/// in `settings/app.certificateTemplate`. `{name}` and `{trip}` are filled in;
/// an empty template falls back to the default wording, which follows the
/// pilgrim's gender.
abstract final class CertificateRules {
  static const namePlaceholder = '{name}';
  static const tripPlaceholder = '{trip}';

  /// The certificate exists once staff mark the trip completed.
  static bool isReady(Trip trip) => trip.status == TripStatus.completed;

  static String title(CertificateTemplate t) =>
      t.titleAr.trim().isEmpty ? CertificateStrings.defaultTitle : t.titleAr.trim();

  static String body(CertificateTemplate t, Pilgrim p, Trip trip) {
    final template = t.bodyAr.trim().isEmpty
        ? (p.gender == Gender.female ? CertificateStrings.defaultBodyFemale : CertificateStrings.defaultBodyMale)
        : t.bodyAr.trim();
    return fill(template, name: p.fullNameAr, trip: trip.name);
  }

  static String fill(String template, {required String name, required String trip}) =>
      template.replaceAll(namePlaceholder, name).replaceAll(tripPlaceholder, trip);

  /// When the Umrah was done: the supervisor's "خلصنا العمرة" milestone if
  /// recorded, else the trip's start date.
  static DateTime umrahDate(Trip trip, List<Milestone> milestones) {
    final done = milestones.where((m) => m.key == MilestoneKey.umrahDone).toList()
      ..sort((a, b) => a.at.compareTo(b.at));
    return done.isEmpty ? trip.startDate : done.first.at;
  }

  /// File name for save/share, e.g. `umrah-certificate-ahmed-elsayed.png`.
  static String fileName(Pilgrim p) {
    final slug = p.fullNameEn.trim().toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '-').replaceAll(RegExp(r'^-+|-+$'), '');
    return 'umrah-certificate${slug.isEmpty ? '' : '-$slug'}.png';
  }
}
