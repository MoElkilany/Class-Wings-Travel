import 'package:class_wings_core/class_wings_core.dart';
import 'package:class_wings_dashboard/features/supervisors/presentation/supervisors_screen.dart';
import 'package:flutter_test/flutter_test.dart';

import 'helpers.dart';

void main() {
  testWidgets('supervisor list shows both numbers and WhatsApp marker', (tester) async {
    await pumpScreen(tester, const SupervisorsScreen(), role: StaffRole.sales);
    expect(find.text('الشيخ محمود'), findsOneWidget);
    expect(find.text('+201001112233'), findsOneWidget);
    expect(find.text('+966501112233'), findsOneWidget);
    expect(find.text(SupervisorStrings.addSupervisor), findsOneWidget);
  });

  testWidgets('accountant cannot add supervisors', (tester) async {
    await pumpScreen(tester, const SupervisorsScreen(), role: StaffRole.accountant);
    expect(find.text(SupervisorStrings.addSupervisor), findsNothing);
  });
}
