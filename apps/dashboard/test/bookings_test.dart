import 'package:class_wings_core/class_wings_core.dart';
import 'package:class_wings_dashboard/features/access_codes/data/access_code_functions.dart';
import 'package:class_wings_dashboard/features/access_codes/presentation/access_code_card.dart';
import 'package:class_wings_dashboard/features/bookings/data/booking_providers.dart';
import 'package:class_wings_dashboard/features/bookings/presentation/booking_form_screen.dart';
import 'package:class_wings_dashboard/features/bookings/presentation/booking_screen.dart';
import 'package:class_wings_dashboard/features/bookings/presentation/pilgrim_screen.dart';
import 'package:class_wings_dashboard/features/bookings/presentation/trip_bookings_screen.dart';
import 'package:class_wings_dashboard/features/payments/data/payment_providers.dart';
import 'package:class_wings_dashboard/features/trips/data/trip_providers.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

final trip = sampleTrips[0]; // ends 2027-01-25 → passports must last to 2027-07-25

final booking = Booking(
  id: 'b1',
  tripId: 't1',
  roomType: RoomType.triple,
  payerName: 'أحمد السيد',
  payerPhone: '+201011111111',
  pilgrimIds: const ['p1', 'p2', 'p3'],
  total: 150000,
  paid: 50000,
  remaining: 100000,
  familyToken: 'fam',
);

Pilgrim pilgrim(String id, String name, DateTime passportExpiry, [List<String> docs = const ['passport', 'photo']]) =>
    Pilgrim(
      id: id,
      bookingId: 'b1',
      tripId: 't1',
      fullNameAr: name,
      fullNameEn: 'X',
      gender: Gender.male,
      birthDate: DateTime(1960, 1, 1),
      passportNumber: 'A123',
      passportExpiry: passportExpiry,
      requiredDocumentTypes: docs,
    );

final pilgrims = [
  pilgrim('p1', 'محمد أحمد', DateTime(2027, 3, 1)), // too soon
  pilgrim('p2', 'فاطمة أحمد', DateTime(2030, 1, 1)),
  pilgrim('p3', 'علي أحمد', DateTime(2031, 1, 1)),
];

const docTypes = [
  DocumentType(key: 'passport', nameAr: 'جواز السفر', order: 0),
  DocumentType(key: 'photo', nameAr: 'صورة شخصية', acceptsPdf: false, order: 1),
  DocumentType(key: 'vaccination', nameAr: 'شهادة التطعيم', order: 2),
  DocumentType(key: 'visa', nameAr: 'التأشيرة', acceptsImage: false, order: 6),
];

List<Override> overridesWith({AccessCodeStatus? code}) => [
  tripProvider.overrideWith((ref, id) => Stream.value(trip)),
  tripBookingsProvider.overrideWith((ref, id) => Stream.value([booking])),
  bookingProvider.overrideWith((ref, id) => Stream.value(booking)),
  bookingPilgrimsProvider.overrideWith((ref, id) => Stream.value(pilgrims)),
  documentTypesProvider.overrideWith((ref) => Stream.value(docTypes)),
  pilgrimDocumentsProvider.overrideWith((ref, id) => Stream.value({
        'passport': const PilgrimDocument(
          type: 'passport',
          filePath: 'pilgrims/p1/documents/passport.jpg',
          status: DocumentStatus.pending,
          uploadedBy: UploadedBy.pilgrim,
        ),
      })),
  accessCodeStatusProvider.overrideWith((ref, key) => Stream.value(code)),
  bookingPaymentsProvider.overrideWith((ref, id) => Stream.value(const <Payment>[])),
];

final overrides = overridesWith();

