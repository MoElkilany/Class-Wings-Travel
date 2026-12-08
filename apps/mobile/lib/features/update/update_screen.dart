import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers.dart';
import '../../core/widgets.dart';
import 'update_checker.dart';
import 'version_policy.dart';

/// Blocking screen: the installed version is below `min_version_*`.
/// There is no way past it except updating from the store.
class UpdateScreen extends ConsumerWidget {
  const UpdateScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final d = ref.watch(startupProvider).value ?? UpdateDecision.none;
    return PopScope(
      canPop: false,
      child: CupertinoPageScaffold(
        backgroundColor: AppColors.primaryDark,
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppDimens.spaceLg),
              child: InfoCard(
                padding: const EdgeInsets.all(AppDimens.spaceLg),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(CupertinoIcons.arrow_down_circle_fill, size: 80, color: AppColors.gold),
                    const SizedBox(height: AppDimens.spaceMd),
                    Text(UpdateStrings.title, style: AppTextStyles.largeTitle, textAlign: TextAlign.center),
                    const SizedBox(height: AppDimens.spaceMd),
                    Text(
                      d.message.isEmpty ? UpdateStrings.defaultMessage : d.message,
                      style: AppTextStyles.body,
                      textAlign: TextAlign.center,
                    ),
                    if (d.currentVersion.isNotEmpty) ...[
                      const SizedBox(height: AppDimens.spaceSm),
                      Text(
                        '${UpdateStrings.currentVersion}: ${d.currentVersion}',
                        style: AppTextStyles.secondary,
                      ),
                    ],
                    const SizedBox(height: AppDimens.spaceLg),
                    if (d.storeUrl.isEmpty)
                      Text(UpdateStrings.storeMissing, style: AppTextStyles.body, textAlign: TextAlign.center)
                    else
                      BigButton(
                        label: UpdateStrings.update,
                        icon: CupertinoIcons.arrow_down_to_line,
                        onPressed: () => openStore(context, ref, d.storeUrl),
                      ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Future<void> openStore(BuildContext context, WidgetRef ref, String url) async {
  final uri = Uri.tryParse(url);
  final ok = uri != null && await ref.read(urlLauncherProvider)(uri);
  if (!ok && context.mounted) await showMessage(context, UpdateStrings.storeMissing);
}

/// Shows the dismissible "new version" prompt once per launch over [child]
/// when the installed version is below `latest_version_*`.
class UpdatePromptGate extends ConsumerStatefulWidget {
  const UpdatePromptGate({super.key, required this.child});

  final Widget child;

  @override
  ConsumerState<UpdatePromptGate> createState() => _UpdatePromptGateState();
}

class _UpdatePromptGateState extends ConsumerState<UpdatePromptGate> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _maybePrompt());
  }

  Future<void> _maybePrompt() async {
    final d = ref.read(startupProvider).value;
    if (!mounted || d == null || d.level != UpdateLevel.optional) return;
    if (ref.read(updatePromptDismissedProvider)) return;
    ref.read(updatePromptDismissedProvider.notifier).dismiss();
    final update = await showCupertinoDialog<bool>(
      context: context,
      builder: (ctx) => CupertinoAlertDialog(
        title: Text(UpdateStrings.optionalTitle, style: AppTextStyles.navTitle),
        content: Text(d.message, style: AppTextStyles.body),
        actions: [
          CupertinoDialogAction(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: const Text(UpdateStrings.later),
          ),
          if (d.storeUrl.isNotEmpty)
            CupertinoDialogAction(
              isDefaultAction: true,
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text(UpdateStrings.update),
            ),
        ],
      ),
    );
    if (update == true && mounted) await openStore(context, ref, d.storeUrl);
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
