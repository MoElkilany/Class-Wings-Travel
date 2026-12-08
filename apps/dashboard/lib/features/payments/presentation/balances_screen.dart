import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show DataCell, DataColumn, DataRow, DataTable;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../core/errors.dart';
import '../../../core/widgets/ui.dart';
import '../../shell/presentation/dashboard_shell.dart';
import '../../trips/data/trip_providers.dart';
import '../data/payment_providers.dart';

/// Outstanding balances: all trips, or one trip ([tripId]), grouped by trip
/// with per-trip and overall totals. Payments only — no costs here.
class BalancesScreen extends ConsumerWidget {
  const BalancesScreen({super.key, this.tripId});
  final String? tripId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trips = ref.watch(tripsProvider).value ?? const <Trip>[];
    final outstanding = ref.watch(outstandingBookingsProvider);
    return PageBody(
      children: [
        PageHeader(
          title: BalanceStrings.title,
          actions: [
            _TripPicker(
              trips: trips,
              selected: tripId,
              onChanged: (id) => context.go(Routes.balances(tripId: id)),
            ),
          ],
        ),
        outstanding.when(
          loading: () => const CenteredMessage.loading(),
          error: (e, _) => CenteredMessage(message: errorMessage(e), isError: true),
          data: (all) {
            final list = tripId == null ? all : all.where((b) => b.tripId == tripId).toList();
            if (list.isEmpty) {
              return const CenteredMessage(message: BalanceStrings.empty, icon: CupertinoIcons.check_mark_circled);
            }
            final tripById = {for (final t in trips) t.id: t};
            final byTrip = <String, List<Booking>>{};
            for (final b in list) {
              byTrip.putIfAbsent(b.tripId, () => []).add(b);
            }
            // Trips in the trips-list order (newest first), unknown ones last.
            final order = [
              ...trips.map((t) => t.id).where(byTrip.containsKey),
              ...byTrip.keys.where((id) => !tripById.containsKey(id)),
            ];
            final total = list.fold(0, (s, b) => s + b.remainingAmount);
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                SectionCard(
                  child: Wrap(
                    spacing: AppDimens.spaceXl,
                    runSpacing: AppDimens.spaceMd,
                    children: [
                      _Stat(BalanceStrings.totalRemaining, Fmt.money(total), color: AppColors.danger),
                      _Stat(BalanceStrings.bookingsCount, '${list.length}'),
                    ],
                  ),
                ),
                for (final id in order)
                  _TripBalances(trip: tripById[id], tripId: id, bookings: byTrip[id]!),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _TripBalances extends StatelessWidget {
  const _TripBalances({required this.trip, required this.tripId, required this.bookings});
  final Trip? trip;
  final String tripId;
  final List<Booking> bookings;

  @override
  Widget build(BuildContext context) {
    final remaining = bookings.fold(0, (s, b) => s + b.remainingAmount);
    return SectionCard(
      title: trip?.name ?? tripId,
      trailing: Text(
        '${BalanceStrings.tripTotal}: ${Fmt.money(remaining)}',
        style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700, color: AppColors.danger),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          showCheckboxColumn: false,
          columnSpacing: 32,
          horizontalMargin: 12,
          headingTextStyle: AppTextStyles.secondary.copyWith(fontWeight: FontWeight.w700),
          dataTextStyle: AppTextStyles.body,
          dataRowMinHeight: 52,
              dataRowMaxHeight: 64,
          columns: const [
            DataColumn(label: Text(BalanceStrings.payer)),
            DataColumn(label: Text(BookingStrings.phone)),
            DataColumn(label: Text(BalanceStrings.total), numeric: true),
            DataColumn(label: Text(BalanceStrings.paid), numeric: true),
            DataColumn(label: Text(BalanceStrings.remaining), numeric: true),
          ],
          rows: [
            for (final b in bookings)
              DataRow(
                onSelectChanged: (_) => context.go(Routes.booking(b.tripId, b.id)),
                cells: [
                  DataCell(Text(b.payerName, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600))),
                  DataCell(Text(b.payerPhone, textDirection: TextDirection.ltr)),
                  DataCell(Text(Fmt.money(b.total))),
                  DataCell(Text(Fmt.money(b.paid))),
                  DataCell(Text(Fmt.money(b.remainingAmount),
                      style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700, color: AppColors.danger))),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _TripPicker extends StatelessWidget {
  const _TripPicker({required this.trips, required this.selected, required this.onChanged});
  final List<Trip> trips;
  final String? selected;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final current = trips.where((t) => t.id == selected).firstOrNull;
    return AppButton(
      label: current?.name ?? BalanceStrings.allTrips,
      icon: CupertinoIcons.chevron_down,
      kind: ButtonKind.secondary,
      onPressed: () => showCupertinoModalPopup<void>(
        context: context,
        builder: (ctx) => CupertinoActionSheet(
          actions: [
            CupertinoActionSheetAction(
              onPressed: () {
                Navigator.pop(ctx);
                onChanged(null);
              },
              child: const Text(BalanceStrings.allTrips),
            ),
            for (final t in trips)
              CupertinoActionSheetAction(
                onPressed: () {
                  Navigator.pop(ctx);
                  onChanged(t.id);
                },
                child: Text(t.name),
              ),
          ],
          cancelButton: CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(ctx),
            child: const Text(CommonStrings.cancel),
          ),
        ),
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat(this.label, this.value, {this.color});
  final String label;
  final String value;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(label, style: AppTextStyles.secondary.copyWith(fontSize: 15)),
        Text(value, style: AppTextStyles.title.copyWith(color: color)),
      ],
    );
  }
}
