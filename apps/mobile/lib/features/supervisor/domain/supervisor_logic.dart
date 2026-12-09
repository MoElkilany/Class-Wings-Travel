import 'package:class_wings_core/class_wings_core.dart';

/// Attendance counts for one gathering.
class AttendanceSummary {
  const AttendanceSummary({required this.total, required this.present, required this.excused, required this.missing});

  final int total;
  final int present;
  final int excused;

  /// Not present and not excused (unmarked, or marked absent on close).
  final List<Pilgrim> missing;
}

/// Pure rules behind the supervisor screens (unit-tested).
abstract final class SupervisorLogic {
  /// The trip to work on: the one going on today, else the next to start,
  /// else the one that ended last. Null when there are none.
  static Trip? pickTrip(List<Trip> trips, DateTime now) {
    if (trips.isEmpty) return null;
    final today = DateTime(now.year, now.month, now.day);
    DateTime day(DateTime d) => DateTime(d.year, d.month, d.day);
    final live = trips.where((t) => !day(t.startDate).isAfter(today) && !day(t.endDate).isBefore(today));
    if (live.isNotEmpty) return live.reduce((a, b) => a.startDate.isAfter(b.startDate) ? a : b);
    final upcoming = trips.where((t) => day(t.startDate).isAfter(today)).toList()
      ..sort((a, b) => a.startDate.compareTo(b.startDate));
    if (upcoming.isNotEmpty) return upcoming.first;
    return trips.reduce((a, b) => a.endDate.isAfter(b.endDate) ? a : b);
  }

  static final _tashkeel = RegExp('[ً-ْـ]');

  /// Folds the Arabic spellings people mix up (أ/إ/آ → ا, ى → ي, ة → ه),
  /// drops tashkeel, lower-cases Latin letters.
  static String normalize(String s) => s
      .replaceAll(_tashkeel, '')
      .replaceAll(RegExp('[أإآ]'), 'ا')
      .replaceAll('ى', 'ي')
      .replaceAll('ة', 'ه')
      .toLowerCase()
      .trim();

  /// Search by Arabic or English name.
  static bool matches(Pilgrim p, String query) {
    final q = normalize(query);
    if (q.isEmpty) return true;
    return normalize(p.fullNameAr).contains(q) || normalize(p.fullNameEn).contains(q);
  }

  /// Alphabetical by Arabic name (folded spellings sort together).
  static List<Pilgrim> sorted(Iterable<Pilgrim> pilgrims) => [...pilgrims]
    ..sort((a, b) {
      final c = normalize(a.fullNameAr).compareTo(normalize(b.fullNameAr));
      return c != 0 ? c : a.id.compareTo(b.id);
    });

  /// What a tap on a row does: anyone not present becomes present; a
  /// present or excused pilgrim goes back to unmarked (null = undo).
  static AttendanceStatus? onTap(AttendanceStatus? current) => switch (current) {
    null || AttendanceStatus.absent => AttendanceStatus.present,
    AttendanceStatus.present || AttendanceStatus.excused => null,
  };

  static AttendanceSummary summarize(List<Pilgrim> pilgrims, Map<String, Attendance> marks) {
    var present = 0;
    var excused = 0;
    final missing = <Pilgrim>[];
    for (final p in pilgrims) {
      switch (marks[p.id]?.status) {
        case AttendanceStatus.present:
          present++;
        case AttendanceStatus.excused:
          excused++;
        case AttendanceStatus.absent || null:
          missing.add(p);
      }
    }
    return AttendanceSummary(total: pilgrims.length, present: present, excused: excused, missing: missing);
  }

  /// Open gatherings first, then the newest.
  static List<Gathering> orderGatherings(Iterable<Gathering> list) => [...list]
    ..sort((a, b) {
      if (a.status != b.status) return a.status == GatheringStatus.open ? -1 : 1;
      return b.scheduledAt.compareTo(a.scheduledAt);
    });

  /// Fixed milestones in trip order, then custom ones by time.
  static List<Milestone> orderMilestones(Iterable<Milestone> list) {
    int rank(Milestone m) {
      final i = TripActivityRules.milestoneOrder.indexOf(m.key);
      return i < 0 ? TripActivityRules.milestoneOrder.length : i;
    }

    return [...list]..sort((a, b) {
      final r = rank(a).compareTo(rank(b));
      return r != 0 ? r : a.at.compareTo(b.at);
    });
  }
}
