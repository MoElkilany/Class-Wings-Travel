import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/widgets.dart';
import '../../pilgrim/presentation/trip_screen.dart' show AlbumGrid;
import '../data/supervisor_actions.dart';
import '../supervisor_providers.dart';
import 'supervisor_widgets.dart';
import '../../../core/telemetry.dart';

/// الرحلة: milestone buttons, the album with upload, and a broadcast message.
class SupervisorTripScreen extends ConsumerWidget {
  const SupervisorTripScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text(SupervisorModeStrings.tripTitle)),
      child: SafeArea(
        child: SupervisorTripBody(
          // A short page: build it all (no lazy list), so nothing is lost on scroll.
          builder: (trip) => SingleChildScrollView(
            padding: const EdgeInsets.all(AppDimens.spaceMd),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
              Text(trip.name, style: AppTextStyles.secondary),
              const SizedBox(height: AppDimens.spaceSm),
              _Milestones(tripId: trip.id),
              const SizedBox(height: AppDimens.spaceLg),
              _Broadcast(tripId: trip.id),
              const SizedBox(height: AppDimens.spaceLg),
                _Album(tripId: trip.id),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Milestones extends ConsumerStatefulWidget {
  const _Milestones({required this.tripId});

  final String tripId;

  @override
  ConsumerState<_Milestones> createState() => _MilestonesState();
}

class _MilestonesState extends ConsumerState<_Milestones> {
  final _custom = TextEditingController();

  @override
  void dispose() {
    _custom.dispose();
    super.dispose();
  }

  Future<void> _record(MilestoneKey key, String label) async {
    if (!await confirmAction(context, SupervisorModeStrings.confirmMilestone(label))) return;
    ref.read(supervisorActionsProvider).recordMilestone(widget.tripId, key, label: label);
    ref.read(analyticsProvider).event(AnalyticsEvents.milestoneRecorded, {'key': key.name});
    if (key == MilestoneKey.custom) _custom.clear();
  }

  Future<void> _remove(Milestone m) async {
    if (!await confirmAction(
      context,
      SupervisorModeStrings.confirmUndo(m.labelAr),
      confirmLabel: SupervisorModeStrings.undoMilestone,
      destructive: true,
    )) {
      return;
    }
    ref.read(supervisorActionsProvider).removeMilestone(widget.tripId, m.id);
  }

  @override
  Widget build(BuildContext context) {
    final done = ref.watch(milestonesProvider).value ?? const <Milestone>[];
    final byKey = {for (final m in done) if (m.key != MilestoneKey.custom) m.key: m};
    final custom = [for (final m in done) if (m.key == MilestoneKey.custom) m];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionTitle(icon: CupertinoIcons.flag_fill, title: SupervisorModeStrings.milestones),
        Text(SupervisorModeStrings.milestonesHint, style: AppTextStyles.secondary),
        const SizedBox(height: AppDimens.spaceSm),
        for (final key in TripActivityRules.milestoneOrder)
          if (byKey[key] case final m?)
            _DoneMilestone(milestone: m, onRemove: () => _remove(m))
          else
            Padding(
              padding: const EdgeInsets.only(bottom: AppDimens.spaceSm),
              child: BigButton(
                label: TripActivityRules.milestoneLabel(key),
                icon: CupertinoIcons.flag,
                filled: false,
                onPressed: () => _record(key, TripActivityRules.milestoneLabel(key)),
              ),
            ),
        for (final m in custom) _DoneMilestone(milestone: m, onRemove: () => _remove(m)),
        const SizedBox(height: AppDimens.spaceSm),
        Text(SupervisorModeStrings.customMilestone, style: AppTextStyles.title),
        const SizedBox(height: AppDimens.spaceXs),
        CupertinoTextField(
          controller: _custom,
          placeholder: SupervisorModeStrings.customHint,
          style: AppTextStyles.body,
          padding: const EdgeInsets.all(AppDimens.spaceMd),
        ),
        const SizedBox(height: AppDimens.spaceSm),
        BigButton(
          label: SupervisorModeStrings.send,
          icon: CupertinoIcons.flag_fill,
          onPressed: () {
            final text = _custom.text.trim();
            if (text.isNotEmpty) _record(MilestoneKey.custom, text);
          },
        ),
      ],
    );
  }
}

class _DoneMilestone extends StatelessWidget {
  const _DoneMilestone({required this.milestone, required this.onRemove});

  final Milestone milestone;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppDimens.spaceSm),
      child: InfoCard(
        child: Row(
          children: [
            const Icon(CupertinoIcons.checkmark_circle_fill, color: AppColors.success, size: 28),
            const SizedBox(width: AppDimens.spaceSm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(milestone.labelAr, style: AppTextStyles.title),
                  Text(
                    '${SupervisorModeStrings.milestoneDone} · ${Fmt.dateTime(milestone.at)}',
                    style: AppTextStyles.secondary,
                  ),
                ],
              ),
            ),
            CupertinoButton(
              minimumSize: const Size(AppDimens.minTapTarget, AppDimens.minTapTarget),
              padding: EdgeInsets.zero,
              onPressed: onRemove,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    CupertinoIcons.trash,
                    color: AppColors.textSecondary,
                    semanticLabel: SupervisorModeStrings.undoMilestone,
                  ),
                  const SizedBox(width: AppDimens.spaceXs),
                  Text(CommonStrings.delete, style: AppTextStyles.secondary),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Broadcast extends ConsumerStatefulWidget {
  const _Broadcast({required this.tripId});

  final String tripId;

  @override
  ConsumerState<_Broadcast> createState() => _BroadcastState();
}

class _BroadcastState extends ConsumerState<_Broadcast> {
  final _text = TextEditingController();
  var _sending = false;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final message = _text.text.trim();
    if (message.isEmpty) {
      await showMessage(context, SupervisorModeStrings.broadcastEmpty);
      return;
    }
    if (!await confirmAction(context, SupervisorModeStrings.confirmBroadcast, confirmLabel: SupervisorModeStrings.send)) {
      return;
    }
    setState(() => _sending = true);
    String result;
    try {
      await ref.read(supervisorActionsProvider).broadcast(widget.tripId, message);
      _text.clear();
      result = SupervisorModeStrings.broadcastSent;
      ref.read(analyticsProvider).event(AnalyticsEvents.broadcastSent);
    } on SupervisorActionException catch (e) {
      result = e.offline ? SupervisorModeStrings.broadcastNeedsInternet : SupervisorModeStrings.broadcastFailed;
    }
    if (!mounted) return;
    setState(() => _sending = false);
    await showMessage(context, result);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionTitle(icon: CupertinoIcons.bell_fill, title: SupervisorModeStrings.broadcast),
        CupertinoTextField(
          controller: _text,
          placeholder: SupervisorModeStrings.broadcastHint,
          style: AppTextStyles.body,
          padding: const EdgeInsets.all(AppDimens.spaceMd),
          minLines: 3,
          maxLines: 6,
          maxLength: 500,
        ),
        const SizedBox(height: AppDimens.spaceSm),
        BigButton(
          label: SupervisorModeStrings.broadcastSend,
          icon: CupertinoIcons.paperplane_fill,
          busy: _sending,
          onPressed: _send,
        ),
      ],
    );
  }
}

