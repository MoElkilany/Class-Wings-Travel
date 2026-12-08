import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show DataCell, DataColumn, DataRow, DataTable;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../core/errors.dart';
import '../../../core/session.dart';
import '../../../core/widgets/ui.dart';
import '../../shell/presentation/dashboard_shell.dart';
import '../../trips/data/trip_providers.dart';
import '../data/booking_providers.dart';
import 'booking_labels.dart';

/// Bookings ("customers") of one trip.
class TripBookingsScreen extends ConsumerWidget {
  const TripBookingsScreen({super.key, required this.tripId});
  final String tripId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canEdit = ref.watch(sessionProvider).value?.canEditBookings ?? false;
    final trip = ref.watch(tripProvider(tripId)).value;
    final bookings = ref.watch(tripBookingsProvider(tripId));

    return PageBody(
      children: [
        PageHeader(
          title: trip == null ? BookingStrings.tripBookings : '${BookingStrings.title} — ${trip.name}',
          leading: CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: () => context.go(Routes.trip(tripId)),
            child: const Icon(CupertinoIcons.forward, size: 28),
          ),
          actions: [
            if (canEdit)
              AppButton(
                label: BookingStrings.addCustomer,
                icon: CupertinoIcons.person_add,
                onPressed: () => context.go(Routes.newBooking(tripId)),
              ),
          ],
        ),
        bookings.when(
          loading: () => const CenteredMessage.loading(),
          error: (e, _) => CenteredMessage(message: errorMessage(e), isError: true),
          data: (list) {
            if (list.isEmpty) {
              return const CenteredMessage(message: CommonStrings.empty, icon: CupertinoIcons.person_2);
            }
            final pilgrims = list
                .where((b) => b.status == BookingStatus.active)
                .fold<int>(0, (n, b) => n + b.pilgrimIds.length);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: AppDimens.spaceMd),
                  child: Text(
                    trip == null
                        ? '${BookingStrings.pilgrims}: $pilgrims'
                        : '${BookingStrings.pilgrims}: $pilgrims / ${trip.seats} ${TripStrings.seats}',
                    style: AppTextStyles.secondary,
                  ),
                ),
                SectionCard(
                  child: SingleChildScrollView(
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
                        DataColumn(label: Text(BookingStrings.payerShort)),
                        DataColumn(label: Text(BookingStrings.phone)),
                        DataColumn(label: Text(BookingStrings.roomType)),
                        DataColumn(label: Text(BookingStrings.pilgrimsCount), numeric: true),
                        DataColumn(label: Text(BookingStrings.totalShort), numeric: true),
                        DataColumn(label: Text(BookingStrings.remaining), numeric: true),
                        DataColumn(label: Text(BookingStrings.status)),
                      ],
                      rows: [
                        for (final b in list)
                          DataRow(
                            onSelectChanged: (_) => context.go(Routes.booking(tripId, b.id)),
                            cells: [
                              DataCell(Text(b.payerName, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600))),
                              DataCell(Text(b.payerPhone, textDirection: TextDirection.ltr)),
                              DataCell(Text(roomTypeLabel(b.roomType))),
                              DataCell(Text('${b.pilgrimIds.length}')),
                              DataCell(Text(Fmt.money(b.total))),
                              DataCell(Text(Fmt.money(b.remainingAmount))),
                              DataCell(BookingStatusBadge(status: b.status)),
                            ],
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}
