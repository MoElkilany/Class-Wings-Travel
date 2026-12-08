/// Web-only plumbing that keeps Firebase Auth on the emulator after a page
/// reload. On other platforms these are no-ops (see the stub).
library;

export 'auth_emulator_hook_stub.dart'
    if (dart.library.js_interop) 'auth_emulator_hook_web.dart';
