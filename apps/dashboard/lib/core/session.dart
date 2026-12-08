import 'package:class_wings_core/class_wings_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'providers.dart';

/// The signed-in dashboard user and what their role allows.
/// The UI uses this only to hide things — security rules are the real check.
class StaffSession {
  const StaffSession({required this.uid, required this.email, required this.role, this.name});

  final String uid;
  final String email;
  final String? name;
  final StaffRole role;

  bool get isOwner => role == StaffRole.owner;
  bool get canEditTrips => role == StaffRole.owner || role == StaffRole.sales;
  bool get canManageSupervisors => role == StaffRole.owner || role == StaffRole.sales;
  bool get canEditBookings => role == StaffRole.owner || role == StaffRole.sales;
  bool get canManageStaff => role == StaffRole.owner;
  bool get canReviewPayments => role == StaffRole.owner || role == StaffRole.accountant;
  bool get canDeletePayments => role == StaffRole.owner;
  bool get canSeeFinance => role == StaffRole.owner || role == StaffRole.accountant;
  /// Guide items and offers (accountant sees them read-only).
  bool get canManageContent => role == StaffRole.owner || role == StaffRole.sales;
  /// `settings/app` (everyone else sees it read-only).
  bool get canEditSettings => role == StaffRole.owner;
}

/// Auth state, re-emitting when the ID token (and so the claims) changes.
final authUserProvider = StreamProvider<User?>(
  (ref) => ref.watch(authProvider).idTokenChanges(),
);

/// null = signed out, or signed in without a staff role.
final sessionProvider = FutureProvider<StaffSession?>((ref) async {
  final user = ref.watch(authUserProvider).value;
  if (user == null) return null;
  final token = await user.getIdTokenResult();
  final role = switch (token.claims?['role']) {
    'owner' => StaffRole.owner,
    'accountant' => StaffRole.accountant,
    'sales' => StaffRole.sales,
    _ => null,
  };
  if (role == null) return null;
  return StaffSession(uid: user.uid, email: user.email ?? '', name: user.displayName, role: role);
});

String roleLabel(StaffRole role) => switch (role) {
      StaffRole.owner => RoleStrings.owner,
      StaffRole.accountant => RoleStrings.accountant,
      StaffRole.sales => RoleStrings.sales,
    };
