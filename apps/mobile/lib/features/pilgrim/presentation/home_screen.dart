import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/routes.dart';
import '../../../core/widgets.dart';
import '../../guest/guest_providers.dart';
import '../../guest/presentation/offers_screen.dart';
import '../domain/pilgrim_logic.dart';
import '../pilgrim_providers.dart';
import 'pilgrim_widgets.dart';

/// Clock for the pilgrim screens; replaced in tests.
final clockProvider = Provider<DateTime Function()>((_) => DateTime.now);

/// الرئيسية: countdown, next step, emergency, supervisors, offers.
class PilgrimHomeScreen extends ConsumerWidget {
  const PilgrimHomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text(MobileTabStrings.home)),
      child: SafeArea(
        child: PilgrimDataBody(
          builder: (booking, trip) {
            final now = ref.watch(clockProvider)();
            final offers = ref.watch(liveOffersProvider).value ?? const <Offer>[];
            final sup = trip.supervisorIds;
            return ListView(
              padding: const EdgeInsets.all(AppDimens.spaceMd),
              children: [
                _Header(booking: booking, trip: trip, now: now),
                const SizedBox(height: AppDimens.spaceMd),
                _NextStepCard(booking: booking, trip: trip, now: now),
                const SizedBox(height: AppDimens.spaceMd),
                BigButton(
                  label: '${PilgrimModeStrings.emergency} — ${PilgrimModeStrings.emergencyHint}',
                  icon: CupertinoIcons.exclamationmark_triangle_fill,
                  color: AppColors.danger,
                  onPressed: () => context.go(Routes.pilgrimEmergency),
                ),
                const SectionTitle(icon: CupertinoIcons.person_2_fill, title: PilgrimModeStrings.supervisors),
                if (sup.primary.isEmpty && (sup.backup ?? '').isEmpty)
                  Text(PilgrimModeStrings.noSupervisor, style: AppTextStyles.secondary),
                if (sup.primary.isNotEmpty)
                  SupervisorCard(supervisorId: sup.primary, label: PilgrimModeStrings.primarySupervisor),
                if ((sup.backup ?? '').isNotEmpty)
                  SupervisorCard(supervisorId: sup.backup!, label: PilgrimModeStrings.backupSupervisor),
                if (offers.isNotEmpty) ...[
                  const SectionTitle(icon: CupertinoIcons.tag_fill, title: PilgrimModeStrings.offers),
                  for (final o in offers)
                    Padding(
                      padding: const EdgeInsets.only(bottom: AppDimens.spaceMd),
                      child: OfferCard(offer: o, showTripLink: false),
                    ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.booking, required this.trip, required this.now});

  final Booking booking;
  final Trip trip;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final first = booking.payerName.trim().split(RegExp(r'\s+')).first;
    final countdown = switch (PilgrimLogic.phase(trip, now)) {
      TripPhase.before => PilgrimModeStrings.daysToGo(PilgrimLogic.daysUntil(trip, now)),
      TripPhase.during => PilgrimModeStrings.dayOfTrip(PilgrimLogic.dayOfTrip(trip, now), PilgrimLogic.totalDays(trip)),
      TripPhase.after => PilgrimModeStrings.tripEnded,
    };
    return Container(
      padding: const EdgeInsets.all(AppDimens.spaceLg),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primaryDark, AppColors.primary],
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
        ),
        borderRadius: BorderRadius.circular(AppDimens.radiusLg),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            first.isEmpty ? PilgrimModeStrings.greetingNoName : PilgrimModeStrings.greeting(first),
            style: AppTextStyles.title.copyWith(color: AppColors.surface),
          ),
          const SizedBox(height: AppDimens.spaceXs),
          Text(trip.name, style: AppTextStyles.body.copyWith(color: AppColors.surface)),
          Text(Fmt.date(trip.startDate), style: AppTextStyles.body.copyWith(color: AppColors.surface)),
          const SizedBox(height: AppDimens.spaceMd),
          Row(
            children: [
              const Icon(CupertinoIcons.clock_fill, color: AppColors.gold, size: 32),
              const SizedBox(width: AppDimens.spaceSm),
              Expanded(
                child: Text(countdown, style: AppTextStyles.largeTitle.copyWith(color: AppColors.gold)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _NextStepCard extends ConsumerWidget {
  const _NextStepCard({required this.booking, required this.trip, required this.now});

  final Booking booking;
  final Trip trip;
  final DateTime now;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final visas = ref.watch(visasProvider);
    final step = PilgrimLogic.nextStep(
      trip: trip,
      now: now,
      docsNeeded: ref.watch(docsNeededProvider),
      remaining: booking.status == BookingStatus.cancelled ? 0 : booking.remainingAmount,
      visasReady: PilgrimLogic.visasReady(visas.map((v) => v.$2)),
    );
    final (IconData icon, String title, String body, String? action, String? route) = switch (step.kind) {
      NextStepKind.documents => (
        CupertinoIcons.doc_text_fill,
        PilgrimModeStrings.docsNeeded(step.count),
        PilgrimModeStrings.docsNeededBody,
        PilgrimModeStrings.openDocuments,
        Routes.pilgrimDocuments,
      ),
      NextStepKind.payment => (
        CupertinoIcons.creditcard_fill,
        PilgrimModeStrings.remainingToPay(Fmt.money(step.count)),
        PilgrimModeStrings.remainingBody,
        PilgrimModeStrings.openPayments,
        Routes.pilgrimPayments,
      ),
      NextStepKind.visaPending => (
        CupertinoIcons.hourglass,
        PilgrimModeStrings.visaPending,
        PilgrimModeStrings.visaPendingBody,
        null,
        null,
      ),
      NextStepKind.visaReady => (
        CupertinoIcons.checkmark_seal_fill,
        PilgrimModeStrings.visaReady,
        PilgrimModeStrings.visaReadyBody,
        PilgrimModeStrings.openDocuments,
        Routes.pilgrimDocuments,
      ),
      NextStepKind.airport => (
        CupertinoIcons.airplane,
        PilgrimModeStrings.airportTitle,
        PilgrimModeStrings.airportBody(Fmt.dateTime(step.flight!.departAt), trip.assemblyPoint ?? ''),
        null,
        null,
      ),
      NextStepKind.today => (
        CupertinoIcons.sun_max_fill,
        step.program == null ? PilgrimModeStrings.todayFallback : PilgrimModeStrings.today(step.program!.title),
        step.program == null || step.program!.details.isEmpty
            ? PilgrimModeStrings.todayFallbackBody
            : step.program!.details,
        null,
        null,
      ),
      NextStepKind.ended => (
        CupertinoIcons.heart_fill,
        PilgrimModeStrings.welcomeBack,
        PilgrimModeStrings.welcomeBackBody,
        null,
        null,
      ),
    };
    return InfoCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(PilgrimModeStrings.nextStep, style: AppTextStyles.secondary.copyWith(color: AppColors.goldText)),
          const SizedBox(height: AppDimens.spaceXs),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, color: AppColors.gold, size: 30),
              const SizedBox(width: AppDimens.spaceSm),
              Expanded(child: Text(title, style: AppTextStyles.title)),
            ],
          ),
          const SizedBox(height: AppDimens.spaceXs),
          Text(body, style: AppTextStyles.body),
          if (action != null && route != null) ...[
            const SizedBox(height: AppDimens.spaceMd),
            BigButton(label: action, icon: CupertinoIcons.chevron_left, onPressed: () => context.go(route)),
          ],
        ],
      ),
    );
  }
}
