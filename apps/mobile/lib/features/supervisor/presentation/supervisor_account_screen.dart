import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets.dart';
import '../../pilgrim/presentation/account_screens.dart' show confirmLogout;
import '../supervisor_providers.dart';

/// حسابي (supervisor): profile, the trips they lead (pick which one the
/// tabs show), logout.
class SupervisorAccountScreen extends ConsumerWidget {
  const SupervisorAccountScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final me = ref.watch(mySupervisorProfileProvider).value;
    final trips = ref.watch(assignedTripsProvider).value ?? const <Trip>[];
    final current = ref.watch(currentTripIdProvider);
    final numbers = [
      if (me != null && me.egyptPhone.trim().isNotEmpty) (PilgrimModeStrings.egyptNumber, me.egyptPhone.trim()),
      if ((me?.saudiPhone ?? '').trim().isNotEmpty) (PilgrimModeStrings.saudiNumber, me!.saudiPhone!.trim()),
    ];
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text(SupervisorModeStrings.accountTitle)),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppDimens.spaceMd),
          children: [
            InfoCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      ClipOval(
                        child: SizedBox(
                          width: 64,
                          height: 64,
                          child: CoverImage(url: me?.photoUrl, height: 64, icon: CupertinoIcons.person_fill),
                        ),
                      ),
                      const SizedBox(width: AppDimens.spaceMd),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(me?.name ?? '', style: AppTextStyles.title),
                            Text(SupervisorModeStrings.role, style: AppTextStyles.secondary),
                          ],
                        ),
                      ),
                    ],
                  ),
                  for (final (label, number) in numbers) ...[
                    const SizedBox(height: AppDimens.spaceSm),
                    Text(label, style: AppTextStyles.secondary),
                    Directionality(textDirection: TextDirection.ltr, child: Text(number, style: AppTextStyles.body)),
                  ],
                ],
              ),
            ),
            const SizedBox(height: AppDimens.spaceLg),
            const SectionTitle(icon: CupertinoIcons.airplane, title: SupervisorModeStrings.myTrips),
            if (trips.isEmpty) Text(SupervisorModeStrings.noTrip, style: AppTextStyles.secondary),
            for (final t in trips)
              Padding(
                padding: const EdgeInsets.only(bottom: AppDimens.spaceSm),
                child: GestureDetector(
                  onTap: () => ref.read(selectedTripProvider.notifier).select(t.id),
                  child: Semantics(
                    button: true,
                    selected: t.id == current,
                    child: InfoCard(
                      child: Row(
                        children: [
                          Icon(
                            t.id == current ? CupertinoIcons.checkmark_circle_fill : CupertinoIcons.circle,
                            color: t.id == current ? AppColors.primary : AppColors.textSecondary,
                            size: 28,
                          ),
                          const SizedBox(width: AppDimens.spaceSm),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(t.name, style: AppTextStyles.title),
                                Text(
                                  '${Fmt.date(t.startDate)} – ${Fmt.date(t.endDate)}',
                                  style: AppTextStyles.secondary,
                                ),
                                if (t.id == current)
                                  Text(
                                    SupervisorModeStrings.currentTrip,
                                    style: AppTextStyles.body.copyWith(color: AppColors.primary, fontWeight: FontWeight.w600),
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            const SizedBox(height: AppDimens.spaceLg),
            BigButton(
              label: LoginStrings.logout,
              icon: CupertinoIcons.square_arrow_right,
              filled: false,
              onPressed: () => confirmLogout(context, ref),
            ),
            const SizedBox(height: AppDimens.spaceSm),
            const PrivacyPolicyLink(),
            const SizedBox(height: AppDimens.spaceLg),
            const Center(child: EnvironmentBadge()),
          ],
        ),
      ),
    );
  }
}
