import 'dart:js_interop';
import 'dart:js_interop_unsafe';

import 'package:firebase_core_web/firebase_core_web.dart';

/// Name of the pseudo FlutterFire service that carries the hook.
const _hookServiceName = 'class-wings-auth-emulator';

/// Makes [connect] run inside `Firebase.initializeApp`, in the same JS task
/// in which FlutterFire creates the Auth instance.
///
/// Why: on web, `Firebase.initializeApp` already creates the Auth instance and
/// waits for it to restore the session saved in IndexedDB. Restoring calls
/// `accounts:lookup`, and that first request goes to production. After it,
/// the JS SDK refuses `connectAuthEmulator` (`auth/emulator-config-failed`),
/// and `firebase_auth_web` swallows that error, so a later
/// `useAuthEmulator` silently does nothing. (The plugin's own sessionStorage
/// workaround only runs in debug builds, not in `flutter build web`.)
///
/// FlutterFire calls every registered service's `ensurePluginInitialized`
/// one after another without yielding. Auth's callback creates the Auth
/// instance synchronously and then awaits, so our callback runs before any
/// request is made. Registering under its own name keeps the order safe:
/// if it ran first, `connect` would simply create the Auth instance itself.
void registerAuthEmulatorHook(void Function() connect) {
  // FlutterFire would otherwise try to load a firebase-<name>.js bundle for
  // every registered service.
  final existing = globalContext['flutterfire_ignore_scripts'];
  final ignored = <JSAny?>[
    if (existing != null && existing.isA<JSArray>())
      ...(existing as JSArray<JSAny?>).toDart,
    _hookServiceName.toJS,
  ];
  globalContext['flutterfire_ignore_scripts'] = ignored.toJS;

  FirebaseCoreWeb.registerService(
    _hookServiceName,
    // No await inside: `connect` must run synchronously when called.
    ensurePluginInitialized: (_) async => connect(),
  );
}

/// Throws unless the default Auth instance is connected to the emulator at
/// [host]:[port]. Once connected, it cannot switch back to production, so
/// this guarantees that no credentials leave the machine.
void assertAuthEmulatorAttached(String host, int port) {
  final authModule = globalContext['firebase_auth'];
  // A module namespace has no prototype, so `isA<JSObject>()` (instanceof)
  // would reject it; check typeof instead.
  if (authModule == null || !authModule.typeofEquals('object')) {
    _fail('USE_EMULATORS: Firebase Auth JS SDK is not loaded.');
  }
  final auth = (authModule as JSObject).callMethod<JSObject>('getAuth'.toJS);
  final config = auth['emulatorConfig'];
  String? connectedHost;
  int? connectedPort;
  if (config != null && config.typeofEquals('object')) {
    final c = config as JSObject;
    connectedHost = (c['host'] as JSString?)?.toDart;
    connectedPort = (c['port'] as JSNumber?)?.toDartInt;
  }
  if (connectedHost != host || connectedPort != port) {
    _fail(
      'USE_EMULATORS is set but Firebase Auth is not connected to the Auth '
      'emulator at $host:$port (connected to: '
      '${connectedHost == null ? 'production' : '$connectedHost:$connectedPort'}). '
      'Refusing to start so no credentials are sent to production.',
    );
  }
}

/// Release builds minify error messages away, so log the reason to the
/// browser console before stopping the app.
Never _fail(String message) {
  // ignore: avoid_print
  print(message);
  throw StateError(message);
}
