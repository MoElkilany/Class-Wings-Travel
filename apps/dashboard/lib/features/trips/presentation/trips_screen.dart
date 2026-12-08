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
import '../data/trip_providers.dart';
import 'trip_labels.dart';

class TripsScreen extends ConsumerWidget {
  const TripsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canEdit = ref.watch(sessionProvider).value?.canEditTrips ?? false;
    final filter = ref.watch(tripStatusFilterProvider);
    final trips = ref.watch(tripsProvider);

    return PageBody(
      children: [
        PageHeader(
          title: TripStrings.title,
          actions: [
            if (canEdit)
              AppButton(
                label: TripStrings.newTrip,
                icon: CupertinoIcons.add,
                onPressed: () => context.go(Routes.newTrip),
              ),
          ],
        ),
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: CupertinoSlidingSegmentedControl<String>(
            groupValue: filter?.name ?? 'all',
            children: {
              'all': const _Seg(TripStrings.all),
              for (final s in TripStatus.values) s.name: _Seg(tripStatusLabel(s)),
            },
            onValueChanged: (v) => ref.read(tripStatusFilterProvider.notifier).set(
                  v == null || v == 'all' ? null : TripStatus.values.byName(v),
                ),
          ),
        ),
        const SizedBox(height: AppDimens.spaceLg),
        trips.when(
          loading: () => const CenteredMessage.loading(),
          error: (e, _) => CenteredMessage(message: errorMessage(e), isError: true),
          data: (all) {
            final list = filter == null ? all : all.where((t) => t.status == filter).toList();
            if (list.isEmpty) {
              return const CenteredMessage(message: CommonStrings.empty, icon: CupertinoIcons.airplane);
            }
            return SectionCard(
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
                    DataColumn(label: Text(TripStrings.name)),
                    DataColumn(label: Text(TripStrings.type)),
                    DataColumn(label: Text(TripStrings.startDate)),
                    DataColumn(label: Text(TripStrings.endDate)),
                    DataColumn(label: Text(TripStrings.seats), numeric: true),
                    DataColumn(label: Text(TripStrings.quad), numeric: true),
                    DataColumn(label: Text(TripStrings.status)),
                  ],
                  rows: [
                    for (final t in list)
                      DataRow(
                        onSelectChanged: (_) => context.go(Routes.trip(t.id)),
                        cells: [
                          DataCell(Text(t.name, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600))),
                          DataCell(Text(tripTypeLabel(t.type))),
                          DataCell(Text(Fmt.date(t.startDate))),
                          DataCell(Text(Fmt.date(t.endDate))),
                          DataCell(Text('${t.seats}')),
                          DataCell(Text(Fmt.money(t.prices.quad))),
                          DataCell(TripStatusBadge(status: t.status)),
                        ],
                      ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class _Seg extends StatelessWidget {
  const _Seg(this.label);
  final String label;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        child: Text(label, style: AppTextStyles.body.copyWith(fontSize: 16)),
      );
}
