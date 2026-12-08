import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../app/router.dart';
import '../../../core/errors.dart';
import '../../../core/providers.dart';
import '../../../core/session.dart';
import '../../../core/storage_upload.dart';
import '../../../core/widgets/form_fields.dart';
import '../../../core/widgets/ui.dart';
import '../../shell/presentation/dashboard_shell.dart';
import '../../supervisors/data/supervisor_providers.dart';
import '../data/trip_providers.dart';
import 'trip_form_drafts.dart';
import 'trip_labels.dart';

/// Create (no id) or edit/view a trip.
class TripFormScreen extends ConsumerWidget {
  const TripFormScreen({super.key, this.tripId});
  final String? tripId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (tripId == null) return const TripForm(initial: null);
    return ref.watch(tripProvider(tripId!)).when(
          loading: () => const CenteredMessage.loading(),
          error: (e, _) => CenteredMessage(message: errorMessage(e), isError: true),
          data: (t) => t == null
              ? const CenteredMessage(message: CommonStrings.empty, isError: true)
              // Re-key on status so the action bar updates after publish etc.
              : TripForm(key: ValueKey('${t.id}-${t.status.name}'), initial: t),
        );
  }
}

class TripForm extends ConsumerStatefulWidget {
  const TripForm({super.key, required this.initial});
  final Trip? initial;

  @override
  ConsumerState<TripForm> createState() => _TripFormState();
}

class _TripFormState extends ConsumerState<TripForm> {
  final _form = GlobalKey<FormState>();
  late final Trip? t = widget.initial;

  late final _name = TextEditingController(text: t?.name);
  late final _seats = TextEditingController(text: t?.seats.toString());
  late final _description = TextEditingController(text: t?.description);
  late final _assembly = TextEditingController(text: t?.assemblyPoint);
  late final _quad = TextEditingController(text: t?.prices.quad.toString());
  late final _triple = TextEditingController(text: t?.prices.triple.toString());
  late final _double = TextEditingController(text: t?.prices.double.toString());
  late TripType _type = t?.type ?? TripType.umrah;
  late DateTime? _start = t?.startDate;
  late DateTime? _end = t?.endDate;
  late String? _primary = t?.supervisorIds.primary;
  late String? _backup = t?.supervisorIds.backup;
  late final List<FlightDraft> _flights = [for (final f in t?.flights ?? <Flight>[]) FlightDraft(f)];
  late final List<HotelDraft> _hotels = [for (final h in t?.hotels ?? <Hotel>[]) HotelDraft(h)];
  late final List<DayDraft> _days = [for (final d in t?.program ?? <ProgramDay>[]) DayDraft(d)];
  PickedFile? _cover;
  bool _submitted = false;
  bool _busy = false;

  @override
  void dispose() {
    for (final c in [_name, _seats, _description, _assembly, _quad, _triple, _double]) {
      c.dispose();
    }
    for (final d in _flights) {
      d.dispose();
    }
    for (final d in _hotels) {
      d.dispose();
    }
    for (final d in _days) {
      d.dispose();
    }
    super.dispose();
  }

  // ------------------------------------------------------------ validation
  String? get _datesError {
    if (_start == null || _end == null) return CommonStrings.required;
    if (_end!.isBefore(_start!)) return TripStrings.endBeforeStart;
    return null;
  }

  String? get _supervisorError {
    if (_primary == null) return CommonStrings.required;
    if (_backup != null && _backup == _primary) return TripStrings.sameSupervisor;
    return null;
  }

  bool get _listDatesOk =>
      _flights.every((f) => f.datesSet) && _hotels.every((h) => h.datesSet);

  Trip _build() {
    final base = t ??
        Trip(
          type: _type,
          name: '',
          startDate: _start!,
          endDate: _end!,
          seats: 0,
          prices: const RoomPrices(quad: 0, triple: 0, double: 0),
          supervisorIds: const TripSupervisors(primary: ''),
        );
    return base.copyWith(
      type: _type,
      name: _name.text.trim(),
      seats: int.parse(_seats.text.trim()),
      description: _description.text.trim(),
      assemblyPoint: _assembly.text.trim().isEmpty ? null : _assembly.text.trim(),
      startDate: _start!,
      endDate: _end!,
      prices: RoomPrices(
        quad: int.parse(_quad.text.trim()),
        triple: int.parse(_triple.text.trim()),
        double: int.parse(_double.text.trim()),
      ),
      supervisorIds: TripSupervisors(primary: _primary!, backup: _backup),
      flights: [for (final f in _flights) f.toModel()],
      hotels: [for (final h in _hotels) h.toModel()],
      program: [for (var i = 0; i < _days.length; i++) _days[i].toModel(i + 1)],
    );
  }

