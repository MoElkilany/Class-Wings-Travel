import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../core/errors.dart';
import '../../../core/providers.dart';
import '../../../core/session.dart';
import '../../../core/widgets/form_fields.dart';
import '../../../core/widgets/ui.dart';
import '../../access_codes/data/access_code_functions.dart';
import '../../access_codes/presentation/access_code_card.dart';
import '../../shell/presentation/dashboard_shell.dart';
import '../../trips/data/trip_providers.dart';
import '../data/booking_providers.dart';
import 'booking_labels.dart';
import 'pilgrim_fields.dart';

/// "إضافة عميل": new booking + its pilgrims (no [bookingId]), or edit the
/// booking's own fields (pilgrims are edited from their profiles).
class BookingFormScreen extends ConsumerWidget {
  const BookingFormScreen({super.key, required this.tripId, this.bookingId});
  final String tripId;
  final String? bookingId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trip = ref.watch(tripProvider(tripId));
    final booking = bookingId == null ? null : ref.watch(bookingProvider(bookingId!));
    if (trip.isLoading || (booking?.isLoading ?? false)) return const CenteredMessage.loading();
    final error = trip.error ?? booking?.error;
    if (error != null) return CenteredMessage(message: errorMessage(error), isError: true);
    final t = trip.value;
    if (t == null || (bookingId != null && booking?.value == null)) {
      return const CenteredMessage(message: CommonStrings.empty, isError: true);
    }
    return BookingForm(key: ValueKey(bookingId ?? 'new'), trip: t, initial: booking?.value);
  }
}

class BookingForm extends ConsumerStatefulWidget {
  const BookingForm({super.key, required this.trip, required this.initial});
  final Trip trip;
  final Booking? initial;

  @override
  ConsumerState<BookingForm> createState() => _BookingFormState();
}

class _BookingFormState extends ConsumerState<BookingForm> {
  final _form = GlobalKey<FormState>();
  late final Booking? b = widget.initial;
  bool get _isNew => b == null;

