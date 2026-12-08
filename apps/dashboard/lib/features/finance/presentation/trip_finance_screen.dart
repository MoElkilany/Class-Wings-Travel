import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show DataCell, DataColumn, DataRow, DataTable;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../core/errors.dart';
import '../../../core/providers.dart';
import '../../../core/session.dart';
import '../../../core/widgets/form_fields.dart';
import '../../../core/widgets/ui.dart';
import '../../bookings/data/booking_providers.dart';
import '../../bookings/presentation/booking_labels.dart';
import '../../shell/presentation/dashboard_shell.dart';
import '../../trips/data/trip_providers.dart';
import '../data/finance_providers.dart';
import 'finance_widgets.dart';

/// Owner + accountant: one trip's costs form and its profit.
class TripFinanceScreen extends ConsumerWidget {
  const TripFinanceScreen({super.key, required this.tripId});
  final String tripId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trip = ref.watch(tripProvider(tripId));
    final finance = ref.watch(tripFinanceProvider(tripId));
    final bookings = ref.watch(tripBookingsProvider(tripId));
    final error = trip.error ?? finance.error ?? bookings.error;
    if (error != null) return CenteredMessage(message: errorMessage(error), isError: true);
    if (!trip.hasValue || !finance.hasValue || !bookings.hasValue) return const CenteredMessage.loading();
    final t = trip.value;
    if (t == null) return const CenteredMessage(message: CommonStrings.empty, isError: true);
    return TripFinanceView(trip: t, finance: finance.value, bookings: bookings.value!);
  }
}

class TripFinanceView extends StatelessWidget {
  const TripFinanceView({super.key, required this.trip, required this.finance, required this.bookings});
  final Trip trip;
  final TripFinance? finance;
  final List<Booking> bookings;

  @override
  Widget build(BuildContext context) {
    final costs = finance?.costs ?? const TripCosts();
    final profit = TripProfit.compute(trip: trip, costs: costs, bookings: bookings);
    return PageBody(
      children: [
        PageHeader(
          title: '${FinanceStrings.title} — ${trip.name}',
          leading: CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: () => context.go(Routes.trip(trip.id)),
            child: const Icon(CupertinoIcons.forward, size: 28),
          ),
        ),
        if (finance == null)
          Padding(
            padding: const EdgeInsets.only(bottom: AppDimens.spaceMd),
            child: Text(FinanceStrings.noCosts, style: AppTextStyles.body.copyWith(color: AppColors.warning)),
          ),
        _ProfitSummary(profit: profit),
        _RoomProfitTable(profit: profit),
        // Keyed by save time so the form reloads after someone else saves.
        CostsForm(key: ValueKey(finance?.updatedAt), tripId: trip.id, finance: finance),
      ],
    );
  }
}

class _ProfitSummary extends StatelessWidget {
  const _ProfitSummary({required this.profit});
  final TripProfit profit;

  @override
  Widget build(BuildContext context) {
    final perPerson = profit.profitPerPerson;
    return SectionCard(
      title: FinanceStrings.profit,
      trailing: ProfitBadge(profit: profit.profit),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Wrap(
            spacing: AppDimens.spaceXl,
            runSpacing: AppDimens.spaceMd,
            children: [
              MoneyStat(FinanceStrings.revenue, Fmt.money(profit.revenue)),
              MoneyStat(FinanceStrings.totalCost, Fmt.money(profit.totalCost)),
              MoneyStat(FinanceStrings.profit, profitText(profit.profit), color: profitColor(profit.profit)),
              MoneyStat(FinanceStrings.avgProfitPerPerson, perPerson == null ? '—' : profitText(perPerson)),
              MoneyStat(FinanceStrings.people, '${profit.people}'),
              MoneyStat(FinanceStrings.collected, Fmt.money(profit.collected)),
              MoneyStat(FinanceStrings.outstanding, Fmt.money(profit.outstanding)),
              MoneyStat(FinanceStrings.sharedPerPerson, Fmt.money(profit.sharedPerPerson)),
            ],
          ),
          if (profit.people == 0)
            Padding(
              padding: const EdgeInsets.only(top: AppDimens.spaceMd),
              child: Text(FinanceStrings.projectionNote, style: AppTextStyles.secondary.copyWith(fontSize: 15)),
            ),
        ],
      ),
    );
  }
}

