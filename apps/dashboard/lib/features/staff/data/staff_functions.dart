import 'package:class_wings_core/class_wings_core.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';

/// Owner-only callables (functions/src/staff).
class StaffFunctions {
  StaffFunctions(this._functions);
  final FirebaseFunctions _functions;

  Future<String> create({
    required String name,
    required String email,
    required String password,
    required StaffRole role,
  }) async {
    final res = await _functions.httpsCallable('createStaffUser').call<Map<String, dynamic>>({
      'name': name,
      'email': email,
      'password': password,
      'role': role.name,
    });
    return res.data['uid'] as String;
  }

  Future<void> setActive(String uid, {required bool active}) =>
      _functions.httpsCallable('setStaffActive').call<void>({'uid': uid, 'active': active});
}

final staffFunctionsProvider = Provider((ref) => StaffFunctions(ref.watch(functionsProvider)));

final staffListProvider = StreamProvider<List<StaffUser>>(
  (ref) => ref.watch(staffUserRepositoryProvider).watchAll(),
);
