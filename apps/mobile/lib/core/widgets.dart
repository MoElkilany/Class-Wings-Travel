import 'package:cached_network_image/cached_network_image.dart';
import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'providers.dart';

/// Loading / error / data for an [AsyncValue], in big friendly text.
class AsyncBody<T> extends StatelessWidget {
  const AsyncBody({super.key, required this.value, required this.data, required this.onRetry});

  final AsyncValue<T> value;
  final Widget Function(T data) data;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    // Keep showing cached data while a refresh is failing or loading.
    if (value.hasValue) return data(value.requireValue);
    if (value.hasError) {
      return MessageView(
        icon: CupertinoIcons.wifi_exclamationmark,
        message: GuestStrings.loadFailed,
        actionLabel: GuestStrings.retry,
        onAction: onRetry,
      );
    }
    return const Center(child: CupertinoActivityIndicator(radius: 16));
  }
}

/// Centered icon + message (+ optional button): empty and error states.
class MessageView extends StatelessWidget {
  const MessageView({super.key, required this.icon, required this.message, this.actionLabel, this.onAction});

  final IconData icon;
  final String message;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimens.spaceLg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 64, color: AppColors.gold),
            const SizedBox(height: AppDimens.spaceMd),
            Text(message, style: AppTextStyles.body, textAlign: TextAlign.center),
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: AppDimens.spaceLg),
              BigButton(label: actionLabel!, icon: CupertinoIcons.refresh, onPressed: onAction),
            ],
          ],
        ),
      ),
    );
  }
}

/// Full-width button with an icon and words, at least 52pt tall.
class BigButton extends StatelessWidget {
  const BigButton({
    super.key,
    required this.label,
    required this.icon,
    required this.onPressed,
    this.color = AppColors.primary,
    this.filled = true,
    this.busy = false,
  });

  final String label;
  final IconData icon;
  final VoidCallback? onPressed;
  final Color color;
  final bool filled;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final fg = filled ? AppColors.surface : color;
    final child = Row(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (busy) CupertinoActivityIndicator(color: fg) else Icon(icon, color: fg, size: 24),
        const SizedBox(width: AppDimens.spaceSm),
        Flexible(
          child: Text(
            label,
            style: AppTextStyles.button.copyWith(color: fg),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
    final button = CupertinoButton(
      minimumSize: const Size(AppDimens.minTapTarget, 56),
      padding: const EdgeInsets.symmetric(horizontal: AppDimens.spaceMd, vertical: AppDimens.spaceSm),
      color: filled ? color : null,
      disabledColor: filled ? color.withValues(alpha: 0.5) : const Color(0x00000000),
      borderRadius: BorderRadius.circular(AppDimens.radiusMd),
      onPressed: busy ? null : onPressed,
      child: child,
    );
    return SizedBox(
      width: double.infinity,
      child: filled
          ? button
          : DecoratedBox(
              decoration: BoxDecoration(
                border: Border.all(color: color, width: 1.5),
                borderRadius: BorderRadius.circular(AppDimens.radiusMd),
              ),
              child: button,
            ),
    );
  }
}

/// White rounded card.
class InfoCard extends StatelessWidget {
  const InfoCard({super.key, required this.child, this.padding});

  final Widget child;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: padding ?? const EdgeInsets.all(AppDimens.spaceMd),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimens.radiusLg),
        border: Border.all(color: AppColors.gold.withValues(alpha: 0.25)),
      ),
      child: child,
    );
  }
}

/// Section heading with a gold icon.
class SectionTitle extends StatelessWidget {
  const SectionTitle({super.key, required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: AppDimens.spaceLg, bottom: AppDimens.spaceSm),
      child: Row(
        children: [
          Icon(icon, color: AppColors.gold, size: 26),
          const SizedBox(width: AppDimens.spaceSm),
          Expanded(child: Text(title, style: AppTextStyles.title)),
        ],
      ),
    );
  }
}

/// Label on the right, value on the left (RTL), large text.
class InfoRow extends StatelessWidget {
  const InfoRow({super.key, required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDimens.spaceXs),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.gold, size: 22),
          const SizedBox(width: AppDimens.spaceSm),
          Text('$label: ', style: AppTextStyles.secondary),
          Expanded(child: Text(value, style: AppTextStyles.body)),
        ],
      ),
    );
  }
}

/// Image from a full URL, cached on disk; a branded placeholder otherwise.
class CoverImage extends StatelessWidget {
  const CoverImage({super.key, required this.url, this.height = 180, this.icon});

  final String? url;
  final double height;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final placeholder = Container(
      height: height,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primaryDark, AppColors.primary],
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
        ),
      ),
      child: Icon(icon ?? CupertinoIcons.airplane, size: 56, color: AppColors.gold),
    );
    final u = url;
    if (u == null || u.isEmpty) return placeholder;
    return CachedNetworkImage(
      imageUrl: u,
      height: height,
      width: double.infinity,
      fit: BoxFit.cover,
      placeholder: (_, _) => placeholder,
      errorWidget: (_, _, _) => placeholder,
    );
  }
}

/// Image from a Storage path (guides, offers), resolved to a download URL.
/// The path is the cache key, so files (never overwritten) stay cached.
class StorageImage extends ConsumerWidget {
  const StorageImage({super.key, required this.path, this.height, this.fit = BoxFit.cover});

  final String path;
  final double? height;
  final BoxFit fit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final url = ref.watch(storageUrlProvider(path));
    final box = SizedBox(
      height: height ?? 200,
      width: double.infinity,
      child: const Center(child: CupertinoActivityIndicator()),
    );
    return url.when(
      loading: () => box,
      error: (_, _) => SizedBox(
        height: height ?? 200,
        child: const Center(child: Icon(CupertinoIcons.photo, size: 48, color: AppColors.textSecondary)),
      ),
      data: (u) => CachedNetworkImage(
        imageUrl: u,
        cacheKey: path,
        height: height,
        width: double.infinity,
        fit: fit,
        placeholder: (_, _) => box,
        errorWidget: (_, _, _) => const Icon(CupertinoIcons.photo, size: 48),
      ),
    );
  }
}

/// Simple OK alert.
Future<void> showMessage(BuildContext context, String message) => showCupertinoDialog<void>(
  context: context,
  builder: (ctx) => CupertinoAlertDialog(
    content: Text(message, style: AppTextStyles.body),
    actions: [
      CupertinoDialogAction(
        isDefaultAction: true,
        onPressed: () => Navigator.of(ctx).pop(),
        child: const Text(CommonStrings.close),
      ),
    ],
  ),
);
