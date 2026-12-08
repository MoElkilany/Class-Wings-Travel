import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

class _Router extends RouterConfig<Object> {
  _Router(Widget child)
      : super(
          routerDelegate: _Delegate(child),
          routeInformationParser: _Parser(),
          routeInformationProvider: PlatformRouteInformationProvider(
            initialRouteInformation: RouteInformation(uri: Uri.parse('/')),
          ),
        );
}

class _Parser extends RouteInformationParser<Object> {
  @override
  Future<Object> parseRouteInformation(RouteInformation routeInformation) async =>
      routeInformation.uri.toString();
}

class _Delegate extends RouterDelegate<Object> with ChangeNotifier {
  _Delegate(this.child);
  final Widget child;

  @override
  Widget build(BuildContext context) => child;

  @override
  Future<bool> popRoute() async => false;

  @override
  Future<void> setNewRoutePath(Object configuration) async {}
}

void main() {
  testWidgets('app is Arabic, right-to-left and uses Cairo', (tester) async {
    late BuildContext captured;
    await tester.pumpWidget(
      ClassWingsCupertinoApp(
        title: AppStrings.mobileAppTitle,
        routerConfig: _Router(
          Builder(
            builder: (context) {
              captured = context;
              return const Text(AppStrings.welcome);
            },
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(Directionality.of(captured), TextDirection.rtl);
    expect(Localizations.localeOf(captured), appLocale);

    final style = CupertinoTheme.of(captured).textTheme.textStyle;
    expect(style.fontFamily, 'packages/class_wings_core/Cairo');
    expect(style.fontSize, greaterThanOrEqualTo(AppDimens.bodyFontSize));
    expect(find.text(AppStrings.welcome), findsOneWidget);
  });

  test('color tokens match CLAUDE.md', () {
    expect(AppColors.primary, const Color(0xFF4B1C71));
    expect(AppColors.gold, const Color(0xFFB8874A));
    expect(AppColors.danger, const Color(0xFFB3261E));
  });
}
