import 'dart:async';

import 'package:class_wings_core/class_wings_core.dart';
import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:firebase_crashlytics/firebase_crashlytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Crash reporting and analytics (M10).
///
/// Nothing is collected from emulator or debug builds. Events carry no
/// personal data: no names, phones, passport numbers or amounts — only the
/// mode (guest / pilgrim / supervisor), document type keys and trip ids.
abstract final class Telemetry {
  static bool get collecting => !useFirebaseEmulators && !kDebugMode;

  /// Call once after [FirebaseBootstrap.init]. Never throws.
  static Future<void> init() async {
    try {
      await FirebaseCrashlytics.instance.setCrashlyticsCollectionEnabled(collecting);
      await FirebaseAnalytics.instance.setAnalyticsCollectionEnabled(collecting);
    } catch (e) {
      debugPrint('Telemetry: init failed: $e');
      return;
    }
    if (!collecting) return;
    FlutterError.onError = FirebaseCrashlytics.instance.recordFlutterFatalError;
    PlatformDispatcher.instance.onError = (error, stack) {
      FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
      return true;
    };
  }
}

/// Event names (snake_case, ≤ 40 chars) — keep the list short and stable.
abstract final class AnalyticsEvents {
  static const whatsappTap = 'whatsapp_tap';
  static const documentUploaded = 'document_uploaded';
  static const certificateShared = 'certificate_shared';
  static const certificateSaved = 'certificate_saved';
  static const familyLinkShared = 'family_link_shared';
  static const gatheringCreated = 'gathering_created';
  static const milestoneRecorded = 'milestone_recorded';
  static const broadcastSent = 'broadcast_sent';
}

abstract interface class AppAnalytics {
  /// Standard `login` event plus the `mode` user property.
  void login(String mode);
  void logout();
  void event(String name, [Map<String, Object>? params]);
}

class FirebaseAppAnalytics implements AppAnalytics {
  FirebaseAppAnalytics(this._fa);
  final FirebaseAnalytics _fa;

  void _safe(Future<void> Function() call) {
    call().catchError((Object e) => debugPrint('Analytics: $e'));
  }

  @override
  void login(String mode) => _safe(() async {
        await _fa.setUserProperty(name: 'mode', value: mode);
        await _fa.logLogin(loginMethod: 'access_code', parameters: {'mode': mode});
      });

  @override
  void logout() => _safe(() => _fa.setUserProperty(name: 'mode', value: 'guest'));

  @override
  void event(String name, [Map<String, Object>? params]) =>
      _safe(() => _fa.logEvent(name: name, parameters: params));
}

/// Used in tests and anywhere Firebase isn't initialised.
class NoopAnalytics implements AppAnalytics {
  const NoopAnalytics();
  @override
  void login(String mode) {}
  @override
  void logout() {}
  @override
  void event(String name, [Map<String, Object>? params]) {}
}

final analyticsProvider = Provider<AppAnalytics>(
  (_) => Telemetry.collecting ? FirebaseAppAnalytics(FirebaseAnalytics.instance) : const NoopAnalytics(),
);
