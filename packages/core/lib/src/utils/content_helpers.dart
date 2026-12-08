import '../models/content.dart';
import '../models/enums.dart';

/// Rules for guide items shared by the dashboard (M5) and the app (M6).
extension GuideRules on Guide {
  /// A guide needs at least one file before it can be published, and a
  /// PDF guide holds exactly one.
  bool get hasContent => files.isNotEmpty;

  bool get isPdf => contentType == GuideContentType.pdf;
}

/// Rules for offers shared by the dashboard (M5) and the app (M6).
extension OfferRules on Offer {
  /// `validUntil` is a calendar day: the offer runs through the end of it.
  bool isExpired(DateTime now) {
    final v = validUntil;
    if (v == null) return false;
    final endOfDay = DateTime(v.year, v.month, v.day).add(const Duration(days: 1));
    return !now.isBefore(endOfDay);
  }

  /// What the app shows: published and not expired.
  bool isLive(DateTime now) => published && !isExpired(now);
}

abstract final class ContentHelpers {
  /// Order ascending, then title — the order guests see.
  static int compareGuides(Guide a, Guide b) {
    final c = a.order.compareTo(b.order);
    return c != 0 ? c : a.titleAr.compareTo(b.titleAr);
  }

  static int compareOffers(Offer a, Offer b) {
    final c = a.order.compareTo(b.order);
    return c != 0 ? c : a.titleAr.compareTo(b.titleAr);
  }

  /// Next free `{n}` for `guides/{guideId}/{n}.{ext}`, so a new upload never
  /// overwrites a file the app may still have cached.
  static int nextGuideFileIndex(Iterable<String> paths) {
    var max = 0;
    final pattern = RegExp(r'/(\d+)\.[a-z0-9]+$');
    for (final p in paths) {
      final m = pattern.firstMatch(p);
      final n = m == null ? 0 : int.parse(m.group(1)!);
      if (n > max) max = n;
    }
    return max + 1;
  }
}
