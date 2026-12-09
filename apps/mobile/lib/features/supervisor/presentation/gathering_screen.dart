import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets.dart';
import '../../pilgrim/presentation/pilgrim_widgets.dart' show callNumber, whatsappNumber;
import '../data/supervisor_actions.dart';
import '../domain/supervisor_logic.dart';
import '../supervisor_providers.dart';
import 'supervisor_widgets.dart';

enum _Filter { all, missing }

/// One gathering's attendance: tap = present, tap again = undo, "معتذر",
/// a live counter, search, "الغايبين بس", call/WhatsApp, and "إنهاء التجمع".
class GatheringScreen extends ConsumerStatefulWidget {
  const GatheringScreen({super.key, required this.gatheringId});

  final String gatheringId;

  @override
  ConsumerState<GatheringScreen> createState() => _GatheringScreenState();
}

class _GatheringScreenState extends ConsumerState<GatheringScreen> {
  var _query = '';
  var _filter = _Filter.all;
  var _closing = false;

  Future<void> _close(Trip trip, Gathering g, int missing) async {
    if (!await confirmAction(context, SupervisorModeStrings.confirmClose(missing), confirmLabel: SupervisorModeStrings.close)) {
      return;
    }
    setState(() => _closing = true);
    String result;
    try {
      await ref.read(supervisorActionsProvider).closeGathering(trip.id, g.id);
      result = SupervisorModeStrings.closedDone;
    } on SupervisorActionException catch (e) {
      result = e.offline ? SupervisorModeStrings.closeNeedsInternet : SupervisorModeStrings.closeFailed;
    }
    if (!mounted) return;
    setState(() => _closing = false);
    await showMessage(context, result);
  }

