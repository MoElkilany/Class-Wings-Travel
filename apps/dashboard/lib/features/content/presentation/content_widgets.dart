import 'dart:typed_data';

import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';
import '../../../core/widgets/form_fields.dart';

/// Published / draft, with icon + word.
class PublishBadge extends StatelessWidget {
  const PublishBadge({super.key, required this.published});
  final bool published;

  @override
  Widget build(BuildContext context) {
    return _Badge(
      icon: published ? CupertinoIcons.eye : CupertinoIcons.eye_slash,
      label: published ? ContentStrings.published : ContentStrings.draft,
      color: published ? AppColors.success : AppColors.textSecondary,
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge({required this.icon, required this.label, required this.color});
  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 6),
        Flexible(
          child: Text(label,
              style: AppTextStyles.body.copyWith(fontSize: 15, color: color, fontWeight: FontWeight.w600)),
        ),
      ],
    );
  }
}

/// Publish switch with its explanation.
class PublishField extends StatelessWidget {
  const PublishField({super.key, required this.value, required this.onChanged, this.enabled = true, this.error});

  final bool value;
  final ValueChanged<bool> onChanged;
  final bool enabled;
  final String? error;

  @override
  Widget build(BuildContext context) {
    return FieldShell(
      label: ContentStrings.publishLabel,
      error: error,
      child: Row(
        children: [
          CupertinoSwitch(
            value: value,
            activeTrackColor: AppColors.success,
            onChanged: enabled ? onChanged : null,
          ),
          const SizedBox(width: AppDimens.spaceMd),
          Expanded(child: PublishBadge(published: value)),
        ],
      ),
    );
  }
}

/// Image stored in Firebase Storage, shown from its path.
class StorageImage extends ConsumerWidget {
  const StorageImage({super.key, required this.path, this.width, this.height, this.fit = BoxFit.cover});

  final String path;
  final double? width;
  final double? height;
  final BoxFit fit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final placeholder = SizedBox(
      width: width,
      height: height,
      child: const ColoredBox(
        color: AppColors.background,
        child: Center(child: Icon(CupertinoIcons.photo, color: AppColors.gold)),
      ),
    );
    return ref.watch(storageUrlProvider(path)).when(
          loading: () => placeholder,
          error: (_, _) => placeholder,
          data: (url) => Image.network(
            url,
            width: width,
            height: height,
            fit: fit,
            errorBuilder: (_, _, _) => placeholder,
          ),
        );
  }
}

/// Thumbnail of either a freshly picked file (bytes) or a stored path.
class ContentThumb extends StatelessWidget {
  const ContentThumb({super.key, this.bytes, this.path, this.size = 96});

  final Uint8List? bytes;
  final String? path;
  final double size;

  @override
  Widget build(BuildContext context) {
    final Widget child;
    if (bytes != null) {
      child = Image.memory(
        bytes!,
        width: size,
        height: size,
        fit: BoxFit.cover,
      );
    } else if (path != null) {
      child = StorageImage(path: path!, width: size, height: size);
    } else {
      child = SizedBox(
        width: size,
        height: size,
        child: const ColoredBox(
          color: AppColors.background,
          child: Center(child: Icon(CupertinoIcons.photo, color: AppColors.gold, size: 32)),
        ),
      );
    }
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppDimens.radiusMd),
        border: Border.all(color: AppColors.gold.withValues(alpha: 0.6)),
      ),
      child: child,
    );
  }
}
