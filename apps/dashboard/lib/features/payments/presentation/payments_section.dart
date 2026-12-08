import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors.dart';
import '../../../core/providers.dart';
import '../../../core/session.dart';
import '../../../core/widgets/ui.dart';
import '../data/payment_providers.dart';
import 'payment_actions.dart';
import 'payment_form_dialog.dart';
import 'payment_labels.dart';

/// Payments of one booking on the booking page: sales record / fix pending
/// ones, accountant + owner approve or reject, owner deletes.
class PaymentsSection extends ConsumerWidget {
  const PaymentsSection({super.key, required this.booking});
  final Booking booking;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionProvider).value;
    final canRecord = session?.canEditBookings ?? false;
    final payments = ref.watch(bookingPaymentsProvider(booking.id));
    return SectionCard(
      title: PaymentStrings.title,
      trailing: canRecord && booking.status == BookingStatus.active
          ? AppButton(
              label: PaymentStrings.record,
              icon: CupertinoIcons.money_dollar_circle,
              kind: ButtonKind.secondary,
              onPressed: () => showPaymentForm(context, bookingId: booking.id),
            )
          : null,
      child: payments.when(
        loading: () => const CenteredMessage.loading(),
        error: (e, _) => CenteredMessage(message: errorMessage(e), isError: true),
        data: (list) => list.isEmpty
            ? const CenteredMessage(message: PaymentStrings.none, icon: CupertinoIcons.money_dollar_circle)
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [for (final p in list) PaymentRow(bookingId: booking.id, payment: p)],
              ),
      ),
    );
  }
}

class PaymentRow extends ConsumerWidget {
  const PaymentRow({super.key, required this.bookingId, required this.payment});
  final String bookingId;
  final Payment payment;

  Future<void> _delete(BuildContext context, WidgetRef ref) async {
    if (!await confirmDialog(context, PaymentStrings.deleteConfirm, destructive: true)) return;
    try {
      await ref.read(bookingRepositoryProvider).payments(bookingId).delete(payment.id);
    } catch (e) {
      if (context.mounted) await showMessage(context, errorMessage(e), error: true);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(sessionProvider).value;
    final p = payment;
    final pending = p.status == PaymentStatus.pending;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppDimens.spaceMd),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Color(0xFFECE7F0)))),
      child: Wrap(
        spacing: AppDimens.spaceMd,
        runSpacing: AppDimens.spaceSm,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 260, maxWidth: 460),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Wrap(
                  spacing: AppDimens.spaceSm,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(Fmt.money(p.amount), style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700)),
                    PaymentStatusBadge(status: p.status),
                  ],
                ),
                Text(
                  [Fmt.date(p.paidAt), paymentMethodLabel(p.method), if ((p.note ?? '').isNotEmpty) p.note!].join(' · '),
                  style: AppTextStyles.secondary.copyWith(fontSize: 15),
                ),
                if (p.status == PaymentStatus.rejected && (p.rejectReason ?? '').isNotEmpty)
                  Text(
                    '${PaymentStrings.rejectReason}: ${p.rejectReason}',
                    style: AppTextStyles.body.copyWith(color: AppColors.danger, fontSize: 15),
                  ),
              ],
            ),
          ),
          Wrap(
            spacing: AppDimens.spaceSm,
            runSpacing: AppDimens.spaceSm,
            children: [
              AppButton(
                label: PaymentStrings.viewReceipt,
                icon: CupertinoIcons.photo,
                kind: ButtonKind.secondary,
                onPressed: () => openReceipt(ref, p.receiptPath),
              ),
              if (pending && (session?.canEditBookings ?? false))
                AppButton(
                  label: CommonStrings.edit,
                  icon: CupertinoIcons.pencil,
                  kind: ButtonKind.secondary,
                  onPressed: () => showPaymentForm(context, bookingId: bookingId, payment: p),
                ),
              if (session?.canReviewPayments ?? false) PaymentReviewButtons(bookingId: bookingId, payment: p),
              if (session?.canDeletePayments ?? false)
                AppButton(
                  label: CommonStrings.delete,
                  icon: CupertinoIcons.delete,
                  kind: ButtonKind.destructive,
                  onPressed: () => _delete(context, ref),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
