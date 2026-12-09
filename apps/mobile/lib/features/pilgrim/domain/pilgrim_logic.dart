import 'package:class_wings_core/class_wings_core.dart';

import '../../../app/routes.dart';
import '../../../core/session.dart';

/// Where the trip stands for the pilgrim, by calendar day.
enum TripPhase { before, during, after }

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

/// Pure rules behind the pilgrim screens (unit-tested in logic_test.dart).
abstract final class PilgrimLogic {
  static TripPhase phase(Trip t, DateTime now) {
    final today = _day(now);
    if (today.isBefore(_day(t.startDate))) return TripPhase.before;
    if (today.isAfter(_day(t.endDate))) return TripPhase.after;
    return TripPhase.during;
  }

  /// Calendar days until departure (0 = today).
  static int daysUntil(Trip t, DateTime now) => _day(t.startDate).difference(_day(now)).inDays;

  /// 1 on the departure day, never past [totalDays].
  static int dayOfTrip(Trip t, DateTime now) =>
      (_day(now).difference(_day(t.startDate)).inDays + 1).clamp(1, totalDays(t));

  /// Trip length as the agency counts it (10 → 25 January = 15 days,
  /// like `tripDays` on the guest pages).
  static int totalDays(Trip t) {
    final d = _day(t.endDate).difference(_day(t.startDate)).inDays;
    return d < 1 ? 1 : d;
  }

  /// The hotel the pilgrim is in today (on a transfer day, the new one),
  /// otherwise the next one, otherwise the last one.
  static Hotel? currentHotel(List<Hotel> hotels, DateTime now) {
    if (hotels.isEmpty) return null;
    final today = _day(now);
    final sorted = [...hotels]..sort((a, b) => a.checkIn.compareTo(b.checkIn));
    final current = sorted.where((h) => !_day(h.checkIn).isAfter(today) && !_day(h.checkOut).isBefore(today));
    if (current.isNotEmpty) return current.last;
    final next = sorted.where((h) => _day(h.checkIn).isAfter(today));
    return next.isNotEmpty ? next.first : sorted.last;
  }

  /// Today's program day: by date when the day has one, else by day number.
  static ProgramDay? todayProgram(Trip t, DateTime now) {
    final today = _day(now);
    final byDate = t.program.where((d) => d.date != null && _day(d.date!) == today);
    if (byDate.isNotEmpty) return byDate.first;
    final n = dayOfTrip(t, now);
    return t.program.where((d) => d.date == null && d.day == n).firstOrNull;
  }

  static Flight? outbound(Trip t) {
    final list = t.flights.where((f) => f.direction == FlightDirection.outbound).toList()
      ..sort((a, b) => a.departAt.compareTo(b.departAt));
    return list.firstOrNull;
  }

  /// The SOS number: the primary supervisor's Saudi number, then their
  /// Egyptian one, then the backup's (Saudi, then Egyptian).
  static String? sosNumber(Supervisor? primary, Supervisor? backup) {
    for (final s in [primary, backup]) {
      if (s == null) continue;
      for (final n in [s.saudiPhone, s.egyptPhone]) {
        if (n != null && n.trim().isNotEmpty) return n.trim();
      }
    }
    return null;
  }

  /// A map link for a hotel: its own link, else a search on its location.
  static Uri mapsLink(Hotel h) {
    final own = h.mapsUrl?.trim() ?? '';
    if (own.isNotEmpty) {
      final u = Uri.tryParse(own);
      if (u != null && u.hasScheme) return u;
    }
    return Uri.https('www.google.com', '/maps/search/', {'api': '1', 'query': '${h.lat},${h.lng}'});
  }

  /// Visa state over the whole booking: ready only when every pilgrim's
  /// visa is accepted with a file.
  static bool visasReady(Iterable<PilgrimDocument?> visas) =>
      visas.isNotEmpty &&
      visas.every((v) => v != null && v.status == DocumentStatus.accepted && (v.filePath ?? '').isNotEmpty);

  /// Cache version of a visa file (it is overwritten on re-upload).
  static String visaVersion(PilgrimDocument d) => '${d.uploadedAt?.millisecondsSinceEpoch ?? 0}';

  /// What the home screen asks the pilgrim to do next.
  static NextStep nextStep({
    required Trip trip,
    required DateTime now,
    required int docsNeeded,
    required int remaining,
    required bool visasReady,
  }) {
    switch (phase(trip, now)) {
      case TripPhase.after:
        return const NextStep(NextStepKind.ended);
      case TripPhase.during:
        return NextStep(NextStepKind.today, program: todayProgram(trip, now));
      case TripPhase.before:
        if (docsNeeded > 0) return NextStep(NextStepKind.documents, count: docsNeeded);
        if (remaining > 0) return NextStep(NextStepKind.payment, count: remaining);
        if (!visasReady) return const NextStep(NextStepKind.visaPending);
        final f = outbound(trip);
        if (f != null && daysUntil(trip, now) <= 3) return NextStep(NextStepKind.airport, flight: f);
        return const NextStep(NextStepKind.visaReady);
    }
  }

  /// The route a tapped push opens, from its `data` (see functions/src/push).
  static String? routeForPush(Map<String, Object?> data, MobileSession session) {
    final screen = data['screen'];
    switch (session.role) {
      case MobileRole.guest:
        return screen == 'offers' ? Routes.guestOffers : null;
      case MobileRole.supervisor:
        return Routes.supervisorHome;
      case MobileRole.pilgrim:
        final pilgrimId = data['pilgrimId'];
        return switch (screen) {
          'trip' => Routes.pilgrimTrip,
          'documents' => Routes.pilgrimDocuments,
          'visa' when pilgrimId is String && pilgrimId.isNotEmpty => Routes.pilgrimVisa(pilgrimId),
          'visa' => Routes.pilgrimDocuments,
          'payments' => Routes.pilgrimPayments,
          'certificate' => Routes.pilgrimMemories,
          _ => Routes.pilgrimHome,
        };
    }
  }
}

enum NextStepKind { documents, payment, visaPending, visaReady, airport, today, ended }

class NextStep {
  const NextStep(this.kind, {this.count = 0, this.flight, this.program});

  final NextStepKind kind;

  /// Documents still needed, or the amount still owed (EGP).
  final int count;
  final Flight? flight;
  final ProgramDay? program;
}