  Future<void> _save() async {
    setState(() => _submitted = true);
    final formOk = _form.currentState!.validate();
    if (!formOk || _datesError != null || _supervisorError != null || !_listDatesOk) return;
    final session = ref.read(sessionProvider).value!;
    final repo = ref.read(tripRepositoryProvider);
    setState(() => _busy = true);
    try {
      final isNew = t == null;
      final id = t?.id ?? repo.newId();
      var trip = _build();
      if (_cover != null) {
        final url = await uploadFile(ref.read(storageProvider), StoragePaths.tripCover(id), _cover!);
        trip = trip.copyWith(coverImageUrl: url);
      }
      await repo.save(trip, id: id, uid: session.uid, isNew: isNew);
      if (!mounted) return;
      if (isNew) {
        context.go(Routes.trip(id));
      } else {
        setState(() => _busy = false);
        await showMessage(context, CommonStrings.saved);
      }
    } catch (e) {
      if (mounted) {
        setState(() => _busy = false);
        await showMessage(context, errorMessage(e), error: true);
      }
    }
  }

  Future<void> _setStatus(TripStatus next, String confirmText) async {
    if (!await confirmDialog(context, confirmText)) return;
    final session = ref.read(sessionProvider).value!;
    setState(() => _busy = true);
    try {
      await ref.read(tripRepositoryProvider).update(t!.id, {'status': next.name}, uid: session.uid);
    } catch (e) {
      if (mounted) {
        setState(() => _busy = false);
        await showMessage(context, errorMessage(e), error: true);
      }
    }
  }

