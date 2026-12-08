import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../core/errors.dart';
import '../../../core/widgets/ui.dart';
import '../../bookings/data/booking_providers.dart';
import '../../shell/presentation/dashboard_shell.dart';
import '../../trips/data/trip_providers.dart';
import '../data/payment_providers.dart';
import 'payment_actions.dart';
import 'payment_labels.dart';

/// Accountant review queue: every pending payment, oldest first.
class ReviewQueueScreen extends ConsumerWidget {
  const ReviewQueueScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final queue = ref.watch(pendingPaymentsProvider);
    return PageBody(
      maxWidth: 1000,
      children: [
        const PageHeader(title: PaymentStrings.queueTitle),
        queue.when(
          loading: () => const CenteredMessage.loading(),
          error: (e, _) => CenteredMessage(message: errorMessage(e), isError: true),
          data: (list) => list.isEmpty
              ? const CenteredMessage(message: PaymentStrings.queueEmpty, icon: CupertinoIcons.check_mark_circled)
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppDimens.spaceMd),
                      child: Text(
                        '${list.length} ${PaymentStrings.pendingCount} · ${Fmt.money(list.fold(0, (s, p) => s + p.payment.amount))}',
                        style: AppTextStyles.secondary,
                      ),
                    ),
                    for (final item in list) QueueItem(item: item),
                  ],
                ),
        ),
      ],
    );
  }
}

class QueueItem extends ConsumerWidget {
  const QueueItem({super.key, required this.item});
  final BookingPayment item;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = item.payment;
    final booking = ref.watch(bookingProvider(item.bookingId)).value;
    final trip = booking == null ? null : ref.watch(tripProvider(booking.tripId)).value;
    return SectionCard(
      child: Wrap(
        spacing: AppDimens.spaceMd,
        runSpacing: AppDimens.spaceSm,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 280, maxWidth: 480),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Wrap(
                  spacing: AppDimens.spaceSm,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(Fmt.money(p.amount), style: AppTextStyles.title),
                    PaymentStatusBadge(status: p.status),
                  ],
                ),
                Text(
                  [Fmt.date(p.paidAt), paymentMethodLabel(p.method), if ((p.note ?? '').isNotEmpty) p.note!].join(' · '),
                  style: AppTextStyles.secondary.copyWith(fontSize: 15),
                ),
                if (booking != null)
                  GestureDetector(
                    onTap: () => context.go(Routes.booking(booking.tripId, booking.id)),
                    child: Text(
                      '${PaymentStrings.booking}: ${booking.payerName}'
                      '${trip == null ? '' : ' · ${trip.name}'}'
                      ' · ${BookingStrings.remaining} ${Fmt.money(booking.remainingAmount)}',
                      style: AppTextStyles.body.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600),
                    ),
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
              PaymentReviewButtons(bookingId: item.bookingId, payment: p),
            ],
          ),
        ],
      ),
    );
  }
}
