/// Native platforms: `useAuthEmulator` after `Firebase.initializeApp` is
/// enough, so nothing to hook.
void registerAuthEmulatorHook(void Function() connect) {}

/// Native platforms: nothing to check.
void assertAuthEmulatorAttached(String host, int port) {}
