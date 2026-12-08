import 'package:class_wings_core/class_wings_core.dart';
import 'package:class_wings_dashboard/features/bookings/data/booking_providers.dart';
import 'package:class_wings_dashboard/features/finance/data/finance_providers.dart';
import 'package:class_wings_dashboard/features/finance/presentation/finance_overview_screen.dart';
import 'package:class_wings_dashboard/features/finance/presentation/trip_finance_screen.dart';
import 'package:class_wings_dashboard/features/payments/data/payment_providers.dart';
import 'package:class_wings_dashboard/features/payments/presentation/balances_screen.dart';
import 'package:class_wings_dashboard/features/payments/presentation/payments_section.dart';
import 'package:class_wings_dashboard/features/payments/presentation/review_queue_screen.dart';
import 'package:class_wings_dashboard/features/shell/presentation/dashboard_shell.dart';
import 'package:class_wings_dashboard/features/trips/data/trip_providers.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

final trip = sampleTrips[0]; // prices: quad 45000, triple 50000, double 58000

Booking _booking(String id, String payer, RoomType room, int people, int total, int paid) => Booking(
      id: id,
      tripId: 't1',
      roomType: room,
      payerName: payer,
      payerPhone: '+20101111111$people',
      pilgrimIds: List.generate(people, (i) => '${id}_p$i'),
      total: total,
      paid: paid,
      remaining: total - paid,
      familyToken: 'f',
    );

final bookings = [
  _booking('b1', 'أحمد السيد', RoomType.triple, 3, 150000, 50000),
  _booking('b2', 'سعيد محمود', RoomType.double, 2, 116000, 116000),
];

final payments = [
  Payment(
    id: 'pay1',
    amount: 50000,
    paidAt: DateTime(2026, 11, 1),
    method: PaymentMethod.transfer,
    receiptPath: 'bookings/b1/receipts/pay1.jpg',
    status: PaymentStatus.approved,
    recordedBy: 'u_sales',
  ),
  Payment(
    id: 'pay2',
    amount: 20000,
    paidAt: DateTime(2026, 12, 1),
    method: PaymentMethod.cash,
    receiptPath: 'bookings/b1/receipts/pay2.jpg',
    recordedBy: 'u_sales',
  ),
  Payment(
    id: 'pay3',
    amount: 5000,
    paidAt: DateTime(2026, 12, 2),
    method: PaymentMethod.cash,
    receiptPath: 'bookings/b1/receipts/pay3.jpg',
    status: PaymentStatus.rejected,
    rejectReason: 'الإيصال مش واضح',
    recordedBy: 'u_sales',
  ),
];

const costs = TripCosts(
  flightPerPerson: 15000,
  hotelPerPerson: HotelCosts(quad: 8000, triple: 10000, double: 14000),
  visaPerPerson: 5000,
  mealsPerPerson: 2000,
  transportTotal: 10000,
  supervisorTotal: 5000,
);

final overrides = <Override>[
  tripProvider.overrideWith((ref, id) => Stream.value(trip)),
  tripBookingsProvider.overrideWith((ref, id) => Stream.value(bookings)),
  bookingProvider.overrideWith((ref, id) => Stream.value(bookings.firstWhere((b) => b.id == id))),
  bookingPaymentsProvider.overrideWith((ref, id) => Stream.value(payments)),
  pendingPaymentsProvider.overrideWith(
    (ref) => Stream.value([BookingPayment(bookingId: 'b1', payment: payments[1])]),
  ),
  outstandingBookingsProvider.overrideWith((ref) => Stream.value([bookings[0]])),
  tripFinanceProvider.overrideWith((ref, id) => Stream.value(TripFinance(id: 't1', costs: costs))),
  allTripFinanceProvider.overrideWith((ref) => Stream.value({'t1': const TripFinance(id: 't1', costs: costs)})),
  bookingsByTripProvider.overrideWith((ref) => Stream.value({'t1': bookings})),
];

Future<void> pumpShell(WidgetTester tester, StaffRole role) => pumpScreen(
      tester,
      const DashboardShell(location: '/trips', child: SizedBox()),
      role: role,
      overrides: overrides,
    );

