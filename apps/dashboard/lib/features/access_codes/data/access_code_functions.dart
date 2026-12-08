import 'package:class_wings_core/class_wings_core.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';

/// Plain code returned once by `issueAccessCode`.
class IssuedCode {
  const IssuedCode({required this.code, required this.phone});
  final String code;
  final String phone;
}

/// Sales/owner callables (functions/src/access).
class AccessCodeFunctions {
  AccessCodeFunctions(this._functions);
  final FirebaseFunctions _functions;

  /// Throws [FirebaseFunctionsException] `already-exists` when the phone has
  /// a live code for another subject; retry with [replace] to move it.
  Future<IssuedCode> issue(AccessSubjectType type, String subjectId, {bool replace = false}) async {
    final res = await _functions.httpsCallable('issueAccessCode').call<Map<String, dynamic>>({
      'subjectType': type.name,
      'subjectId': subjectId,
      if (replace) 'replace': true,
    });
    return IssuedCode(code: res.data['code'] as String, phone: res.data['phone'] as String);
  }

  Future<void> revoke(AccessSubjectType type, String subjectId) => _functions
      .httpsCallable('revokeAccessCode')
      .call<void>({'subjectType': type.name, 'subjectId': subjectId});
}

final accessCodeFunctionsProvider =
    Provider((ref) => AccessCodeFunctions(ref.watch(functionsProvider)));

final accessCodeStatusProvider =
    StreamProvider.family<AccessCodeStatus?, (AccessSubjectType, String)>(
  (ref, key) => ref.watch(accessCodeStatusRepositoryProvider).watchFor(key.$1, key.$2),
);