  late final _payer = TextEditingController(text: b?.payerName);
  late final _phone = TextEditingController(text: b?.payerPhone);
  late final _total = TextEditingController(text: b?.total.toString());
  late RoomType _room = b?.roomType ?? RoomType.quad;
  final List<PilgrimDraft> _pilgrims = [];
  String _lastAutoTotal = '';
  bool _submitted = false;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    if (_isNew) {
      _addPilgrim();
      _refreshTotal();
    }
  }

  @override
  void dispose() {
    for (final c in [_payer, _phone, _total]) {
      c.dispose();
    }
    for (final p in _pilgrims) {
      p.dispose();
    }
    super.dispose();
  }

  int get _people => _isNew ? _pilgrims.length : b!.pilgrimIds.length;
  int get _suggestedTotal => widget.trip.prices.forRoom(_room) * _people;

  /// Keeps the total in step with room × people until staff type their own.
  void _refreshTotal() {
    final text = _total.text.trim();
    if (text.isEmpty || text == _lastAutoTotal) {
      _lastAutoTotal = '$_suggestedTotal';
      _total.text = _lastAutoTotal;
    }
  }

  void _addPilgrim() {
    _pilgrims.add(PilgrimDraft()..requiredDocuments = {...defaultRequiredDocuments});
    _refreshTotal();
  }

  void _removePilgrim(int i) {
    setState(() {
      _pilgrims.removeAt(i).dispose();
      _refreshTotal();
    });
  }

  Future<void> _save() async {
    setState(() => _submitted = true);
    final formOk = _form.currentState!.validate();
    if (!formOk || !_pilgrims.every((p) => p.datesSet)) return;
    final session = ref.read(sessionProvider).value!;
    final repo = ref.read(bookingRepositoryProvider);
    final phone = PhoneNumbers.normalize(_phone.text)!;
    final total = int.parse(_total.text.trim());
    setState(() => _busy = true);
    try {
      if (_isNew) {
        final booking = Booking(
          tripId: widget.trip.id,
          roomType: _room,
          payerName: _payer.text.trim(),
          payerPhone: phone,
          total: total,
          familyToken: RandomTokens.generate(),
        );
        final pilgrims = [
          for (final p in _pilgrims) p.toModel(bookingId: '', tripId: widget.trip.id),
        ];
        final id = await repo.createWithPilgrims(booking, pilgrims, uid: session.uid);
        if (!mounted) return;
        // The code is shown once, right after creation, with the WhatsApp button.
        final issued = await issueAndShowAccessCode(
          context,
          ref,
          type: AccessSubjectType.booking,
          subjectId: id,
          name: booking.payerName,
        );
        if (!mounted) return;
        if (!issued) await showMessage(context, AccessCodeStrings.issueFailedAfterSave, error: true);
        if (mounted) context.go(Routes.booking(widget.trip.id, id));
      } else {
        await repo.update(
          b!.id,
          {'payerName': _payer.text.trim(), 'payerPhone': phone, 'roomType': _room.name, 'total': total},
          uid: session.uid,
        );
        if (!mounted) return;
        final code = ref.read(accessCodeStatusProvider((AccessSubjectType.booking, b!.id))).value;
        if (code != null && !code.revoked && code.phone != phone) {
          await showMessage(context, BookingStrings.phoneChangedNewCode);
        }
        if (mounted) context.go(Routes.booking(widget.trip.id, b!.id));
      }
    } catch (e) {
      if (mounted) {
        setState(() => _busy = false);
        await showMessage(context, errorMessage(e), error: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final canEdit = ref.watch(sessionProvider).value?.canEditBookings ?? false;
    final types = ref.watch(documentTypesProvider).value ?? const <DocumentType>[];
    final back = _isNew ? Routes.tripBookings(widget.trip.id) : Routes.booking(widget.trip.id, b!.id);
    return PageBody(
      maxWidth: 960,
      children: [
        PageHeader(
          title: _isNew ? BookingStrings.addCustomer : BookingStrings.editBooking,
          leading: CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: () => context.go(back),
            child: const Icon(CupertinoIcons.forward, size: 28),
          ),
          actions: [
            Text(widget.trip.name, style: AppTextStyles.secondary),
            if (!canEdit)
              const StatusBadge(icon: CupertinoIcons.eye, label: CommonStrings.readOnly, color: AppColors.textSecondary),
          ],
        ),
        Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SectionCard(
                title: BookingStrings.booking,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppTextField(
                      label: BookingStrings.payer,
                      controller: _payer,
                      enabled: canEdit,
                      validator: Validators.required,
                    ),
                    AppTextField(
                      label: BookingStrings.payerPhone,
                      controller: _phone,
                      enabled: canEdit,
                      ltr: true,
                      keyboardType: TextInputType.phone,
                      placeholder: '01xxxxxxxxx',
                      validator: Validators.phone(country: PhoneCountry.egypt),
                    ),
                    ChoiceField<RoomType>(
                      label: BookingStrings.roomType,
                      value: _room,
                      enabled: canEdit,
                      options: {
                        for (final r in RoomType.values)
                          r: '${roomTypeLabel(r)} (${Fmt.money(widget.trip.prices.forRoom(r))})',
                      },
                      onChanged: (r) => setState(() {
                        _room = r;
                        _refreshTotal();
                      }),
                    ),
                    IntField(label: BookingStrings.total, controller: _total, enabled: canEdit, min: 1),
                    Text(
                      '${BookingStrings.suggestedTotal}: ${Fmt.money(_suggestedTotal)} — ${BookingStrings.totalHint}',
                      style: AppTextStyles.secondary.copyWith(fontSize: 15),
                    ),
                  ],
                ),
              ),
              if (_isNew) ...[
                for (var i = 0; i < _pilgrims.length; i++)
                  SectionCard(
                    key: ObjectKey(_pilgrims[i]),
                    title: '${BookingStrings.pilgrimN} ${i + 1}',
                    trailing: _pilgrims.length > 1
                        ? AppButton(
                            label: BookingStrings.removePilgrim,
                            icon: CupertinoIcons.trash,
                            kind: ButtonKind.destructive,
                            onPressed: () => _removePilgrim(i),
                          )
                        : null,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        PilgrimFields(
                          draft: _pilgrims[i],
                          onChanged: () => setState(() {}),
                          submitted: _submitted,
                          tripEnd: widget.trip.endDate,
                        ),
                        if (types.isNotEmpty)
                          RequiredDocumentsPicker(
                            types: types,
                            selected: _pilgrims[i].requiredDocuments,
                            onChanged: (s) => setState(() => _pilgrims[i].requiredDocuments = s),
                          ),
                      ],
                    ),
                  ),
                Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: AppButton(
                    label: BookingStrings.addPilgrim,
                    icon: CupertinoIcons.add,
                    kind: ButtonKind.secondary,
                    onPressed: () => setState(_addPilgrim),
                  ),
                ),
                const SizedBox(height: AppDimens.spaceLg),
              ],
              if (canEdit)
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: AppButton(
                    label: _isNew ? BookingStrings.createBooking : CommonStrings.save,
                    icon: CupertinoIcons.checkmark,
                    busy: _busy,
                    onPressed: _save,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
