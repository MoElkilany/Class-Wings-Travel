import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../features/push/push_service.dart';
import '../features/update/update_checker.dart';
import 'router.dart';

class MobileApp extends ConsumerWidget {
  const MobileApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // After the splash: everyone (guests too) joins the offers topic.
    ref.listen(startupProvider, (_, next) {
      if (next.hasValue) ref.read(pushServiceProvider).subscribeToOffers();
    });
    return ClassWingsCupertinoApp(title: AppStrings.mobileAppTitle, routerConfig: ref.watch(routerProvider));
  }
}
