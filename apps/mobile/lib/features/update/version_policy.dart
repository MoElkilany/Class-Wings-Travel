import 'package:flutter/foundation.dart';

enum UpdateLevel { none, optional, required }

/// Remote Config values for this platform (IMPLEMENTATION_PLAN.md section 5).
@immutable
class VersionConfig {
  const VersionConfig({
    required this.minVersion,
    required this.latestVersion,
    required this.message,
    required this.storeUrl,
  });

  final String minVersion;
  final String latestVersion;
  final String message;
  final String storeUrl;
}

/// What the app should do at launch.
@immutable
class UpdateDecision {
  const UpdateDecision({
    required this.level,
    this.message = '',
    this.storeUrl = '',
    this.currentVersion = '',
  });

  static const none = UpdateDecision(level: UpdateLevel.none);

  final UpdateLevel level;
  final String message;
  final String storeUrl;
  final String currentVersion;
}

abstract final class VersionPolicy {
  /// Compares dotted versions (`1.2.10` > `1.2.9`); a build suffix
  /// (`+3`, `-beta`) is ignored and missing parts count as 0.
  static int compare(String a, String b) {
    List<int> parts(String v) =>
        v.trim().split(RegExp(r'[+\-]')).first.split('.').map((p) => int.tryParse(p) ?? 0).toList();
    final x = parts(a), y = parts(b);
    for (var i = 0; i < 3; i++) {
      final d = (i < x.length ? x[i] : 0) - (i < y.length ? y[i] : 0);
      if (d != 0) return d.sign;
    }
    return 0;
  }

  /// Below `min` → blocking screen; below `latest` → dismissible prompt.
  /// When the config could not be fetched now ([fresh] false), the values are
  /// the last fetched ones and a block becomes a prompt: a pilgrim offline in
  /// Saudi Arabia must never be locked out of the app.
  static UpdateDecision decide(String current, VersionConfig config, {required bool fresh}) {
    var level = UpdateLevel.none;
    if (compare(current, config.minVersion) < 0) {
      level = fresh ? UpdateLevel.required : UpdateLevel.optional;
    } else if (compare(current, config.latestVersion) < 0) {
      level = UpdateLevel.optional;
    }
    return UpdateDecision(
      level: level,
      message: config.message,
      storeUrl: config.storeUrl,
      currentVersion: current,
    );
  }
}
