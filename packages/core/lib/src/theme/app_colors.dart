import 'package:flutter/widgets.dart';

/// Brand color tokens taken from the Class Wings logo (see CLAUDE.md).
abstract final class AppColors {
  /// Buttons, active tab, titles.
  static const primary = Color(0xFF4B1C71);

  /// Headers, splash, certificate background.
  static const primaryDark = Color(0xFF2E1A4F);

  /// Icons, countdown, accents, borders. Not for small text.
  static const gold = Color(0xFFB8874A);

  /// Gold-colored small text on light backgrounds.
  static const goldText = Color(0xFF8A6230);

  static const background = Color(0xFFFAF8F5);
  static const surface = Color(0xFFFFFFFF);
  static const textPrimary = Color(0xFF1F1A24);
  static const textSecondary = Color(0xFF5C5566);

  /// Accepted / present / approved.
  static const success = Color(0xFF1E7B4F);

  /// Pending review / excused.
  static const warning = Color(0xFFB26A00);

  /// Missing / rejected / absent / emergency.
  static const danger = Color(0xFFB3261E);
}
