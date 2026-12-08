import 'package:class_wings_core/class_wings_core.dart';
import 'package:class_wings_dashboard/features/access_codes/data/access_code_functions.dart';
import 'package:class_wings_dashboard/features/supervisors/data/supervisor_providers.dart';
import 'package:class_wings_dashboard/features/supervisors/presentation/supervisor_form_screen.dart';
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

  testWidgets('existing supervisor shows the access code card', (tester) async {
    await pumpScreen(tester, const SupervisorFormScreen(supervisorId: 'sup1'), role: StaffRole.sales, overrides: [
      supervisorProvider.overrideWith((ref, id) => Stream.value(sampleSupervisors.first)),
      accessCodeStatusProvider.overrideWith((ref, key) => Stream.value(null)),
    ]);
    expect(find.text(AccessCodeStrings.title), findsOneWidget);
    await tester.ensureVisible(find.text(AccessCodeStrings.issue));
    expect(find.text(AccessCodeStrings.issue), findsOneWidget);
  });

  testWidgets('new supervisor form has no access code card yet', (tester) async {
    await pumpScreen(tester, const SupervisorFormScreen(), role: StaffRole.sales);
    expect(find.text(AccessCodeStrings.title), findsNothing);
  });
}
