import 'package:class_wings_core/class_wings_core.dart';
import 'package:class_wings_mobile/app/router.dart';
import 'package:class_wings_mobile/app/routes.dart';
import 'package:class_wings_mobile/core/session.dart';
import 'package:class_wings_mobile/features/auth/access_code_login.dart';
import 'package:class_wings_mobile/features/guest/presentation/trips_screen.dart';
import 'package:class_wings_mobile/features/update/version_policy.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('tripDays', () {
    Trip trip(DateTime start, DateTime end) => Trip(
      id: 't',
      type: TripType.umrah,
      name: 'x',
      status: TripStatus.published,
      startDate: start,
      endDate: end,
      seats: 1,
      prices: const RoomPrices(quad: 1, triple: 1, double: 1),
      supervisorIds: const TripSupervisors(primary: 's'),
    );

    test('counts the days between start and end, as agencies do', () {
      expect(tripDays(trip(DateTime(2027, 1, 10), DateTime(2027, 1, 25))), 15);
    });

    test('ignores the time of day', () {
      expect(tripDays(trip(DateTime(2027, 1, 10, 23), DateTime(2027, 1, 12, 1))), 2);
    });
  });

  group('VersionPolicy', () {
    test('compares dotted versions numerically, ignoring build suffixes', () {
      expect(VersionPolicy.compare('1.2.10', '1.2.9'), 1);
      expect(VersionPolicy.compare('1.2', '1.2.0'), 0);
      expect(VersionPolicy.compare('0.1.0+7', '0.1.0'), 0);
      expect(VersionPolicy.compare('1.0.0-beta', '1.0.1'), -1);
      expect(VersionPolicy.compare('2.0.0', '10.0.0'), -1);
    });

    const config = VersionConfig(
      minVersion: '1.2.0',
      latestVersion: '1.4.0',
      message: 'حدّث',
      storeUrl: 'https://apps.apple.com/x',
    );

    test('below min blocks, below latest prompts, otherwise nothing', () {
      expect(VersionPolicy.decide('1.1.9', config, fresh: true).level, UpdateLevel.required);
      expect(VersionPolicy.decide('1.3.0', config, fresh: true).level, UpdateLevel.optional);
      expect(VersionPolicy.decide('1.4.0', config, fresh: true).level, UpdateLevel.none);
      final d = VersionPolicy.decide('1.1.9', config, fresh: true);
      expect(d.message, 'حدّث');
      expect(d.storeUrl, 'https://apps.apple.com/x');
      expect(d.currentVersion, '1.1.9');
    });

    test('offline (stale config) never blocks: a block becomes a prompt', () {
      expect(VersionPolicy.decide('1.1.9', config, fresh: false).level, UpdateLevel.optional);
    });
  });

  group('MobileSession.fromClaims', () {
    test('pilgrim needs bookingId and tripId', () {
      final s = MobileSession.fromClaims('u', {'role': 'pilgrim', 'bookingId': 'b1', 'tripId': 't1'});
      expect(s.role, MobileRole.pilgrim);
      expect(s.bookingId, 'b1');
      expect(s.tripId, 't1');
      expect(MobileSession.fromClaims('u', {'role': 'pilgrim', 'bookingId': 'b1'}).isGuest, isTrue);
    });

    test('supervisor needs supervisorId; staff and unknown roles are guests', () {
      final s = MobileSession.fromClaims('u', {'role': 'supervisor', 'supervisorId': 's1'});
      expect(s.role, MobileRole.supervisor);
      expect(s.supervisorId, 's1');
      expect(MobileSession.fromClaims('u', {'role': 'supervisor'}).isGuest, isTrue);
      expect(MobileSession.fromClaims('u', {'role': 'owner'}).isGuest, isTrue);
      expect(MobileSession.fromClaims('u', {}).isGuest, isTrue);
    });
  });

  group('login error messages', () {
    String msg(String code, Map<String, Object?> details) =>
        FirebaseAccessCodeLogin.messageFor(code, details);

    test('wrong code shows the attempts left', () {
      expect(
        msg('permission-denied', {'reason': 'wrong-code', 'attemptsLeft': 3}),
        contains(LoginStrings.attemptsLeft(3)),
      );
      expect(msg('permission-denied', {'reason': 'wrong-code'}), LoginStrings.wrongCode);
    });

    test('lockout shows the minutes; revoked and inactive have their own text', () {
      expect(msg('resource-exhausted', {'reason': 'locked', 'minutesLeft': 12}), LoginStrings.locked(12));
      expect(msg('permission-denied', {'reason': 'revoked'}), LoginStrings.revoked);
      expect(msg('failed-precondition', {'reason': 'inactive'}), LoginStrings.inactive);
    });

    test('network problems say so', () {
      expect(msg('unavailable', {}), LoginStrings.offline);
      expect(msg('internal', {}), LoginStrings.failed);
    });
  });

  group('AccessCodeRules', () {
    test('accepts 6 unambiguous characters, any case, with spaces', () {
      expect(AccessCodeRules.looksValid('abc 234'), isTrue);
      expect(AccessCodeRules.canonical('abc 234'), 'ABC234');
      expect(AccessCodeRules.looksValid('ABC10O'), isFalse);
      expect(AccessCodeRules.looksValid('ABC23'), isFalse);
    });
  });

  group('redirectFor', () {
    const none = AsyncData(UpdateDecision.none);
    const required = AsyncData(UpdateDecision(level: UpdateLevel.required));
    const guest = AsyncData(MobileSession.guest);
    const pilgrim = AsyncData(MobileSession(role: MobileRole.pilgrim, bookingId: 'b', tripId: 't'));
    const supervisor = AsyncData(MobileSession(role: MobileRole.supervisor, supervisorId: 's'));

    test('splash until the update check and session are known', () {
      expect(redirectFor(Routes.splash, const AsyncLoading(), guest), isNull);
      expect(redirectFor(Routes.guestTrips, const AsyncLoading(), guest), Routes.splash);
      expect(redirectFor(Routes.guestTrips, none, const AsyncLoading()), Routes.splash);
    });

    test('a required update blocks every page', () {
      expect(redirectFor(Routes.splash, required, guest), Routes.update);
      expect(redirectFor(Routes.pilgrimHome, required, pilgrim), Routes.update);
      expect(redirectFor(Routes.update, required, guest), isNull);
    });

    test('each session stays in its own mode', () {
      expect(redirectFor(Routes.splash, none, guest), Routes.guestTrips);
      expect(redirectFor(Routes.guestTrip('t1'), none, guest), isNull);
      expect(redirectFor(Routes.pilgrimHome, none, guest), Routes.guestTrips);
      expect(redirectFor(Routes.guestLogin, none, pilgrim), Routes.pilgrimHome);
      expect(redirectFor(Routes.pilgrimGuide, none, pilgrim), isNull);
      expect(redirectFor(Routes.guestLogin, none, supervisor), Routes.supervisorHome);
      expect(redirectFor(Routes.pilgrimHome, none, supervisor), Routes.supervisorHome);
      expect(redirectFor(Routes.update, none, guest), Routes.guestTrips);
    });

    test('a session error falls back to guest', () {
      expect(
        redirectFor(Routes.splash, none, AsyncError(Exception('x'), StackTrace.empty)),
        Routes.guestTrips,
      );
    });
  });
}
