import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets.dart';
import '../guest_providers.dart';
import 'trips_screen.dart';

/// Public trip page: dates, prices per room type, flights, hotels, program,
/// and "استفسر على WhatsApp" with the trip name prefilled.
class TripDetailsScreen extends ConsumerWidget {
  const TripDetailsScreen({super.key, required this.tripId});

  final String tripId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trip = ref.watch(tripProvider(tripId));
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(middle: Text(trip.value?.name ?? GuestStrings.tripDetails)),
      child: SafeArea(
        child: AsyncBody(
          value: trip,
          onRetry: () => ref.invalidate(tripProvider(tripId)),
          data: (t) => t == null
              ? const MessageView(icon: CupertinoIcons.airplane, message: GuestStrings.noTrips)
              : Column(
                  children: [
                    Expanded(child: _TripBody(trip: t)),
                    Container(
                      color: AppColors.surface,
                      padding: const EdgeInsets.all(AppDimens.spaceMd),
                      child: WhatsappButton(message: GuestStrings.whatsappTripMessage(t.name)),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class _TripBody extends StatelessWidget {
  const _TripBody({required this.trip});

  final Trip trip;

  @override
  Widget build(BuildContext context) {
    final t = trip;
    final program = [...t.program]..sort((a, b) => a.day.compareTo(b.day));
    return ListView(
      children: [
        CoverImage(url: t.coverImageUrl, height: 200),
        Padding(
          padding: const EdgeInsets.all(AppDimens.spaceMd),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(t.name, style: AppTextStyles.largeTitle),
              const SizedBox(height: AppDimens.spaceSm),
              InfoCard(
                child: Column(
                  children: [
                    InfoRow(icon: CupertinoIcons.airplane, label: GuestStrings.travel, value: Fmt.date(t.startDate)),
                    InfoRow(icon: CupertinoIcons.house_alt, label: GuestStrings.returnDate, value: Fmt.date(t.endDate)),
                    InfoRow(
                      icon: CupertinoIcons.time,
                      label: GuestStrings.duration,
                      value: '${tripDays(t)} ${GuestStrings.days}',
                    ),
                    if ((t.assemblyPoint ?? '').isNotEmpty)
                      InfoRow(
                        icon: CupertinoIcons.location_solid,
                        label: TripStrings.assemblyPoint,
                        value: t.assemblyPoint!,
                      ),
                  ],
                ),
              ),
              if (t.description.isNotEmpty) ...[
                const SizedBox(height: AppDimens.spaceMd),
                Text(t.description, style: AppTextStyles.body),
              ],
              const SectionTitle(icon: CupertinoIcons.creditcard_fill, title: GuestStrings.pricesTitle),
              _PriceRow(label: GuestStrings.quadRoom, price: t.prices.quad, icon: CupertinoIcons.person_3_fill),
              _PriceRow(label: GuestStrings.tripleRoom, price: t.prices.triple, icon: CupertinoIcons.person_2_fill),
              _PriceRow(label: GuestStrings.doubleRoom, price: t.prices.double, icon: CupertinoIcons.person_fill),
              if (t.flights.isNotEmpty) ...[
                const SectionTitle(icon: CupertinoIcons.airplane, title: GuestStrings.flightsTitle),
                for (final f in t.flights) FlightCard(flight: f),
              ],
              if (t.hotels.isNotEmpty) ...[
                const SectionTitle(icon: CupertinoIcons.building_2_fill, title: GuestStrings.hotelsTitle),
                for (final h in t.hotels) HotelCard(hotel: h),
              ],
              if (program.isNotEmpty) ...[
                const SectionTitle(icon: CupertinoIcons.list_number, title: GuestStrings.programTitle),
                for (final d in program) ProgramDayTile(day: d),
              ],
              const SizedBox(height: AppDimens.spaceLg),
            ],
          ),
        ),
      ],
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow({required this.label, required this.price, required this.icon});

  final String label;
  final int price;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    if (price <= 0) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimens.spaceSm),
      child: InfoCard(
        child: Row(
          children: [
            Icon(icon, color: AppColors.gold, size: 28),
            const SizedBox(width: AppDimens.spaceSm),
            Expanded(child: Text(label, style: AppTextStyles.body)),
            Text(Fmt.money(price), style: AppTextStyles.title),
          ],
        ),
      ),
    );
  }
}

/// A flight; [detailed] adds the flight number, arrival and terminal
/// (pilgrim mode).
class FlightCard extends StatelessWidget {
  const FlightCard({super.key, required this.flight, this.detailed = false});

  final Flight flight;
  final bool detailed;

  @override
  Widget build(BuildContext context) {
    final f = flight;
    final outbound = f.direction == FlightDirection.outbound;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimens.spaceSm),
      child: InfoCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(outbound ? GuestStrings.outbound : GuestStrings.returnFlight, style: AppTextStyles.title),
            InfoRow(icon: CupertinoIcons.airplane, label: TripStrings.airline, value: f.airline),
            InfoRow(icon: CupertinoIcons.calendar, label: TripStrings.departAt, value: Fmt.dateTime(f.departAt)),
            InfoRow(
              icon: CupertinoIcons.arrow_right_arrow_left,
              label: '${TripStrings.from} / ${TripStrings.to}',
              value: '${f.fromAirport} → ${f.toAirport}',
            ),
            if (detailed) ...[
              if (f.flightNumber.isNotEmpty)
                InfoRow(icon: CupertinoIcons.number, label: TripStrings.flightNumber, value: f.flightNumber),
              InfoRow(
                icon: CupertinoIcons.calendar_badge_plus,
                label: PilgrimModeStrings.arriveAt,
                value: Fmt.dateTime(f.arriveAt),
              ),
              if ((f.terminal ?? '').isNotEmpty)
                InfoRow(icon: CupertinoIcons.building_2_fill, label: PilgrimModeStrings.terminal, value: f.terminal!),
            ],
          ],
        ),
      ),
    );
  }
}

