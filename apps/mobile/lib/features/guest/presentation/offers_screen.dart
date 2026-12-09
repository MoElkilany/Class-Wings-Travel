import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/routes.dart';
import '../../../core/widgets.dart';
import '../guest_providers.dart';

/// Live offers (published, not expired), each with WhatsApp and, when linked,
/// the trip's details.
class OffersScreen extends ConsumerWidget {
  const OffersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final offers = ref.watch(liveOffersProvider);
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text(OfferStrings.title)),
      child: SafeArea(
        child: AsyncBody(
          value: offers,
          onRetry: () => ref.invalidate(liveOffersProvider),
          data: (list) => list.isEmpty
              ? const MessageView(icon: CupertinoIcons.tag, message: GuestStrings.noOffers)
              : ListView.separated(
                  padding: const EdgeInsets.all(AppDimens.spaceMd),
                  itemCount: list.length,
                  separatorBuilder: (_, _) => const SizedBox(height: AppDimens.spaceMd),
                  itemBuilder: (_, i) => OfferCard(offer: list[i]),
                ),
        ),
      ),
    );
  }
}

class OfferCard extends StatelessWidget {
  const OfferCard({super.key, required this.offer, this.showTripLink = true});

  final Offer offer;

  /// The "view trip" button (guest pages only; pilgrims stay in their mode).
  final bool showTripLink;

  @override
  Widget build(BuildContext context) {
    final o = offer;
    return InfoCard(
      padding: EdgeInsets.zero,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppDimens.radiusLg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (o.imagePath != null) StorageImage(path: o.imagePath!, height: 180),
            Padding(
              padding: const EdgeInsets.all(AppDimens.spaceMd),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(CupertinoIcons.tag_fill, color: AppColors.gold),
                      const SizedBox(width: AppDimens.spaceSm),
                      Expanded(child: Text(o.titleAr, style: AppTextStyles.title)),
                    ],
                  ),
                  if (o.body.isNotEmpty) ...[
                    const SizedBox(height: AppDimens.spaceXs),
                    Text(o.body, style: AppTextStyles.body),
                  ],
                  if (o.validUntil != null) ...[
                    const SizedBox(height: AppDimens.spaceXs),
                    Text(
                      '${GuestStrings.offerValidUntil} ${Fmt.date(o.validUntil!)}',
                      style: AppTextStyles.secondary.copyWith(color: AppColors.goldText),
                    ),
                  ],
                  const SizedBox(height: AppDimens.spaceMd),
                  if (showTripLink && o.tripId != null) ...[
                    BigButton(
                      label: GuestStrings.viewTrip,
                      icon: CupertinoIcons.airplane,
                      filled: false,
                      onPressed: () => context.go(Routes.guestOfferTrip(o.tripId!)),
                    ),
                    const SizedBox(height: AppDimens.spaceSm),
                  ],
                  WhatsappButton(message: GuestStrings.whatsappOfferMessage(o.titleAr)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
