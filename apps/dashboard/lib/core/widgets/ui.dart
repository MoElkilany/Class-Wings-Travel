import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';

/// White rounded card with an optional title row.
class SectionCard extends StatelessWidget {
  const SectionCard({super.key, this.title, required this.child, this.trailing});

  final String? title;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppDimens.spaceLg),
      padding: const EdgeInsets.all(AppDimens.spaceLg),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimens.radiusLg),
        border: Border.all(color: const Color(0xFFECE7F0)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (title != null)
            Padding(
              padding: const EdgeInsets.only(bottom: AppDimens.spaceMd),
              child: Row(
                children: [
                  Expanded(child: Text(title!, style: AppTextStyles.title.copyWith(fontSize: 20))),
                  ?trailing,
                ],
              ),
            ),
          child,
        ],
      ),
    );
  }
}

/// Status shown with icon + word + color (never color alone).
class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.icon, required this.label, required this.color});

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(AppDimens.radiusLg),
        border: Border.all(color: color.withValues(alpha: 0.6)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Text(label, style: AppTextStyles.body.copyWith(fontSize: 15, color: color, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

enum ButtonKind { primary, secondary, destructive }

/// Icon + word button, at least 48pt tall.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.kind = ButtonKind.primary,
    this.busy = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final ButtonKind kind;
  final bool busy;

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = switch (kind) {
      ButtonKind.primary => (AppColors.primary, AppColors.surface),
      ButtonKind.secondary => (AppColors.surface, AppColors.primary),
      ButtonKind.destructive => (AppColors.surface, AppColors.danger),
    };
    final enabled = onPressed != null && !busy;
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: AppDimens.minTapTarget),
      child: CupertinoButton(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        color: kind == ButtonKind.primary ? bg : null,
        disabledColor: const Color(0xFFB9B2C2),
        borderRadius: BorderRadius.circular(AppDimens.radiusMd),
        onPressed: enabled ? onPressed : null,
        child: Container(
          decoration: kind == ButtonKind.primary
              ? null
              : BoxDecoration(border: Border.all(color: fg.withValues(alpha: enabled ? 1 : 0.4)), borderRadius: BorderRadius.circular(AppDimens.radiusMd)),
          padding: kind == ButtonKind.primary ? null : const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (busy)
                CupertinoActivityIndicator(color: fg)
              else if (icon != null)
                Icon(icon, color: fg, size: 20),
              if (busy || icon != null) const SizedBox(width: AppDimens.spaceSm),
              Text(label, style: AppTextStyles.button.copyWith(color: fg)),
            ],
          ),
        ),
      ),
    );
  }
}

/// Page header: title + actions, used at the top of every screen.
class PageHeader extends StatelessWidget {
  const PageHeader({super.key, required this.title, this.actions = const [], this.leading});

  final String title;
  final List<Widget> actions;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimens.spaceLg),
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        runSpacing: AppDimens.spaceSm,
        spacing: AppDimens.spaceMd,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (leading != null) ...[leading!, const SizedBox(width: AppDimens.spaceSm)],
              Text(title, style: AppTextStyles.largeTitle.copyWith(fontSize: 28)),
            ],
          ),
          Wrap(spacing: AppDimens.spaceSm, runSpacing: AppDimens.spaceSm, children: actions),
        ],
      ),
    );
  }
}

/// Centered loading / error / empty states.
class CenteredMessage extends StatelessWidget {
  const CenteredMessage({super.key, required this.message, this.icon, this.isError = false});

  const CenteredMessage.loading({super.key})
      : message = CommonStrings.loading,
        icon = null,
        isError = false;

  final String message;
  final IconData? icon;
  final bool isError;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppDimens.spaceXl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon == null && !isError)
              const CupertinoActivityIndicator(radius: 14)
            else
              Icon(isError ? CupertinoIcons.exclamationmark_triangle : icon,
                  size: 40, color: isError ? AppColors.danger : AppColors.gold),
            const SizedBox(height: AppDimens.spaceMd),
            Text(message, style: AppTextStyles.secondary, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

Future<bool> confirmDialog(BuildContext context, String message, {bool destructive = false}) async {
  final ok = await showCupertinoDialog<bool>(
    context: context,
    builder: (ctx) => CupertinoAlertDialog(
      content: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Text(message, style: AppTextStyles.body),
      ),
      actions: [
        CupertinoDialogAction(
          onPressed: () => Navigator.pop(ctx, false),
          child: const Text(CommonStrings.cancel),
        ),
        CupertinoDialogAction(
          isDestructiveAction: destructive,
          isDefaultAction: !destructive,
          onPressed: () => Navigator.pop(ctx, true),
          child: const Text(CommonStrings.confirm),
        ),
      ],
    ),
  );
  return ok ?? false;
}

Future<void> showMessage(BuildContext context, String message, {bool error = false}) {
  return showCupertinoDialog<void>(
    context: context,
    builder: (ctx) => CupertinoAlertDialog(
      title: Icon(
        error ? CupertinoIcons.exclamationmark_triangle : CupertinoIcons.check_mark_circled,
        color: error ? AppColors.danger : AppColors.success,
        size: 32,
      ),
      content: Text(message, style: AppTextStyles.body),
      actions: [
        CupertinoDialogAction(
          isDefaultAction: true,
          onPressed: () => Navigator.pop(ctx),
          child: const Text(CommonStrings.close),
        ),
      ],
    ),
  );
}
