import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../theme/app_theme.dart';

/// The single Arabic locale used across both apps.
const appLocale = Locale('ar');

const appLocalizationsDelegates = <LocalizationsDelegate<Object>>[
  GlobalCupertinoLocalizations.delegate,
  GlobalMaterialLocalizations.delegate,
  GlobalWidgetsLocalizations.delegate,
];

/// Shared [CupertinoApp] setup: Arabic, RTL, Cairo, brand theme, light only.
///
/// Both apps use this so locale/theme config never drifts between them.
class ClassWingsCupertinoApp extends StatelessWidget {
  const ClassWingsCupertinoApp({
    super.key,
    required this.title,
    required this.routerConfig,
  });

  final String title;
  final RouterConfig<Object> routerConfig;

  @override
  Widget build(BuildContext context) {
    return CupertinoApp.router(
      title: title,
      debugShowCheckedModeBanner: false,
      locale: appLocale,
      supportedLocales: const [appLocale],
      localizationsDelegates: appLocalizationsDelegates,
      theme: AppTheme.cupertino,
      routerConfig: routerConfig,
      // Material widgets (used sparingly) still need a Material theme and
      // ancestor; RTL comes from the Arabic locale.
      builder: (context, child) => Theme(
        data: AppTheme.material,
        child: Material(
          type: MaterialType.transparency,
          child: child ?? const SizedBox.shrink(),
        ),
      ),
    );
  }
}