  // ------------------------------------------------------------------ UI
  @override
  Widget build(BuildContext context) {
    final canEdit = ref.watch(sessionProvider).value?.canEditTrips ?? false;
    final supervisors = ref.watch(supervisorsProvider).value ?? const <Supervisor>[];
    return PageBody(
      maxWidth: 960,
      children: [
        PageHeader(
          title: t == null ? TripStrings.newTrip : (t!.name),
          leading: CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: () => context.go(Routes.trips),
            child: const Icon(CupertinoIcons.forward, size: 28),
          ),
          actions: [
            if (t != null) TripStatusBadge(status: t!.status),
            if (t != null)
              AppButton(
                label: BookingStrings.bookings,
                icon: CupertinoIcons.person_2,
                kind: ButtonKind.secondary,
                onPressed: () => context.go(Routes.tripBookings(t!.id)),
              ),
            if (t != null)
              AppButton(
                label: NavStrings.balances,
                icon: CupertinoIcons.money_dollar_circle,
                kind: ButtonKind.secondary,
                onPressed: () => context.go(Routes.balances(tripId: t!.id)),
              ),
            if (t != null && (ref.watch(sessionProvider).value?.canSeeFinance ?? false))
              AppButton(
                label: NavStrings.finance,
                icon: CupertinoIcons.chart_bar_alt_fill,
                kind: ButtonKind.secondary,
                onPressed: () => context.go(Routes.tripFinance(t!.id)),
              ),
            if (!canEdit)
              const StatusBadge(icon: CupertinoIcons.eye, label: CommonStrings.readOnly, color: AppColors.textSecondary),
            if (canEdit && t != null) ..._statusActions(),
          ],
        ),
        Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _basics(canEdit),
              _prices(canEdit),
              _supervisorsSection(canEdit, supervisors),
              _flightsSection(canEdit),
              _hotelsSection(canEdit),
              _programSection(canEdit),
            ],
          ),
        ),
        if (canEdit)
          Align(
            alignment: AlignmentDirectional.centerEnd,
            child: AppButton(label: CommonStrings.save, icon: CupertinoIcons.checkmark, busy: _busy, onPressed: _save),
          ),
      ],
    );
  }

  List<Widget> _statusActions() {
    return switch (t!.status) {
      TripStatus.draft => [
          AppButton(
            label: TripStrings.publish,
            icon: CupertinoIcons.globe,
            busy: _busy,
            onPressed: () => _setStatus(TripStatus.published, TripStrings.confirmPublish),
          ),
        ],
      TripStatus.published => [
          AppButton(
            label: TripStrings.start,
            icon: CupertinoIcons.airplane,
            kind: ButtonKind.secondary,
            busy: _busy,
            onPressed: () => _setStatus(TripStatus.ongoing, TripStrings.confirmStart),
          ),
        ],
      TripStatus.ongoing => [
          AppButton(
            label: TripStrings.complete,
            icon: CupertinoIcons.check_mark_circled,
            busy: _busy,
            onPressed: () => _setStatus(TripStatus.completed, TripStrings.confirmComplete),
          ),
        ],
      TripStatus.completed => const [],
    };
  }

  Widget _twoCols(List<Widget> children) => LayoutBuilder(
        builder: (context, c) {
          if (c.maxWidth < 600) return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children);
          final rows = <Widget>[];
          for (var i = 0; i < children.length; i += 2) {
            rows.add(Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: children[i]),
                const SizedBox(width: AppDimens.spaceMd),
                Expanded(child: i + 1 < children.length ? children[i + 1] : const SizedBox()),
              ],
            ));
          }
          return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: rows);
        },
      );

  Widget _basics(bool canEdit) {
    return SectionCard(
      title: TripStrings.basics,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppTextField(label: TripStrings.name, controller: _name, enabled: canEdit, validator: Validators.required),
          _twoCols([
            ChoiceField<TripType>(
              label: TripStrings.type,
              value: _type,
              enabled: canEdit,
              options: {for (final v in TripType.values) v: tripTypeLabel(v)},
              onChanged: (v) => setState(() => _type = v),
            ),
            IntField(label: TripStrings.seats, controller: _seats, enabled: canEdit, min: 1),
            DateField(
              label: TripStrings.startDate,
              value: _start,
              enabled: canEdit,
              error: _submitted && _start == null ? CommonStrings.required : null,
              onChanged: (d) => setState(() => _start = d),
            ),
            DateField(
              label: TripStrings.endDate,
              value: _end,
              enabled: canEdit,
              error: _submitted && _start != null ? _datesError : (_submitted && _end == null ? CommonStrings.required : null),
              onChanged: (d) => setState(() => _end = d),
            ),
          ]),
          AppTextField(label: TripStrings.description, controller: _description, enabled: canEdit, maxLines: 4),
          AppTextField(
            label: '${TripStrings.assemblyPoint} ${CommonStrings.optional}',
            controller: _assembly,
            enabled: canEdit,
          ),
          FieldShell(
            label: TripStrings.cover,
            child: Row(
              children: [
                if (_cover != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppDimens.radiusMd),
                    child: Image.memory(_cover!.bytes, width: 160, height: 90, fit: BoxFit.cover),
                  )
                else if (t?.coverImageUrl != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppDimens.radiusMd),
                    child: Image.network(t!.coverImageUrl!, width: 160, height: 90, fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => const SizedBox(width: 160, height: 90)),
                  ),
                const SizedBox(width: AppDimens.spaceMd),
                if (canEdit)
                  AppButton(
                    label: (_cover != null || t?.coverImageUrl != null) ? CommonStrings.changePhoto : CommonStrings.choosePhoto,
                    icon: CupertinoIcons.photo,
                    kind: ButtonKind.secondary,
                    onPressed: () async {
                      final f = await pickImage();
                      if (f != null) setState(() => _cover = f);
                    },
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _prices(bool canEdit) => SectionCard(
        title: TripStrings.prices,
        child: LayoutBuilder(
          builder: (context, c) {
            final fields = [
              IntField(label: TripStrings.quad, controller: _quad, enabled: canEdit, min: 1),
              IntField(label: TripStrings.triple, controller: _triple, enabled: canEdit, min: 1),
              IntField(label: TripStrings.double, controller: _double, enabled: canEdit, min: 1),
            ];
            if (c.maxWidth < 600) return Column(children: fields);
            return Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (var i = 0; i < fields.length; i++) ...[
                  if (i > 0) const SizedBox(width: AppDimens.spaceMd),
                  Expanded(child: fields[i]),
                ],
              ],
            );
          },
        ),
      );

  Widget _supervisorsSection(bool canEdit, List<Supervisor> all) {
    String nameOf(String? id) =>
        id == null ? CommonStrings.notSet : (all.where((s) => s.id == id).firstOrNull?.name ?? id);

    Future<void> pick({required bool backup}) async {
      final active = all.where((s) => s.active).toList();
      final chosen = await showCupertinoModalPopup<String>(
        context: context,
        builder: (ctx) => CupertinoActionSheet(
          title: Text(TripStrings.chooseSupervisor, style: AppTextStyles.body),
          actions: [
            if (backup)
              CupertinoActionSheetAction(
                onPressed: () => Navigator.pop(ctx, ''),
                child: Text(TripStrings.noBackup, style: AppTextStyles.body),
              ),
            for (final s in active)
              CupertinoActionSheetAction(
                onPressed: () => Navigator.pop(ctx, s.id),
                child: Text(s.name, style: AppTextStyles.body.copyWith(color: AppColors.primary)),
              ),
          ],
          cancelButton: CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(ctx),
            child: const Text(CommonStrings.cancel),
          ),
        ),
      );
      if (chosen == null) return;
      setState(() {
        if (backup) {
          _backup = chosen.isEmpty ? null : chosen;
        } else {
          _primary = chosen;
        }
      });
    }

    Widget pickerTile(String label, String? id, {required bool backup, String? error}) => FieldShell(
          label: label,
          error: error,
          child: GestureDetector(
            onTap: canEdit ? () => pick(backup: backup) : null,
            child: Container(
              constraints: const BoxConstraints(minHeight: AppDimens.minTapTarget),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: canEdit ? AppColors.surface : AppColors.background,
                border: Border.all(color: error != null ? AppColors.danger : const Color(0xFFD9D4DE)),
                borderRadius: BorderRadius.circular(AppDimens.radiusMd),
              ),
              child: Row(
                children: [
                  const Icon(CupertinoIcons.person_crop_circle, color: AppColors.gold),
                  const SizedBox(width: AppDimens.spaceSm),
                  Expanded(child: Text(backup && id == null ? TripStrings.noBackup : nameOf(id), style: AppTextStyles.body)),
                  if (canEdit) const Icon(CupertinoIcons.chevron_down, size: 18, color: AppColors.textSecondary),
                ],
              ),
            ),
          ),
        );

    return SectionCard(
      title: TripStrings.supervisors,
      child: _twoCols([
        pickerTile(TripStrings.primarySupervisor, _primary,
            backup: false, error: _submitted && _primary == null ? CommonStrings.required : null),
        pickerTile(TripStrings.backupSupervisor, _backup,
            backup: true, error: _submitted && _supervisorError == TripStrings.sameSupervisor ? TripStrings.sameSupervisor : null),
      ]),
    );
  }

  Widget _itemCard({required String title, required bool canEdit, required VoidCallback onRemove, required Widget child}) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppDimens.spaceMd),
      padding: const EdgeInsets.all(AppDimens.spaceMd),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(AppDimens.radiusMd),
        border: Border.all(color: const Color(0xFFE6E0EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(child: Text(title, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700))),
              if (canEdit)
                CupertinoButton(
                  padding: EdgeInsets.zero,
                  onPressed: onRemove,
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(CupertinoIcons.trash, color: AppColors.danger, size: 20),
                      SizedBox(width: 4),
                      Text(TripStrings.removeItem, style: TextStyle(color: AppColors.danger)),
                    ],
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppDimens.spaceSm),
          child,
        ],
      ),
    );
  }

  Widget _addButton(String label, VoidCallback onPressed) => Align(
        alignment: AlignmentDirectional.centerStart,
        child: AppButton(label: label, icon: CupertinoIcons.add, kind: ButtonKind.secondary, onPressed: onPressed),
      );

  Widget _flightsSection(bool canEdit) {
    return SectionCard(
      title: TripStrings.flights,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, f) in _flights.indexed)
            _itemCard(
              title: '${f.direction == FlightDirection.outbound ? TripStrings.outbound : TripStrings.returnFlight} ${i + 1}',
              canEdit: canEdit,
              onRemove: () => setState(() => _flights.removeAt(i).dispose()),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ChoiceField<FlightDirection>(
                    label: TripStrings.type,
                    value: f.direction,
                    enabled: canEdit,
                    options: const {
                      FlightDirection.outbound: TripStrings.outbound,
                      FlightDirection.return_: TripStrings.returnFlight,
                    },
                    onChanged: (v) => setState(() => f.direction = v),
                  ),
                  _twoCols([
                    AppTextField(label: TripStrings.airline, controller: f.airline, enabled: canEdit, validator: Validators.required),
                    AppTextField(label: TripStrings.flightNumber, controller: f.number, enabled: canEdit, ltr: true, validator: Validators.required),
                    AppTextField(label: TripStrings.fromAirport, controller: f.from, enabled: canEdit, ltr: true, placeholder: 'CAI', validator: Validators.required),
                    AppTextField(label: TripStrings.toAirport, controller: f.to, enabled: canEdit, ltr: true, placeholder: 'JED', validator: Validators.required),
                    DateField(
                      label: TripStrings.departAt,
                      value: f.departAt,
                      withTime: true,
                      enabled: canEdit,
                      error: _submitted && f.departAt == null ? CommonStrings.required : null,
                      onChanged: (d) => setState(() => f.departAt = d),
                    ),
                    DateField(
                      label: TripStrings.arriveAt,
                      value: f.arriveAt,
                      withTime: true,
                      enabled: canEdit,
                      error: _submitted && f.arriveAt == null ? CommonStrings.required : null,
                      onChanged: (d) => setState(() => f.arriveAt = d),
                    ),
                    AppTextField(label: '${TripStrings.terminal} ${CommonStrings.optional}', controller: f.terminal, enabled: canEdit, ltr: true),
                  ]),
                ],
              ),
            ),
          if (canEdit) _addButton(TripStrings.addFlight, () => setState(() => _flights.add(FlightDraft()))),
        ],
      ),
    );
  }

  Widget _hotelsSection(bool canEdit) {
    return SectionCard(
      title: TripStrings.hotels,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, h) in _hotels.indexed)
            _itemCard(
              title: '${TripStrings.hotel} ${i + 1} — ${h.city == HolyCity.makkah ? TripStrings.makkah : TripStrings.madinah}',
              canEdit: canEdit,
              onRemove: () => setState(() => _hotels.removeAt(i).dispose()),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ChoiceField<HolyCity>(
                    label: TripStrings.hotelCity,
                    value: h.city,
                    enabled: canEdit,
                    options: const {HolyCity.makkah: TripStrings.makkah, HolyCity.madinah: TripStrings.madinah},
                    onChanged: (v) => setState(() => h.city = v),
                  ),
                  AppTextField(label: TripStrings.hotelName, controller: h.name, enabled: canEdit, validator: Validators.required),
                  AppTextField(label: TripStrings.addressAr, controller: h.address, enabled: canEdit, validator: Validators.required),
                  _twoCols([
                    AppTextField(
                      label: TripStrings.lat,
                      controller: h.lat,
                      enabled: canEdit,
                      ltr: true,
                      placeholder: '21.4225',
                      keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                      validator: (v) => Validators.coordinate(v, maxAbs: 90),
                    ),
                    AppTextField(
                      label: TripStrings.lng,
                      controller: h.lng,
                      enabled: canEdit,
                      ltr: true,
                      placeholder: '39.8262',
                      keyboardType: const TextInputType.numberWithOptions(decimal: true, signed: true),
                      validator: (v) => Validators.coordinate(v, maxAbs: 180),
                    ),
                    DateField(
                      label: TripStrings.checkIn,
                      value: h.checkIn,
                      enabled: canEdit,
                      error: _submitted && h.checkIn == null ? CommonStrings.required : null,
                      onChanged: (d) => setState(() => h.checkIn = d),
                    ),
                    DateField(
                      label: TripStrings.checkOut,
                      value: h.checkOut,
                      enabled: canEdit,
                      error: _submitted && h.checkOut == null ? CommonStrings.required : null,
                      onChanged: (d) => setState(() => h.checkOut = d),
                    ),
                  ]),
                  AppTextField(
                    label: '${TripStrings.mapsUrl} ${CommonStrings.optional}',
                    controller: h.mapsUrl,
                    enabled: canEdit,
                    ltr: true,
                    keyboardType: TextInputType.url,
                  ),
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: AppButton(
                      label: TripStrings.previewMap,
                      icon: CupertinoIcons.map,
                      kind: ButtonKind.secondary,
                      onPressed: () {
                        final uri = h.previewUri;
                        if (uri != null) launchUrl(uri, webOnlyWindowName: '_blank');
                      },
                    ),
                  ),
                ],
              ),
            ),
          if (canEdit) _addButton(TripStrings.addHotel, () => setState(() => _hotels.add(HotelDraft()))),
        ],
      ),
    );
  }

  Widget _programSection(bool canEdit) {
    return SectionCard(
      title: TripStrings.program,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final (i, d) in _days.indexed)
            _itemCard(
              title: '${TripStrings.day} ${i + 1}',
              canEdit: canEdit,
              onRemove: () => setState(() => _days.removeAt(i).dispose()),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  AppTextField(label: TripStrings.dayTitle, controller: d.title, enabled: canEdit, validator: Validators.required),
                  AppTextField(label: TripStrings.dayDetails, controller: d.details, enabled: canEdit, maxLines: 3),
                ],
              ),
            ),
          if (canEdit) _addButton(TripStrings.addDay, () => setState(() => _days.add(DayDraft()))),
        ],
      ),
    );
  }
}
