import 'dart:typed_data';

import 'package:class_wings_core/class_wings_core.dart';
import 'package:class_wings_mobile/core/widgets.dart';
import 'package:class_wings_mobile/features/pilgrim/data/document_picker.dart';
import 'package:flutter_test/flutter_test.dart';

import 'harness.dart';

PilgrimDocument doc(String type, DocumentStatus s, {String? reason, String? file}) => PilgrimDocument(
  id: type,
  type: type,
  status: s,
  rejectReason: reason,
  filePath: file ?? 'pilgrims/x/documents/$type.jpg',
  uploadedAt: DateTime(2026, 12, 1),
);

Harness pilgrim() => Harness(initialSession: pilgrimSession);

void main() {
  testWidgets('home: countdown, next step, emergency, both supervisors and offers', (tester) async {
    final h = pilgrim();
    await h.pump(tester);
    expect(find.text(PilgrimModeStrings.greeting('أحمد')), findsOneWidget);
    expect(find.text(PilgrimModeStrings.daysToGo(9)), findsOneWidget);
    // passport (p1, p2) + photo (p1) are missing → upload first.
    expect(find.text(PilgrimModeStrings.docsNeeded(3)), findsOneWidget);
    expect(find.textContaining(PilgrimModeStrings.emergency), findsOneWidget);
    await tester.scrollUntilVisible(find.text('أستاذ سامي'), 300);
    expect(find.text('الشيخ خالد'), findsOneWidget);
    expect(find.text(PilgrimModeStrings.backupSupervisor), findsOneWidget);
    // Supervisor 1 has two numbers, supervisor 2 one: a call button for each.
    expect(find.text(PilgrimModeStrings.call), findsNWidgets(3));
    await tester.scrollUntilVisible(find.text('خصم الحجز المبكر'), 300);
    expect(find.text(GuestStrings.viewTrip), findsNothing); // pilgrims stay in their mode
  });

  testWidgets('call and WhatsApp use the supervisor numbers', (tester) async {
    final h = pilgrim();
    await h.pump(tester);
    await tapText(tester, PilgrimModeStrings.call);
    expect(h.launched.last.toString(), 'tel:+966501112233');
    await tapText(tester, PilgrimModeStrings.whatsapp);
    expect(h.launched.last.host, 'wa.me');
    expect(h.launched.last.path, '/966501112233');
  });

  testWidgets('next step moves on to the balance once documents are in', (tester) async {
    final h = pilgrim()
      ..docs = {
        'p1': {'passport': doc('passport', DocumentStatus.pending), 'photo': doc('photo', DocumentStatus.accepted)},
        'p2': {'passport': doc('passport', DocumentStatus.accepted)},
      };
    await h.pump(tester);
    expect(find.text(PilgrimModeStrings.remainingToPay(Fmt.money(66000))), findsOneWidget);
    await tapText(tester, PilgrimModeStrings.openPayments);
    expect(find.text(PilgrimModeStrings.history), findsOneWidget);
  });

  testWidgets('emergency: SOS calls the Saudi number, embassy and hotel card', (tester) async {
    final h = pilgrim()..now = DateTime(2027, 1, 12);
    await h.pump(tester);
    await tapText(tester, PilgrimModeStrings.emergency, contains: true);
    expect(find.text(PilgrimModeStrings.emergencyTitle), findsOneWidget);
    await tapText(tester, PilgrimModeStrings.sos);
    expect(h.launched.last.toString(), 'tel:+966501112233');
    await tapText(tester, PilgrimModeStrings.embassy);
    expect(find.text(PilgrimModeStrings.numberMissing), findsOneWidget); // not set in settings
    await tester.tap(find.text(CommonStrings.close));
    await tester.pumpAndSettle();
    expect(find.text('فندق الصفوة'), findsOneWidget);
    await tapText(tester, PilgrimModeStrings.shareLocation);
    expect(h.shared.single.text, contains('google.com/maps'));
    expect(h.shared.single.text, contains('فندق الصفوة'));
  });

  testWidgets('trip tab: flights with number, hotel map button, program, empty album', (tester) async {
    final h = pilgrim();
    await h.pump(tester);
    await tapTab(tester, MobileTabStrings.myTrip);
    expect(find.textContaining('MS671'), findsOneWidget);
    await tapText(tester, PilgrimModeStrings.openMap);
    expect(h.launched.last.host, 'www.google.com');
    await tester.scrollUntilVisible(find.text(PilgrimModeStrings.albumEmpty), 300);
    expect(find.text(PilgrimModeStrings.albumEmpty), findsOneWidget);
  });

  testWidgets('documents: per pilgrim, status in words, reject reason, visa state', (tester) async {
    final h = pilgrim()
      ..docs = {
        'p1': {
          'passport': doc('passport', DocumentStatus.rejected, reason: 'الصورة مش واضحة'),
          'photo': doc('photo', DocumentStatus.accepted),
          'visa': doc('visa', DocumentStatus.accepted, file: 'pilgrims/p1/documents/visa.pdf'),
        },
      };
    await h.pump(tester);
    await tapTab(tester, MobileTabStrings.myDocuments);
    // Booking order: Mona (p2) first, then Ahmed (p1).
    final mona = tester.getTopLeft(find.text('منى علي')).dy;
    await tester.scrollUntilVisible(find.text('أحمد محمد'), 300);
    expect(mona, lessThan(tester.getTopLeft(find.text('أحمد محمد')).dy));
    expect(find.text(DocumentStrings.statusRejected), findsOneWidget);
    expect(find.text('${PilgrimModeStrings.rejectedBecause}: الصورة مش واضحة'), findsOneWidget);
    expect(find.text(DocumentStrings.statusAccepted), findsOneWidget);
    expect(find.text(PilgrimModeStrings.visaNotYet), findsOneWidget); // Mona's
    expect(find.text(PilgrimModeStrings.openVisa), findsOneWidget); // Ahmed's

    // Not downloaded yet and offline: the visa screen says so and offers retry.
    await tapText(tester, PilgrimModeStrings.openVisa);
    expect(find.text(PilgrimModeStrings.visaOffline), findsOneWidget);
    expect(h.files.requested, contains('pilgrims/p1/documents/visa.pdf'));
  });

  testWidgets('upload: gallery picture → uploaded as jpg for that pilgrim and type', (tester) async {
    final h = pilgrim()..picked = PickedDocument(Uint8List(1000), 'jpg');
    await h.pump(tester);
    await tapTab(tester, MobileTabStrings.myDocuments);
    await tapText(tester, PilgrimModeStrings.upload); // Mona's passport
    expect(find.text(PilgrimModeStrings.camera), findsOneWidget);
    expect(find.text(PilgrimModeStrings.files), findsOneWidget);
    await tapText(tester, PilgrimModeStrings.gallery);
    expect(h.uploader.calls.single, ('p2', 'passport', 'jpg', 1000, false));
    expect(find.text(PilgrimModeStrings.uploaded), findsOneWidget);
    expect(h.analytics.names, ['document_uploaded']);
    expect(h.analytics.events.single.$2, {'type': 'passport'});
  });

  testWidgets('upload refuses a file over 15 MB and a PDF where only images go', (tester) async {
    final h = pilgrim()..picked = PickedDocument(Uint8List(DocumentRules.maxBytes), 'pdf');
    await h.pump(tester);
    await tapTab(tester, MobileTabStrings.myDocuments);
    await tapText(tester, PilgrimModeStrings.upload);
    await tapText(tester, PilgrimModeStrings.files);
    expect(find.text(PilgrimModeStrings.fileTooBig), findsOneWidget);
    await tester.tap(find.text(CommonStrings.close));
    await tester.pumpAndSettle();

    // Ahmed's photo accepts images only.
    h.picked = PickedDocument(Uint8List(10), 'pdf');
    await tester.scrollUntilVisible(find.text('صورة شخصية'), 300);
    await tester.tap(find.text(PilgrimModeStrings.upload).last);
    await tester.pumpAndSettle();
    expect(find.text(PilgrimModeStrings.camera), findsOneWidget);
    await tapText(tester, PilgrimModeStrings.files);
    expect(find.text(PilgrimModeStrings.wrongType), findsOneWidget);
    expect(h.uploader.calls, isEmpty);
  });

  testWidgets('account: balance, payments with reasons, data, family link', (tester) async {
    final h = pilgrim();
    await h.pump(tester);
    await tapTab(tester, MobileTabStrings.account);
    expect(find.text(Fmt.money(116000)), findsOneWidget);
    expect(find.text(Fmt.money(66000)), findsOneWidget);
    expect(find.text(PilgrimModeStrings.afterTrip), findsNWidgets(2)); // memories + certificate wait for the trip end

    await tester.scrollUntilVisible(find.byType(BigButton).first, 200);
    await tester.tap(find.widgetWithText(BigButton, PilgrimModeStrings.familyLink));
    await tester.pumpAndSettle();
    expect(h.shared.single.text, contains(AppLinks.familyPage('fam123')));

    await tapText(tester, PilgrimModeStrings.payments);
    expect(find.text(PilgrimModeStrings.paymentApproved), findsOneWidget);
    expect(find.text(PilgrimModeStrings.paymentRejected), findsOneWidget);
    expect(find.text('${PilgrimModeStrings.rejectedBecause}: الإيصال مش واضح'), findsOneWidget);
    expect(find.text(PilgrimModeStrings.receipt), findsNWidgets(2));

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tapText(tester, PilgrimModeStrings.myData);
    expect(find.text('Mona Ali'), findsOneWidget);
    expect(find.text(PilgrimModeStrings.passportExpiresSoon), findsOneWidget); // Mona only
  });

  testWidgets('during the trip the home shows the day count and today', (tester) async {
    final h = pilgrim()..now = DateTime(2027, 1, 11, 8);
    await h.pump(tester);
    expect(find.text(PilgrimModeStrings.dayOfTrip(2, 14)), findsOneWidget);
    expect(find.text(PilgrimModeStrings.today('أداء العمرة')), findsOneWidget);
  });

  testWidgets('the guide tab works in pilgrim mode', (tester) async {
    final h = pilgrim();
    await h.pump(tester);
    await tapTab(tester, MobileTabStrings.guide);
    expect(find.text('خطوات العمرة'), findsOneWidget);
  });
}