/// A hotel; [footer] (pilgrim mode) adds the map / share buttons.
class HotelCard extends StatelessWidget {
  const HotelCard({super.key, required this.hotel, this.footer});

  final Hotel hotel;
  final Widget? footer;

  @override
  Widget build(BuildContext context) {
    final h = hotel;
    final nights = DateTime(
      h.checkOut.year,
      h.checkOut.month,
      h.checkOut.day,
    ).difference(DateTime(h.checkIn.year, h.checkIn.month, h.checkIn.day)).inDays;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimens.spaceSm),
      child: InfoCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${h.city == HolyCity.makkah ? TripStrings.makkah : TripStrings.madinah} — ${h.name}',
              style: AppTextStyles.title,
            ),
            if (h.addressAr.isNotEmpty)
              InfoRow(icon: CupertinoIcons.location_solid, label: TripStrings.addressAr, value: h.addressAr),
            InfoRow(icon: CupertinoIcons.calendar, label: TripStrings.checkIn, value: Fmt.date(h.checkIn)),
            InfoRow(icon: CupertinoIcons.calendar, label: TripStrings.checkOut, value: Fmt.date(h.checkOut)),
            if (nights > 0)
              InfoRow(
                icon: CupertinoIcons.moon_fill,
                label: GuestStrings.nightsLabel,
                value: '$nights ${GuestStrings.nights}',
              ),
            if (footer != null) ...[const SizedBox(height: AppDimens.spaceSm), footer!],
          ],
        ),
      ),
    );
  }
}

/// One program day; [highlight] marks today (pilgrim mode).
class ProgramDayTile extends StatelessWidget {
  const ProgramDayTile({super.key, required this.day, this.highlight = false});

  final ProgramDay day;
  final bool highlight;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimens.spaceSm),
      child: InfoCard(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 52,
              height: 52,
              alignment: Alignment.center,
              decoration: BoxDecoration(color: highlight ? AppColors.gold : AppColors.primary, shape: BoxShape.circle),
              child: Text('${day.day}', style: AppTextStyles.title.copyWith(color: AppColors.surface)),
            ),
            const SizedBox(width: AppDimens.spaceMd),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('${TripStrings.day} ${day.day}: ${day.title}', style: AppTextStyles.navTitle),
                  if (day.date != null) Text(Fmt.date(day.date!), style: AppTextStyles.secondary),
                  if (day.details.isNotEmpty) Text(day.details, style: AppTextStyles.body),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
