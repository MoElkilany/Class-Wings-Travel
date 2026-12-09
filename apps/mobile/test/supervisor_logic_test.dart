import 'package:class_wings_core/class_wings_core.dart';
import 'package:class_wings_mobile/features/supervisor/domain/supervisor_logic.dart';
import 'package:flutter_test/flutter_test.dart';

import 'harness.dart';

Attendance mark(String id, AttendanceStatus s) =>
    Attendance(pilgrimId: id, status: s, markedBy: 's1', markedAt: DateTime(2027));

void main() {
  group('pickTrip', () {
    final jan = trip; // 10 → 24 Jan 2027
    final feb = trip2; // 10 → 24 Feb 2027
    final dec = trip.copyWith(id: 'old', startDate: DateTime(2026, 12, 1), endDate: DateTime(2026, 12, 15));

    test('the trip going on today wins, including its first and last day', () {
      expect(SupervisorLogic.pickTrip([feb, jan], DateTime(2027, 1, 10, 6))?.id, 't1');
      expect(SupervisorLogic.pickTrip([feb, jan], DateTime(2027, 1, 24, 23))?.id, 't1');
    });

    test('otherwise the next one to start, otherwise the last one that ended', () {
      expect(SupervisorLogic.pickTrip([feb, jan, dec], DateTime(2027, 1, 1))?.id, 't1');
      expect(SupervisorLogic.pickTrip([feb, jan, dec], DateTime(2027, 1, 30))?.id, 't2');
      expect(SupervisorLogic.pickTrip([jan, dec], DateTime(2027, 3, 1))?.id, 't1');
      expect(SupervisorLogic.pickTrip(const [], DateTime(2027)), isNull);
    });
  });

  test('search folds hamza, alef maqsura, taa marbuta and tashkeel, and English names', () {
    expect(SupervisorLogic.matches(pilgrimC, 'ابراهيم'), isTrue); // إبراهيم
    expect(SupervisorLogic.matches(pilgrimA, 'أَحمد'), isTrue);
    expect(SupervisorLogic.matches(pilgrimB, 'mona'), isTrue);
    expect(SupervisorLogic.matches(pilgrimB, 'احمد'), isFalse);
    expect(SupervisorLogic.matches(pilgrimB, '  '), isTrue);
  });

  test('alphabetical by Arabic name, with إ sorted as ا (ابراهيم before احمد)', () {
    expect(SupervisorLogic.sorted([pilgrimB, pilgrimC, pilgrimA]).map((p) => p.id), ['p3', 'p1', 'p2']);
  });

  test('tap: not present → present; present or excused → back to unmarked', () {
    expect(SupervisorLogic.onTap(null), AttendanceStatus.present);
    expect(SupervisorLogic.onTap(AttendanceStatus.absent), AttendanceStatus.present);
    expect(SupervisorLogic.onTap(AttendanceStatus.present), isNull);
    expect(SupervisorLogic.onTap(AttendanceStatus.excused), isNull);
  });

  test('summary counts present and excused; missing = unmarked or absent', () {
    final s = SupervisorLogic.summarize(
      [pilgrimA, pilgrimB, pilgrimC],
      {'p1': mark('p1', AttendanceStatus.present), 'p2': mark('p2', AttendanceStatus.excused), 'gone': mark('gone', AttendanceStatus.present)},
    );
    expect((s.total, s.present, s.excused), (3, 1, 1));
    expect(s.missing.map((p) => p.id), ['p3']);
    final closed = SupervisorLogic.summarize([pilgrimA], {'p1': mark('p1', AttendanceStatus.absent)});
    expect(closed.missing.single.id, 'p1');
  });

  test('gatherings: open first, then newest; milestones in trip order then custom by time', () {
    Gathering g(String id, GatheringStatus s, int day) =>
        Gathering(id: id, title: id, type: GatheringType.bus, scheduledAt: DateTime(2027, 1, day), status: s, createdBy: 's1');
    final ordered = SupervisorLogic.orderGatherings([
      g('old', GatheringStatus.closed, 1),
      g('open', GatheringStatus.open, 2),
      g('new', GatheringStatus.closed, 3),
    ]);
    expect(ordered.map((x) => x.id), ['open', 'new', 'old']);

    Milestone m(MilestoneKey k, int day) => Milestone(id: '$k$day', key: k, labelAr: '', at: DateTime(2027, 1, day), createdBy: 's1');
    final ms = SupervisorLogic.orderMilestones([
      m(MilestoneKey.custom, 1),
      m(MilestoneKey.hotelMakkah, 3),
      m(MilestoneKey.airport, 4),
    ]);
    expect(ms.map((x) => x.key), [MilestoneKey.airport, MilestoneKey.hotelMakkah, MilestoneKey.custom]);
  });

  test('fixed milestones use their stored key as doc id; labels exist for every key', () {
    expect(TripActivityRules.milestoneId(MilestoneKey.return_), 'return');
    expect(TripActivityRules.milestoneId(MilestoneKey.arrivedJeddah), 'arrived_jeddah');
    for (final k in MilestoneKey.values) {
      expect(TripActivityRules.milestoneLabel(k), isNotEmpty);
    }
  });
}
