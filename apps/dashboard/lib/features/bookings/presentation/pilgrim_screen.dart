import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/router.dart';
import '../../../core/errors.dart';
import '../../../core/providers.dart';
import '../../../core/session.dart';
import '../../../core/storage_upload.dart';
import '../../../core/widgets/form_fields.dart';
import '../../../core/widgets/ui.dart';
import '../../shell/presentation/dashboard_shell.dart';
import '../../trips/data/trip_providers.dart';
import '../data/booking_providers.dart';
import 'documents_section.dart';
import 'pilgrim_fields.dart';

/// Pilgrim profile (personal data, passport, photo, emergency contact,
/// required documents) plus the documents list. No [pilgrimId] = add a
/// pilgrim to the booking.
class PilgrimScreen extends ConsumerWidget {
  const PilgrimScreen({super.key, required this.tripId, required this.bookingId, this.pilgrimId});
  final String tripId;
  final String bookingId;
  final String? pilgrimId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final trip = ref.watch(tripProvider(tripId)).value;
    if (pilgrimId == null) {
      return PilgrimProfile(tripId: tripId, bookingId: bookingId, tripEnd: trip?.endDate, initial: null);
    }
    return ref.watch(pilgrimProvider(pilgrimId!)).when(
          loading: () => const CenteredMessage.loading(),
          error: (e, _) => CenteredMessage(message: errorMessage(e), isError: true),
          data: (p) => p == null
              ? const CenteredMessage(message: CommonStrings.empty, isError: true)
              : PilgrimProfile(
                  key: ValueKey(p.id),
                  tripId: tripId,
                  bookingId: bookingId,
                  tripEnd: trip?.endDate,
                  initial: p,
                ),
        );
  }
}

class PilgrimProfile extends ConsumerStatefulWidget {
  const PilgrimProfile({
    super.key,
    required this.tripId,
    required this.bookingId,
    required this.tripEnd,
    required this.initial,
  });

  final String tripId;
  final String bookingId;
  final DateTime? tripEnd;
  final Pilgrim? initial;

  @override
  ConsumerState<PilgrimProfile> createState() => _PilgrimProfileState();
}

class _PilgrimProfileState extends ConsumerState<PilgrimProfile> {
  final _form = GlobalKey<FormState>();
  late final PilgrimDraft _draft = PilgrimDraft(widget.initial)
    ..requiredDocuments = widget.initial == null
        ? {...defaultRequiredDocuments}
        : {...widget.initial!.requiredDocumentTypes};
  PickedFile? _photo;
  bool _submitted = false;
  bool _busy = false;

  bool get _isNew => widget.initial == null;

