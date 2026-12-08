import 'package:class_wings_core/class_wings_core.dart';
import 'package:class_wings_dashboard/core/providers.dart';
import 'package:class_wings_dashboard/features/content/data/content_providers.dart';
import 'package:class_wings_dashboard/features/content/presentation/guide_form_screen.dart';
import 'package:class_wings_dashboard/features/content/presentation/guides_screen.dart';
import 'package:class_wings_dashboard/features/content/presentation/offer_form_screen.dart';
import 'package:class_wings_dashboard/features/content/presentation/offers_screen.dart';
import 'package:class_wings_dashboard/features/settings/presentation/settings_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

const _guides = [
  Guide(
    id: 'g1',
    titleAr: 'خطوات العمرة',
    contentType: GuideContentType.images,
    files: ['guides/g1/1.jpg', 'guides/g1/2.jpg'],
    coverPath: 'guides/g1/3.jpg',
    order: 1,
    published: true,
  ),
  Guide(id: 'g2', titleAr: 'أدعية مختارة', contentType: GuideContentType.pdf, order: 2),
];

final _offers = [
  const Offer(id: 'o1', titleAr: 'خصم الحجز المبكر', body: 'وفّر ٢٠٠٠ جنيه', tripId: 't1', published: true),
  Offer(id: 'o2', titleAr: 'عرض قديم', validUntil: DateTime(2020, 1, 1), published: true),
];

final List<Override> _content = [
  guidesProvider.overrideWith((ref) => Stream.value(_guides)),
  offersProvider.overrideWith((ref) => Stream.value(_offers)),
  // No Firebase in widget tests: images fall back to the placeholder.
  storageUrlProvider.overrideWith((ref, path) => Future<String>.error('offline')),
];

void main() {
  group('guides', () {
    testWidgets('list shows items with publish state; sales can add', (tester) async {
      await pumpScreen(tester, const GuidesScreen(), role: StaffRole.sales, overrides: _content);
      expect(find.text('خطوات العمرة'), findsOneWidget);
      expect(find.text('أدعية مختارة'), findsOneWidget);
      expect(find.text(ContentStrings.published), findsOneWidget);
      expect(find.text(ContentStrings.draft), findsOneWidget);
      expect(find.text(GuideStrings.add), findsOneWidget);
    });

    testWidgets('accountant sees guides read-only', (tester) async {
      await pumpScreen(tester, const GuidesScreen(), role: StaffRole.accountant, overrides: _content);
      expect(find.text(GuideStrings.add), findsNothing);
      expect(find.text(CommonStrings.readOnly), findsOneWidget);
    });

    testWidgets('cannot publish a guide without files', (tester) async {
      await pumpScreen(tester, const GuideFormScreen(), role: StaffRole.sales, overrides: _content);
      await tester.enterText(find.byType(CupertinoTextField).first, 'دليل جديد');
      await tester.tap(find.byType(CupertinoSwitch));
      await tester.pump();
      await tester.ensureVisible(find.text(CommonStrings.save));
      await tester.tap(find.text(CommonStrings.save));
      await tester.pump();
      expect(find.text(GuideStrings.needFilesToPublish), findsOneWidget);
    });

    testWidgets('existing guide lists its pages in order', (tester) async {
      await pumpScreen(tester, const GuideFormScreen(guideId: 'g1'), role: StaffRole.owner, overrides: [
        ..._content,
        guideProvider.overrideWith((ref, id) => Stream.value(_guides.first)),
      ]);
      expect(find.text(GuideStrings.edit), findsOneWidget);
      expect(find.text(GuideStrings.moveUp), findsNWidgets(2)); // one row per page
      expect(find.text('2'), findsOneWidget);
      expect(find.text(CommonStrings.delete), findsOneWidget);
    });
  });

  group('offers', () {
    testWidgets('list shows linked trip and expired badge', (tester) async {
      await pumpScreen(tester, const OffersScreen(), role: StaffRole.sales, overrides: _content);
      expect(find.text('خصم الحجز المبكر'), findsOneWidget);
      expect(find.text('عمرة رجب'), findsOneWidget); // trip t1 from helpers
      expect(find.text(OfferStrings.expired), findsOneWidget);
      expect(find.text(OfferStrings.add), findsOneWidget);
    });

    testWidgets('accountant opens an offer read-only', (tester) async {
      await pumpScreen(tester, const OfferFormScreen(offerId: 'o1'), role: StaffRole.accountant, overrides: [
        ..._content,
        offerProvider.overrideWith((ref, id) => Stream.value(_offers.first)),
      ]);
      expect(find.text(CommonStrings.readOnly), findsOneWidget);
      expect(find.text(CommonStrings.save), findsNothing);
      expect(find.text(CommonStrings.delete), findsNothing);
      expect(find.text('عمرة رجب'), findsOneWidget);
    });
  });

  group('settings', () {
    final settings = appSettingsProvider.overrideWith((ref) => Stream.value(const AppSettings(
          salesWhatsapp: '+201001234567',
          ambulancePhone: '997',
          certificateTemplate: CertificateTemplate(titleAr: 'شهادة إتمام العمرة'),
        )));

    testWidgets('owner can edit; bad emergency number is rejected', (tester) async {
      await pumpScreen(tester, const SettingsScreen(), role: StaffRole.owner, overrides: [settings]);
      expect(find.text('+201001234567'), findsOneWidget);
      expect(find.text('شهادة إتمام العمرة'), findsOneWidget);
      await tester.enterText(find.widgetWithText(CupertinoTextField, '997'), 'abc');
      await tester.ensureVisible(find.text(CommonStrings.save));
      await tester.tap(find.text(CommonStrings.save));
      await tester.pump();
      expect(find.text(SettingsStrings.invalidDialable), findsOneWidget);
    });

    testWidgets('sales sees settings read-only', (tester) async {
      await pumpScreen(tester, const SettingsScreen(), role: StaffRole.sales, overrides: [settings]);
      expect(find.text(SettingsStrings.ownerOnly), findsOneWidget);
      expect(find.text(CommonStrings.save), findsNothing);
    });
  });
}
