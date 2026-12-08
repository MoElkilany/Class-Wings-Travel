import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';

import '../../../core/widgets/form_fields.dart';
import '../data/booking_providers.dart';
import 'booking_labels.dart';

/// Editable state for one pilgrim (used in the new-booking form and the
/// pilgrim profile).
class PilgrimDraft {
  PilgrimDraft([this.initial])
      : nameAr = TextEditingController(text: initial?.fullNameAr),
        nameEn = TextEditingController(text: initial?.fullNameEn),
        passportNumber = TextEditingController(text: initial?.passportNumber),
        phone = TextEditingController(text: initial?.phone),
        nationalId = TextEditingController(text: initial?.nationalId),
        emergencyName = TextEditingController(text: initial?.emergencyContact?.name),
        emergencyPhone = TextEditingController(text: initial?.emergencyContact?.phone),
        emergencyRelation = TextEditingController(text: initial?.emergencyContact?.relation),
        gender = initial?.gender ?? Gender.male,
        birthDate = initial?.birthDate,
        passportExpiry = initial?.passportExpiry,
        requiredDocuments = {...?initial?.requiredDocumentTypes};

  final Pilgrim? initial;
  final TextEditingController nameAr;
  final TextEditingController nameEn;
  final TextEditingController passportNumber;
  final TextEditingController phone;
  final TextEditingController nationalId;
  final TextEditingController emergencyName;
  final TextEditingController emergencyPhone;
  final TextEditingController emergencyRelation;
  Gender gender;
  DateTime? birthDate;
  DateTime? passportExpiry;
  Set<String> requiredDocuments;

  bool get datesSet => birthDate != null && passportExpiry != null;

  List<TextEditingController> get _emergency => [emergencyName, emergencyPhone, emergencyRelation];

  /// All three emergency fields filled, or none.
  bool get emergencyOk {
    final filled = _emergency.where((c) => c.text.trim().isNotEmpty).length;
    return filled == 0 || filled == 3;
  }

  bool passportTooSoon(DateTime? tripEnd) =>
      tripEnd != null && passportExpiry != null && PassportRules.expiresTooSoon(passportExpiry!, tripEnd);

  /// Model for [bookingId]/[tripId]; keeps fields this form doesn't edit.
  Pilgrim toModel({required String bookingId, required String tripId}) {
    String? opt(TextEditingController c) => c.text.trim().isEmpty ? null : c.text.trim();
    final emergency = emergencyName.text.trim().isEmpty
        ? null
        : EmergencyContact(
            name: emergencyName.text.trim(),
            phone: PhoneNumbers.normalize(emergencyPhone.text) ?? emergencyPhone.text.trim(),
            relation: emergencyRelation.text.trim(),
          );
    final base = initial ??
        Pilgrim(
          bookingId: bookingId,
          tripId: tripId,
          fullNameAr: '',
          fullNameEn: '',
          gender: gender,
          birthDate: birthDate!,
          passportNumber: '',
          passportExpiry: passportExpiry!,
        );
    return base.copyWith(
      bookingId: bookingId,
      tripId: tripId,
      fullNameAr: nameAr.text.trim(),
      fullNameEn: nameEn.text.trim().toUpperCase(),
      gender: gender,
      birthDate: birthDate!,
      phone: opt(phone) == null ? null : PhoneNumbers.normalize(phone.text),
      nationalId: opt(nationalId),
      passportNumber: passportNumber.text.trim().toUpperCase(),
      passportExpiry: passportExpiry!,
      emergencyContact: emergency,
      requiredDocumentTypes: requiredDocuments.toList()..sort(),
    );
  }

  void dispose() {
    for (final c in [nameAr, nameEn, passportNumber, phone, nationalId, ..._emergency]) {
      c.dispose();
    }
  }
}

/// Personal data + passport for one pilgrim. [onChanged] rebuilds the parent
/// after date/choice changes. Date errors show once [submitted] is true.
class PilgrimFields extends StatelessWidget {
  const PilgrimFields({
    super.key,
    required this.draft,
    required this.onChanged,
    required this.submitted,
    required this.tripEnd,
    this.enabled = true,
    this.showEmergency = false,
  });

  final PilgrimDraft draft;
  final VoidCallback onChanged;
  final bool submitted;
  final DateTime? tripEnd;
  final bool enabled;
  final bool showEmergency;

