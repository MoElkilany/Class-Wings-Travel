import 'dart:async';

import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/session.dart';
import '../features/pilgrim/domain/pilgrim_logic.dart';
import '../features/push/push_service.dart';
import '../features/update/update_checker.dart';
import '../features/update/version_policy.dart';
import 'router.dart';

class MobileApp extends ConsumerStatefulWidget {
  const MobileApp({super.key});

  @override
  ConsumerState<MobileApp> createState() => _MobileAppState();
}

class _MobileAppState extends ConsumerState<MobileApp> {
  StreamSubscription<Map<String, Object?>>? _taps;

  /// A tapped notification waiting for the splash to finish.
  Map<String, Object?>? _pendingTap;

  @override
  void initState() {
    super.initState();
    final push = ref.read(pushServiceProvider);
    _taps = push.taps.listen(_onTap);
    push.initialTap().then((data) {
      if (data != null) _onTap(data);
    });
    // After the splash: everyone (guests too) joins the offers topic.
    ref.listenManual(startupProvider, (_, next) {
      if (next.hasValue) ref.read(pushServiceProvider).subscribeToOffers();
      _openPendingTap();
    });
    // Signed in: this device's token, and the trip topic for pilgrims.
    ref.listenManual(sessionProvider, (_, next) {
      final s = next.value;
      if (s != null && !s.isGuest) ref.read(pushServiceProvider).startSession(s);
      _openPendingTap();
    }, fireImmediately: true);
  }

  @override
  void dispose() {
    _taps?.cancel();
    super.dispose();
  }

  void _onTap(Map<String, Object?> data) {
    _pendingTap = data;
    _openPendingTap();
  }

  /// Opens the tapped notification's screen once startup and session are known
  /// (and no update blocks the app).
  void _openPendingTap() {
    final data = _pendingTap;
    final startup = ref.read(startupProvider);
    final session = ref.read(sessionProvider);
    if (data == null || !mounted || !startup.hasValue || !session.hasValue) return;
    _pendingTap = null;
    if (startup.requireValue.level == UpdateLevel.required) return;
    final route = PilgrimLogic.routeForPush(data, session.requireValue);
    if (route == null) return;
    WidgetsBinding.instance.addPostFrameCallback((_) => ref.read(routerProvider).go(route));
  }

  @override
  Widget build(BuildContext context) {
    return ClassWingsCupertinoApp(title: AppStrings.mobileAppTitle, routerConfig: ref.watch(routerProvider));
  }
}
