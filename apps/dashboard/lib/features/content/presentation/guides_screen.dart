import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../core/errors.dart';
import '../../../core/session.dart';
import '../../../core/widgets/ui.dart';
import '../../shell/presentation/dashboard_shell.dart';
import '../data/content_providers.dart';
import 'content_widgets.dart';

class GuidesScreen extends ConsumerWidget {
  const GuidesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canEdit = ref.watch(sessionProvider).value?.canManageContent ?? false;
    return PageBody(
      children: [
        PageHeader(
          title: GuideStrings.title,
          actions: [
            if (canEdit)
              AppButton(
                label: GuideStrings.add,
                icon: CupertinoIcons.add,
                onPressed: () => context.go(Routes.newGuide),
              )
            else
              const StatusBadge(icon: CupertinoIcons.eye, label: CommonStrings.readOnly, color: AppColors.textSecondary),
          ],
        ),
        ref.watch(guidesProvider).when(
              loading: () => const CenteredMessage.loading(),
              error: (e, _) => CenteredMessage(message: errorMessage(e), isError: true),
              data: (list) => list.isEmpty
                  ? const CenteredMessage(message: CommonStrings.empty, icon: CupertinoIcons.book)
                  : Wrap(
                      spacing: AppDimens.spaceMd,
                      runSpacing: AppDimens.spaceMd,
                      children: [for (final g in list) GuideCard(guide: g)],
                    ),
            ),
      ],
    );
  }
}

class GuideCard extends StatelessWidget {
  const GuideCard({super.key, required this.guide});
  final Guide guide;

  @override
  Widget build(BuildContext context) {
    final g = guide;
    return GestureDetector(
      onTap: () => context.go(Routes.guide(g.id)),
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
            ContentThumb(path: g.coverPath, size: 88),
            const SizedBox(width: AppDimens.spaceMd),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(g.titleAr, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Icon(g.isPdf ? CupertinoIcons.doc_text : CupertinoIcons.photo_on_rectangle,
                          size: 16, color: AppColors.gold),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          g.isPdf ? GuideStrings.typePdf : '${GuideStrings.typeImages} · ${g.files.length}',
                          style: AppTextStyles.secondary.copyWith(fontSize: 15),
                        ),
                      ),
                    ],
                  ),
                  Text('${ContentStrings.orderShort}: ${g.order}',
                      style: AppTextStyles.secondary.copyWith(fontSize: 15)),
                  const SizedBox(height: AppDimens.spaceXs),
                  PublishBadge(published: g.published),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
