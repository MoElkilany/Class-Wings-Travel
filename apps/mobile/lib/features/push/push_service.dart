import 'package:class_wings_core/class_wings_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Push setup. M6: everyone (guests included) joins the `offers` topic.
/// Trip topics and token registration arrive with the pilgrim mode (M7).
abstract class PushService {
  Future<void> subscribeToOffers();
}

class FirebasePushService implements PushService {
  bool _done = false;

  @override
  Future<void> subscribeToOffers() async {
    if (_done) return;
    try {
      final m = FirebaseMessaging.instance;
      await m.requestPermission();
      // iOS needs the APNs token before topics work; it can take a moment
      // (and never comes on a simulator without push support).
      if (defaultTargetPlatform == TargetPlatform.iOS) {
        String? apns;
        for (var i = 0; i < 5 && apns == null; i++) {
          apns = await m.getAPNSToken();
          if (apns == null) await Future<void>.delayed(const Duration(seconds: 2));
        }
        if (apns == null) {
          debugPrint('Push: no APNs token yet; offers topic not subscribed');
          return;
        }
      }
      await m.subscribeToTopic(PushTopics.offers);
      _done = true;
      debugPrint('Push: subscribed to ${PushTopics.offers}');
    } catch (e) {
      // Push is a nice-to-have; never let it break the app.
      debugPrint('Push: offers subscription failed: $e');
    }
  }
}

final pushServiceProvider = Provider<PushService>((_) => FirebasePushService());
