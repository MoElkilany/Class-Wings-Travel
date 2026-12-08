import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors.dart';
import '../../../core/providers.dart';
import '../../../core/session.dart';
import '../../../core/widgets/form_fields.dart';
import '../../../core/widgets/ui.dart';
import '../../content/data/content_providers.dart';
import '../../shell/presentation/dashboard_shell.dart';

/// `settings/app`: owner edits, other staff see it read-only.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ref.watch(appSettingsProvider).when(
          loading: () => const CenteredMessage.loading(),
          error: (e, _) => CenteredMessage(message: errorMessage(e), isError: true),
          // Filled once; the form keeps its own state while it is open.
          data: (s) => _SettingsForm(initial: s),
        );
  }
}

class _SettingsForm extends ConsumerStatefulWidget {
  const _SettingsForm({required this.initial});
  final AppSettings initial;

  @override
  ConsumerState<_SettingsForm> createState() => _SettingsFormState();
}

class _SettingsFormState extends ConsumerState<_SettingsForm> {
  final _form = GlobalKey<FormState>();
  late final _whatsapp = TextEditingController(text: widget.initial.salesWhatsapp);
  late final _embassy = TextEditingController(text: widget.initial.embassyPhone);
  late final _ambulance = TextEditingController(text: widget.initial.ambulancePhone);
  late final _certTitle = TextEditingController(text: widget.initial.certificateTemplate.titleAr);
  late final _certBody = TextEditingController(text: widget.initial.certificateTemplate.bodyAr);
  bool _busy = false;

  @override
  void dispose() {
    for (final c in [_whatsapp, _embassy, _ambulance, _certTitle, _certBody]) {
      c.dispose();
    }
    super.dispose();
  }

  static String? _dialable(String? v) {
    if ((v ?? '').trim().isEmpty) return null;
    return PhoneNumbers.dialable(v!) == null ? SettingsStrings.invalidDialable : null;
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    final session = ref.read(sessionProvider).value!;
    setState(() => _busy = true);
    try {
      String dial(TextEditingController c) => PhoneNumbers.dialable(c.text) ?? '';
      await ref.read(settingsRepositoryProvider).save(
            widget.initial.copyWith(
              salesWhatsapp: _whatsapp.text.trim().isEmpty ? '' : PhoneNumbers.normalize(_whatsapp.text)!,
              embassyPhone: dial(_embassy),
              ambulancePhone: dial(_ambulance),
              certificateTemplate: CertificateTemplate(
                titleAr: _certTitle.text.trim(),
                bodyAr: _certBody.text.trim(),
              ),
            ),
            uid: session.uid,
          );
      if (mounted) {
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

  @override
  Widget build(BuildContext context) {
    final canEdit = ref.watch(sessionProvider).value?.canEditSettings ?? false;
    return PageBody(
      maxWidth: 820,
      children: [
        PageHeader(
          title: SettingsStrings.title,
          actions: [
            if (!canEdit)
              const StatusBadge(icon: CupertinoIcons.eye, label: CommonStrings.readOnly, color: AppColors.textSecondary),
          ],
        ),
        if (!canEdit)
          Padding(
            padding: const EdgeInsets.only(bottom: AppDimens.spaceMd),
            child: Text(SettingsStrings.ownerOnly, style: AppTextStyles.secondary),
          ),
        Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SectionCard(
                title: SettingsStrings.contactSection,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppTextField(
                      label: SettingsStrings.salesWhatsapp,
                      controller: _whatsapp,
                      enabled: canEdit,
                      ltr: true,
                      keyboardType: TextInputType.phone,
                      placeholder: '01xxxxxxxxx',
                      validator: Validators.phone(country: PhoneCountry.egypt, optional: true),
                    ),
                    Text(SettingsStrings.salesWhatsappHint, style: AppTextStyles.secondary.copyWith(fontSize: 15)),
                  ],
                ),
              ),
              SectionCard(
                title: SettingsStrings.emergencySection,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppTextField(
                      label: SettingsStrings.embassyPhone,
                      controller: _embassy,
                      enabled: canEdit,
                      ltr: true,
                      keyboardType: TextInputType.phone,
                      validator: _dialable,
                    ),
                    AppTextField(
                      label: SettingsStrings.ambulancePhone,
                      controller: _ambulance,
                      enabled: canEdit,
                      ltr: true,
                      keyboardType: TextInputType.phone,
                      placeholder: '997',
                      validator: _dialable,
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: SettingsStrings.certificateSection,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    AppTextField(
                      label: SettingsStrings.certificateTitle,
                      controller: _certTitle,
                      enabled: canEdit,
                    ),
                    AppTextField(
                      label: SettingsStrings.certificateBody,
                      controller: _certBody,
                      enabled: canEdit,
                      maxLines: 6,
                    ),
                    Text(SettingsStrings.certificateHint, style: AppTextStyles.secondary.copyWith(fontSize: 15)),
                  ],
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
      ],
    );
  }
}
