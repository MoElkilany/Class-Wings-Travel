import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'providers.dart';

enum MobileRole { guest, pilgrim, supervisor }

/// Who is using the app, from the ID-token claims set by
/// `loginWithAccessCode` (role + bookingId/tripId or supervisorId).
@immutable
class MobileSession {
  const MobileSession({required this.role, this.uid, this.bookingId, this.tripId, this.supervisorId});

  static const guest = MobileSession(role: MobileRole.guest);

  final MobileRole role;
  final String? uid;
  final String? bookingId;
  final String? tripId;
  final String? supervisorId;

  bool get isGuest => role == MobileRole.guest;

  /// Builds a session from token claims; anything that is not a complete
  /// pilgrim or supervisor claim set is a guest.
  static MobileSession fromClaims(String uid, Map<String, Object?> claims) {
    String? str(String k) {
      final v = claims[k];
      return v is String && v.isNotEmpty ? v : null;
    }

    switch (claims['role']) {
      case 'pilgrim':
        final bookingId = str('bookingId');
        final tripId = str('tripId');
        if (bookingId == null || tripId == null) return guest;
        return MobileSession(role: MobileRole.pilgrim, uid: uid, bookingId: bookingId, tripId: tripId);
      case 'supervisor':
        final supervisorId = str('supervisorId');
        if (supervisorId == null) return guest;
        return MobileSession(role: MobileRole.supervisor, uid: uid, supervisorId: supervisorId);
      default:
        return guest;
    }
  }

  Map<String, Object?> toJson() => {
    'role': role.name,
    'bookingId': bookingId,
    'tripId': tripId,
    'supervisorId': supervisorId,
  };

  @override
  bool operator ==(Object other) =>
      other is MobileSession &&
      other.role == role &&
      other.uid == uid &&
      other.bookingId == bookingId &&
      other.tripId == tripId &&
      other.supervisorId == supervisorId;

  @override
  int get hashCode => Object.hash(role, uid, bookingId, tripId, supervisorId);
}

/// Last known claims per uid, so a pilgrim whose ID token expired while
/// offline (in Saudi Arabia) still opens in pilgrim mode.
class SessionCache {
  static const _key = 'session_claims';

  Future<void> save(String uid, MobileSession s) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, jsonEncode({'uid': uid, ...s.toJson()}));
  }

  Future<MobileSession?> load(String uid) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return null;
    final json = jsonDecode(raw) as Map<String, Object?>;
    if (json['uid'] != uid) return null;
    return MobileSession.fromClaims(uid, json);
  }
}

final sessionCacheProvider = Provider((_) => SessionCache());

/// The current session; re-emits on login, logout and token refresh.
final sessionProvider = StreamProvider<MobileSession>((ref) {
  final cache = ref.watch(sessionCacheProvider);
  return ref.watch(authProvider).idTokenChanges().asyncMap((user) async {
    if (user == null) return MobileSession.guest;
    try {
      final token = await user.getIdTokenResult();
      final session = MobileSession.fromClaims(user.uid, token.claims ?? const {});
      if (!session.isGuest) await cache.save(user.uid, session);
      return session;
    } on FirebaseAuthException catch (e) {
      debugPrint('Session: token unavailable (${e.code}), using cached claims');
      return await cache.load(user.uid) ?? MobileSession.guest;
    }
  });
});
