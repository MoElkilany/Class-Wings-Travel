import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../core/errors.dart';
import '../../../core/session.dart';
import '../../../core/widgets/ui.dart';
import '../../shell/presentation/dashboard_shell.dart';
import '../../trips/data/trip_providers.dart';
import '../data/content_providers.dart';
import 'content_widgets.dart';

class OffersScreen extends ConsumerWidget {
  const OffersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final canEdit = ref.watch(sessionProvider).value?.canManageContent ?? false;
    final trips = {for (final t in ref.watch(tripsProvider).value ?? const <Trip>[]) t.id: t.name};
    return PageBody(
      children: [
        PageHeader(
          title: OfferStrings.title,
          actions: [
            if (canEdit)
              AppButton(
                label: OfferStrings.add,
                icon: CupertinoIcons.add,
                onPressed: () => context.go(Routes.newOffer),
              )
            else
              const StatusBadge(icon: CupertinoIcons.eye, label: CommonStrings.readOnly, color: AppColors.textSecondary),
          ],
        ),
        ref.watch(offersProvider).when(
              loading: () => const CenteredMessage.loading(),
              error: (e, _) => CenteredMessage(message: errorMessage(e), isError: true),
              data: (list) => list.isEmpty
                  ? const CenteredMessage(message: CommonStrings.empty, icon: CupertinoIcons.tag)
                  : Wrap(
                      spacing: AppDimens.spaceMd,
                      runSpacing: AppDimens.spaceMd,
                      children: [
                        for (final o in list) OfferCard(offer: o, tripName: trips[o.tripId]),
                      ],
                    ),
            ),
      ],
    );
  }
}

class OfferCard extends StatelessWidget {
  const OfferCard({super.key, required this.offer, this.tripName});
  final Offer offer;
  final String? tripName;

  @override
  Widget build(BuildContext context) {
    final o = offer;
    final expired = o.isExpired(DateTime.now());
    return GestureDetector(
      onTap: () => context.go(Routes.offer(o.id)),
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
            ContentThumb(path: o.imagePath, size: 88),
            const SizedBox(width: AppDimens.spaceMd),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(o.titleAr, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700)),
                  if (o.body.isNotEmpty)
                    Text(o.body,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.secondary.copyWith(fontSize: 15)),
                  if (tripName != null)
                    _Line(icon: CupertinoIcons.airplane, text: tripName!),
                  if (o.validUntil != null)
                    _Line(
                      icon: CupertinoIcons.calendar,
                      text: '${OfferStrings.validTill} ${Fmt.date(o.validUntil!)}',
                    ),
                  const SizedBox(height: AppDimens.spaceXs),
                  Wrap(
                    spacing: AppDimens.spaceSm,
                    runSpacing: 4,
                    children: [
                      PublishBadge(published: o.published),
                      if (expired)
                        const StatusBadge(
                          icon: CupertinoIcons.clock,
                          label: OfferStrings.expired,
                          color: AppColors.warning,
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 2),
      child: Row(
        children: [
          Icon(icon, size: 16, color: AppColors.gold),
          const SizedBox(width: 6),
          Flexible(child: Text(text, style: AppTextStyles.secondary.copyWith(fontSize: 15))),
        ],
      ),
    );
  }
}
