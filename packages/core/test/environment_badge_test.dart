import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> pumpBadge(WidgetTester tester, EnvironmentBadge badge) =>
    tester.pumpWidget(CupertinoApp(home: Center(child: badge)));

void main() {
  testWidgets('emulators win over staging', (tester) async {
    await pumpBadge(tester, const EnvironmentBadge(emulators: true, staging: true));
    expect(find.text(AppStrings.connectedToEmulators), findsOneWidget);
  });

  testWidgets('a staging build says so with its own icon', (tester) async {
    await pumpBadge(tester, const EnvironmentBadge(emulators: false, staging: true));
    expect(find.text(AppStrings.connectedToStaging), findsOneWidget);
    expect(find.byIcon(CupertinoIcons.lab_flask), findsOneWidget);
  });

  testWidgets('production', (tester) async {
    await pumpBadge(tester, const EnvironmentBadge(emulators: false, staging: false));
    expect(find.text(AppStrings.connectedToFirebase), findsOneWidget);
  });
}
