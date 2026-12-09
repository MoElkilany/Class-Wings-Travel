import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets.dart';
import '../supervisor_providers.dart';

/// Loading / error / no-trip handling for every supervisor tab; [builder]
/// gets the trip once it is there.
class SupervisorTripBody extends ConsumerWidget {
  const SupervisorTripBody({super.key, required this.builder});

  final Widget Function(Trip trip) builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trip = ref.watch(currentTripProvider);
    if (trip.hasValue) {
      final t = trip.requireValue;
      if (t == null) {
        return const MessageView(icon: CupertinoIcons.flag, message: SupervisorModeStrings.noTrip);
      }
      return builder(t);
    }
    if (trip.hasError) {
      return MessageView(
        icon: CupertinoIcons.wifi_exclamationmark,
        message: SupervisorModeStrings.loadFailed,
        actionLabel: GuestStrings.retry,
        onAction: () => ref.invalidate(assignedTripsProvider),
      );
    }
    return const Center(child: CupertinoActivityIndicator(radius: 16));
  }
}

/// A pilgrim's photo in a circle, or their first letter when there is none.
class PilgrimAvatar extends StatelessWidget {
  const PilgrimAvatar({super.key, required this.pilgrim, this.size = 56});

  final Pilgrim pilgrim;
  final double size;

  @override
  Widget build(BuildContext context) {
    final path = pilgrim.photoPath ?? '';
    final initial = pilgrim.fullNameAr.trim().isEmpty ? '؟' : pilgrim.fullNameAr.trim().characters.first;
    final fallback = Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      color: AppColors.primary.withValues(alpha: 0.12),
      child: Text(initial, style: AppTextStyles.title.copyWith(color: AppColors.primary)),
    );
    return ClipOval(
      child: SizedBox(
        width: size,
        height: size,
        child: path.isEmpty
            ? fallback
            : StorageImage(path: path, height: size, width: size, cacheWidth: (size * 3).round()),
      ),
    );
  }
}

/// Attendance state in an icon and a word (never color alone).
class AttendanceChip extends StatelessWidget {
  const AttendanceChip({super.key, required this.status});

  final AttendanceStatus? status;

  @override
  Widget build(BuildContext context) {
    final (icon, label, color) = switch (status) {
      AttendanceStatus.present => (CupertinoIcons.checkmark_circle_fill, SupervisorModeStrings.present, AppColors.success),
      AttendanceStatus.excused => (CupertinoIcons.pause_circle_fill, SupervisorModeStrings.excused, AppColors.warning),
      AttendanceStatus.absent => (CupertinoIcons.xmark_circle_fill, SupervisorModeStrings.absent, AppColors.danger),
      null => (CupertinoIcons.circle, SupervisorModeStrings.notMarked, AppColors.textSecondary),
    };
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: color, size: 24),
        const SizedBox(width: AppDimens.spaceXs),
        Text(label, style: AppTextStyles.body.copyWith(color: color, fontWeight: FontWeight.w600)),
      ],
    );
  }
}

/// Small outlined button with icon + word (row actions: معتذر, call, WhatsApp).
class SmallAction extends StatelessWidget {
  const SmallAction({super.key, required this.label, required this.icon, required this.onPressed, this.color = AppColors.primary});

  final String label;
  final IconData icon;
  final VoidCallback onPressed;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border.all(color: color, width: 1.5),
        borderRadius: BorderRadius.circular(AppDimens.radiusMd),
      ),
      child: CupertinoButton(
        minimumSize: const Size(AppDimens.minTapTarget, AppDimens.minTapTarget),
        padding: const EdgeInsets.symmetric(horizontal: AppDimens.spaceSm),
        onPressed: onPressed,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 22),
            const SizedBox(width: AppDimens.spaceXs),
            Text(label, style: AppTextStyles.body.copyWith(color: color, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}
