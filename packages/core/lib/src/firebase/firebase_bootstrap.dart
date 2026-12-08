import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';

import 'auth_emulator_hook/auth_emulator_hook.dart';

/// Region used for every Cloud Function (see CLAUDE.md).
const functionsRegion = 'europe-west1';

/// Run with `--dart-define=USE_EMULATORS=true` to talk to the local
/// Firebase Emulator Suite instead of the real project.
const useFirebaseEmulators = bool.fromEnvironment('USE_EMULATORS');

/// Host of the machine running the emulators. Defaults to `localhost`;
/// the Android emulator needs `10.0.2.2`, a real phone needs your LAN IP:
/// `--dart-define=EMULATOR_HOST=192.168.1.10`.
const _emulatorHostOverride = String.fromEnvironment('EMULATOR_HOST');

/// Ports — keep in sync with `firebase.json`. A second emulator suite (e.g.
/// another git worktree) can run on shifted ports with
/// `--dart-define=EMULATOR_PORT_OFFSET=20` (see scripts/emulators.sh).
abstract final class EmulatorPorts {
  static const offset = int.fromEnvironment('EMULATOR_PORT_OFFSET');
  static const auth = 9099 + offset;
  static const firestore = 8080 + offset;
  static const storage = 9199 + offset;
  static const functions = 5001 + offset;
}

abstract final class FirebaseBootstrap {
  static bool _connectedToEmulators = false;

  /// True after [init] connected the SDKs to the local emulators.
  static bool get connectedToEmulators => _connectedToEmulators;

  /// Initializes Firebase and, when [useEmulators] is true, points every SDK
  /// at the Emulator Suite. Call once in `main()` before `runApp`.
  static Future<void> init(
    FirebaseOptions options, {
    bool useEmulators = useFirebaseEmulators,
  }) async {
    if (useEmulators) {
      // Web: Auth must be connected while `initializeApp` creates it, before
      // it restores a saved session (see registerAuthEmulatorHook).
      registerAuthEmulatorHook(_connectAuthEmulator);
    }

    await Firebase.initializeApp(options: options);

    // Offline-first: pilgrims use the app in Saudi Arabia without internet.
    FirebaseFirestore.instance.settings = const Settings(
      persistenceEnabled: true,
      cacheSizeBytes: Settings.CACHE_SIZE_UNLIMITED,
    );

    if (useEmulators) {
      await _connectEmulators();
    }
  }

  static String get emulatorHost {
    if (_emulatorHostOverride.isNotEmpty) return _emulatorHostOverride;
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
      return '10.0.2.2';
    }
    return 'localhost';
  }

  static Future<void> _connectEmulators() async {
    if (_connectedToEmulators) return;
    final host = emulatorHost;
    // No-op on web when the hook already connected Auth.
    await _connectAuthEmulator();
    // Fail loudly rather than fall back to production silently.
    assertAuthEmulatorAttached(host, EmulatorPorts.auth);
    FirebaseFirestore.instance.useFirestoreEmulator(host, EmulatorPorts.firestore);
    await FirebaseStorage.instance.useStorageEmulator(host, EmulatorPorts.storage);
    FirebaseFunctions.instanceFor(region: functionsRegion)
        .useFunctionsEmulator(host, EmulatorPorts.functions);
    _connectedToEmulators = true;
  }

  static Future<void> _connectAuthEmulator() =>
      FirebaseAuth.instance.useAuthEmulator(emulatorHost, EmulatorPorts.auth);
}
