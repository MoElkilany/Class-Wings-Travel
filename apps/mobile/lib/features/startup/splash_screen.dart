import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';

/// Shown while the update check and the saved session load; the router moves
/// on by itself when both are ready.
class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColors.primaryDark,
      child: SafeArea(
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(CupertinoIcons.airplane, size: 88, color: AppColors.gold),
              const SizedBox(height: AppDimens.spaceLg),
              Text(
                AppStrings.companyName,
                style: AppTextStyles.largeTitle.copyWith(color: AppColors.surface),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppDimens.spaceSm),
              Text(
                AppStrings.welcomeSubtitle,
                style: AppTextStyles.body.copyWith(color: AppColors.surface),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppDimens.spaceXl),
              const CupertinoActivityIndicator(radius: 16, color: AppColors.gold),
            ],
          ),
        ),
      ),
    );
  }
}
