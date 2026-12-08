import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show CalendarDatePicker, Material;
import 'package:flutter/services.dart';

/// Label above a Cupertino text field, validation error below.
class AppTextField extends StatelessWidget {
  const AppTextField({
    super.key,
    required this.label,
    required this.controller,
    this.validator,
    this.keyboardType,
    this.enabled = true,
    this.maxLines = 1,
    this.ltr = false,
    this.obscure = false,
    this.inputFormatters,
    this.placeholder,
    this.onSubmitted,
    this.autofillHints,
  });

  final String label;
  final TextEditingController controller;
  final FormFieldValidator<String>? validator;
  final TextInputType? keyboardType;
  final bool enabled;
  final int maxLines;

  /// Emails, phones, numbers and URLs read left-to-right.
  final bool ltr;
  final bool obscure;
  final List<TextInputFormatter>? inputFormatters;
  final String? placeholder;
  final ValueChanged<String>? onSubmitted;
  final Iterable<String>? autofillHints;

  @override
  Widget build(BuildContext context) {
    return FormField<String>(
      initialValue: controller.text,
      validator: validator == null ? null : (_) => validator!(controller.text),
      builder: (field) => FieldShell(
        label: label,
        error: field.errorText,
        child: CupertinoTextField(
          controller: controller,
          enabled: enabled,
          maxLines: obscure ? 1 : maxLines,
          minLines: 1,
          obscureText: obscure,
          keyboardType: keyboardType,
          inputFormatters: inputFormatters,
          placeholder: placeholder,
          onSubmitted: onSubmitted,
          autofillHints: autofillHints,
          textDirection: ltr ? TextDirection.ltr : null,
          textAlign: ltr ? TextAlign.left : TextAlign.start,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
          style: AppTextStyles.body,
          decoration: BoxDecoration(
            color: enabled ? AppColors.surface : AppColors.background,
            border: Border.all(
              color: field.hasError ? AppColors.danger : const Color(0xFFD9D4DE),
            ),
            borderRadius: BorderRadius.circular(AppDimens.radiusMd),
          ),
          onChanged: field.didChange,
        ),
      ),
    );
  }
}

/// Whole-number field (money, seats). Stored as int — never floating point.
class IntField extends StatelessWidget {
  const IntField({
    super.key,
    required this.label,
    required this.controller,
    this.enabled = true,
    this.required = true,
    this.min = 0,
  });

  final String label;
  final TextEditingController controller;
  final bool enabled;
  final bool required;
  final int min;

  @override
  Widget build(BuildContext context) {
    return AppTextField(
      label: label,
      controller: controller,
      enabled: enabled,
      ltr: true,
      keyboardType: TextInputType.number,
      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
      validator: (v) {
        if ((v ?? '').trim().isEmpty) return required ? CommonStrings.required : null;
        final n = int.tryParse(v!.trim());
        if (n == null || n < min) return CommonStrings.invalidNumber;
        return null;
      },
    );
  }
}

/// Label + child + error text. Shared by every custom field.
class FieldShell extends StatelessWidget {
  const FieldShell({super.key, required this.label, required this.child, this.error});