void main() {
  group('trip bookings list', () {
    testWidgets('sales sees customers and "إضافة عميل"', (tester) async {
      await pumpScreen(tester, const TripBookingsScreen(tripId: 't1'), role: StaffRole.sales, overrides: overrides);
      expect(find.text('أحمد السيد'), findsOneWidget);
      expect(find.text(Fmt.money(100000)), findsOneWidget); // remaining
      expect(find.text(BookingStrings.addCustomer), findsOneWidget);
    });

    testWidgets('accountant sees the list read-only', (tester) async {
      await pumpScreen(tester, const TripBookingsScreen(tripId: 't1'), role: StaffRole.accountant, overrides: overrides);
      expect(find.text('أحمد السيد'), findsOneWidget);
      expect(find.text(BookingStrings.addCustomer), findsNothing);
    });
  });

  group('new booking form', () {
    String totalText(WidgetTester tester) => tester
        .widgetList<CupertinoTextField>(find.byType(CupertinoTextField))
        .elementAt(2) // payer, phone, total
        .controller!
        .text;

    testWidgets('total follows room price × pilgrims until edited', (tester) async {
      await pumpScreen(tester, BookingForm(trip: trip, initial: null), role: StaffRole.sales, overrides: overrides);
      expect(find.text('${BookingStrings.pilgrimN} 1'), findsOneWidget);
      expect(totalText(tester), '45000'); // quad × 1

      await tester.ensureVisible(find.text(BookingStrings.addPilgrim));
      await tester.tap(find.text(BookingStrings.addPilgrim));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text(BookingStrings.addPilgrim));
      await tester.tap(find.text(BookingStrings.addPilgrim));
      await tester.pumpAndSettle();
      expect(find.text('${BookingStrings.pilgrimN} 3'), findsOneWidget);
      expect(totalText(tester), '135000'); // quad × 3

      await tester.ensureVisible(find.textContaining(TripStrings.double).first);
      await tester.tap(find.textContaining(TripStrings.double).first);
      await tester.pumpAndSettle();
      expect(totalText(tester), '174000'); // double × 3

      await tester.ensureVisible(find.text(BookingStrings.removePilgrim).first);
      await tester.tap(find.text(BookingStrings.removePilgrim).first);
      await tester.pumpAndSettle();
      expect(totalText(tester), '116000');
    });

    testWidgets('required documents default to passport + photo; visa is not selectable', (tester) async {
      await pumpScreen(tester, BookingForm(trip: trip, initial: null), role: StaffRole.sales, overrides: overrides);
      expect(find.text('جواز السفر'), findsOneWidget);
      expect(find.text('شهادة التطعيم'), findsOneWidget);
      expect(find.text('التأشيرة'), findsNothing);
      expect(find.byIcon(CupertinoIcons.checkmark_square_fill), findsNWidgets(2));
    });

    testWidgets('saving an empty form shows validation errors', (tester) async {
      await pumpScreen(tester, BookingForm(trip: trip, initial: null), role: StaffRole.sales, overrides: overrides);
      await tester.ensureVisible(find.text(BookingStrings.createBooking));
      await tester.tap(find.text(BookingStrings.createBooking));
      await tester.pumpAndSettle();
      expect(find.text(CommonStrings.required), findsWidgets);
    });

    testWidgets('passport expiring < 6 months after the trip shows a warning', (tester) async {
      await pumpScreen(tester, PilgrimProfile(tripId: 't1', bookingId: 'b1', tripEnd: trip.endDate, initial: pilgrims[0]),
          role: StaffRole.sales, overrides: overrides);
      expect(find.text(PilgrimStrings.passportWarning), findsOneWidget);
    });
  });

  group('booking details', () {
    testWidgets('shows 3 pilgrims, passport warning, totals and the access code card', (tester) async {
      await pumpScreen(tester, BookingDetails(booking: booking), role: StaffRole.sales, overrides: overrides);
      for (final p in pilgrims) {
        expect(find.text(p.fullNameAr), findsOneWidget);
      }
      expect(find.text(BookingStrings.passportWarningShort), findsOneWidget);
      expect(find.text(Fmt.money(50000)), findsOneWidget);
      expect(find.text(AccessCodeStrings.title), findsOneWidget);
      expect(find.text(AccessCodeStrings.none), findsOneWidget);
      expect(find.text(AccessCodeStrings.issue), findsOneWidget);
      expect(find.text(BookingStrings.addPilgrim), findsOneWidget);
    });

    testWidgets('live code shows regenerate + revoke', (tester) async {
      await pumpScreen(tester, BookingDetails(booking: booking), role: StaffRole.sales, overrides: overridesWith(
        code: AccessCodeStatus(
          subjectType: AccessSubjectType.booking,
          subjectId: 'b1',
          phone: '+201011111111',
          issuedAt: DateTime(2026, 12, 1),
        ),
      ));
      expect(find.text(AccessCodeStrings.regenerate), findsOneWidget);
      expect(find.text(AccessCodeStrings.revoke), findsOneWidget);
      expect(find.text('${AccessCodeStrings.boundTo} +201011111111'), findsOneWidget);
    });

    testWidgets('accountant cannot issue codes or add pilgrims', (tester) async {
      await pumpScreen(tester, BookingDetails(booking: booking), role: StaffRole.accountant, overrides: overrides);
      expect(find.text(AccessCodeStrings.issue), findsNothing);
      expect(find.text(BookingStrings.addPilgrim), findsNothing);
      expect(find.text(CommonStrings.edit), findsNothing);
    });
  });

  group('documents', () {
    testWidgets('required documents + visa with status words and review actions', (tester) async {
      await pumpScreen(tester, PilgrimProfile(tripId: 't1', bookingId: 'b1', tripEnd: trip.endDate, initial: pilgrims[1]),
          role: StaffRole.sales, overrides: overrides);
      await tester.ensureVisible(find.text(DocumentStrings.uploadVisa));
      expect(find.text(DocumentStrings.statusPending), findsOneWidget); // passport
      expect(find.text(DocumentStrings.statusMissing), findsNWidgets(2)); // photo + visa
      expect(find.text(DocumentStrings.uploadVisa), findsOneWidget);
      expect(find.text(DocumentStrings.accept), findsOneWidget);
      expect(find.text(DocumentStrings.reject), findsOneWidget);
      expect(find.text(DocumentStrings.view), findsOneWidget);
    });

    testWidgets('accountant can view but not upload or review', (tester) async {
      await pumpScreen(tester, PilgrimProfile(tripId: 't1', bookingId: 'b1', tripEnd: trip.endDate, initial: pilgrims[1]),
          role: StaffRole.accountant, overrides: overrides);
      expect(find.text(DocumentStrings.view), findsOneWidget);
      expect(find.text(DocumentStrings.uploadVisa), findsNothing);
      expect(find.text(DocumentStrings.accept), findsNothing);
      expect(find.text(CommonStrings.save), findsNothing);
    });
  });

  testWidgets('code dialog shows the code once with a prefilled WhatsApp link', (tester) async {
    const dialog = AccessCodeDialog(code: 'K7M3QX', phone: '+201011111111', name: 'أحمد السيد');
    await pumpScreen(tester, const Center(child: dialog), role: StaffRole.sales);
    expect(find.text('K7M3QX'), findsOneWidget);
    expect(find.text(AccessCodeStrings.sendWhatsapp), findsOneWidget);
    expect(find.text(AccessCodeStrings.showOnceNote), findsOneWidget);

    final uri = dialog.whatsappUri;
    expect(uri.host, 'wa.me');
    expect(uri.path, '/201011111111');
    final text = uri.queryParameters['text']!;
    expect(text, contains('K7M3QX'));
    expect(text, contains('01011111111'));
    expect(text, contains(AppLinks.appDownload));
  });
}
