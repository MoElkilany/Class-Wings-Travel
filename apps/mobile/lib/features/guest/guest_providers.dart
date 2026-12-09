import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/providers.dart';
import '../../core/widgets.dart';
import '../../core/telemetry.dart';

/// Published trips, soonest first (drafts are staff-only by rules).
final publishedTripsProvider = StreamProvider<List<Trip>>((ref) => ref.watch(tripRepositoryProvider).watchPublished());

/// One trip (published, ongoing or completed — any non-draft is public).
final tripProvider = StreamProvider.family<Trip?, String>((ref, id) => ref.watch(tripRepositoryProvider).watch(id));

/// Published, not-expired offers in display order.
final liveOffersProvider = StreamProvider<List<Offer>>(
  (ref) => ref.watch(offerRepositoryProvider).watchPublished().map((offers) {
    final now = DateTime.now();
    return offers.where((o) => o.isLive(now)).toList()..sort(ContentHelpers.compareOffers);
  }),
);

/// Published guide topics that have files, in display order.
final publishedGuidesProvider = StreamProvider<List<Guide>>(
  (ref) => ref
      .watch(guideRepositoryProvider)
      .watchPublished()
      .map((guides) => guides.where((g) => g.hasContent).toList()..sort(ContentHelpers.compareGuides)),
);

final guideProvider = Provider.family<AsyncValue<Guide?>, String>(
  (ref, id) => ref.watch(publishedGuidesProvider).whenData((guides) => guides.where((g) => g.id == id).firstOrNull),
);

/// Cheapest room price of a trip (the "starts from" figure).
int lowestPrice(RoomPrices p) =>
    [p.quad, p.triple, p.double].where((v) => v > 0).fold(0, (min, v) => min == 0 || v < min ? v : min);

/// Opens a WhatsApp chat with the sales number from `settings/app`, with
/// [message] prefilled. Explains in Arabic when that is not possible.
/// The caller must watch [appSettingsProvider] (as [WhatsappButton] does).
Future<void> askOnWhatsapp(BuildContext context, WidgetRef ref, String message) async {
  String phone;
  try {
    phone = (await ref.read(appSettingsProvider.future)).salesWhatsapp;
  } catch (_) {
    phone = '';
  }
  if (!context.mounted) return;
  if (phone.isEmpty) {
    await showMessage(context, GuestStrings.whatsappUnavailable);
    return;
  }
  ref.read(analyticsProvider).event(AnalyticsEvents.whatsappTap);
  final ok = await ref.read(urlLauncherProvider)(AppLinks.whatsapp(phone, message));
  if (!ok && context.mounted) await showMessage(context, GuestStrings.whatsappFailed);
}

/// Green-free WhatsApp button (brand purple; the icon and words say what it is).
class WhatsappButton extends ConsumerWidget {
  const WhatsappButton({super.key, required this.message, this.label = GuestStrings.askWhatsapp});

  final String message;
  final String label;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Keeps settings/app loaded (an unwatched stream provider is paused).
    ref.watch(appSettingsProvider);
    return BigButton(
      label: label,
      icon: CupertinoIcons.chat_bubble_2_fill,
      onPressed: () => askOnWhatsapp(context, ref, message),
    );
  }
}
