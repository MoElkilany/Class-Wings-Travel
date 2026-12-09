import 'dart:typed_data';

import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

import 'harness.dart';

Harness supervisor() => Harness(initialSession: supervisorSession);

/// Creates a bus gathering from the form and lands on its attendance list.
Future<void> createGathering(
  WidgetTester tester, {
  String title = 'أتوبيس المزارات',
  String place = 'باب الفندق',
}) async {
  await tapText(tester, SupervisorModeStrings.newGathering);
  await tapText(tester, SupervisorModeStrings.typeBus);
  await tester.enterText(find.byType(CupertinoTextField).at(0), title);
  await tester.enterText(find.byType(CupertinoTextField).at(1), place);
  await tapText(tester, SupervisorModeStrings.create);
}

Finder row(String name) => find.text(name);

void main() {
  testWidgets('the gatherings tab picks the upcoming trip and starts empty', (tester) async {
    final h = supervisor();
    await h.pump(tester);
    expect(find.text(trip.name), findsOneWidget);
    expect(find.text(SupervisorModeStrings.noGatherings), findsOneWidget);
  });

  testWidgets('create a gathering → it is saved with type, title, place and opens its list', (tester) async {
    final h = supervisor();
    await h.pump(tester);
    await createGathering(tester);
    final g = h.supervisorActions.gatherings.single;
    expect((g.type, g.title, g.locationText, g.createdBy), (GatheringType.bus, 'أتوبيس المزارات', 'باب الفندق', 's1'));
    expect(g.scheduledAt.isAfter(h.now), isTrue);
    // On its attendance list: all three pilgrims, nobody there yet.
    expect(find.text(SupervisorModeStrings.presentOf(0, 3)), findsOneWidget);
    for (final p in [pilgrimC, pilgrimA, pilgrimB]) {
      await tester.scrollUntilVisible(row(p.fullNameAr), 200, scrollable: find.byType(Scrollable).first);
      expect(row(p.fullNameAr), findsOneWidget);
    }
    // Back on the list the card shows it open.
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('أتوبيس المزارات'), findsOneWidget);
    expect(find.text(SupervisorModeStrings.open), findsOneWidget);
  });

  testWidgets('an empty title falls back to the gathering type', (tester) async {
    final h = supervisor();
    await h.pump(tester);
    await createGathering(tester, title: '', place: '');
    expect(h.supervisorActions.gatherings.single.title, SupervisorModeStrings.typeBus);
    expect(h.analytics.names, ['gathering_created']);
    expect(h.analytics.events.single.$2, {'type': 'bus'});
  });

  testWidgets('tap = present, tap again = undo, معتذر, live counter', (tester) async {
    final h = supervisor();
    await h.pump(tester);
    await createGathering(tester);
    await tapText(tester, pilgrimA.fullNameAr);
    expect(h.supervisorActions.marks['g1']!['p1']!.status, AttendanceStatus.present);
    expect(find.text(SupervisorModeStrings.presentOf(1, 3)), findsOneWidget);
    expect(find.text(SupervisorModeStrings.present), findsOneWidget);

    await tapText(tester, pilgrimA.fullNameAr);
    expect(h.supervisorActions.marks['g1']!.containsKey('p1'), isFalse);
    expect(find.text(SupervisorModeStrings.presentOf(0, 3)), findsOneWidget);

    // معتذر on the first row (sorted: إبراهيم first).
    await tapText(tester, SupervisorModeStrings.markExcused);
    expect(h.supervisorActions.marks['g1']!['p3']!.status, AttendanceStatus.excused);
    expect(find.text(SupervisorModeStrings.excusedCount(1)), findsOneWidget);
  });

  testWidgets('"الغايبين بس" and search narrow the list; call uses the pilgrim phone', (tester) async {
    final h = supervisor();
    await h.pump(tester);
    await createGathering(tester);
    await tapText(tester, pilgrimA.fullNameAr); // present

    await tapText(tester, '${SupervisorModeStrings.absentOnly} (2)');
    expect(row(pilgrimA.fullNameAr), findsNothing);
    expect(row(pilgrimB.fullNameAr), findsOneWidget);
    expect(row(pilgrimC.fullNameAr), findsOneWidget);

    await tester.enterText(find.byType(CupertinoSearchTextField), 'ابراهيم');
    await tester.pumpAndSettle();
    expect(row(pilgrimB.fullNameAr), findsNothing);
    expect(row(pilgrimC.fullNameAr), findsOneWidget);

    // Only إبراهيم has a phone: call + WhatsApp for him.
    await tapText(tester, PilgrimModeStrings.call);
    expect(h.launched.last, Uri(scheme: 'tel', path: '+201033333333'));
    await tapText(tester, PilgrimModeStrings.whatsapp);
    expect(h.launched.last.toString(), contains('201033333333'));

    await tester.enterText(find.byType(CupertinoSearchTextField), 'zzz');
    await tester.pumpAndSettle();
    expect(find.text(SupervisorModeStrings.noMatch), findsOneWidget);
  });

  testWidgets('closing asks first, then the rest are marked absent and the gathering shows done', (tester) async {
    final h = supervisor();
    await h.pump(tester);
    await createGathering(tester);
    await tapText(tester, pilgrimA.fullNameAr);
    await tapText(tester, SupervisorModeStrings.close);
    expect(find.text(SupervisorModeStrings.confirmClose(2)), findsOneWidget);
    await tapText(tester, CommonStrings.cancel);
    expect(h.supervisorActions.closed, isEmpty);

    await tapText(tester, SupervisorModeStrings.close);
    await tapDialog(tester, SupervisorModeStrings.close);
    expect(h.supervisorActions.closed, ['g1']);
    expect(find.text(SupervisorModeStrings.closedDone), findsOneWidget);
    await tapDialog(tester, CommonStrings.close);
    expect(find.text(SupervisorModeStrings.gatheringClosed), findsOneWidget);
    expect(find.text(SupervisorModeStrings.absent), findsNWidgets(2));
    expect(find.text(SupervisorModeStrings.close), findsNothing); // no close button any more
  });

  testWidgets('closing offline explains it needs internet and keeps the marks', (tester) async {
    final h = supervisor();
    await h.pump(tester);
    await createGathering(tester);
    await tapText(tester, pilgrimA.fullNameAr);
    h.supervisorActions.offline = true;
    await tapText(tester, SupervisorModeStrings.close);
    await tapDialog(tester, SupervisorModeStrings.close);
    expect(find.text(SupervisorModeStrings.closeNeedsInternet), findsOneWidget);
    expect(h.supervisorActions.marks['g1']!['p1']!.status, AttendanceStatus.present);
  });

  testWidgets('الفوج: pilgrims with phones and emergency contacts', (tester) async {
    final h = supervisor();
    await h.pump(tester);
    await tapTab(tester, MobileTabStrings.group);
    expect(find.text('${trip.name} · ${SupervisorModeStrings.pilgrimsCount(3)}'), findsOneWidget);
    expect(find.text(SupervisorModeStrings.noPhone), findsNWidgets(2)); // أحمد and منى have no phone
    expect(find.text('${SupervisorModeStrings.emergencyContact}: سارة (بنته)'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('+201044444444'), 200, scrollable: find.byType(Scrollable).first);
    await tapText(tester, PilgrimModeStrings.call);
    expect(h.launched.last, Uri(scheme: 'tel', path: '+201033333333'));
  });

  testWidgets('الرحلة: a milestone asks first, then shows as done; custom milestones too', (tester) async {
    final h = supervisor();
    await h.pump(tester);
    await tapTab(tester, MobileTabStrings.trip);
    await tapText(tester, MilestoneStrings.arrivedJeddah);
    expect(find.text(SupervisorModeStrings.confirmMilestone(MilestoneStrings.arrivedJeddah)), findsOneWidget);
    await tapDialog(tester, CommonStrings.confirm);
    final m = h.supervisorActions.milestones.single;
    expect((m.id, m.key, m.labelAr), ('arrived_jeddah', MilestoneKey.arrivedJeddah, MilestoneStrings.arrivedJeddah));
    expect(find.textContaining(SupervisorModeStrings.milestoneDone), findsOneWidget);

    await tester.enterText(find.byType(CupertinoTextField).first, 'وصلنا المزارات');
    await tapText(tester, SupervisorModeStrings.send);
    await tapDialog(tester, CommonStrings.confirm);
    expect(h.supervisorActions.milestones.map((x) => x.labelAr), contains('وصلنا المزارات'));

    // Undo asks too.
    await tester.ensureVisible(find.byIcon(CupertinoIcons.trash).first);
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(CupertinoIcons.trash).first);
    await tester.pumpAndSettle();
    await tapDialog(tester, SupervisorModeStrings.undoMilestone);
    expect(h.supervisorActions.milestones.length, 1);
  });

  testWidgets('الرحلة: broadcast asks first and sends; empty and offline explain', (tester) async {
    final h = supervisor();
    await h.pump(tester);
    await tapTab(tester, MobileTabStrings.trip);
    await tapText(tester, SupervisorModeStrings.broadcastSend);
    expect(find.text(SupervisorModeStrings.broadcastEmpty), findsOneWidget);
    await tapDialog(tester, CommonStrings.close);

    final field = find.byType(CupertinoTextField).at(1);
    await tester.enterText(field, 'الأتوبيس هيتحرك الساعة ٥');
    await tapText(tester, SupervisorModeStrings.broadcastSend);
    await tapDialog(tester, SupervisorModeStrings.send);
    expect(h.supervisorActions.broadcasts, ['الأتوبيس هيتحرك الساعة ٥']);
    expect(find.text(SupervisorModeStrings.broadcastSent), findsOneWidget);
    await tapDialog(tester, CommonStrings.close);

    h.supervisorActions.offline = true;
    await tester.enterText(field, 'تاني');
    await tapText(tester, SupervisorModeStrings.broadcastSend);
    await tapDialog(tester, SupervisorModeStrings.send);
    expect(find.text(SupervisorModeStrings.broadcastNeedsInternet), findsOneWidget);
  });

  testWidgets('الرحلة: picked photos are uploaded one by one', (tester) async {
    final h = supervisor()..pickedPhotos = [Uint8List(10), Uint8List(20)];
    await h.pump(tester);
    await tapTab(tester, MobileTabStrings.trip);
    await tapText(tester, SupervisorModeStrings.pickPhotos);
    expect(h.supervisorActions.uploads, [10, 20]);
    expect(find.text(SupervisorModeStrings.photosUploaded), findsOneWidget);
  });

  testWidgets('حسابي: switching the trip changes every tab', (tester) async {
    final h = supervisor();
    await h.pump(tester);
    await tapTab(tester, MobileTabStrings.account);
    expect(find.text(supervisor1.name), findsOneWidget);
    expect(find.text(SupervisorModeStrings.currentTrip), findsOneWidget);
    await tapText(tester, trip2.name);
    await tapTab(tester, MobileTabStrings.group);
    expect(find.text('${trip2.name} · ${SupervisorModeStrings.pilgrimsCount(0)}'), findsOneWidget);
    expect(find.text(SupervisorModeStrings.noPilgrims), findsOneWidget);
  });

  testWidgets('a supervisor with no trip is told so', (tester) async {
    final h = supervisor()..supervisorTrips = const [];
    await h.pump(tester);
    expect(find.text(SupervisorModeStrings.noTrip), findsOneWidget);
  });
}