  @override
  Widget build(BuildContext context) {
    final gatherings = ref.watch(gatheringsProvider).value ?? const <Gathering>[];
    Gathering? gathering;
    for (final g in gatherings) {
      if (g.id == widget.gatheringId) gathering = g;
    }
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(middle: Text(gathering?.title ?? SupervisorModeStrings.gatheringsTitle)),
      child: SafeArea(
        child: SupervisorTripBody(
          builder: (trip) {
            final g = gathering;
            if (g == null) return const Center(child: CupertinoActivityIndicator(radius: 16));
            final pilgrims = ref.watch(tripPilgrimsProvider).value ?? const <Pilgrim>[];
            final marks = ref.watch(attendanceProvider(g.id)).value ?? const <String, Attendance>{};
            final summary = SupervisorLogic.summarize(pilgrims, marks);
            final missingIds = {for (final p in summary.missing) p.id};
            final shown = [
              for (final p in pilgrims)
                if (SupervisorLogic.matches(p, _query) && (_filter == _Filter.all || missingIds.contains(p.id))) p,
            ];
            final open = g.status == GatheringStatus.open;
            return Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.all(AppDimens.spaceMd),
                    children: [
                      _Header(gathering: g, summary: summary),
                      const SizedBox(height: AppDimens.spaceMd),
                      CupertinoSearchTextField(
                        placeholder: SupervisorModeStrings.search,
                        style: AppTextStyles.body,
                        onChanged: (v) => setState(() => _query = v),
                      ),
                      const SizedBox(height: AppDimens.spaceSm),
                      SizedBox(
                        width: double.infinity,
                        child: CupertinoSlidingSegmentedControl<_Filter>(
                          groupValue: _filter,
                          onValueChanged: (v) => setState(() => _filter = v ?? _Filter.all),
                          children: {
                            _Filter.all: Padding(
                              padding: const EdgeInsets.symmetric(vertical: AppDimens.spaceSm),
                              child: Text(SupervisorModeStrings.everyone, style: AppTextStyles.body),
                            ),
                            _Filter.missing: Padding(
                              padding: const EdgeInsets.symmetric(vertical: AppDimens.spaceSm),
                              child: Text(
                                '${SupervisorModeStrings.absentOnly} (${summary.missing.length})',
                                style: AppTextStyles.body,
                              ),
                            ),
                          },
                        ),
                      ),
                      const SizedBox(height: AppDimens.spaceSm),
                      Text(SupervisorModeStrings.tapHint, style: AppTextStyles.secondary),
                      const SizedBox(height: AppDimens.spaceSm),
                      if (pilgrims.isEmpty)
                        _Empty(SupervisorModeStrings.noPilgrims)
                      else if (shown.isEmpty)
                        _Empty(
                          _filter == _Filter.missing && _query.trim().isEmpty
                              ? SupervisorModeStrings.nobodyAbsent
                              : SupervisorModeStrings.noMatch,
                        ),
                      for (final p in shown)
                        _AttendanceRow(tripId: trip.id, gatheringId: g.id, pilgrim: p, mark: marks[p.id]),
                    ],
                  ),
                ),
                if (open)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(AppDimens.spaceMd, AppDimens.spaceSm, AppDimens.spaceMd, AppDimens.spaceMd),
                    child: BigButton(
                      label: SupervisorModeStrings.close,
                      icon: CupertinoIcons.flag_circle_fill,
                      busy: _closing,
                      onPressed: () => _close(trip, g, summary.missing.length),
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

class _Header extends StatelessWidget {
  const _Header({required this.gathering, required this.summary});

  final Gathering gathering;
  final AttendanceSummary summary;

  @override
  Widget build(BuildContext context) {
    final g = gathering;
    return InfoCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('${TripActivityRules.gatheringType(g.type)} · ${Fmt.dateTime(g.scheduledAt)}', style: AppTextStyles.secondary),
          if (g.locationText.isNotEmpty) Text(g.locationText, style: AppTextStyles.body),
          const SizedBox(height: AppDimens.spaceSm),
          Text(
            SupervisorModeStrings.presentOf(summary.present, summary.total),
            style: AppTextStyles.largeTitle.copyWith(color: AppColors.primary),
          ),
          if (summary.excused > 0)
            Text(SupervisorModeStrings.excusedCount(summary.excused), style: AppTextStyles.body.copyWith(color: AppColors.warning)),
          if (g.status == GatheringStatus.closed) ...[
            const SizedBox(height: AppDimens.spaceSm),
            Row(
              children: [
                const Icon(CupertinoIcons.checkmark_seal_fill, color: AppColors.success),
                const SizedBox(width: AppDimens.spaceXs),
                Text(
                  SupervisorModeStrings.gatheringClosed,
                  style: AppTextStyles.body.copyWith(color: AppColors.success, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _Empty extends StatelessWidget {
  const _Empty(this.message);

  final String message;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: AppDimens.spaceLg),
    child: Text(message, style: AppTextStyles.secondary, textAlign: TextAlign.center),
  );
}

class _AttendanceRow extends ConsumerWidget {
  const _AttendanceRow({required this.tripId, required this.gatheringId, required this.pilgrim, required this.mark});

  final String tripId;
  final String gatheringId;
  final Pilgrim pilgrim;
  final Attendance? mark;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final status = mark?.status;
    final present = status == AttendanceStatus.present;
    final missing = status == null || status == AttendanceStatus.absent;
    final phone = pilgrim.phone?.trim() ?? '';
    final actions = ref.read(supervisorActionsProvider);
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimens.spaceSm),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: present ? AppColors.success.withValues(alpha: 0.10) : AppColors.surface,
          borderRadius: BorderRadius.circular(AppDimens.radiusLg),
          border: Border.all(color: present ? AppColors.success : AppColors.gold.withValues(alpha: 0.25), width: present ? 2 : 1),
        ),
        child: Column(
          children: [
            Semantics(
              button: true,
              label: pilgrim.fullNameAr,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () => actions.mark(tripId, gatheringId, pilgrim.id, SupervisorLogic.onTap(status)),
                child: Padding(
                  padding: const EdgeInsets.all(AppDimens.spaceSm),
                  child: Row(
                    children: [
                      PilgrimAvatar(pilgrim: pilgrim),
                      const SizedBox(width: AppDimens.spaceSm),
                      Expanded(child: Text(pilgrim.fullNameAr, style: AppTextStyles.title)),
                      AttendanceChip(status: status),
                    ],
                  ),
                ),
              ),
            ),
            if (missing)
              Padding(
                padding: const EdgeInsets.fromLTRB(AppDimens.spaceSm, 0, AppDimens.spaceSm, AppDimens.spaceSm),
                child: Wrap(
                  spacing: AppDimens.spaceSm,
                  runSpacing: AppDimens.spaceSm,
                  children: [
                    SmallAction(
                      label: SupervisorModeStrings.markExcused,
                      icon: CupertinoIcons.pause_circle,
                      color: AppColors.warning,
                      onPressed: () => actions.mark(tripId, gatheringId, pilgrim.id, AttendanceStatus.excused),
                    ),
                    if (phone.isNotEmpty) ...[
                      SmallAction(
                        label: PilgrimModeStrings.call,
                        icon: CupertinoIcons.phone_fill,
                        onPressed: () => callNumber(context, ref, phone),
                      ),
                      SmallAction(
                        label: PilgrimModeStrings.whatsapp,
                        icon: CupertinoIcons.chat_bubble_2_fill,
                        onPressed: () => whatsappNumber(context, ref, phone),
                      ),
                    ],
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
