import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors.dart';
import '../../../core/session.dart';
import '../../../core/widgets/form_fields.dart';
import '../../../core/widgets/ui.dart';
import '../../shell/presentation/dashboard_shell.dart';
import '../data/staff_functions.dart';

/// Owner: list staff, add accounts, disable/enable them.
class StaffScreen extends ConsumerWidget {
  const StaffScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final staff = ref.watch(staffListProvider);
    final me = ref.watch(sessionProvider).value;
    return PageBody(
      maxWidth: 900,
      children: [
        PageHeader(
          title: StaffStrings.title,
          actions: [
            AppButton(
              label: StaffStrings.addStaff,
              icon: CupertinoIcons.person_add,
              onPressed: () => showCupertinoDialog<void>(
                context: context,
                builder: (_) => const _AddStaffDialog(),
              ),
            ),
          ],
        ),
        staff.when(
          loading: () => const CenteredMessage.loading(),
          error: (e, _) => CenteredMessage(message: errorMessage(e), isError: true),
          data: (list) => list.isEmpty
              ? const CenteredMessage(message: CommonStrings.empty, icon: CupertinoIcons.person_2)
              : SectionCard(
                  child: Column(
                    children: [
                      for (final u in [...list]..sort((a, b) => a.name.compareTo(b.name)))
                        _StaffRow(user: u, isMe: u.id == me?.uid),
                    ],
                  ),
                ),
        ),
      ],
    );
  }
}

class _StaffRow extends ConsumerStatefulWidget {
  const _StaffRow({required this.user, required this.isMe});
  final StaffUser user;
  final bool isMe;

  @override
  ConsumerState<_StaffRow> createState() => _StaffRowState();
}

class _StaffRowState extends ConsumerState<_StaffRow> {
  bool _busy = false;

  Future<void> _toggle() async {
    final u = widget.user;
    if (u.active && !await confirmDialog(context, StaffStrings.confirmDisable, destructive: true)) return;
    setState(() => _busy = true);
    try {
      await ref.read(staffFunctionsProvider).setActive(u.id, active: !u.active);
    } catch (e) {
      if (mounted) await showMessage(context, errorMessage(e), error: true);
    }
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    final u = widget.user;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppDimens.spaceSm),
      child: Row(
        children: [
          const Icon(CupertinoIcons.person_circle, size: 40, color: AppColors.gold),
          const SizedBox(width: AppDimens.spaceMd),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('${u.name} ${widget.isMe ? StaffStrings.you : ''}', style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w600)),
                Text(u.email, style: AppTextStyles.secondary, textDirection: TextDirection.ltr),
              ],
            ),
          ),
          Text(roleLabel(u.role), style: AppTextStyles.body),
          const SizedBox(width: AppDimens.spaceMd),
          u.active
              ? const StatusBadge(icon: CupertinoIcons.check_mark_circled, label: CommonStrings.active, color: AppColors.success)
              : const StatusBadge(icon: CupertinoIcons.nosign, label: CommonStrings.inactive, color: AppColors.danger),
          const SizedBox(width: AppDimens.spaceMd),
          if (!widget.isMe)
            AppButton(
              label: u.active ? StaffStrings.disable : StaffStrings.enable,
              kind: u.active ? ButtonKind.destructive : ButtonKind.secondary,
              busy: _busy,
              onPressed: _toggle,
            ),
        ],
      ),
    );
  }
}

class _AddStaffDialog extends ConsumerStatefulWidget {
  const _AddStaffDialog();

  @override
  ConsumerState<_AddStaffDialog> createState() => _AddStaffDialogState();
}

class _AddStaffDialogState extends ConsumerState<_AddStaffDialog> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  StaffRole _role = StaffRole.sales;
  bool _busy = false;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_form.currentState!.validate()) return;
    setState(() => _busy = true);
    try {
      await ref.read(staffFunctionsProvider).create(
            name: _name.text.trim(),
            email: _email.text.trim(),
            password: _password.text,
            role: _role,
          );
      if (!mounted) return;
      Navigator.pop(context);
      await showMessage(context, StaffStrings.created);
    } catch (e) {
      if (mounted) {
        setState(() => _busy = false);
        await showMessage(context, errorMessage(e), error: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: SectionCard(
          title: StaffStrings.addStaff,
          child: Form(
            key: _form,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTextField(label: StaffStrings.name, controller: _name, validator: Validators.required),
                AppTextField(
                  label: AuthStrings.email,
                  controller: _email,
                  ltr: true,
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) => RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch((v ?? '').trim())
                      ? null
                      : StaffStrings.invalidEmail,
                ),
                AppTextField(
                  label: StaffStrings.initialPassword,
                  controller: _password,
                  ltr: true,
                  obscure: true,
                  validator: (v) => (v ?? '').length < 8 ? StaffStrings.passwordTooShort : null,
                ),
                ChoiceField<StaffRole>(
                  label: StaffStrings.role,
                  value: _role,
                  options: {for (final r in StaffRole.values) r: roleLabel(r)},
                  onChanged: (r) => setState(() => _role = r),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    AppButton(
                      label: CommonStrings.cancel,
                      kind: ButtonKind.secondary,
                      onPressed: _busy ? null : () => Navigator.pop(context),
                    ),
                    const SizedBox(width: AppDimens.spaceSm),
                    AppButton(label: CommonStrings.add, icon: CupertinoIcons.checkmark, busy: _busy, onPressed: _submit),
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
