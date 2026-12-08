import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../core/errors.dart';
import '../../../core/session.dart';
import '../../../core/widgets/ui.dart';
import '../../shell/presentation/dashboard_shell.dart';
import '../data/supervisor_providers.dart';
import 'supervisor_avatar.dart';

class SupervisorsScreen extends ConsumerWidget {
  const SupervisorsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canEdit = ref.watch(sessionProvider).value?.canManageSupervisors ?? false;
    final supervisors = ref.watch(supervisorsProvider);
    return PageBody(
      children: [
        PageHeader(
          title: SupervisorStrings.title,
          actions: [
            if (canEdit)
              AppButton(
                label: SupervisorStrings.addSupervisor,
                icon: CupertinoIcons.person_add,
                onPressed: () => context.go(Routes.newSupervisor),
              ),
          ],
        ),
        supervisors.when(
          loading: () => const CenteredMessage.loading(),
          error: (e, _) => CenteredMessage(message: errorMessage(e), isError: true),
          data: (list) => list.isEmpty
              ? const CenteredMessage(message: CommonStrings.empty, icon: CupertinoIcons.person_2)
              : Wrap(
                  spacing: AppDimens.spaceMd,
                  runSpacing: AppDimens.spaceMd,
                  children: [for (final s in list) SupervisorCard(supervisor: s)],
                ),
        ),
      ],
    );
  }
}

class SupervisorCard extends StatelessWidget {
  const SupervisorCard({super.key, required this.supervisor});
  final Supervisor supervisor;

  @override
  Widget build(BuildContext context) {
    final s = supervisor;
    return GestureDetector(
      onTap: () => context.go(Routes.supervisor(s.id)),
      child: Container(
        width: 360,
        padding: const EdgeInsets.all(AppDimens.spaceMd),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppDimens.radiusLg),
          border: Border.all(color: const Color(0xFFECE7F0)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SupervisorAvatar(name: s.name, photoUrl: s.photoUrl, size: 64),
            const SizedBox(width: AppDimens.spaceMd),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(s.name, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700)),
                  _PhoneLine(
                    label: SupervisorStrings.egyptPhone,
                    phone: s.egyptPhone,
                    isWhatsapp: s.whatsappPhone == WhatsappPhone.egypt,
                  ),
                  _PhoneLine(
                    label: SupervisorStrings.saudiPhone,
                    phone: s.saudiPhone,
                    isWhatsapp: s.whatsappPhone == WhatsappPhone.saudi,
                  ),
                  const SizedBox(height: AppDimens.spaceXs),
                  s.active
                      ? const StatusBadge(icon: CupertinoIcons.check_mark_circled, label: CommonStrings.active, color: AppColors.success)
                      : const StatusBadge(icon: CupertinoIcons.nosign, label: CommonStrings.inactive, color: AppColors.danger),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _PhoneLine extends StatelessWidget {
  const _PhoneLine({required this.label, required this.phone, required this.isWhatsapp});
  final String label;
  final String? phone;
  final bool isWhatsapp;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 2),
      child: Wrap(
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Icon(CupertinoIcons.phone, size: 16, color: AppColors.gold),
          const SizedBox(width: 4),
          Text('$label: ', style: AppTextStyles.secondary.copyWith(fontSize: 15)),
          Text(phone ?? CommonStrings.notSet,
              style: AppTextStyles.body.copyWith(fontSize: 15), textDirection: TextDirection.ltr),
          if (isWhatsapp) ...[
            const SizedBox(width: 6),
            const Icon(CupertinoIcons.chat_bubble_2, size: 16, color: AppColors.success),
            Text(' ${SupervisorStrings.whatsappLabel}',
                style: AppTextStyles.body.copyWith(fontSize: 14, color: AppColors.success)),
          ],
        ],
      ),
    );
  }
}
