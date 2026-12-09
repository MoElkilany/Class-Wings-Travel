import 'package:cached_network_image/cached_network_image.dart';
import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'file_cache.dart';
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
          // One wrapping text, so a long label or value never overflows.
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(text: '$label: ', style: AppTextStyles.secondary),
                  TextSpan(text: value, style: AppTextStyles.body),
                ],
              ),
            ),
          ),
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

/// Image from a Storage path, kept on the device by [FileCache] so it shows
/// offline. [version] changes when a file at the same path is replaced.
class StorageImage extends ConsumerWidget {
  const StorageImage({
    super.key,
    required this.path,
    this.version = '',
    this.height,
    this.width = double.infinity,
    this.fit = BoxFit.cover,
    this.cacheWidth,
  });

  final String path;
  final String version;
  final double? height;
  final double width;
  final BoxFit fit;

  /// Decode at this width (pixels), for thumbnails.
  final int? cacheWidth;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final file = ref.watch(cachedFileProvider((path, version)));
    final h = height ?? 200;
    final broken = SizedBox(
      height: h,
      width: width,
      child: const Center(child: Icon(CupertinoIcons.photo, size: 48, color: AppColors.textSecondary)),
    );
    return file.when(
      loading: () => SizedBox(
        height: h,
        width: width,
        child: const Center(child: CupertinoActivityIndicator()),
      ),
      error: (_, _) => broken,
      data: (f) => Image.file(
        f,
        height: height,
        width: width,
        fit: fit,
        cacheWidth: cacheWidth,
        errorBuilder: (_, _, _) => broken,
      ),
    );
  }
}

/// Full-screen, zoomable photos with swipe between them (album, receipts).
class PhotoViewer extends StatefulWidget {
  const PhotoViewer({super.key, required this.photos, this.initialIndex = 0, this.title});

  /// `(path, version)` of each photo.
  final List<(String, String)> photos;
  final int initialIndex;
  final String? title;

  static Future<void> open(BuildContext context, List<(String, String)> photos, {int index = 0, String? title}) =>
      Navigator.of(context, rootNavigator: true).push(
        CupertinoPageRoute<void>(
          fullscreenDialog: true,
          builder: (_) => PhotoViewer(photos: photos, initialIndex: index, title: title),
        ),
      );

  @override
  State<PhotoViewer> createState() => _PhotoViewerState();
}

class _PhotoViewerState extends State<PhotoViewer> {
  late final _controller = PageController(initialPage: widget.initialIndex);
  late int _index = widget.initialIndex;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final n = widget.photos.length;
    return CupertinoPageScaffold(
      backgroundColor: const Color(0xFF000000),
      navigationBar: CupertinoNavigationBar(
        // Light text on the black viewer; the close button replaces the
        // automatic "cancel" of a full-screen dialog.
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xCC000000),
        border: null,
        middle: Text(
          widget.title ?? (n > 1 ? PilgrimModeStrings.photoOf(_index + 1, n) : ''),
          style: const TextStyle(color: AppColors.surface),
        ),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          minimumSize: const Size(AppDimens.minTapTarget, AppDimens.minTapTarget),
          onPressed: () => Navigator.of(context).pop(),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(CupertinoIcons.xmark_circle_fill, color: AppColors.surface),
              SizedBox(width: AppDimens.spaceXs),
              Text(CommonStrings.close, style: TextStyle(color: AppColors.surface)),
            ],
          ),
        ),
      ),
      child: SafeArea(
        child: PageView.builder(
          controller: _controller,
          itemCount: n,
          onPageChanged: (i) => setState(() => _index = i),
          itemBuilder: (_, i) => InteractiveViewer(
            maxScale: 5,
            child: Center(
              child: StorageImage(
                path: widget.photos[i].$1,
                version: widget.photos[i].$2,
                height: double.infinity,
                fit: BoxFit.contain,
              ),
            ),
          ),
        ),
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

/// Yes/cancel question. True only when the user confirms.
Future<bool> confirmAction(
  BuildContext context,
  String message, {
  String confirmLabel = CommonStrings.confirm,
  bool destructive = false,
}) async {
  final ok = await showCupertinoDialog<bool>(
    context: context,
    builder: (ctx) => CupertinoAlertDialog(
      content: Text(message, style: AppTextStyles.body),
      actions: [
        CupertinoDialogAction(onPressed: () => Navigator.of(ctx).pop(false), child: const Text(CommonStrings.cancel)),
        CupertinoDialogAction(
          isDefaultAction: !destructive,
          isDestructiveAction: destructive,
          onPressed: () => Navigator.of(ctx).pop(true),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );
  return ok == true;
}

/// "سياسة الخصوصية" link (App Store guideline 5.1.1): opens the policy page
/// in the browser. Icon + words, full tap height.
class PrivacyPolicyLink extends ConsumerWidget {
  const PrivacyPolicyLink({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Center(
      child: CupertinoButton(
        minimumSize: const Size(AppDimens.minTapTarget, AppDimens.minTapTarget),
        onPressed: () => ref.read(urlLauncherProvider)(Uri.parse(AppLinks.privacyPolicy)),
        child: const Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(CupertinoIcons.lock_shield, color: AppColors.primary),
            SizedBox(width: AppDimens.spaceSm),
            Text(CommonStrings.privacyPolicy, style: TextStyle(color: AppColors.primary)),
          ],
        ),
      ),
    );
  }
}
