import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/routes.dart';
import '../../../core/widgets.dart';
import '../guest_providers.dart';

/// Guest home: every published trip, a WhatsApp button and a login entry.
class TripsScreen extends ConsumerWidget {
  const TripsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trips = ref.watch(publishedTripsProvider);
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: const Text(AppStrings.companyName),
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          minimumSize: const Size.square(AppDimens.minTapTarget),
          onPressed: () => context.go(Routes.guestLogin),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(CupertinoIcons.person_crop_circle),
              SizedBox(width: AppDimens.spaceXs),
              Text(MobileTabStrings.login),
            ],
          ),
        ),
      ),
      child: SafeArea(
        child: AsyncBody(
          value: trips,
          onRetry: () => ref.invalidate(publishedTripsProvider),
          data: (list) => ListView(
            padding: const EdgeInsets.all(AppDimens.spaceMd),
            children: [
              Text(GuestStrings.tripsTitle, style: AppTextStyles.largeTitle),
              const SizedBox(height: AppDimens.spaceMd),
              if (list.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: AppDimens.spaceXl),
                  child: Text(GuestStrings.noTrips, style: AppTextStyles.body, textAlign: TextAlign.center),
                ),
              for (final t in list) ...[
                TripCard(trip: t, onTap: () => context.go(Routes.guestTrip(t.id))),
                const SizedBox(height: AppDimens.spaceMd),
              ],
              const WhatsappButton(
                message: GuestStrings.whatsappGeneralMessage,
                label: GuestStrings.askWhatsappGeneral,
              ),
              const SizedBox(height: AppDimens.spaceLg),
              const _LoginCard(),
            ],
          ),
        ),
      ),
    );
  }
}

class TripCard extends StatelessWidget {
  const TripCard({super.key, required this.trip, required this.onTap});

  final Trip trip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final from = lowestPrice(trip.prices);
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Semantics(
        button: true,
        label: trip.name,
        child: InfoCard(
          padding: EdgeInsets.zero,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppDimens.radiusLg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CoverImage(url: trip.coverImageUrl, height: 160),
                Padding(
                  padding: const EdgeInsets.all(AppDimens.spaceMd),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(trip.name, style: AppTextStyles.title),
                      const SizedBox(height: AppDimens.spaceXs),
                      InfoRow(
                        icon: CupertinoIcons.calendar,
                        label: GuestStrings.travel,
                        value: Fmt.date(trip.startDate),
                      ),
                      InfoRow(
                        icon: CupertinoIcons.time,
                        label: GuestStrings.duration,
                        value: '${tripDays(trip)} ${GuestStrings.days}',
                      ),
                      if (from > 0) ...[
                        const SizedBox(height: AppDimens.spaceSm),
                        Text(
                          '${GuestStrings.startsFrom} ${Fmt.money(from)} ${GuestStrings.perPerson}',
                          style: AppTextStyles.button.copyWith(color: AppColors.goldText),
                        ),
                      ],
                      const SizedBox(height: AppDimens.spaceSm),
                      Row(
                        children: [
                          Text(
                            GuestStrings.tripDetails,
                            style: AppTextStyles.button.copyWith(color: AppColors.primary),
                          ),
                          const SizedBox(width: AppDimens.spaceXs),
                          const Icon(CupertinoIcons.chevron_left, color: AppColors.primary, size: 20),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Trip length in days as agencies count it (10 → 25 January = 15 days).
int tripDays(Trip t) {
  final s = DateTime(t.startDate.year, t.startDate.month, t.startDate.day);
  final e = DateTime(t.endDate.year, t.endDate.month, t.endDate.day);
  return e.difference(s).inDays;
}

class _LoginCard extends StatelessWidget {
  const _LoginCard();

  @override
  Widget build(BuildContext context) {
    return InfoCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(GuestStrings.haveBooking, style: AppTextStyles.title),
          const SizedBox(height: AppDimens.spaceXs),
          Text(GuestStrings.loginHint, style: AppTextStyles.body),
          const SizedBox(height: AppDimens.spaceMd),
          BigButton(
            label: LoginStrings.title,
            icon: CupertinoIcons.person_crop_circle,
            filled: false,
            onPressed: () => context.go(Routes.guestLogin),
          ),
        ],
      ),
    );
  }
}
