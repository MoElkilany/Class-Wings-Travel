import 'package:class_wings_core/class_wings_core.dart';
import 'package:class_wings_mobile/features/update/update_screen.dart';
import 'package:class_wings_mobile/features/update/version_policy.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';

import 'harness.dart';

void main() {
  testWidgets('guest lands on the published trips, RTL, with the guest tabs', (tester) async {
    await Harness().pump(tester);
    expect(find.text(GuestStrings.tripsTitle), findsOneWidget);
    expect(find.text(trip.name), findsOneWidget);
    expect(find.textContaining(Fmt.money(45000)), findsOneWidget); // "starts from" = cheapest
    for (final label in [
      MobileTabStrings.trips,
      MobileTabStrings.offers,
      MobileTabStrings.guide,
      MobileTabStrings.login,
    ]) {
      expect(find.descendant(of: find.byType(CupertinoTabBar), matching: find.text(label)), findsOneWidget);
    }
    final ctx = tester.element(find.text(GuestStrings.tripsTitle));
    expect(Directionality.of(ctx), TextDirection.rtl);
  });

  testWidgets('trip details show prices per room, hotels and the sorted program', (tester) async {
    final h = Harness();
    await h.pump(tester);
    await tapText(tester, trip.name);
    expect(find.text(GuestStrings.quadRoom), findsOneWidget);
    expect(find.text(Fmt.money(45000)), findsOneWidget);
    expect(find.text(Fmt.money(50000)), findsOneWidget);
    expect(find.text(Fmt.money(58000)), findsOneWidget);
    expect(find.textContaining('فندق الصفوة'), findsOneWidget);
    await tester.scrollUntilVisible(find.textContaining('أداء العمرة'), 200);
    final day1 = tester.getTopLeft(find.textContaining('السفر إلى جدة')).dy;
    final day2 = tester.getTopLeft(find.textContaining('أداء العمرة')).dy;
    expect(day1, lessThan(day2));
  });

  testWidgets('"استفسر على WhatsApp" opens wa.me to sales with the trip name', (tester) async {
    final h = Harness();
    await h.pump(tester);
    await tapText(tester, trip.name);
    await tapText(tester, GuestStrings.askWhatsapp);
    expect(h.launched, hasLength(1));
    final uri = h.launched.single;
    expect(uri.host, 'wa.me');
    expect(uri.path, '/201001234567');
    expect(uri.queryParameters['text'], GuestStrings.whatsappTripMessage(trip.name));
    expect(h.analytics.names, ['whatsapp_tap']);
  });

  testWidgets('without a sales number the WhatsApp button explains instead', (tester) async {
    final h = Harness()..salesWhatsapp = '';
    await h.pump(tester);
    await tapText(tester, trip.name);
    await tapText(tester, GuestStrings.askWhatsapp);
    expect(h.launched, isEmpty);
    expect(find.text(GuestStrings.whatsappUnavailable), findsOneWidget);
  });

  testWidgets('offers tab lists live offers only and links to the trip', (tester) async {
    await Harness().pump(tester);
    await tapTab(tester, MobileTabStrings.offers);
    expect(find.text('خصم الحجز المبكر'), findsOneWidget);
    expect(find.text('عرض منتهي'), findsNothing);
    await tapText(tester, GuestStrings.viewTrip);
    expect(find.text(GuestStrings.pricesTitle), findsOneWidget);
  });

  testWidgets('guide tab lists published topics with files', (tester) async {
    await Harness().pump(tester);
    await tapTab(tester, MobileTabStrings.guide);
    expect(find.text('خطوات العمرة'), findsOneWidget);
    expect(find.text('دليل فاضي'), findsNothing);
  });

  testWidgets('a pilgrim code lands in pilgrim mode; logout returns to guest', (tester) async {
    final h = Harness();
    await h.pump(tester);
    await tapTab(tester, MobileTabStrings.login);
    await tester.enterText(find.byKey(const Key('login-phone')), '01011111111');
    await tester.enterText(find.byKey(const Key('login-code')), 'abc 234');
    await tapText(tester, LoginStrings.submit);
    expect(h.login.calls.single, ('+201011111111', 'ABC234'));
    for (final label in [
      MobileTabStrings.home,
      MobileTabStrings.myTrip,
      MobileTabStrings.myDocuments,
      MobileTabStrings.guide,
      MobileTabStrings.account,
    ]) {
      expect(find.descendant(of: find.byType(CupertinoTabBar), matching: find.text(label)), findsOneWidget);
    }
    expect(find.text(PilgrimModeStrings.greeting('أحمد')), findsOneWidget);

    await tapTab(tester, MobileTabStrings.account);
    await tester.scrollUntilVisible(find.text(LoginStrings.logout), 300, scrollable: find.byType(Scrollable).first);
    await tapText(tester, LoginStrings.logout);
    await tester.tap(find.descendant(of: find.byType(CupertinoAlertDialog), matching: find.text(LoginStrings.logout)));
    await tester.pumpAndSettle();
    expect(find.text(GuestStrings.tripsTitle), findsOneWidget);
    expect(h.push.ended, 1); // the device token is forgotten before sign-out
    expect(h.analytics.logins, ['pilgrim']);
    expect(h.analytics.logouts, 1);
  });

  testWidgets('the login tab links to the privacy policy', (tester) async {
    final h = Harness();
    await h.pump(tester);
    await tapTab(tester, MobileTabStrings.login);
    await tester.scrollUntilVisible(find.text(CommonStrings.privacyPolicy), 300, scrollable: find.byType(Scrollable).first);
    await tapText(tester, CommonStrings.privacyPolicy);
    expect(h.launched.single.toString(), AppLinks.privacyPolicy);
  });

  testWidgets('a supervisor code lands in supervisor mode', (tester) async {
    final h = Harness();
    await h.pump(tester);
    await tapTab(tester, MobileTabStrings.login);
    await tester.enterText(find.byKey(const Key('login-phone')), '01055555555');
    await tester.enterText(find.byKey(const Key('login-code')), 'SUP234');
    await tapText(tester, LoginStrings.submit);
    for (final label in [
      MobileTabStrings.gatherings,
      MobileTabStrings.group,
      MobileTabStrings.trip,
      MobileTabStrings.account,
    ]) {
      expect(find.descendant(of: find.byType(CupertinoTabBar), matching: find.text(label)), findsOneWidget);
    }
    expect(find.text(SupervisorModeStrings.newGathering), findsOneWidget);
  });

  testWidgets('login validates input and shows server errors in Arabic', (tester) async {
    final h = Harness();
    await h.pump(tester);
    await tapTab(tester, MobileTabStrings.login);
    await tester.enterText(find.byKey(const Key('login-phone')), '123');
    await tapText(tester, LoginStrings.submit);
    expect(find.text(LoginStrings.invalidPhone), findsOneWidget);

    await tester.enterText(find.byKey(const Key('login-phone')), '01011111111');
    await tester.enterText(find.byKey(const Key('login-code')), 'AB');
    await tapText(tester, LoginStrings.submit);
    expect(find.text(LoginStrings.invalidCode), findsOneWidget);
    expect(h.login.calls, isEmpty);

    h.login.failWith = LoginStrings.locked(15);
    await tester.enterText(find.byKey(const Key('login-code')), 'ABC234');
    await tapText(tester, LoginStrings.submit);
    expect(find.text(LoginStrings.locked(15)), findsOneWidget);
    expect(find.text(GuestStrings.tripsTitle), findsNothing); // still on login
  });

  testWidgets('a required update shows the blocking screen and nothing else', (tester) async {
    final h = Harness()
      ..decision = const UpdateDecision(
        level: UpdateLevel.required,
        message: 'لازم تحدّث',
        storeUrl: 'https://apps.apple.com/app/id1',
        currentVersion: '0.1.0',
      );
    await h.pump(tester);
    expect(find.byType(UpdateScreen), findsOneWidget);
    expect(find.text('لازم تحدّث'), findsOneWidget);
    expect(find.byType(CupertinoTabBar), findsNothing);
    await tapText(tester, UpdateStrings.update);
    expect(h.launched.single.toString(), 'https://apps.apple.com/app/id1');
  });

  testWidgets('an optional update prompts once and can be dismissed', (tester) async {
    final h = Harness()
      ..decision = const UpdateDecision(level: UpdateLevel.optional, message: 'نسخة جديدة', storeUrl: 'https://x.y');
    await h.pump(tester);
    expect(find.text(UpdateStrings.optionalTitle), findsOneWidget);
    await tapText(tester, UpdateStrings.later);
    expect(find.text(UpdateStrings.optionalTitle), findsNothing);
    expect(find.text(GuestStrings.tripsTitle), findsOneWidget);
  });
}
