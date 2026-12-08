import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';

import '../../../core/widgets/ui.dart';

String roomTypeLabel(RoomType r) => switch (r) {
      RoomType.quad => TripStrings.quad,
      RoomType.triple => TripStrings.triple,
      RoomType.double => TripStrings.double,
    };

String genderLabel(Gender g) => switch (g) {
      Gender.male => PilgrimStrings.male,
      Gender.female => PilgrimStrings.female,
    };

String documentStatusLabel(DocumentStatus s) => switch (s) {
      DocumentStatus.missing => DocumentStrings.statusMissing,
      DocumentStatus.pending => DocumentStrings.statusPending,
      DocumentStatus.accepted => DocumentStrings.statusAccepted,
      DocumentStatus.rejected => DocumentStrings.statusRejected,
    };

class BookingStatusBadge extends StatelessWidget {
  const BookingStatusBadge({super.key, required this.status});
  final BookingStatus status;

  @override
  Widget build(BuildContext context) => switch (status) {
        BookingStatus.active => const StatusBadge(
            icon: CupertinoIcons.check_mark_circled, label: BookingStrings.statusActive, color: AppColors.success),
        BookingStatus.cancelled => const StatusBadge(
            icon: CupertinoIcons.xmark_circle, label: BookingStrings.statusCancelled, color: AppColors.danger),
      };
}

class DocumentStatusBadge extends StatelessWidget {
  const DocumentStatusBadge({super.key, required this.status});
  final DocumentStatus status;

  @override
  Widget build(BuildContext context) {
    final (icon, color) = switch (status) {
      DocumentStatus.missing => (CupertinoIcons.doc, AppColors.danger),
      DocumentStatus.pending => (CupertinoIcons.clock, AppColors.warning),
      DocumentStatus.accepted => (CupertinoIcons.check_mark_circled, AppColors.success),
      DocumentStatus.rejected => (CupertinoIcons.xmark_circle, AppColors.danger),
    };
    return StatusBadge(icon: icon, label: documentStatusLabel(status), color: color);
  }
}

/// Warning shown when the passport ends < 6 months after the trip returns.
class PassportWarning extends StatelessWidget {
  const PassportWarning({super.key, this.compact = false});
  final bool compact;

  @override
  Widget build(BuildContext context) {
    if (compact) {
      return const StatusBadge(
        icon: CupertinoIcons.exclamationmark_triangle,
        label: BookingStrings.passportWarningShort,
        color: AppColors.warning,
      );
    }
    return Container(
      margin: const EdgeInsets.only(bottom: AppDimens.spaceMd),
      padding: const EdgeInsets.all(AppDimens.spaceSm),
      decoration: BoxDecoration(
        color: AppColors.warning.withValues(alpha: 0.08),
        border: Border.all(color: AppColors.warning),
        borderRadius: BorderRadius.circular(AppDimens.radiusMd),
      ),
      child: Row(
        children: [
          const Icon(CupertinoIcons.exclamationmark_triangle, color: AppColors.warning),
          const SizedBox(width: AppDimens.spaceSm),
          Expanded(
            child: Text(
              PilgrimStrings.passportWarning,
              style: AppTextStyles.body.copyWith(color: AppColors.warning, fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
