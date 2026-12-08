import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show DataCell, DataColumn, DataRow, DataTable;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../core/errors.dart';
import '../../../core/session.dart';
import '../../../core/widgets/ui.dart';
import '../../access_codes/presentation/access_code_card.dart';
import '../../payments/presentation/payments_section.dart';
import '../../shell/presentation/dashboard_shell.dart';
import '../../trips/data/trip_providers.dart';
import '../data/booking_providers.dart';
import 'booking_labels.dart';

/// One booking: its details, pilgrims and access code.
class BookingScreen extends ConsumerWidget {
  const BookingScreen({super.key, required this.tripId, required this.bookingId});
  final String tripId;
  final String bookingId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref.watch(bookingProvider(bookingId)).when(
          loading: () => const CenteredMessage.loading(),
          error: (e, _) => CenteredMessage(message: errorMessage(e), isError: true),
          data: (b) => b == null
              ? const CenteredMessage(message: CommonStrings.empty, isError: true)
              : BookingDetails(booking: b),
        );
  }
}

class BookingDetails extends ConsumerWidget {
  const BookingDetails({super.key, required this.booking});
  final Booking booking;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final b = booking;
    final canEdit = ref.watch(sessionProvider).value?.canEditBookings ?? false;
    final trip = ref.watch(tripProvider(b.tripId)).value;
    final pilgrims = ref.watch(bookingPilgrimsProvider(b.id));

    return PageBody(
      maxWidth: 1000,
      children: [
        PageHeader(
          title: b.payerName,
          leading: CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: () => context.go(Routes.tripBookings(b.tripId)),
            child: const Icon(CupertinoIcons.forward, size: 28),
          ),
          actions: [
            BookingStatusBadge(status: b.status),
            if (canEdit)
              AppButton(
                label: CommonStrings.edit,
                icon: CupertinoIcons.pencil,
                kind: ButtonKind.secondary,
                onPressed: () => context.go(Routes.editBooking(b.tripId, b.id)),
              ),
          ],
        ),
        SectionCard(
          title: BookingStrings.booking,
          trailing: Text(BookingStrings.paidNote, style: AppTextStyles.secondary.copyWith(fontSize: 14)),
          child: Wrap(
            spacing: AppDimens.spaceXl,
            runSpacing: AppDimens.spaceMd,
            children: [
              if (trip != null) _Fact(TripStrings.name, trip.name),
              _Fact(BookingStrings.phone, b.payerPhone, ltr: true),
              _Fact(BookingStrings.roomType, roomTypeLabel(b.roomType)),
              _Fact(BookingStrings.pilgrimsCount, '${b.pilgrimIds.length}'),
              _Fact(BookingStrings.totalShort, Fmt.money(b.total)),
              _Fact(BookingStrings.paid, Fmt.money(b.paid)),
              _Fact(
                b.remainingAmount < 0 ? PaymentStrings.overpaid : BookingStrings.remaining,
                Fmt.money(b.remainingAmount.abs()),
              ),
            ],
          ),
        ),
        SectionCard(
          title: BookingStrings.pilgrims,
          trailing: canEdit
              ? AppButton(
                  label: BookingStrings.addPilgrim,
                  icon: CupertinoIcons.add,
                  kind: ButtonKind.secondary,
                  onPressed: () => context.go(Routes.newPilgrim(b.tripId, b.id)),
                )
              : null,
          child: pilgrims.when(
            loading: () => const CenteredMessage.loading(),
            error: (e, _) => CenteredMessage(message: errorMessage(e), isError: true),
            data: (list) => list.isEmpty
                ? const CenteredMessage(message: CommonStrings.empty, icon: CupertinoIcons.person)
                : SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: DataTable(
                      showCheckboxColumn: false,
                      columnSpacing: 28,
                      horizontalMargin: 12,
                      headingTextStyle: AppTextStyles.secondary.copyWith(fontWeight: FontWeight.w700),
                      dataTextStyle: AppTextStyles.body,
                      dataRowMinHeight: 56,
                      dataRowMaxHeight: 64,
                      columns: const [
                        DataColumn(label: Text(PilgrimStrings.name)),
                        DataColumn(label: Text(PilgrimStrings.gender)),
                        DataColumn(label: Text(PilgrimStrings.passportExpiry)),
                        DataColumn(label: Text(BookingStrings.documentsProgress)),
                      ],
                      rows: [
                        for (final p in list)
                          DataRow(
                            onSelectChanged: (_) => context.go(Routes.pilgrim(b.tripId, b.id, p.id)),
                            cells: [
                              DataCell(Text(p.fullNameAr, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600))),
                              DataCell(Text(genderLabel(p.gender))),
                              DataCell(Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(Fmt.shortDate(p.passportExpiry)),
                                  if (trip != null && PassportRules.expiresTooSoon(p.passportExpiry, trip.endDate)) ...[
                                    const SizedBox(width: AppDimens.spaceSm),
                                    const PassportWarning(compact: true),
                                  ],
                                ],
                              )),
                              DataCell(_DocumentsProgress(pilgrim: p)),
                            ],
                          ),
                      ],
                    ),
                  ),
          ),
        ),
        PaymentsSection(booking: b),
        AccessCodeCard(type: AccessSubjectType.booking, subjectId: b.id, name: b.payerName),
      ],
    );
  }
}

/// "accepted / required" for one pilgrim, with an icon (not color alone).
class _DocumentsProgress extends ConsumerWidget {
  const _DocumentsProgress({required this.pilgrim});
  final Pilgrim pilgrim;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final docs = ref.watch(pilgrimDocumentsProvider(pilgrim.id)).value ?? const {};
    final required = pilgrim.requiredDocumentTypes;
    final accepted = required.where((t) => docs[t]?.status == DocumentStatus.accepted).length;
    final done = accepted == required.length;
    return StatusBadge(
      icon: done ? CupertinoIcons.check_mark_circled : CupertinoIcons.doc_text,
      label: '$accepted / ${required.length} ${DocumentStrings.statusAccepted}',
      color: done ? AppColors.success : AppColors.warning,
    );
  }
}

class _Fact extends StatelessWidget {
  const _Fact(this.label, this.value, {this.ltr = false});
  final String label;
  final String value;
  final bool ltr;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: AppTextStyles.secondary.copyWith(fontSize: 15)),
        Text(
          value,
          style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700),
          textDirection: ltr ? TextDirection.ltr : null,
        ),
      ],
    );
  }
}
