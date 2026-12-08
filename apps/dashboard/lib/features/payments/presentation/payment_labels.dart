import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';

import '../../../core/widgets/ui.dart';

String paymentMethodLabel(PaymentMethod m) => switch (m) {
      PaymentMethod.cash => PaymentStrings.methodCash,
      PaymentMethod.transfer => PaymentStrings.methodTransfer,
      PaymentMethod.other => PaymentStrings.methodOther,
    };

/// Status with icon + word (never color alone).
class PaymentStatusBadge extends StatelessWidget {
  const PaymentStatusBadge({super.key, required this.status});
  final PaymentStatus status;

  @override
  Widget build(BuildContext context) {
    final (icon, label, color) = switch (status) {
      PaymentStatus.pending => (CupertinoIcons.clock, PaymentStrings.statusPending, AppColors.warning),
      PaymentStatus.approved => (CupertinoIcons.check_mark_circled, PaymentStrings.statusApproved, AppColors.success),
      PaymentStatus.rejected => (CupertinoIcons.xmark_circle, PaymentStrings.statusRejected, AppColors.danger),
    };
    return StatusBadge(icon: icon, label: label, color: color);
  }
}