  @override
  Widget build(BuildContext context) {
    String? dateError(DateTime? d) => submitted && d == null ? CommonStrings.required : null;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Pair(
          AppTextField(
            label: PilgrimStrings.fullNameAr,
            controller: draft.nameAr,
            enabled: enabled,
            validator: Validators.required,
          ),
          AppTextField(
            label: PilgrimStrings.fullNameEn,
            controller: draft.nameEn,
            enabled: enabled,
            ltr: true,
            validator: Validators.required,
          ),
        ),
        _Pair(
          ChoiceField<Gender>(
            label: PilgrimStrings.gender,
            value: draft.gender,
            enabled: enabled,
            options: {for (final g in Gender.values) g: genderLabel(g)},
            onChanged: (g) {
              draft.gender = g;
              onChanged();
            },
          ),
          DateField(
            label: PilgrimStrings.birthDate,
            value: draft.birthDate,
            firstDate: DateTime(1920),
            lastDate: DateTime.now(),
            enabled: enabled,
            error: dateError(draft.birthDate),
            onChanged: (d) {
              draft.birthDate = d;
              onChanged();
            },
          ),
        ),
        _Pair(
          AppTextField(
            label: PilgrimStrings.passportNumber,
            controller: draft.passportNumber,
            enabled: enabled,
            ltr: true,
            validator: Validators.required,
          ),
          DateField(
            label: PilgrimStrings.passportExpiry,
            value: draft.passportExpiry,
            firstDate: DateTime(DateTime.now().year - 2),
            lastDate: DateTime(DateTime.now().year + 15, 12, 31),
            enabled: enabled,
            error: dateError(draft.passportExpiry),
            onChanged: (d) {
              draft.passportExpiry = d;
              onChanged();
            },
          ),
        ),
        if (draft.passportTooSoon(tripEnd)) const PassportWarning(),
        _Pair(
          AppTextField(
            label: '${PilgrimStrings.phone} ${CommonStrings.optional}',
            controller: draft.phone,
            enabled: enabled,
            ltr: true,
            keyboardType: TextInputType.phone,
            placeholder: '01xxxxxxxxx',
            validator: Validators.phone(country: PhoneCountry.egypt, optional: true),
          ),
          AppTextField(
            label: '${PilgrimStrings.nationalId} ${CommonStrings.optional}',
            controller: draft.nationalId,
            enabled: enabled,
            ltr: true,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            validator: (v) {
              final s = (v ?? '').trim();
              return s.isEmpty || s.length == 14 ? null : PilgrimStrings.invalidNationalId;
            },
          ),
        ),
        if (showEmergency) ...[
          Padding(
            padding: const EdgeInsets.only(bottom: AppDimens.spaceSm),
            child: Text(PilgrimStrings.emergency, style: AppTextStyles.title.copyWith(fontSize: 18)),
          ),
          _Pair(
            AppTextField(
              label: PilgrimStrings.emergencyName,
              controller: draft.emergencyName,
              enabled: enabled,
              validator: (_) => draft.emergencyOk ? null : PilgrimStrings.emergencyIncomplete,
            ),
            AppTextField(
              label: PilgrimStrings.emergencyRelation,
              controller: draft.emergencyRelation,
              enabled: enabled,
            ),
          ),
          AppTextField(
            label: PilgrimStrings.emergencyPhone,
            controller: draft.emergencyPhone,
            enabled: enabled,
            ltr: true,
            keyboardType: TextInputType.phone,
            validator: Validators.phone(country: PhoneCountry.egypt, optional: true),
          ),
        ],
      ],
    );
  }
}

/// Multi-select of the documents required from one pilgrim.
class RequiredDocumentsPicker extends StatelessWidget {
  const RequiredDocumentsPicker({
    super.key,
    required this.types,
    required this.selected,
    required this.onChanged,
    this.enabled = true,
  });

  final List<DocumentType> types;
  final Set<String> selected;
  final ValueChanged<Set<String>> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return FieldShell(
      label: PilgrimStrings.requiredDocumentsHint,
      child: Wrap(
        spacing: AppDimens.spaceSm,
        runSpacing: AppDimens.spaceSm,
        children: [
          for (final t in types.where((t) => t.key != visaType))
            _CheckChip(
              label: t.nameAr,
              selected: selected.contains(t.key),
              onTap: enabled
                  ? () => onChanged(
                        selected.contains(t.key) ? ({...selected}..remove(t.key)) : {...selected, t.key},
                      )
                  : null,
            ),
        ],
      ),
    );
  }
}

class _CheckChip extends StatelessWidget {
  const _CheckChip({required this.label, required this.selected, this.onTap});

  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.primary : AppColors.textSecondary;
    return Semantics(
      checked: selected,
      button: true,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(minHeight: AppDimens.minTapTarget),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: selected ? AppColors.primary.withValues(alpha: 0.08) : AppColors.surface,
            border: Border.all(color: color, width: selected ? 2 : 1),
            borderRadius: BorderRadius.circular(AppDimens.radiusLg),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(selected ? CupertinoIcons.checkmark_square_fill : CupertinoIcons.square, color: color, size: 20),
              const SizedBox(width: AppDimens.spaceSm),
              Text(label, style: AppTextStyles.body.copyWith(color: color, fontWeight: FontWeight.w600)),
            ],
          ),
        ),
      ),
    );
  }
}

/// Two fields side by side on wide screens, stacked on narrow ones.
class _Pair extends StatelessWidget {
  const _Pair(this.a, this.b);
  final Widget a;
  final Widget b;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) => c.maxWidth < 560
          ? Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [a, b])
          : Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: a),
                const SizedBox(width: AppDimens.spaceMd),
                Expanded(child: b),
              ],
            ),
    );
  }
}
