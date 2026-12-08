import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';

import '../../../core/widgets/ui.dart';

String tripStatusLabel(TripStatus s) => switch (s) {
      TripStatus.draft => TripStrings.statusDraft,
      TripStatus.published => TripStrings.statusPublished,
      TripStatus.ongoing => TripStrings.statusOngoing,
      TripStatus.completed => TripStrings.statusCompleted,
    };

String tripTypeLabel(TripType t) => switch (t) {
      TripType.umrah => TripStrings.typeUmrah,
      TripType.hajj => TripStrings.typeHajj,
    };

class TripStatusBadge extends StatelessWidget {
  const TripStatusBadge({super.key, required this.status});
  final TripStatus status;

  @override
  Widget build(BuildContext context) {
    final (icon, color) = switch (status) {
      TripStatus.draft => (CupertinoIcons.pencil_outline, AppColors.textSecondary),
      TripStatus.published => (CupertinoIcons.globe, AppColors.primary),
      TripStatus.ongoing => (CupertinoIcons.airplane, AppColors.goldText),
      TripStatus.completed => (CupertinoIcons.check_mark_circled, AppColors.success),
    };
    return StatusBadge(icon: icon, label: tripStatusLabel(status), color: color);
  }
}
