import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';

/// M0 placeholder: proves Arabic RTL, Cupertino and Cairo work on the web.
/// Replaced by login + side navigation in M2.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text(AppStrings.dashboardTitle),
      ),
      child: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Padding(
              padding: const EdgeInsets.all(AppDimens.spaceLg),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    CupertinoIcons.square_grid_2x2,
                    size: 64,
                    color: AppColors.gold,
                  ),
                  const SizedBox(height: AppDimens.spaceLg),
                  Text(
                    AppStrings.dashboardWelcome,
                    style: AppTextStyles.title,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppDimens.spaceSm),
                  Text(
                    AppStrings.dashboardWelcomeSubtitle,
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
      ),
    );
  }
}