void main() {
  group('booking payments', () {
    testWidgets('sales records payments and edits only pending ones; no review buttons', (tester) async {
      await pumpScreen(tester, PaymentsSection(booking: bookings[0]), role: StaffRole.sales, overrides: overrides);
      expect(find.text(PaymentStrings.record), findsOneWidget);
      expect(find.text('50,000 ج.م'), findsOneWidget);
      expect(find.text(PaymentStrings.statusApproved), findsOneWidget);
      expect(find.text(PaymentStrings.statusPending), findsOneWidget);
      expect(find.text(PaymentStrings.statusRejected), findsOneWidget);
      expect(find.textContaining('الإيصال مش واضح'), findsOneWidget);
      expect(find.text(CommonStrings.edit), findsOneWidget); // only the pending one
      expect(find.text(PaymentStrings.approve), findsNothing);
      expect(find.text(PaymentStrings.reject), findsNothing);
      expect(find.text(CommonStrings.delete), findsNothing);
    });

    testWidgets('accountant reviews but cannot record, edit or delete', (tester) async {
      await pumpScreen(tester, PaymentsSection(booking: bookings[0]), role: StaffRole.accountant, overrides: overrides);
      expect(find.text(PaymentStrings.record), findsNothing);
      expect(find.text(CommonStrings.edit), findsNothing);
      expect(find.text(CommonStrings.delete), findsNothing);
      // approve: pending + rejected; reject: pending + approved.
      expect(find.text(PaymentStrings.approve), findsNWidgets(2));
      expect(find.text(PaymentStrings.reject), findsNWidgets(2));
    });

    testWidgets('owner can also delete', (tester) async {
      await pumpScreen(tester, PaymentsSection(booking: bookings[0]), role: StaffRole.owner, overrides: overrides);
      expect(find.text(CommonStrings.delete), findsNWidgets(3));
    });

    testWidgets('record dialog requires amount and receipt', (tester) async {
      await pumpScreen(tester, PaymentsSection(booking: bookings[0]), role: StaffRole.sales, overrides: overrides);
      await tester.tap(find.text(PaymentStrings.record));
      await tester.pumpAndSettle();
      expect(find.text(PaymentStrings.recordedNote), findsOneWidget);
      await tester.tap(find.text(CommonStrings.save));
      await tester.pumpAndSettle();
      expect(find.text(CommonStrings.required), findsOneWidget);
      expect(find.text(PaymentStrings.receiptRequired), findsOneWidget);
    });

    testWidgets('reject asks for a reason', (tester) async {
      await pumpScreen(tester, PaymentsSection(booking: bookings[0]), role: StaffRole.accountant, overrides: overrides);
      await tester.tap(find.text(PaymentStrings.reject).first);
      await tester.pumpAndSettle();
      expect(find.text(PaymentStrings.rejectTitle), findsOneWidget);
      expect(find.text(PaymentStrings.rejectHint), findsOneWidget);
    });
  });

  group('review queue', () {
    testWidgets('lists pending payments with booking, trip and review buttons', (tester) async {
      await pumpScreen(tester, const ReviewQueueScreen(), role: StaffRole.accountant, overrides: overrides);
      expect(find.text(PaymentStrings.queueTitle), findsOneWidget);
      expect(find.text('20,000 ج.م'), findsOneWidget);
      expect(find.textContaining('أحمد السيد'), findsOneWidget);
      expect(find.textContaining(trip.name), findsOneWidget);
      expect(find.text(PaymentStrings.approve), findsOneWidget);
      expect(find.text(PaymentStrings.reject), findsOneWidget);
    });
  });

  group('balances', () {
    testWidgets('outstanding bookings grouped by trip with totals', (tester) async {
      await pumpScreen(tester, const BalancesScreen(), role: StaffRole.sales, overrides: overrides);
      expect(find.text('أحمد السيد'), findsOneWidget);
      expect(find.text('سعيد محمود'), findsNothing); // fully paid
      expect(find.text('100,000 ج.م'), findsNWidgets(2)); // overall stat + row
      expect(find.textContaining(BalanceStrings.tripTotal), findsOneWidget);
    });
  });

  group('finance', () {
    testWidgets('trip profit by room type and totals', (tester) async {
      await pumpScreen(tester, const TripFinanceScreen(tripId: 't1'), role: StaffRole.accountant, overrides: overrides);
      // 5 people: 3 triple (32000 var) + 2 double (36000 var) + 15000 shared = 183000.
      expect(find.text(FinanceStrings.profitByRoom), findsOneWidget);
      expect(find.text('266,000 ج.م'), findsWidgets); // revenue
      expect(find.text('183,000 ج.م'), findsWidgets); // total cost
      expect(find.text('83,000 ج.م'), findsWidgets); // profit
      expect(find.text(FinanceStrings.costs), findsOneWidget);
      expect(find.text(FinanceStrings.flightPerPerson), findsOneWidget);
    });

    testWidgets('overview lists trips with totals', (tester) async {
      await pumpScreen(tester, const FinanceOverviewScreen(), role: StaffRole.owner, overrides: overrides);
      expect(find.text(FinanceStrings.allTripsTitle), findsOneWidget);
      expect(find.text(trip.name), findsOneWidget);
      expect(find.text(FinanceStrings.totals), findsOneWidget);
    });

    testWidgets('sales has no finance or review entries in the sidebar', (tester) async {
      await pumpShell(tester, StaffRole.sales);
      expect(find.text(NavStrings.finance), findsNothing);
      expect(find.text(NavStrings.payments), findsNothing);
      expect(find.text(NavStrings.balances), findsOneWidget);
    });

    testWidgets('accountant sees finance, review queue and balances', (tester) async {
      await pumpShell(tester, StaffRole.accountant);
      expect(find.text(NavStrings.finance), findsOneWidget);
      expect(find.text(NavStrings.payments), findsOneWidget);
      expect(find.text(NavStrings.balances), findsOneWidget);
    });
  });
}
