import 'dart:async';

import 'package:class_wings_core/class_wings_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers.dart';
import '../../core/session.dart';

/// Push setup. Everyone (guests included) joins the `offers` topic. A signed
/// in pilgrim or supervisor also registers this device's token under
/// `fcmTokens/{uid}` (for pushes to them alone: payment approved, document
/// rejected, visa ready), and a pilgrim joins their `trip_{tripId}` topic.
abstract class PushService {
  Future<void> subscribeToOffers();

  /// Register the token (and the trip topic) for [session]; no-op for guests.
  Future<void> startSession(MobileSession session);

  /// Forget this device for the signed-in user. Call before signing out.
  Future<void> endSession();

  /// `data` of notifications tapped while the app was running.
  Stream<Map<String, Object?>> get taps;

  /// `data` of the notification that launched the app, if any.
  Future<Map<String, Object?>?> initialTap();
}

class FirebasePushService implements PushService {
  FirebasePushService(this._tokens);

  final FcmTokenRepository _tokens;
  bool _offers = false;
  String? _uid;
  String? _token;
  String? _topic;
  StreamSubscription<String>? _refresh;

  FirebaseMessaging get _m => FirebaseMessaging.instance;

  /// Permission + (on iOS) the APNs token, which topics and FCM tokens need.
  /// It can take a moment, and never comes on a simulator without push.
  Future<bool> _ready() async {
    await _m.requestPermission();
    if (defaultTargetPlatform != TargetPlatform.iOS) return true;
    await _m.setForegroundNotificationPresentationOptions(alert: true, badge: true, sound: true);
    String? apns;
    for (var i = 0; i < 5 && apns == null; i++) {
      apns = await _m.getAPNSToken();
      if (apns == null) await Future<void>.delayed(const Duration(seconds: 2));
    }
    if (apns == null) debugPrint('Push: no APNs token yet');
    return apns != null;
  }

  @override
  Future<void> subscribeToOffers() async {
    if (_offers) return;
    try {
      if (!await _ready()) return;
      await _m.subscribeToTopic(PushTopics.offers);
      _offers = true;
      debugPrint('Push: subscribed to ${PushTopics.offers}');
    } catch (e) {
      // Push is a nice-to-have; never let it break the app.
      debugPrint('Push: offers subscription failed: $e');
    }
  }

  @override
  Future<void> startSession(MobileSession session) async {
    final uid = session.uid;
    if (session.isGuest || uid == null || uid == _uid) return;
    _uid = uid;
    try {
      if (!await _ready()) return;
      // Registration tokens, not the newer register()/onRegistered FIDs:
      // the functions send with sendEachForMulticast, which takes tokens.
      // ignore: deprecated_member_use
      final token = await _m.getToken();
      if (token != null) await _register(uid, token);
      await _refresh?.cancel();
      // ignore: deprecated_member_use
      _refresh = _m.onTokenRefresh.listen((t) => _register(uid, t));
      final tripId = session.tripId;
      if (session.role == MobileRole.pilgrim && tripId != null) {
        final topic = PushTopics.trip(tripId);
        await _m.subscribeToTopic(topic);
        _topic = topic;
        debugPrint('Push: subscribed to $topic');
      }
    } catch (e) {
      debugPrint('Push: session setup failed: $e');
    }
  }

  Future<void> _register(String uid, String token) async {
    final old = _token;
    _token = token;
    try {
      await _tokens.register(
        uid,
        FcmToken(token: token, platform: defaultTargetPlatform.name, updatedAt: DateTime.now()),
      );
      if (old != null && old != token) await _tokens.remove(uid, old);
    } catch (e) {
      debugPrint('Push: token registration failed: $e');
    }
  }

  @override
  Future<void> endSession() async {
    final uid = _uid;
    final token = _token;
    final topic = _topic;
    _uid = _token = _topic = null;
    await _refresh?.cancel();
    _refresh = null;
    // Logout must not wait on the network: offline, the token delete only
    // completes on sync (it stays queued), and the unsubscribe may never answer.
    try {
      await Future.wait([
        if (topic != null) _m.unsubscribeFromTopic(topic),
        if (uid != null && token != null) _tokens.remove(uid, token),
      ]).timeout(const Duration(seconds: 4));
    } catch (e) {
      debugPrint('Push: session cleanup failed: $e');
    }
  }

  @override
  Stream<Map<String, Object?>> get taps => FirebaseMessaging.onMessageOpenedApp.map((m) => m.data);

  @override
  Future<Map<String, Object?>?> initialTap() async {
    try {
      return (await _m.getInitialMessage())?.data;
    } catch (e) {
      debugPrint('Push: initial message failed: $e');
      return null;
    }
  }
}

final pushServiceProvider = Provider<PushService>((ref) => FirebasePushService(ref.watch(fcmTokenRepositoryProvider)));
