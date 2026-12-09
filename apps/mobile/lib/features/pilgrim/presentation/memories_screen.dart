import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/routes.dart';
import '../../../core/providers.dart';
import '../../../core/widgets.dart';
import '../domain/pilgrim_logic.dart';
import '../pilgrim_providers.dart';
import 'pilgrim_widgets.dart';
import 'trip_screen.dart';

/// ذكرياتي is open once the trip is over (by date, or staff marked it completed).
bool memoriesOpen(Trip trip, DateTime now) =>
    CertificateRules.isReady(trip) || PilgrimLogic.phase(trip, now) == TripPhase.after;

/// ذكرياتي: the booking's trip after it ends: the certificate of each pilgrim
/// in the booking and the trip album. Stays as long as the login works.
class MemoriesScreen extends ConsumerWidget {
  const MemoriesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final now = ref.watch(clockProvider)();
    final pilgrims = ref.watch(myPilgrimsProvider).value ?? const <Pilgrim>[];
    final photos = ref.watch(tripPhotosProvider).value ?? const <TripPhoto>[];
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text(PilgrimModeStrings.memories)),
      child: SafeArea(
        child: PilgrimDataBody(
          builder: (booking, trip) {
            if (!memoriesOpen(trip, now)) {
              return const MessageView(icon: CupertinoIcons.photo_on_rectangle, message: PilgrimModeStrings.memoriesAfterTrip);
            }
            return ListView(
              padding: const EdgeInsets.all(AppDimens.spaceMd),
              children: [
                InfoCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(trip.name, style: AppTextStyles.title),
                      Text('${Fmt.date(trip.startDate)} – ${Fmt.date(trip.endDate)}', style: AppTextStyles.secondary),
                    ],
                  ),
                ),
                const SizedBox(height: AppDimens.spaceMd),
                const SectionTitle(icon: CupertinoIcons.rosette, title: PilgrimModeStrings.certificate),
                if (!CertificateRules.isReady(trip))
                  Text(PilgrimModeStrings.certificateNotReady, style: AppTextStyles.secondary)
                else
                  for (final p in pilgrims)
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppDimens.spaceSm),
                      child: BigButton(
                        label: pilgrims.length == 1 ? PilgrimModeStrings.openCertificate : PilgrimModeStrings.certificateFor(p.fullNameAr),
                        icon: CupertinoIcons.rosette,
                        onPressed: () => context.go(Routes.pilgrimCertificate(p.id)),
                      ),
                    ),
                const SectionTitle(icon: CupertinoIcons.photo_on_rectangle, title: PilgrimModeStrings.album),
                if (photos.isEmpty)
                  Text(PilgrimModeStrings.albumEmpty, style: AppTextStyles.secondary)
                else
                  AlbumGrid(photos: photos),
              ],
            );
          },
        ),
      ),
    );
  }
}