  final String label;
  final Widget child;
  final String? error;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimens.spaceMd),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(label, style: AppTextStyles.secondary.copyWith(fontWeight: FontWeight.w600)),
          const SizedBox(height: AppDimens.spaceXs),
          child,
          if (error != null)
            Padding(
              padding: const EdgeInsets.only(top: AppDimens.spaceXs),
              child: Row(
                children: [
                  const Icon(CupertinoIcons.exclamationmark_circle, size: 18, color: AppColors.danger),
                  const SizedBox(width: AppDimens.spaceXs),
                  Expanded(
                    child: Text(error!, style: AppTextStyles.body.copyWith(color: AppColors.danger, fontSize: 15)),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

/// Segmented choice between a few values (Cupertino sliding control).
class ChoiceField<T extends Object> extends StatelessWidget {
  const ChoiceField({
    super.key,
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
    this.enabled = true,
  });

  final String label;
  final T value;
  final Map<T, String> options;
  final ValueChanged<T> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    return FieldShell(
      label: label,
      child: Align(
        alignment: AlignmentDirectional.centerStart,
        child: IgnorePointer(
          ignoring: !enabled,
          child: CupertinoSlidingSegmentedControl<T>(
            groupValue: value,
            thumbColor: AppColors.surface,
            children: {
              for (final e in options.entries)
                e.key: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Text(e.value, style: AppTextStyles.body.copyWith(fontSize: 16)),
                ),
            },
            onValueChanged: (v) {
              if (v != null) onChanged(v);
            },
          ),
        ),
      ),
    );
  }
}

/// Date (or date + time) picked from a calendar grid in a dialog.
///
/// The dashboard is used with a mouse, where Cupertino wheels are awkward
/// (mouse wheel scrolls the page, drag over-flings), so this uses Material's
/// [CalendarDatePicker] — Cupertino has no desktop calendar equivalent.
class DateField extends StatelessWidget {
  const DateField({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
    this.withTime = false,
    this.enabled = true,
    this.error,
    this.firstDate,
    this.lastDate,
  });

  final String label;
  final DateTime? value;
  /// Calendar range; defaults to 5 years either side of today.
  final DateTime? firstDate;
  final DateTime? lastDate;
  final ValueChanged<DateTime> onChanged;
  final bool withTime;
  final bool enabled;
  final String? error;

  Future<void> _pick(BuildContext context) async {
    final picked = await showCupertinoDialog<DateTime>(
      context: context,
      barrierDismissible: true,
      builder: (ctx) => _DatePickerDialog(
        initial: value ?? DateTime.now(),
        withTime: withTime,
        firstDate: firstDate,
        lastDate: lastDate,
      ),
    );
    if (picked != null) onChanged(picked);
  }

  @override
  Widget build(BuildContext context) {
    final text = value == null
        ? CommonStrings.notSet
        : (withTime ? Fmt.dateTime(value!) : Fmt.date(value!));
    return FieldShell(
      label: label,
      error: error,
      child: GestureDetector(
        onTap: enabled ? () => _pick(context) : null,
        child: Container(
          constraints: const BoxConstraints(minHeight: AppDimens.minTapTarget),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          decoration: BoxDecoration(
            color: enabled ? AppColors.surface : AppColors.background,
            border: Border.all(color: error != null ? AppColors.danger : const Color(0xFFD9D4DE)),
            borderRadius: BorderRadius.circular(AppDimens.radiusMd),
          ),
          child: Row(
            children: [
              const Icon(CupertinoIcons.calendar, color: AppColors.gold),
              const SizedBox(width: AppDimens.spaceSm),
              Expanded(child: Text(text, style: AppTextStyles.body)),
            ],
          ),
        ),
      ),
    );
  }
}

/// Validators shared by forms.
abstract final class Validators {
  static String? required(String? v) =>
      (v ?? '').trim().isEmpty ? CommonStrings.required : null;

  static String? Function(String?) phone({required PhoneCountry country, bool optional = false}) =>
      (v) {
        if ((v ?? '').trim().isEmpty) return optional ? null : CommonStrings.required;
        return PhoneNumbers.normalize(v!, country: country) == null ? CommonStrings.invalidPhone : null;
      };

  static String? coordinate(String? v, {required double maxAbs}) {
    final n = double.tryParse((v ?? '').trim());
    if (n == null || n.abs() > maxAbs) return TripStrings.invalidCoordinate;
    return null;
  }
}

class _DatePickerDialog extends StatefulWidget {
  const _DatePickerDialog({required this.initial, required this.withTime, this.firstDate, this.lastDate});

  final DateTime initial;
  final bool withTime;
  final DateTime? firstDate;
  final DateTime? lastDate;

  @override
  State<_DatePickerDialog> createState() => _DatePickerDialogState();
}

class _DatePickerDialogState extends State<_DatePickerDialog> {
  late final DateTime _first = widget.firstDate ?? DateTime(DateTime.now().year - 5);
  late final DateTime _last = widget.lastDate ?? DateTime(DateTime.now().year + 5, 12, 31);
  late DateTime _date = widget.initial.isBefore(_first)
      ? _first
      : (widget.initial.isAfter(_last) ? _last : widget.initial);
  late final _time = TextEditingController(
    text: '${widget.initial.hour.toString().padLeft(2, '0')}:'
        '${widget.initial.minute.toString().padLeft(2, '0')}',
  );
  String? _timeError;

  @override
  void dispose() {
    _time.dispose();
    super.dispose();
  }

  void _confirm() {
    var result = DateTime(_date.year, _date.month, _date.day);
    if (widget.withTime) {
      final m = RegExp(r'^(\d{1,2}):(\d{2})$').firstMatch(_time.text.trim());
      final h = m == null ? null : int.parse(m.group(1)!);
      final min = m == null ? null : int.parse(m.group(2)!);
      if (h == null || min == null || h > 23 || min > 59) {
        setState(() => _timeError = CommonStrings.invalidTime);
        return;
      }
      result = result.add(Duration(hours: h, minutes: min));
    }
    Navigator.pop(context, result);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Material(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimens.radiusLg),
        child: SizedBox(
          width: 360,
          child: Padding(
            padding: const EdgeInsets.all(AppDimens.spaceMd),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                CalendarDatePicker(
                  initialDate: _date,
                  firstDate: _first,
                  lastDate: _last,
                  onDateChanged: (d) => _date = d,
                ),
                if (widget.withTime)
                  AppTextField(
                    label: CommonStrings.timeHint,
                    controller: _time,
                    ltr: true,
                    placeholder: '14:30',
                    onSubmitted: (_) => _confirm(),
                  ),
                if (_timeError != null)
                  Text(_timeError!, style: AppTextStyles.body.copyWith(color: AppColors.danger, fontSize: 15)),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CupertinoButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text(CommonStrings.cancel),
                    ),
                    CupertinoButton.filled(onPressed: _confirm, child: const Text(CommonStrings.confirm)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
