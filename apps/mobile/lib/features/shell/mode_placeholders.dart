import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/session.dart';
import '../../core/widgets.dart';
import '../auth/access_code_login.dart';

/// Stand-in for a pilgrim (M7) or supervisor (M8) tab.
class ModePlaceholderScreen extends ConsumerWidget {
  const ModePlaceholderScreen({super.key, required this.title, required this.icon});

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionProvider).value ?? MobileSession.guest;
    final welcome = session.role == MobileRole.supervisor
        ? ModeStrings.supervisorWelcome
        : ModeStrings.pilgrimWelcome;
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(middle: Text(title)),
      child: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppDimens.spaceLg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon, size: 72, color: AppColors.gold),
                const SizedBox(height: AppDimens.spaceMd),
                Text(welcome, style: AppTextStyles.title, textAlign: TextAlign.center),
                const SizedBox(height: AppDimens.spaceSm),
                Text(ModeStrings.comingSoon, style: AppTextStyles.secondary, textAlign: TextAlign.center),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// حسابي placeholder: the logout button (the rest arrives in M7/M8).
class AccountPlaceholderScreen extends ConsumerWidget {
  const AccountPlaceholderScreen({super.key});

  Future<void> _logout(BuildContext context, WidgetRef ref) async {
    final ok = await showCupertinoDialog<bool>(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        content: Text(LoginStrings.confirmLogout, style: AppTextStyles.body),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text(CommonStrings.cancel),
          ),
          CupertinoDialogAction(
            isDestructiveAction: true,
            onPressed: () => Navigator.of(ctx).pop(true),
            child: const Text(LoginStrings.logout),
          ),
        ],
      ),
    );
    if (ok == true) await ref.read(accessCodeLoginProvider).signOut();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text(MobileTabStrings.account)),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppDimens.spaceLg),
          children: [
            const Icon(CupertinoIcons.person_crop_circle_fill, size: 72, color: AppColors.gold),
            const SizedBox(height: AppDimens.spaceMd),
            Text(ModeStrings.comingSoon, style: AppTextStyles.secondary, textAlign: TextAlign.center),
            const SizedBox(height: AppDimens.spaceXl),
            BigButton(
              label: LoginStrings.logout,
              icon: CupertinoIcons.square_arrow_right,
              filled: false,
              onPressed: () => _logout(context, ref),
            ),
            const SizedBox(height: AppDimens.spaceLg),
            const Center(child: EnvironmentBadge()),
          ],
        ),
      ),
    );
  }
}
