import 'dart:async';

import 'package:class_wings_core/class_wings_core.dart';
import 'package:class_wings_mobile/app/router.dart';
import 'package:class_wings_mobile/core/providers.dart';
import 'package:class_wings_mobile/core/session.dart';
import 'package:class_wings_mobile/features/auth/access_code_login.dart';
import 'package:class_wings_mobile/features/guest/guest_providers.dart';
import 'package:class_wings_mobile/features/update/update_checker.dart';
import 'package:class_wings_mobile/features/update/update_screen.dart';
import 'package:class_wings_mobile/features/update/version_policy.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

final trip = Trip(
  id: 't1',
  type: TripType.umrah,
  name: 'عمرة رجب ١٥ يوم',
  status: TripStatus.published,
  startDate: DateTime(2027, 1, 10),
  endDate: DateTime(2027, 1, 24),
  seats: 40,
  description: 'رحلة مميزة',
  prices: const RoomPrices(quad: 45000, triple: 50000, double: 58000),
  hotels: [
    Hotel(
      city: HolyCity.makkah,
      name: 'فندق الصفوة',
      addressAr: 'العزيزية',
      lat: 21.4,
      lng: 39.8,
      checkIn: DateTime(2027, 1, 11),
      checkOut: DateTime(2027, 1, 18),
    ),
  ],
  program: const [
    ProgramDay(day: 2, title: 'أداء العمرة'),
    ProgramDay(day: 1, title: 'السفر إلى جدة'),
  ],
  supervisorIds: const TripSupervisors(primary: 's1'),
);

final offers = [
  Offer(id: 'o1', titleAr: 'خصم الحجز المبكر', body: 'خصم ٢٠٠٠ جنيه', tripId: 't1', published: true),
  Offer(id: 'old', titleAr: 'عرض منتهي', published: true, validUntil: DateTime(2020, 1, 1)),
];

const guides = [
  Guide(
    id: 'g1',
    titleAr: 'خطوات العمرة',
    contentType: GuideContentType.images,
    files: ['guides/g1/1.jpg'],
    published: true,
  ),
  Guide(id: 'g2', titleAr: 'دليل فاضي', contentType: GuideContentType.images, published: true),
];

class FakeLogin implements AccessCodeLogin {
  FakeLogin(this.sessions);

  final StreamController<MobileSession> sessions;
  final calls = <(String, String)>[];
  String? failWith;

  @override
  Future<void> signIn({required String phone, required String code}) async {
    calls.add((phone, code));
    if (failWith != null) throw LoginException(failWith!);
    sessions.add(
      code.startsWith('S')
          ? const MobileSession(role: MobileRole.supervisor, uid: 'supervisor_s1', supervisorId: 's1')
          : const MobileSession(role: MobileRole.pilgrim, uid: 'pilgrim_b1', bookingId: 'b1', tripId: 't1'),
    );
  }

  @override
  Future<void> signOut() async => sessions.add(MobileSession.guest);
}

class Harness {
  final sessions = StreamController<MobileSession>.broadcast();
  late final login = FakeLogin(sessions);
  final launched = <Uri>[];
  UpdateDecision decision = UpdateDecision.none;
  String salesWhatsapp = '+201001234567';

  Future<void> pump(WidgetTester tester) async {
    tester.view.physicalSize = const Size(430, 932);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    addTearDown(sessions.close);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          startupProvider.overrideWith((ref) async => decision),
          sessionProvider.overrideWith((ref) async* {
            yield MobileSession.guest;
            yield* sessions.stream;
          }),
          accessCodeLoginProvider.overrideWithValue(login),
          publishedTripsProvider.overrideWith((ref) => Stream.value([trip])),
          tripProvider.overrideWith((ref, id) => Stream.value(id == trip.id ? trip : null)),
          liveOffersProvider.overrideWith(
            (ref) => Stream.value(offers.where((o) => o.isLive(DateTime.now())).toList()),
          ),
          publishedGuidesProvider.overrideWith(
            (ref) => Stream.value(guides.where((g) => g.hasContent).toList()),
          ),
          appSettingsProvider.overrideWith((ref) => Stream.value(AppSettings(salesWhatsapp: salesWhatsapp))),
          urlLauncherProvider.overrideWithValue((uri) async {
            launched.add(uri);
            return true;
          }),
        ],
        child: Consumer(
          builder: (context, ref, _) =>
              ClassWingsCupertinoApp(title: 'test', routerConfig: ref.watch(routerProvider)),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }
}

Future<void> tapText(WidgetTester tester, String text) async {
  final f = find.text(text);
  await tester.ensureVisible(f.first);
  await tester.pumpAndSettle();
  await tester.tap(f.first);
  await tester.pumpAndSettle();
}

/// Tab bar label (the tab bar is the last place the label appears).
Future<void> tapTab(WidgetTester tester, String label) async {
  await tester.tap(find.descendant(of: find.byType(CupertinoTabBar), matching: find.text(label)));
  await tester.pumpAndSettle();
}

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
    expect(find.text(ModeStrings.pilgrimWelcome), findsOneWidget);

    await tapTab(tester, MobileTabStrings.account);
    await tapText(tester, LoginStrings.logout);
    await tester.tap(
      find.descendant(of: find.byType(CupertinoAlertDialog), matching: find.text(LoginStrings.logout)),
    );
    await tester.pumpAndSettle();
    expect(find.text(GuestStrings.tripsTitle), findsOneWidget);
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
    expect(find.text(ModeStrings.supervisorWelcome), findsOneWidget);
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
      ..decision = const UpdateDecision(
        level: UpdateLevel.optional,
        message: 'نسخة جديدة',
        storeUrl: 'https://x.y',
      );
    await h.pump(tester);
    expect(find.text(UpdateStrings.optionalTitle), findsOneWidget);
    await tapText(tester, UpdateStrings.later);
    expect(find.text(UpdateStrings.optionalTitle), findsNothing);
    expect(find.text(GuestStrings.tripsTitle), findsOneWidget);
  });
}
