import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/routes.dart';
import '../../../core/providers.dart';
import '../../../core/widgets.dart';
import '../data/supervisor_actions.dart';
import '../domain/supervisor_logic.dart';
import '../supervisor_providers.dart';
import 'supervisor_widgets.dart';
import '../../../core/telemetry.dart';

/// التجمعات: "new gathering" on top, then open gatherings, then past ones.
class GatheringsScreen extends ConsumerWidget {
  const GatheringsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text(SupervisorModeStrings.gatheringsTitle)),
      child: SafeArea(
        child: SupervisorTripBody(
          builder: (trip) {
            final gatherings = ref.watch(gatheringsProvider).value ?? const <Gathering>[];
            return ListView(
              padding: const EdgeInsets.all(AppDimens.spaceMd),
              children: [
                Text(trip.name, style: AppTextStyles.secondary),
                const SizedBox(height: AppDimens.spaceSm),
                BigButton(
                  label: SupervisorModeStrings.newGathering,
                  icon: CupertinoIcons.add_circled_solid,
                  onPressed: () => context.push(Routes.supervisorNewGathering),
                ),
                const SizedBox(height: AppDimens.spaceMd),
                if (gatherings.isEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: AppDimens.spaceLg),
                    child: Text(
                      SupervisorModeStrings.noGatherings,
                      style: AppTextStyles.secondary,
                      textAlign: TextAlign.center,
                    ),
                  ),
                for (final g in gatherings) _GatheringCard(gathering: g),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _GatheringCard extends ConsumerWidget {
  const _GatheringCard({required this.gathering});

  final Gathering gathering;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final g = gathering;
    final pilgrims = ref.watch(tripPilgrimsProvider).value ?? const <Pilgrim>[];
    final marks = ref.watch(attendanceProvider(g.id)).value ?? const <String, Attendance>{};
    final summary = SupervisorLogic.summarize(pilgrims, marks);
    final open = g.status == GatheringStatus.open;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimens.spaceSm),
      child: GestureDetector(
        onTap: () => context.push(Routes.supervisorGathering(g.id)),
        child: Semantics(
          button: true,
          child: InfoCard(
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(g.title, style: AppTextStyles.title),
                      Text(
                        '${TripActivityRules.gatheringType(g.type)} · ${Fmt.dateTime(g.scheduledAt)}',
                        style: AppTextStyles.secondary,
                      ),
                      if (g.locationText.isNotEmpty) Text(g.locationText, style: AppTextStyles.secondary),
                      const SizedBox(height: AppDimens.spaceXs),
                      Row(
                        children: [
                          Icon(
                            open ? CupertinoIcons.clock_fill : CupertinoIcons.checkmark_seal_fill,
                            size: 20,
                            color: open ? AppColors.gold : AppColors.success,
                          ),
                          const SizedBox(width: AppDimens.spaceXs),
                          Text(
                            open ? SupervisorModeStrings.open : SupervisorModeStrings.closed,
                            style: AppTextStyles.body.copyWith(
                              color: open ? AppColors.goldText : AppColors.success,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: AppDimens.spaceMd),
                          Flexible(
                            child: Text(
                              SupervisorModeStrings.presentOf(summary.present, summary.total),
                              style: AppTextStyles.body,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const Icon(CupertinoIcons.chevron_left, color: AppColors.textSecondary),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// New gathering: type, title (defaults to the type), time, place.
class NewGatheringScreen extends ConsumerStatefulWidget {
  const NewGatheringScreen({super.key});

  @override
  ConsumerState<NewGatheringScreen> createState() => _NewGatheringScreenState();
}

class _NewGatheringScreenState extends ConsumerState<NewGatheringScreen> {
  final _title = TextEditingController();
  final _place = TextEditingController();
  var _type = GatheringType.visit;
  late DateTime _at;

  @override
  void initState() {
    super.initState();
    // Half an hour from now, on a 5-minute mark.
    final now = ref.read(clockProvider)().add(const Duration(minutes: 30));
    _at = DateTime(now.year, now.month, now.day, now.hour, now.minute - now.minute % 5 + 5);
  }

  @override
  void dispose() {
    _title.dispose();
    _place.dispose();
    super.dispose();
  }

  Future<void> _pickTime() async {
    var picked = _at;
    await showCupertinoModalPopup<void>(
      context: context,
      builder: (ctx) => Container(
        height: 320,
        color: AppColors.surface,
        child: SafeArea(
          top: false,
          child: Column(
            children: [
              Align(
                alignment: AlignmentDirectional.centerEnd,
                child: CupertinoButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  child: const Text(CommonStrings.confirm),
                ),
              ),
              Expanded(
                child: CupertinoDatePicker(
                  initialDateTime: _at,
                  minuteInterval: 5,
                  use24hFormat: false,
                  onDateTimeChanged: (d) => picked = d,
                ),
              ),
            ],
          ),
        ),
      ),
    );
    setState(() => _at = picked);
  }

  void _create(String tripId) {
    final title = _title.text.trim();
    ref.read(analyticsProvider).event(AnalyticsEvents.gatheringCreated, {'type': _type.name});
    final id = ref.read(supervisorActionsProvider).createGathering(
      tripId,
      type: _type,
      title: title.isEmpty ? TripActivityRules.gatheringType(_type) : title,
      scheduledAt: _at,
      locationText: _place.text.trim(),
    );
    context.pushReplacement(Routes.supervisorGathering(id));
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text(SupervisorModeStrings.newGathering)),
      child: SafeArea(
        child: SupervisorTripBody(
          builder: (trip) => ListView(
            padding: const EdgeInsets.all(AppDimens.spaceMd),
            children: [
              Text(SupervisorModeStrings.type, style: AppTextStyles.title),
              const SizedBox(height: AppDimens.spaceSm),
              Wrap(
                spacing: AppDimens.spaceSm,
                runSpacing: AppDimens.spaceSm,
                children: [
                  for (final t in GatheringType.values)
                    _TypeChoice(
                      label: TripActivityRules.gatheringType(t),
                      selected: t == _type,
                      onTap: () => setState(() => _type = t),
                    ),
                ],
              ),
              const SizedBox(height: AppDimens.spaceLg),
              Text(SupervisorModeStrings.title, style: AppTextStyles.title),
              const SizedBox(height: AppDimens.spaceSm),
              CupertinoTextField(
                controller: _title,
                placeholder: SupervisorModeStrings.titleHint,
                style: AppTextStyles.body,
                padding: const EdgeInsets.all(AppDimens.spaceMd),
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: AppDimens.spaceLg),
              Text(SupervisorModeStrings.time, style: AppTextStyles.title),
              const SizedBox(height: AppDimens.spaceSm),
              BigButton(
                label: Fmt.dateTime(_at),
                icon: CupertinoIcons.clock,
                filled: false,
                onPressed: _pickTime,
              ),
              const SizedBox(height: AppDimens.spaceLg),
              Text(SupervisorModeStrings.place, style: AppTextStyles.title),
              const SizedBox(height: AppDimens.spaceSm),
              CupertinoTextField(
                controller: _place,
                placeholder: SupervisorModeStrings.placeHint,
                style: AppTextStyles.body,
                padding: const EdgeInsets.all(AppDimens.spaceMd),
              ),
              const SizedBox(height: AppDimens.spaceXl),
              BigButton(
                label: SupervisorModeStrings.create,
                icon: CupertinoIcons.bell_fill,
                onPressed: () => _create(trip.id),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TypeChoice extends StatelessWidget {
  const _TypeChoice({required this.label, required this.selected, required this.onTap});

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final fg = selected ? AppColors.surface : AppColors.primary;
    return Semantics(
      selected: selected,
      button: true,
      child: CupertinoButton(
        minimumSize: const Size(AppDimens.minTapTarget, AppDimens.minTapTarget),
        padding: const EdgeInsets.symmetric(horizontal: AppDimens.spaceMd),
        color: selected ? AppColors.primary : AppColors.surface,
        borderRadius: BorderRadius.circular(AppDimens.radiusMd),
        onPressed: onTap,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (selected) ...[
              Icon(CupertinoIcons.checkmark_alt, color: fg, size: 20),
              const SizedBox(width: AppDimens.spaceXs),
            ],
            Text(label, style: AppTextStyles.body.copyWith(color: fg, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}
