import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app/mobile_app.dart';
import 'core/telemetry.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FirebaseBootstrap.init(DefaultFirebaseOptions.currentPlatform);
  await Telemetry.init();
  runApp(const ProviderScope(child: MobileApp()));
}
