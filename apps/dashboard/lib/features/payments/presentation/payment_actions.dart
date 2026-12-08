import 'package:class_wings_core/class_wings_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart' show FieldValue;
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/errors.dart';
import '../../../core/providers.dart';
import '../../../core/session.dart';
import '../../../core/storage_upload.dart';
import '../../../core/widgets/reason_dialog.dart';
import '../../../core/widgets/ui.dart';

/// Opens the receipt image in a new browser tab.
Future<void> openReceipt(WidgetRef ref, String receiptPath) async {
  final url = await downloadUrl(ref.read(storageProvider), receiptPath);
  await launchUrl(Uri.parse(url), webOnlyWindowName: '_blank');
}

/// Accountant/owner review: approve or reject (with a reason).
/// Only status/review fields change (security rules check that).
class PaymentReviewButtons extends ConsumerStatefulWidget {
  const PaymentReviewButtons({super.key, required this.bookingId, required this.payment});
  final String bookingId;
  final Payment payment;

  @override
  ConsumerState<PaymentReviewButtons> createState() => _PaymentReviewButtonsState();
}

class _PaymentReviewButtonsState extends ConsumerState<PaymentReviewButtons> {
  bool _busy = false;

  Future<void> _review(PaymentStatus status, {String? reason}) async {
    final uid = ref.read(sessionProvider).value!.uid;
    setState(() => _busy = true);
    try {
      await ref.read(bookingRepositoryProvider).payments(widget.bookingId).update(
        widget.payment.id,
        {
          'status': status.name,
          'reviewedBy': uid,
          'reviewedAt': FieldValue.serverTimestamp(),
          'rejectReason': reason ?? FieldValue.delete(),
        },
        uid: uid,
      );
    } catch (e) {
      if (mounted) await showMessage(context, errorMessage(e), error: true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _reject() async {
    final reason = await askReason(
      context,
      title: PaymentStrings.rejectTitle,
      hint: PaymentStrings.rejectHint,
      placeholder: PaymentStrings.rejectReason,
      confirmLabel: PaymentStrings.reject,
    );
    if (reason != null) await _review(PaymentStatus.rejected, reason: reason);
  }

  @override
  Widget build(BuildContext context) {
    final status = widget.payment.status;
    return Wrap(
      spacing: AppDimens.spaceSm,
      runSpacing: AppDimens.spaceSm,
      children: [
        if (_busy) const CupertinoActivityIndicator(),
        if (status != PaymentStatus.approved)
          AppButton(
            label: PaymentStrings.approve,
            icon: CupertinoIcons.checkmark_alt,
            kind: ButtonKind.secondary,
            onPressed: _busy ? null : () => _review(PaymentStatus.approved),
          ),
        if (status != PaymentStatus.rejected)
          AppButton(
            label: PaymentStrings.reject,
            icon: CupertinoIcons.xmark,
            kind: ButtonKind.destructive,
            onPressed: _busy ? null : _reject,
          ),
      ],
    );
  }
}
