import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../core/errors.dart';
import '../../../core/providers.dart';
import '../../../core/session.dart';
import '../../../core/storage_upload.dart';
import '../../../core/widgets/form_fields.dart';
import '../../../core/widgets/ui.dart';
import '../../access_codes/presentation/access_code_card.dart';
import '../../shell/presentation/dashboard_shell.dart';
import '../data/supervisor_providers.dart';
import 'supervisor_avatar.dart';

/// Add (no id) or edit a supervisor.
class SupervisorFormScreen extends ConsumerWidget {
  const SupervisorFormScreen({super.key, this.supervisorId});
  final String? supervisorId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (supervisorId == null) return const _SupervisorForm(initial: null);
    return ref.watch(supervisorProvider(supervisorId!)).when(
          loading: () => const CenteredMessage.loading(),
          error: (e, _) => CenteredMessage(message: errorMessage(e), isError: true),
          data: (s) => s == null
              ? const CenteredMessage(message: CommonStrings.empty, isError: true)
              : _SupervisorForm(key: ValueKey(s.id), initial: s),
        );
  }
}

class _SupervisorForm extends ConsumerStatefulWidget {
  const _SupervisorForm({super.key, required this.initial});
  final Supervisor? initial;

  @override
  ConsumerState<_SupervisorForm> createState() => _SupervisorFormState();
}

class _SupervisorFormState extends ConsumerState<_SupervisorForm> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.initial?.name);
  late final _egypt = TextEditingController(text: widget.initial?.egyptPhone);
  late final _saudi = TextEditingController(text: widget.initial?.saudiPhone);
  late WhatsappPhone _whatsapp = widget.initial?.whatsappPhone ?? WhatsappPhone.egypt;
  late bool _active = widget.initial?.active ?? true;
  PickedFile? _photo;
  bool _busy = false;

  @override
  void dispose() {
    _name.dispose();
    _egypt.dispose();
    _saudi.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    final session = ref.read(sessionProvider).value!;
    final repo = ref.read(supervisorRepositoryProvider);
    setState(() => _busy = true);
    try {
      final isNew = widget.initial == null;
      final id = widget.initial?.id ?? repo.newId();
      var photoUrl = widget.initial?.photoUrl;
      if (_photo != null) {
        photoUrl = await uploadFile(
          ref.read(storageProvider),
          StoragePaths.supervisorPhoto(id),
          _photo!,
        );
      }
      final saudi = _saudi.text.trim().isEmpty
          ? null
          : PhoneNumbers.normalize(_saudi.text, country: PhoneCountry.saudi);
      final base = widget.initial ?? Supervisor(name: '', egyptPhone: '');
      await repo.save(
        base.copyWith(
          name: _name.text.trim(),
          egyptPhone: PhoneNumbers.normalize(_egypt.text)!,
          saudiPhone: saudi,
          whatsappPhone: _whatsapp,
          active: _active,
          photoUrl: photoUrl,
        ),
        id: id,
        uid: session.uid,
        isNew: isNew,
      );
      if (mounted) context.go(Routes.supervisors);
    } catch (e) {
      if (mounted) {
        setState(() => _busy = false);
        await showMessage(context, errorMessage(e), error: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final canEdit = ref.watch(sessionProvider).value?.canManageSupervisors ?? false;
    final isNew = widget.initial == null;
    return PageBody(
      maxWidth: 720,
      children: [
        PageHeader(
          title: isNew ? SupervisorStrings.addSupervisor : SupervisorStrings.editSupervisor,
          leading: CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: () => context.go(Routes.supervisors),
            child: const Icon(CupertinoIcons.forward, size: 28),
          ),
          actions: [
            if (!canEdit)
              const StatusBadge(icon: CupertinoIcons.eye, label: CommonStrings.readOnly, color: AppColors.textSecondary),
          ],
        ),
        Form(
          key: _form,
          child: SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                FieldShell(
                  label: SupervisorStrings.photo,
                  child: Row(
                    children: [
                      _photo != null
                          ? ClipOval(child: Image.memory(_photo!.bytes, width: 88, height: 88, fit: BoxFit.cover))
                          : SupervisorAvatar(name: _name.text, photoUrl: widget.initial?.photoUrl, size: 88),
                      const SizedBox(width: AppDimens.spaceMd),
                      if (canEdit)
                        AppButton(
                          label: (widget.initial?.photoUrl != null || _photo != null)
                              ? CommonStrings.changePhoto
                              : CommonStrings.choosePhoto,
                          icon: CupertinoIcons.photo,
                          kind: ButtonKind.secondary,
                          onPressed: () async {
                            final f = await pickImage();
                            if (f != null) setState(() => _photo = f);
                          },
                        ),
                    ],
                  ),
                ),
                AppTextField(
                  label: SupervisorStrings.name,
                  controller: _name,
                  enabled: canEdit,
                  validator: Validators.required,
                ),
                AppTextField(
                  label: SupervisorStrings.egyptPhone,
                  controller: _egypt,
                  enabled: canEdit,
                  ltr: true,
                  keyboardType: TextInputType.phone,
                  placeholder: '01xxxxxxxxx',
                  validator: Validators.phone(country: PhoneCountry.egypt),
                ),
                AppTextField(
                  label: '${SupervisorStrings.saudiPhone} ${CommonStrings.optional}',
                  controller: _saudi,
                  enabled: canEdit,
                  ltr: true,
                  keyboardType: TextInputType.phone,
                  placeholder: '05xxxxxxxx',
                  validator: (v) {
                    final base = Validators.phone(country: PhoneCountry.saudi, optional: true)(v);
                    if (base != null) return base;
                    if ((v ?? '').trim().isEmpty && _whatsapp == WhatsappPhone.saudi) {
                      return SupervisorStrings.saudiRequiredForWhatsapp;
                    }
                    return null;
                  },
                ),
                ChoiceField<WhatsappPhone>(
                  label: SupervisorStrings.whatsappOn,
                  value: _whatsapp,
                  enabled: canEdit,
                  options: const {
                    WhatsappPhone.egypt: SupervisorStrings.whatsappEgypt,
                    WhatsappPhone.saudi: SupervisorStrings.whatsappSaudi,
                  },
                  onChanged: (v) => setState(() => _whatsapp = v),
                ),
                FieldShell(
                  label: SupervisorStrings.activeLabel,
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: CupertinoSwitch(
                      value: _active,
                      activeTrackColor: AppColors.success,
                      onChanged: canEdit ? (v) => setState(() => _active = v) : null,
                    ),
                  ),
                ),
                if (canEdit)
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: AppButton(
                      label: CommonStrings.save,
                      icon: CupertinoIcons.checkmark,
                      busy: _busy,
                      onPressed: _save,
                    ),
                  ),
              ],
            ),
          ),
        ),
        if (!isNew)
          AccessCodeCard(
            type: AccessSubjectType.supervisor,
            subjectId: widget.initial!.id,
            name: widget.initial!.name,
          ),
      ],
    );
  }
}