class _RoomProfitTable extends StatelessWidget {
  const _RoomProfitTable({required this.profit});
  final TripProfit profit;

  @override
  Widget build(BuildContext context) {
    final bold = AppTextStyles.body.copyWith(fontWeight: FontWeight.w700);
    return SectionCard(
      title: FinanceStrings.profitByRoom,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          columnSpacing: 28,
          horizontalMargin: 12,
          headingTextStyle: AppTextStyles.secondary.copyWith(fontWeight: FontWeight.w700),
          dataTextStyle: AppTextStyles.body,
          columns: const [
            DataColumn(label: Text(BookingStrings.roomType)),
            DataColumn(label: Text(FinanceStrings.people), numeric: true),
            DataColumn(label: Text(FinanceStrings.price), numeric: true),
            DataColumn(label: Text(FinanceStrings.costPerPerson), numeric: true),
            DataColumn(label: Text(FinanceStrings.profitPerPerson), numeric: true),
            DataColumn(label: Text(FinanceStrings.revenue), numeric: true),
            DataColumn(label: Text(FinanceStrings.cost), numeric: true),
            DataColumn(label: Text(FinanceStrings.profit), numeric: true),
          ],
          rows: [
            for (final r in profit.rooms)
              DataRow(cells: [
                DataCell(Text(roomTypeLabel(r.room))),
                DataCell(Text('${r.people}')),
                DataCell(Text(Fmt.money(r.price))),
                DataCell(Text(Fmt.money(r.costPerPerson))),
                DataCell(Text(profitText(r.profitPerPerson))),
                DataCell(Text(Fmt.money(r.revenue))),
                DataCell(Text(Fmt.money(r.cost))),
                DataCell(Text(profitText(r.profit))),
              ]),
            DataRow(cells: [
              DataCell(Text(FinanceStrings.totals, style: bold)),
              DataCell(Text('${profit.people}', style: bold)),
              const DataCell(Text('')),
              const DataCell(Text('')),
              DataCell(Text(profit.profitPerPerson == null ? '—' : profitText(profit.profitPerPerson!), style: bold)),
              DataCell(Text(Fmt.money(profit.revenue), style: bold)),
              DataCell(Text(Fmt.money(profit.totalCost), style: bold)),
              DataCell(Text(profitText(profit.profit), style: bold)),
            ]),
          ],
        ),
      ),
    );
  }
}

/// The `tripFinance` costs form. All amounts are whole EGP.
class CostsForm extends ConsumerStatefulWidget {
  const CostsForm({super.key, required this.tripId, required this.finance});
  final String tripId;
  final TripFinance? finance;

  @override
  ConsumerState<CostsForm> createState() => _CostsFormState();
}

class _OtherDraft {
  _OtherDraft([OtherCost? c])
      : label = TextEditingController(text: c?.label ?? ''),
        amount = TextEditingController(text: c == null ? '' : '${c.amount}');
  final TextEditingController label;
  final TextEditingController amount;

  void dispose() {
    label.dispose();
    amount.dispose();
  }
}

class _CostsFormState extends ConsumerState<CostsForm> {
  final _form = GlobalKey<FormState>();
  late final TripCosts _c = widget.finance?.costs ?? const TripCosts();
  late final _flight = _ctl(_c.flightPerPerson);
  late final _visa = _ctl(_c.visaPerPerson);
  late final _meals = _ctl(_c.mealsPerPerson);
  late final _hotelQuad = _ctl(_c.hotelPerPerson.quad);
  late final _hotelTriple = _ctl(_c.hotelPerPerson.triple);
  late final _hotelDouble = _ctl(_c.hotelPerPerson.double);
  late final _transport = _ctl(_c.transportTotal);
  late final _supervisor = _ctl(_c.supervisorTotal);
  late final List<_OtherDraft> _other = [for (final o in _c.other) _OtherDraft(o)];
  bool _busy = false;

