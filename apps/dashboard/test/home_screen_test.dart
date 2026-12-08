import 'package:class_wings_dashboard/features/home/presentation/home_screen.dart';
import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

void main() {
  testWidgets('home renders Arabic RTL screen', (tester) async {
    final router = GoRouter(
      routes: [GoRoute(path: '/', builder: (_, _) => const HomeScreen())],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(
      ClassWingsCupertinoApp(title: 'test', routerConfig: router),
    );
    await tester.pumpAndSettle();

    expect(find.text(AppStrings.dashboardWelcome), findsOneWidget);
    final ctx = tester.element(find.byType(HomeScreen));
    expect(Directionality.of(ctx), TextDirection.rtl);
  });
}
