import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'router.dart';

class MobileApp extends ConsumerWidget {
  const MobileApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ClassWingsCupertinoApp(
      title: AppStrings.mobileAppTitle,
      routerConfig: ref.watch(routerProvider),
    );
  }
}
