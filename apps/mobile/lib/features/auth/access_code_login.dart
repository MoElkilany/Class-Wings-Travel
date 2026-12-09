import 'package:class_wings_core/class_wings_core.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers.dart';
import '../../core/session.dart';

/// A login failure with the Arabic text to show.
class LoginException implements Exception {
  const LoginException(this.message);

  final String message;

  @override
  String toString() => message;
}

abstract class AccessCodeLogin {
  /// Signs in with [phone] (E.164) and [code] and returns the mode signed
  /// into. Throws [LoginException].
  Future<MobileRole> signIn({required String phone, required String code});

  Future<void> signOut();
}

/// `loginWithAccessCode` → custom token → Firebase Auth. The router then
/// moves to the mode in the token's `role` claim.
class FirebaseAccessCodeLogin implements AccessCodeLogin {
  FirebaseAccessCodeLogin(this._functions, this._auth);

  final FirebaseFunctions _functions;
  final FirebaseAuth _auth;

  @override
  Future<MobileRole> signIn({required String phone, required String code}) async {
    try {
      final res = await _functions.httpsCallable('loginWithAccessCode').call<Map<String, dynamic>>({
        'phone': phone,
        'code': code,
      });
      final token = res.data['token'];
      if (token is! String) throw const LoginException(LoginStrings.failed);
      await _auth.signInWithCustomToken(token);
      return res.data['role'] == 'supervisor' ? MobileRole.supervisor : MobileRole.pilgrim;
    } on FirebaseFunctionsException catch (e) {
      throw LoginException(messageFor(e.code, e.details));
    } on FirebaseAuthException catch (e) {
      throw LoginException(e.code == 'network-request-failed' ? LoginStrings.offline : LoginStrings.failed);
    }
  }

  @override
  Future<void> signOut() => _auth.signOut();

  /// Arabic text for a `loginWithAccessCode` error (details.reason, see
  /// functions/src/access/login.ts).
  static String messageFor(String code, Object? details) {
    final d = details is Map ? details : const {};
    switch (d['reason']) {
      case 'wrong-code':
        final left = d['attemptsLeft'];
        return left is int && left > 0
            ? '${LoginStrings.wrongCode}\n${LoginStrings.attemptsLeft(left)}'
            : LoginStrings.wrongCode;
      case 'locked':
        final m = d['minutesLeft'];
        return LoginStrings.locked(m is int && m > 0 ? m : 15);
      case 'revoked':
        return LoginStrings.revoked;
      case 'inactive':
        return LoginStrings.inactive;
      case 'invalid-input':
        return LoginStrings.wrongCode;
    }
    return switch (code) {
      'unavailable' || 'deadline-exceeded' => LoginStrings.offline,
      _ => LoginStrings.failed,
    };
  }
}

final accessCodeLoginProvider = Provider<AccessCodeLogin>(
  (ref) => FirebaseAccessCodeLogin(ref.watch(functionsProvider), ref.watch(authProvider)),
);