  TextEditingController _ctl(int v) => TextEditingController(text: '$v');

  List<TextEditingController> get _all =>
      [_flight, _visa, _meals, _hotelQuad, _hotelTriple, _hotelDouble, _transport, _supervisor];

  @override
  void dispose() {
    for (final c in _all) {
      c.dispose();
    }
    for (final o in _other) {
      o.dispose();
    }
    super.dispose();
  }

  int _int(TextEditingController c) => int.tryParse(c.text.trim()) ?? 0;

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    final uid = ref.read(sessionProvider).value!.uid;
    final existing = widget.finance;
    final costs = TripCosts(
      flightPerPerson: _int(_flight),
      hotelPerPerson: HotelCosts(quad: _int(_hotelQuad), triple: _int(_hotelTriple), double: _int(_hotelDouble)),
      visaPerPerson: _int(_visa),
      mealsPerPerson: _int(_meals),
      transportTotal: _int(_transport),
      supervisorTotal: _int(_supervisor),
      other: [
        for (final o in _other)
          if (o.label.text.trim().isNotEmpty) OtherCost(label: o.label.text.trim(), amount: _int(o.amount)),
      ],
    );
    setState(() => _busy = true);
    try {
      await ref.read(tripFinanceRepositoryProvider).save(
            TripFinance(costs: costs, createdAt: existing?.createdAt, createdBy: existing?.createdBy),
            id: widget.tripId,
            uid: uid,
            isNew: existing == null,
          );
      if (mounted) await showMessage(context, FinanceStrings.saved);
    } catch (e) {
      if (mounted) await showMessage(context, errorMessage(e), error: true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Widget _field(String label, TextEditingController c) =>
      SizedBox(width: 220, child: IntField(label: label, controller: c));

  @override
  Widget build(BuildContext context) {
    return SectionCard(
      title: FinanceStrings.costs,
      child: Form(
        key: _form,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(FinanceStrings.costsNote, style: AppTextStyles.secondary.copyWith(fontSize: 15)),
            const SizedBox(height: AppDimens.spaceMd),
            Wrap(
              spacing: AppDimens.spaceMd,
              children: [
                _field(FinanceStrings.flightPerPerson, _flight),
                _field(FinanceStrings.visaPerPerson, _visa),
                _field(FinanceStrings.mealsPerPerson, _meals),
              ],
            ),
            Text(FinanceStrings.hotelPerPerson, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: AppDimens.spaceSm),
            Wrap(
              spacing: AppDimens.spaceMd,
              children: [
                _field(roomTypeLabel(RoomType.quad), _hotelQuad),
                _field(roomTypeLabel(RoomType.triple), _hotelTriple),
                _field(roomTypeLabel(RoomType.double), _hotelDouble),
              ],
            ),
            Wrap(
              spacing: AppDimens.spaceMd,
              children: [
                _field(FinanceStrings.transportTotal, _transport),
                _field(FinanceStrings.supervisorTotal, _supervisor),
              ],
            ),
            Text(FinanceStrings.other, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: AppDimens.spaceSm),
            for (final (i, o) in _other.indexed)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 280,
                    child: AppTextField(label: FinanceStrings.otherLabel, controller: o.label, validator: Validators.required),
                  ),
                  const SizedBox(width: AppDimens.spaceMd),
                  SizedBox(width: 200, child: IntField(label: FinanceStrings.otherAmount, controller: o.amount)),
                  Padding(
                    padding: const EdgeInsets.only(top: 28),
                    child: CupertinoButton(
                      onPressed: () => setState(() => _other.removeAt(i).dispose()),
                      child: const Icon(CupertinoIcons.delete, color: AppColors.danger),
                    ),
                  ),
                ],
              ),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: AppButton(
                label: FinanceStrings.addOther,
                icon: CupertinoIcons.add,
                kind: ButtonKind.secondary,
                onPressed: () => setState(() => _other.add(_OtherDraft())),
              ),
            ),
            const SizedBox(height: AppDimens.spaceLg),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: AppButton(
                label: CommonStrings.save,
                icon: CupertinoIcons.checkmark_alt,
                busy: _busy,
                onPressed: _save,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
