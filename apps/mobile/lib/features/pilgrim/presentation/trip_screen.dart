import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets.dart';
import '../../guest/presentation/trip_details_screen.dart';
import '../domain/pilgrim_logic.dart';
import '../../../core/providers.dart';
import '../pilgrim_providers.dart';
import 'pilgrim_widgets.dart';

/// رحلتي: flights, hotels (map + share location), daily program, album.
class PilgrimTripScreen extends ConsumerWidget {
  const PilgrimTripScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text(MobileTabStrings.myTrip)),
      child: SafeArea(
        child: PilgrimDataBody(
          builder: (booking, trip) {
            final now = ref.watch(clockProvider)();
            final flights = [...trip.flights]..sort((a, b) => a.departAt.compareTo(b.departAt));
            final hotels = [...trip.hotels]..sort((a, b) => a.checkIn.compareTo(b.checkIn));
            final program = [...trip.program]..sort((a, b) => a.day.compareTo(b.day));
            final today = PilgrimLogic.phase(trip, now) == TripPhase.during
                ? PilgrimLogic.todayProgram(trip, now)
                : null;
            final photos = ref.watch(tripPhotosProvider).value ?? const <TripPhoto>[];
            final empty = flights.isEmpty && hotels.isEmpty && program.isEmpty;
            return ListView(
              padding: const EdgeInsets.all(AppDimens.spaceMd),
              children: [
                Text(trip.name, style: AppTextStyles.largeTitle),
                Text('${Fmt.date(trip.startDate)} — ${Fmt.date(trip.endDate)}', style: AppTextStyles.secondary),
                if ((trip.assemblyPoint ?? '').isNotEmpty) ...[
                  const SizedBox(height: AppDimens.spaceSm),
                  InfoCard(
                    child: InfoRow(
                      icon: CupertinoIcons.location_solid,
                      label: TripStrings.assemblyPoint,
                      value: trip.assemblyPoint!,
                    ),
                  ),
                ],
                if (empty) ...[
                  const SizedBox(height: AppDimens.spaceLg),
                  Text(PilgrimModeStrings.noTripDetails, style: AppTextStyles.body),
                ],
                if (flights.isNotEmpty) ...[
                  const SectionTitle(icon: CupertinoIcons.airplane, title: GuestStrings.flightsTitle),
                  for (final f in flights) FlightCard(flight: f, detailed: true),
                ],
                if (hotels.isNotEmpty) ...[
                  const SectionTitle(icon: CupertinoIcons.building_2_fill, title: GuestStrings.hotelsTitle),
                  for (final h in hotels)
                    HotelCard(
                      hotel: h,
                      footer: HotelActions(hotel: h),
                    ),
                ],
                if (program.isNotEmpty) ...[
                  const SectionTitle(icon: CupertinoIcons.list_number, title: GuestStrings.programTitle),
                  for (final d in program) ProgramDayTile(day: d, highlight: d == today),
                ],
                const SectionTitle(icon: CupertinoIcons.photo_on_rectangle, title: PilgrimModeStrings.album),
                if (photos.isEmpty)
                  Text(PilgrimModeStrings.albumEmpty, style: AppTextStyles.secondary)
                else
                  AlbumGrid(photos: photos),
                const SizedBox(height: AppDimens.spaceLg),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Three-column album; a tap opens the zoomable viewer.
class AlbumGrid extends StatelessWidget {
  const AlbumGrid({super.key, required this.photos});

  final List<TripPhoto> photos;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: photos.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        mainAxisSpacing: AppDimens.spaceXs,
        crossAxisSpacing: AppDimens.spaceXs,
      ),
      itemBuilder: (context, i) {
        final p = photos[i];
        return GestureDetector(
          onTap: () => PhotoViewer.open(context, [for (final x in photos) (x.path, '')], index: i),
          child: Semantics(
            button: true,
            label: p.caption ?? PilgrimModeStrings.photoOf(i + 1, photos.length),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppDimens.radiusMd),
              child: StorageImage(path: p.thumbPath ?? p.path, height: double.infinity, cacheWidth: 400),
            ),
          ),
        );
      },
    );
  }
}