  @override
  void dispose() {
    _draft.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _submitted = true);
    if (!_form.currentState!.validate() || !_draft.datesSet) return;
    final session = ref.read(sessionProvider).value!;
    setState(() => _busy = true);
    try {
      var pilgrim = _draft.toModel(bookingId: widget.bookingId, tripId: widget.tripId);
      final pilgrims = ref.read(pilgrimRepositoryProvider);
      if (_isNew) {
        final id = await ref.read(bookingRepositoryProvider).addPilgrim(widget.bookingId, pilgrim, uid: session.uid);
        if (_photo != null) {
          await pilgrims.update(id, {'photoPath': await _uploadPhoto(id)}, uid: session.uid);
        }
        if (mounted) context.go(Routes.pilgrim(widget.tripId, widget.bookingId, id));
        return;
      }
      final id = widget.initial!.id;
      if (_photo != null) pilgrim = pilgrim.copyWith(photoPath: await _uploadPhoto(id));
      await pilgrims.save(pilgrim, id: id, uid: session.uid);
      if (!mounted) return;
      setState(() {
        _busy = false;
        _photo = null;
      });
      await showMessage(context, CommonStrings.saved);
    } catch (e) {
      if (mounted) {
        setState(() => _busy = false);
        await showMessage(context, errorMessage(e), error: true);
      }
    }
  }

  /// Uploads the chosen photo; returns its Storage path.
  Future<String> _uploadPhoto(String pilgrimId) async {
    final path = StoragePaths.pilgrimPhoto(pilgrimId);
    await uploadPrivateFile(ref.read(storageProvider), path, _photo!);
    ref.invalidate(storageUrlProvider(path));
    return path;
  }

  @override
  Widget build(BuildContext context) {
    final canEdit = ref.watch(sessionProvider).value?.canEditBookings ?? false;
    final types = ref.watch(documentTypesProvider).value ?? const <DocumentType>[];
    final p = widget.initial;
    return PageBody(
      maxWidth: 960,
      children: [
        PageHeader(
          title: _isNew ? PilgrimStrings.newPilgrim : p!.fullNameAr,
          leading: CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: () => context.go(Routes.booking(widget.tripId, widget.bookingId)),
            child: const Icon(CupertinoIcons.forward, size: 28),
          ),
          actions: [
            if (!canEdit)
              const StatusBadge(icon: CupertinoIcons.eye, label: CommonStrings.readOnly, color: AppColors.textSecondary),
          ],
        ),
        Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SectionCard(
                title: PilgrimStrings.personal,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    FieldShell(
                      label: PilgrimStrings.photo,
                      child: Row(
                        children: [
                          _PilgrimPhoto(picked: _photo, path: p?.photoPath),
                          const SizedBox(width: AppDimens.spaceMd),
                          if (canEdit)
                            AppButton(
                              label: (p?.photoPath != null || _photo != null)
                                  ? CommonStrings.changePhoto
                                  : CommonStrings.choosePhoto,
                              icon: CupertinoIcons.photo,
                              kind: ButtonKind.secondary,
                              onPressed: () async {
                                final f = await pickImage();
                                if (f != null) setState(() => _photo = f);
                              },
                            ),
                        ],
                      ),
                    ),
                    PilgrimFields(
                      draft: _draft,
                      onChanged: () => setState(() {}),
                      submitted: _submitted,
                      tripEnd: widget.tripEnd,
                      enabled: canEdit,
                      showEmergency: true,
                    ),
                  ],
                ),
              ),
              SectionCard(
                title: PilgrimStrings.requiredDocuments,
                child: RequiredDocumentsPicker(
                  types: types,
                  selected: _draft.requiredDocuments,
                  enabled: canEdit,
                  onChanged: (s) => setState(() => _draft.requiredDocuments = s),
                ),
              ),
              if (canEdit)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppDimens.spaceLg),
                  child: Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: AppButton(
                      label: CommonStrings.save,
                      icon: CupertinoIcons.checkmark,
                      busy: _busy,
                      onPressed: _save,
                    ),
                  ),
                ),
            ],
          ),
        ),
        if (p == null)
          const SectionCard(
            title: DocumentStrings.title,
            child: CenteredMessage(message: PilgrimStrings.saveFirst, icon: CupertinoIcons.doc),
          )
        else
          DocumentsSection(pilgrim: p, types: types),
      ],
    );
  }
}

class _PilgrimPhoto extends ConsumerWidget {
  const _PilgrimPhoto({required this.picked, required this.path});
  final PickedFile? picked;
  final String? path;

  static const _size = 88.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    Widget placeholder() => Container(
          width: _size,
          height: _size,
          decoration: const BoxDecoration(color: AppColors.background, shape: BoxShape.circle),
          child: const Icon(CupertinoIcons.person_fill, size: 44, color: AppColors.gold),
        );
    if (picked != null) {
      return ClipOval(child: Image.memory(picked!.bytes, width: _size, height: _size, fit: BoxFit.cover));
    }
    if (path == null) return placeholder();
    final url = ref.watch(storageUrlProvider(path!)).value;
    if (url == null) return placeholder();
    return ClipOval(
      child: Image.network(
        url,
        width: _size,
        height: _size,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => placeholder(),
      ),
    );
  }
}
