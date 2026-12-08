import 'package:class_wings_core/class_wings_core.dart';
import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';

import 'version_policy.dart';

/// Local testing only: `--dart-define=FORCE_UPDATE=required` (or `optional`)
/// pretends Remote Config asks for version 999.0.0, so the update screens can
/// be checked without touching the real project's config. Remote Config has
/// no emulator; the fetch itself always talks to the real project.
const _forceUpdate = String.fromEnvironment('FORCE_UPDATE');

/// In-app defaults (same keys as remoteconfig.template.json): never block or prompt.
const _defaults = <String, Object>{
  'min_version_ios': '0.0.0',
  'min_version_android': '0.0.0',
  'latest_version_ios': '0.0.0',
  'latest_version_android': '0.0.0',
  'update_message_ar': UpdateStrings.defaultMessage,
  'app_store_url': '',
  'play_store_url': '',
};

abstract class UpdateChecker {
  Future<UpdateDecision> check();
}

/// Reads the app version (package_info_plus) and the Remote Config keys of
/// IMPLEMENTATION_PLAN.md section 5, with a short timeout.
class RemoteConfigUpdateChecker implements UpdateChecker {
  @override
  Future<UpdateDecision> check() async {
    try {
      final info = await PackageInfo.fromPlatform();
      final rc = FirebaseRemoteConfig.instance;
      await rc.setConfigSettings(
        RemoteConfigSettings(
          fetchTimeout: const Duration(seconds: 5),
          minimumFetchInterval: kDebugMode ? Duration.zero : const Duration(hours: 1),
        ),
      );
      await rc.setDefaults(_defaults);
      var fresh = true;
      try {
        // Within minimumFetchInterval this answers from the cache, which
        // still counts as fresh; it throws only when a fetch was due and failed.
        await rc.fetchAndActivate().timeout(const Duration(seconds: 6));
      } catch (e) {
        debugPrint('Update check: Remote Config fetch failed ($e), using last values');
        fresh = false;
      }
      final ios = defaultTargetPlatform == TargetPlatform.iOS;
      var min = rc.getString(ios ? 'min_version_ios' : 'min_version_android');
      var latest = rc.getString(ios ? 'latest_version_ios' : 'latest_version_android');
      if (_forceUpdate == 'required') {
        min = latest = '999.0.0';
        fresh = true;
      } else if (_forceUpdate == 'optional') {
        latest = '999.0.0';
      }
      final message = rc.getString('update_message_ar');
      return VersionPolicy.decide(
        info.version,
        VersionConfig(
          minVersion: min,
          latestVersion: latest,
          message: message.isEmpty ? UpdateStrings.defaultMessage : message,
          storeUrl: rc.getString(ios ? 'app_store_url' : 'play_store_url'),
        ),
        fresh: fresh,
      );
    } catch (e) {
      // Never let the update check keep anyone out of the app.
      debugPrint('Update check failed: $e');
      return UpdateDecision.none;
    }
  }
}

final updateCheckerProvider = Provider<UpdateChecker>((_) => RemoteConfigUpdateChecker());

/// Runs once per launch; the splash waits for it (at most ~8 seconds).
final startupProvider = FutureProvider<UpdateDecision>((ref) async {
  return ref
      .watch(updateCheckerProvider)
      .check()
      .timeout(const Duration(seconds: 8), onTimeout: () => UpdateDecision.none);
});

/// Set once the user dismissed the optional prompt this launch.
class UpdatePromptDismissed extends Notifier<bool> {
  @override
  bool build() => false;

  void dismiss() => state = true;
}

final updatePromptDismissedProvider = NotifierProvider<UpdatePromptDismissed, bool>(
  UpdatePromptDismissed.new,
);
