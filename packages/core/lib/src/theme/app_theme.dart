import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_dimens.dart';

/// Cairo is bundled in this package, so text works offline.
abstract final class AppFonts {
  static const family = 'Cairo';
  static const package = 'class_wings_core';
}

abstract final class AppTextStyles {
  static const body = TextStyle(
    fontFamily: AppFonts.family,
    package: AppFonts.package,
    fontSize: AppDimens.bodyFontSize,
    fontWeight: FontWeight.w400,
    color: AppColors.textPrimary,
    height: 1.5,
  );

  static final secondary = body.copyWith(color: AppColors.textSecondary);

  static final title = body.copyWith(
    fontSize: 22,
    fontWeight: FontWeight.w700,
    color: AppColors.primary,
  );

  static final largeTitle = body.copyWith(
    fontSize: 32,
    fontWeight: FontWeight.w700,
    color: AppColors.primaryDark,
  );

  static final button = body.copyWith(
    fontSize: 18,
    fontWeight: FontWeight.w600,
  );

  static final navTitle = body.copyWith(
    fontSize: 18,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary,
  );

  static final tabLabel = body.copyWith(fontSize: 12, fontWeight: FontWeight.w600);
}

/// Light mode only in v1.
abstract final class AppTheme {
  static final cupertino = CupertinoThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.primary,
    primaryContrastingColor: AppColors.surface,
    scaffoldBackgroundColor: AppColors.background,
    barBackgroundColor: AppColors.surface,
    textTheme: CupertinoTextThemeData(
      primaryColor: AppColors.primary,
      textStyle: AppTextStyles.body,
      actionTextStyle: AppTextStyles.button.copyWith(color: AppColors.primary),
      actionSmallTextStyle: AppTextStyles.body.copyWith(color: AppColors.primary),
      tabLabelTextStyle: AppTextStyles.tabLabel,
      navTitleTextStyle: AppTextStyles.navTitle,
      navLargeTitleTextStyle: AppTextStyles.largeTitle,
      navActionTextStyle: AppTextStyles.body.copyWith(color: AppColors.primary),
    ),
  );

  /// Used only by the few Material widgets we need (e.g. dashboard data tables),
  /// so they match the Cupertino look.
  static final material = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    fontFamily: 'packages/${AppFonts.package}/${AppFonts.family}',
    scaffoldBackgroundColor: AppColors.background,
    colorScheme: ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      primary: AppColors.primary,
      secondary: AppColors.gold,
      surface: AppColors.surface,
      error: AppColors.danger,
      brightness: Brightness.light,
    ),
  );
}
