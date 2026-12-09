import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/providers.dart';
import '../../../core/widgets.dart';
import '../domain/pilgrim_logic.dart';
import '../pilgrim_providers.dart';

/// Opens the system share sheet. Replaced in tests.
final shareProvider = Provider<Future<void> Function(ShareParams)>(
  (_) =>
      (params) => SharePlus.instance.share(params),
);

/// Dials [number]; explains when there is none or nothing could dial it.
Future<void> callNumber(BuildContext context, WidgetRef ref, String? number) async {
  final n = number?.trim() ?? '';
  if (n.isEmpty) {
    await showMessage(context, PilgrimModeStrings.numberMissing);
    return;
  }
  final ok = await ref.read(urlLauncherProvider)(Uri(scheme: 'tel', path: n.replaceAll(' ', '')));
  if (!ok && context.mounted) await showMessage(context, PilgrimModeStrings.callFailed);
}

/// Opens a WhatsApp chat with [number] (no text prefilled).
Future<void> whatsappNumber(BuildContext context, WidgetRef ref, String number) async {
  final ok = await ref.read(urlLauncherProvider)(AppLinks.whatsapp(number, ''));
  if (!ok && context.mounted) await showMessage(context, GuestStrings.whatsappFailed);
}

/// Loading / error / missing handling for the booking and trip every pilgrim
/// screen needs; [builder] gets both once they are there.
class PilgrimDataBody extends ConsumerWidget {
  const PilgrimDataBody({super.key, required this.builder});

  final Widget Function(Booking booking, Trip trip) builder;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final booking = ref.watch(myBookingProvider);
    final trip = ref.watch(myTripProvider);
    if (booking.hasValue && trip.hasValue) {
      final b = booking.requireValue;
      final t = trip.requireValue;
      if (b == null || t == null) {
        return const MessageView(
          icon: CupertinoIcons.exclamationmark_circle,
          message: PilgrimModeStrings.bookingMissing,
        );
      }
      return builder(b, t);
    }
    if (booking.hasError || trip.hasError) {
      return MessageView(
        icon: CupertinoIcons.wifi_exclamationmark,
        message: PilgrimModeStrings.loadFailed,
        actionLabel: GuestStrings.retry,
        onAction: () {
          ref.invalidate(myBookingProvider);
          ref.invalidate(myTripProvider);
        },
      );
    }
    return const Center(child: CupertinoActivityIndicator(radius: 16));
  }
}

/// A supervisor: photo, name, and call + WhatsApp for each of their numbers.
class SupervisorCard extends ConsumerWidget {
  const SupervisorCard({super.key, required this.supervisorId, required this.label});

  final String supervisorId;
  final String label;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final s = ref.watch(supervisorProvider(supervisorId)).value;
    if (s == null) return const SizedBox.shrink();
    final numbers = [
      if ((s.saudiPhone ?? '').trim().isNotEmpty) (PilgrimModeStrings.saudiNumber, s.saudiPhone!.trim()),
      if (s.egyptPhone.trim().isNotEmpty) (PilgrimModeStrings.egyptNumber, s.egyptPhone.trim()),
    ];
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimens.spaceSm),
      child: InfoCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                ClipOval(
                  child: SizedBox(
                    width: 72,
                    height: 72,
                    child: CoverImage(url: s.photoUrl, height: 72, icon: CupertinoIcons.person_fill),
                  ),
                ),
                const SizedBox(width: AppDimens.spaceMd),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(label, style: AppTextStyles.secondary),
                      Text(s.name, style: AppTextStyles.title),
                    ],
                  ),
                ),
              ],
            ),
            for (final (kind, number) in numbers) ...[
              const SizedBox(height: AppDimens.spaceMd),
              Text('$kind: ', style: AppTextStyles.secondary),
              Directionality(
                textDirection: TextDirection.ltr,
                child: Text(number, style: AppTextStyles.navTitle),
              ),
              const SizedBox(height: AppDimens.spaceXs),
              Row(
                children: [
                  Expanded(
                    child: BigButton(
                      label: PilgrimModeStrings.call,
                      icon: CupertinoIcons.phone_fill,
                      onPressed: () => callNumber(context, ref, number),
                    ),
                  ),
                  const SizedBox(width: AppDimens.spaceSm),
                  Expanded(
                    child: BigButton(
                      label: PilgrimModeStrings.whatsapp,
                      icon: CupertinoIcons.chat_bubble_2_fill,
                      filled: false,
                      onPressed: () => whatsappNumber(context, ref, number),
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// "افتح في الخريطة" and "ابعت اللوكيشن" for a hotel.
class HotelActions extends ConsumerWidget {
  const HotelActions({super.key, required this.hotel});

  final Hotel hotel;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final link = PilgrimLogic.mapsLink(hotel);
    return Column(
      children: [
        BigButton(
          label: PilgrimModeStrings.openMap,
          icon: CupertinoIcons.map_fill,
          onPressed: () async {
            final ok = await ref.read(urlLauncherProvider)(link);
            if (!ok && context.mounted) await showMessage(context, PilgrimModeStrings.mapFailed);
          },
        ),
        const SizedBox(height: AppDimens.spaceSm),
        BigButton(
          label: PilgrimModeStrings.shareLocation,
          icon: CupertinoIcons.location_fill,
          filled: false,
          onPressed: () => ref.read(shareProvider)(
            ShareParams(text: PilgrimModeStrings.hotelShare(hotel.name, hotel.addressAr, link.toString())),
          ),
        ),
      ],
    );
  }
}
