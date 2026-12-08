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
import '../data/finance_providers.dart';
import 'finance_widgets.dart';

/// Owner + accountant: profit of every trip, with overall totals.
class FinanceOverviewScreen extends ConsumerWidget {
  const FinanceOverviewScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trips = ref.watch(tripsProvider);
    final finance = ref.watch(allTripFinanceProvider);
    final bookings = ref.watch(bookingsByTripProvider);
    final error = trips.error ?? finance.error ?? bookings.error;
    return PageBody(
      children: [
        const PageHeader(title: FinanceStrings.allTripsTitle),
        if (error != null)
          CenteredMessage(message: errorMessage(error), isError: true)
        else if (!trips.hasValue || !finance.hasValue || !bookings.hasValue)
          const CenteredMessage.loading()
        else
          _Table(
            rows: [
              for (final t in trips.value!.where((t) => t.status != TripStatus.draft || finance.value!.containsKey(t.id)))
                (
                  trip: t,
                  hasCosts: finance.value!.containsKey(t.id),
                  profit: TripProfit.compute(
                    trip: t,
                    costs: finance.value![t.id]?.costs ?? const TripCosts(),
                    bookings: bookings.value![t.id] ?? const [],
                  ),
                ),
            ],
          ),
      ],
    );
  }
}

typedef _Row = ({Trip trip, bool hasCosts, TripProfit profit});

class _Table extends StatelessWidget {
  const _Table({required this.rows});
  final List<_Row> rows;

  @override
  Widget build(BuildContext context) {
    if (rows.isEmpty) return const CenteredMessage(message: CommonStrings.empty, icon: CupertinoIcons.chart_bar);
    int sum(int Function(TripProfit p) f) => rows.fold(0, (s, r) => s + f(r.profit));
    final people = sum((p) => p.people);
    final profit = sum((p) => p.profit);
    final bold = AppTextStyles.body.copyWith(fontWeight: FontWeight.w700);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionCard(
          child: Wrap(
            spacing: AppDimens.spaceXl,
            runSpacing: AppDimens.spaceMd,
            children: [
              MoneyStat(FinanceStrings.revenue, Fmt.money(sum((p) => p.revenue))),
              MoneyStat(FinanceStrings.totalCost, Fmt.money(sum((p) => p.totalCost))),
              MoneyStat(FinanceStrings.profit, profitText(profit), color: profitColor(profit)),
              MoneyStat(FinanceStrings.avgProfitPerPerson, people == 0 ? '—' : profitText((profit / people).round())),
              MoneyStat(FinanceStrings.collected, Fmt.money(sum((p) => p.collected))),
              MoneyStat(FinanceStrings.outstanding, Fmt.money(sum((p) => p.outstanding))),
            ],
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
              dataRowMinHeight: 52,
              dataRowMaxHeight: 64,
              columns: const [
                DataColumn(label: Text(FinanceStrings.trip)),
                DataColumn(label: Text(FinanceStrings.people), numeric: true),
                DataColumn(label: Text(FinanceStrings.revenue), numeric: true),
                DataColumn(label: Text(FinanceStrings.cost), numeric: true),
                DataColumn(label: Text(FinanceStrings.profit), numeric: true),
                DataColumn(label: Text(FinanceStrings.profitPerPerson), numeric: true),
              ],
              rows: [
                for (final r in rows)
                  DataRow(
                    onSelectChanged: (_) => context.go(Routes.tripFinance(r.trip.id)),
                    cells: [
                      DataCell(Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(r.trip.name, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600)),
                          if (!r.hasCosts) ...[
                            const SizedBox(width: AppDimens.spaceSm),
                            const StatusBadge(
                              icon: CupertinoIcons.exclamationmark_triangle,
                              label: FinanceStrings.noCosts,
                              color: AppColors.warning,
                            ),
                          ],
                        ],
                      )),
                      DataCell(Text('${r.profit.people}')),
                      DataCell(Text(Fmt.money(r.profit.revenue))),
                      DataCell(Text(Fmt.money(r.profit.totalCost))),
                      DataCell(Text(profitText(r.profit.profit))),
                      DataCell(Text(r.profit.profitPerPerson == null ? '—' : profitText(r.profit.profitPerPerson!))),
                    ],
                  ),
                DataRow(cells: [
                  DataCell(Text(FinanceStrings.totals, style: bold)),
                  DataCell(Text('$people', style: bold)),
                  DataCell(Text(Fmt.money(sum((p) => p.revenue)), style: bold)),
                  DataCell(Text(Fmt.money(sum((p) => p.totalCost)), style: bold)),
                  DataCell(Text(profitText(profit), style: bold)),
                  DataCell(Text(people == 0 ? '—' : profitText((profit / people).round()), style: bold)),
                ]),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
