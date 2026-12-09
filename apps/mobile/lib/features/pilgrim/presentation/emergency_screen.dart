import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';
import '../../../core/widgets.dart';
import '../domain/pilgrim_logic.dart';
import '../pilgrim_providers.dart';
import 'home_screen.dart';
import 'pilgrim_widgets.dart';

/// الطوارئ: call the supervisor (the only red button), the embassy, the
/// ambulance, and the hotel card in big text to show anyone.
class EmergencyScreen extends ConsumerWidget {
  const EmergencyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(appSettingsProvider).value;
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text(PilgrimModeStrings.emergencyTitle)),
      child: SafeArea(
        child: PilgrimDataBody(
          builder: (booking, trip) {
            final primary = ref.watch(supervisorProvider(trip.supervisorIds.primary)).value;
            final backupId = trip.supervisorIds.backup;
            final backup = (backupId ?? '').isEmpty ? null : ref.watch(supervisorProvider(backupId!)).value;
            final sos = PilgrimLogic.sosNumber(primary, backup);
            final hotel = PilgrimLogic.currentHotel(trip.hotels, ref.watch(clockProvider)());
            return ListView(
              padding: const EdgeInsets.all(AppDimens.spaceMd),
              children: [
                SizedBox(
                  height: 96,
                  child: CupertinoButton(
                    color: AppColors.danger,
                    borderRadius: BorderRadius.circular(AppDimens.radiusLg),
                    onPressed: () => sos == null
                        ? showMessage(context, PilgrimModeStrings.sosUnavailable)
                        : callNumber(context, ref, sos),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(CupertinoIcons.phone_fill, color: AppColors.surface, size: 36),
                        const SizedBox(width: AppDimens.spaceSm),
                        Flexible(
                          child: Text(
                            PilgrimModeStrings.sos,
                            style: AppTextStyles.largeTitle.copyWith(color: AppColors.surface),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: AppDimens.spaceXs),
                Text(PilgrimModeStrings.sosHint, style: AppTextStyles.secondary, textAlign: TextAlign.center),
                const SizedBox(height: AppDimens.spaceLg),
                BigButton(
                  label: PilgrimModeStrings.embassy,
                  icon: CupertinoIcons.building_2_fill,
                  filled: false,
                  onPressed: () => callNumber(context, ref, settings?.embassyPhone),
                ),
                const SizedBox(height: AppDimens.spaceSm),
                BigButton(
                  label: PilgrimModeStrings.ambulance,
                  icon: CupertinoIcons.plus_circle_fill,
                  filled: false,
                  onPressed: () => callNumber(context, ref, settings?.ambulancePhone),
                ),
                const SectionTitle(icon: CupertinoIcons.house_fill, title: PilgrimModeStrings.myHotel),
                if (hotel == null)
                  Text(PilgrimModeStrings.noHotel, style: AppTextStyles.body)
                else
                  InfoCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(PilgrimModeStrings.showToDriver, style: AppTextStyles.secondary),
                        const SizedBox(height: AppDimens.spaceSm),
                        Text(
                          hotel.city == HolyCity.makkah ? TripStrings.makkah : TripStrings.madinah,
                          style: AppTextStyles.title.copyWith(color: AppColors.goldText),
                        ),
                        Text(hotel.name, style: AppTextStyles.largeTitle.copyWith(fontSize: 34, height: 1.3)),
                        if (hotel.addressAr.isNotEmpty) ...[
                          const SizedBox(height: AppDimens.spaceSm),
                          Text(hotel.addressAr, style: AppTextStyles.title.copyWith(fontSize: 24, height: 1.4)),
                        ],
                        const SizedBox(height: AppDimens.spaceMd),
                        HotelActions(hotel: hotel),
                      ],
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}
