import 'package:class_wings_core/class_wings_core.dart';
import 'package:class_wings_mobile/app/routes.dart';
import 'package:class_wings_mobile/core/widgets.dart';
import 'package:class_wings_mobile/features/pilgrim/domain/pilgrim_logic.dart';
import 'package:class_wings_mobile/features/pilgrim/presentation/certificate_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

import 'harness.dart';

Harness afterTrip({bool completed = true}) => Harness(initialSession: pilgrimSession)
  ..now = DateTime(2027, 1, 27, 10)
  ..myTrip = trip.copyWith(status: completed ? TripStatus.completed : TripStatus.ongoing)
  ..tripMilestones = [
    Milestone(
      id: 'umrah_done',
      key: MilestoneKey.umrahDone,
      labelAr: 'خلصنا العمرة',
      at: DateTime(2027, 1, 12, 9),
      createdBy: 's1',
    ),
  ];

Future<void> openAccount(WidgetTester tester) => tapTab(tester, MobileTabStrings.account);

void main() {
  testWidgets('before the trip ends, memories and certificate wait', (tester) async {
    final h = Harness(initialSession: pilgrimSession);
    await h.pump(tester);
    await openAccount(tester);
    expect(find.text(PilgrimModeStrings.afterTrip), findsNWidgets(2));
    await tapText(tester, PilgrimModeStrings.memories);
    expect(find.text(PilgrimModeStrings.memoriesAfterTrip), findsNothing); // the row is not tappable
  });

  testWidgets('trip over but not closed: memories open, certificate not ready', (tester) async {
    final h = afterTrip(completed: false);
    await h.pump(tester);
    await openAccount(tester);
    expect(find.text(PilgrimModeStrings.afterTrip), findsOneWidget); // only the certificate waits
    await tapText(tester, PilgrimModeStrings.memories);
    expect(find.text(trip.name), findsOneWidget);
    expect(find.text(PilgrimModeStrings.certificateNotReady), findsOneWidget);
    expect(find.text(PilgrimModeStrings.albumEmpty), findsOneWidget);
  });

  testWidgets('completed trip: a certificate per pilgrim, shared and saved as a PNG', (tester) async {
    final h = afterTrip();
    await h.pump(tester);
    await openAccount(tester);
    expect(find.text(PilgrimModeStrings.afterTrip), findsNothing);
    // Two pilgrims in the booking → the certificate row opens ذكرياتي to pick one.
    await tapText(tester, PilgrimModeStrings.certificate);
    expect(find.text(PilgrimModeStrings.certificateFor('منى علي')), findsOneWidget);
    await tapText(tester, PilgrimModeStrings.certificateFor('منى علي'));

    expect(find.byType(CertificateView), findsOneWidget);
    expect(find.text(CertificateStrings.defaultTitle), findsOneWidget);
    expect(find.text('منى علي'), findsOneWidget);
    expect(find.textContaining('أتمّت مناسك العمرة ضمن رحلة ${trip.name}'), findsOneWidget);
    expect(find.text(CertificateStrings.dateLine(Fmt.date(DateTime(2027, 1, 12, 9)))), findsOneWidget);

    await tester.tap(find.widgetWithText(BigButton, PilgrimModeStrings.shareCertificate));
    await tester.pumpAndSettle();
    final file = h.shared.single.files!.single;
    expect(file.name, 'umrah-certificate-mona-ali.png');
    expect(file.mimeType, 'image/png');

    await tester.tap(find.widgetWithText(BigButton, PilgrimModeStrings.saveToPhone));
    await tester.pumpAndSettle();
    expect(h.savedImages, ['umrah-certificate-mona-ali.png']);
    expect(find.text(PilgrimModeStrings.saved), findsOneWidget);
    // Analytics: event names only, no name or file name attached.
    expect(h.analytics.events, [('certificate_shared', null), ('certificate_saved', null)]);
  });

  testWidgets("the owner's template fills name and trip", (tester) async {
    final h = afterTrip()
      ..certificateTemplate = const CertificateTemplate(titleAr: 'شهادة تقدير', bodyAr: 'مبروك يا {name} على {trip}');
    await h.pump(tester);
    await openAccount(tester);
    await tapText(tester, PilgrimModeStrings.memories);
    await tapText(tester, PilgrimModeStrings.certificateFor('أحمد محمد'));
    expect(find.text('شهادة تقدير'), findsOneWidget);
    expect(find.text('مبروك يا أحمد محمد على ${trip.name}'), findsOneWidget);
  });

  testWidgets('a failed capture says so and shares nothing', (tester) async {
    final h = afterTrip()..captureFails = true;
    await h.pump(tester);
    await openAccount(tester);
    await tapText(tester, PilgrimModeStrings.memories);
    await tapText(tester, PilgrimModeStrings.certificateFor('أحمد محمد'));
    await tester.tap(find.widgetWithText(BigButton, PilgrimModeStrings.shareCertificate));
    await tester.pumpAndSettle();
    expect(find.text(PilgrimModeStrings.certificateFailed), findsOneWidget);
    expect(h.shared, isEmpty);
  });

  test('the certificate push opens ذكرياتي', () {
    expect(PilgrimLogic.routeForPush({'screen': 'certificate'}, pilgrimSession), Routes.pilgrimMemories);
  });

  testWidgets('long names and texts still fit the fixed artwork', (tester) async {
    await tester.pumpWidget(
      CupertinoApp(
        home: Center(
          child: CertificateView(
            title: CertificateStrings.defaultTitle,
            name: 'عبد الرحمن محمد عبد العزيز السيد إبراهيم الشربيني',
            body: List.filled(12, CertificateStrings.defaultBodyMale).join(' '),
            date: '١٢ يناير ٢٠٢٧',
            tripName: trip.name,
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull); // no overflow
    expect(tester.getSize(find.byType(CertificateView)), certificateSize);
  });
}
