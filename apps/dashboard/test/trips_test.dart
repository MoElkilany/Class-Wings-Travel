import 'package:class_wings_core/class_wings_core.dart';
import 'package:class_wings_dashboard/features/trips/presentation/trip_form_screen.dart';
import 'package:class_wings_dashboard/features/trips/presentation/trips_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

void main() {
  testWidgets('sales sees trips and the new-trip button', (tester) async {
    await pumpScreen(tester, const TripsScreen(), role: StaffRole.sales);
    expect(find.text('عمرة رجب'), findsOneWidget);
    expect(find.text('عمرة شعبان'), findsOneWidget);
    expect(find.text(TripStrings.newTrip), findsOneWidget);
  });

  testWidgets('accountant cannot create trips', (tester) async {
    await pumpScreen(tester, const TripsScreen(), role: StaffRole.accountant);
    expect(find.text('عمرة رجب'), findsOneWidget);
    expect(find.text(TripStrings.newTrip), findsNothing);
  });

  testWidgets('status filter shows only matching trips', (tester) async {
    await pumpScreen(tester, const TripsScreen(), role: StaffRole.sales);
    await tester.tap(find.text(TripStrings.statusDraft).first);
    await tester.pumpAndSettle();
    expect(find.text('عمرة شعبان'), findsOneWidget);
    expect(find.text('عمرة رجب'), findsNothing);
  });

  testWidgets('accountant sees a read-only trip form (no save, no publish)', (tester) async {
    await pumpScreen(tester, TripForm(initial: sampleTrips[1]), role: StaffRole.accountant);
    expect(find.text(CommonStrings.readOnly), findsOneWidget);
    expect(find.text(CommonStrings.save), findsNothing);
    expect(find.text(TripStrings.publish), findsNothing);
    final name = tester.widget<CupertinoTextField>(find.byType(CupertinoTextField).first);
    expect(name.enabled, isFalse);
  });

  testWidgets('sales sees save + publish on a draft trip', (tester) async {
    await pumpScreen(tester, TripForm(initial: sampleTrips[1]), role: StaffRole.sales);
    expect(find.text(CommonStrings.save), findsOneWidget);
    expect(find.text(TripStrings.publish), findsOneWidget);
  });

  testWidgets('empty new-trip form shows validation errors on save', (tester) async {
    await pumpScreen(tester, const TripForm(initial: null), role: StaffRole.sales);
    await tester.ensureVisible(find.text(CommonStrings.save));
    await tester.tap(find.text(CommonStrings.save));
    await tester.pumpAndSettle();
    expect(find.text(CommonStrings.required), findsWidgets);
  });
}
