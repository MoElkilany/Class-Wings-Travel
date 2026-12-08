import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';

/// M0 placeholder: proves Arabic RTL, Cupertino and Cairo work end to end.
/// Replaced by the guest home in M6.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text(AppStrings.companyNameShort),
      ),
      child: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppDimens.spaceLg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  CupertinoIcons.airplane,
                  size: 72,
                  color: AppColors.gold,
                ),
                const SizedBox(height: AppDimens.spaceLg),
                Text(
                  AppStrings.welcome,
                  style: AppTextStyles.title,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppDimens.spaceSm),
                Text(
                  AppStrings.welcomeSubtitle,
                  style: AppTextStyles.secondary,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppDimens.spaceXl),
                const EnvironmentBadge(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