class _Album extends ConsumerStatefulWidget {
  const _Album({required this.tripId});

  final String tripId;

  @override
  ConsumerState<_Album> createState() => _AlbumState();
}

class _AlbumState extends ConsumerState<_Album> {
  (int, int)? _progress;

  Future<void> _add({required bool camera}) async {
    final photos = await ref.read(photoPickerProvider)(camera: camera);
    if (photos.isEmpty || !mounted) return;
    final actions = ref.read(supervisorActionsProvider);
    setState(() => _progress = (0, photos.length));
    var result = SupervisorModeStrings.photosUploaded;
    try {
      for (var i = 0; i < photos.length; i++) {
        await actions.uploadPhoto(widget.tripId, photos[i]);
        if (mounted) setState(() => _progress = (i + 1, photos.length));
      }
    } on SupervisorActionException {
      result = SupervisorModeStrings.uploadFailed;
    }
    if (!mounted) return;
    setState(() => _progress = null);
    await showMessage(context, result);
  }

  @override
  Widget build(BuildContext context) {
    final photos = ref.watch(supervisorPhotosProvider).value ?? const <TripPhoto>[];
    final progress = _progress;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SectionTitle(icon: CupertinoIcons.photo_on_rectangle, title: SupervisorModeStrings.album),
        if (progress != null) ...[
          Text(SupervisorModeStrings.uploadingPhotos(progress.$1, progress.$2), style: AppTextStyles.body),
          const SizedBox(height: AppDimens.spaceSm),
          const CupertinoActivityIndicator(),
        ] else
          Row(
            children: [
              Expanded(
                child: BigButton(
                  label: SupervisorModeStrings.pickPhotos,
                  icon: CupertinoIcons.photo_fill_on_rectangle_fill,
                  onPressed: () => _add(camera: false),
                ),
              ),
              const SizedBox(width: AppDimens.spaceSm),
              Expanded(
                child: BigButton(
                  label: SupervisorModeStrings.takePhoto,
                  icon: CupertinoIcons.camera_fill,
                  filled: false,
                  onPressed: () => _add(camera: true),
                ),
              ),
            ],
          ),
        const SizedBox(height: AppDimens.spaceMd),
        if (photos.isEmpty)
          Text(PilgrimModeStrings.albumEmpty, style: AppTextStyles.secondary)
        else
          AlbumGrid(photos: photos),
      ],
    );
  }
}
