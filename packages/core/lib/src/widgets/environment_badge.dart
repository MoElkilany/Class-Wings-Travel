import 'package:flutter/cupertino.dart';

import '../firebase/firebase_bootstrap.dart';
import '../strings/app_strings.dart';
import '../theme/app_colors.dart';
import '../theme/app_dimens.dart';
import '../theme/app_theme.dart';

/// Shows whether the app talks to the local emulators or real Firebase.
/// Icon + words (never color alone).
class EnvironmentBadge extends StatelessWidget {
  const EnvironmentBadge({super.key, this.emulators});

  /// Overrides [FirebaseBootstrap.connectedToEmulators] (for tests).
  final bool? emulators;

  @override
  Widget build(BuildContext context) {
    final onEmulators = emulators ?? FirebaseBootstrap.connectedToEmulators;
    final color = onEmulators ? AppColors.warning : AppColors.success;
    return Container(
      constraints: const BoxConstraints(minHeight: AppDimens.minTapTarget),
      padding: const EdgeInsets.symmetric(
        horizontal: AppDimens.spaceMd,
        vertical: AppDimens.spaceSm,
      ),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: color),
        borderRadius: BorderRadius.circular(AppDimens.radiusLg),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            onEmulators ? CupertinoIcons.hammer : CupertinoIcons.cloud,
            color: color,
          ),
          const SizedBox(width: AppDimens.spaceSm),
          Text(
            onEmulators
                ? AppStrings.connectedToEmulators
                : AppStrings.connectedToFirebase,
            style: AppTextStyles.body.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}
