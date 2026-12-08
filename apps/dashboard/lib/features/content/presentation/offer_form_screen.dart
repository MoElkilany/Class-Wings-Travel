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
import '../data/content_providers.dart';
import 'content_widgets.dart';

/// Add (no id) or edit an offer.
class OfferFormScreen extends ConsumerWidget {
  const OfferFormScreen({super.key, this.offerId});
  final String? offerId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (offerId == null) return const _OfferForm(initial: null);
    return ref.watch(offerProvider(offerId!)).when(
          loading: () => const CenteredMessage.loading(),
          error: (e, _) => CenteredMessage(message: errorMessage(e), isError: true),
          data: (o) => o == null
              ? const CenteredMessage(message: CommonStrings.empty, isError: true)
              : _OfferForm(key: ValueKey(o.id), initial: o),
        );
  }
}

class _OfferForm extends ConsumerStatefulWidget {
  const _OfferForm({super.key, required this.initial});
  final Offer? initial;

  @override
  ConsumerState<_OfferForm> createState() => _OfferFormState();
}

class _OfferFormState extends ConsumerState<_OfferForm> {
  final _form = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.initial?.titleAr);
  late final _body = TextEditingController(text: widget.initial?.body);
  late final _order = TextEditingController(text: '${widget.initial?.order ?? 0}');
  late String? _tripId = widget.initial?.tripId;
  late DateTime? _validUntil = widget.initial?.validUntil;
  late bool _published = widget.initial?.published ?? false;
  late String? _imagePath = widget.initial?.imagePath;
  PickedFile? _image;
  bool _busy = false;

  @override
  void dispose() {
    _title.dispose();
    _body.dispose();
    _order.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final f = await pickImage();
    if (f == null || !mounted) return;
    if (f.bytes.length > maxImageBytes) {
      await showMessage(context, ContentStrings.imageTooBig, error: true);
      return;
    }
    setState(() => _image = f);
  }

  Future<void> _save() async {
    if (!_form.currentState!.validate()) return;
    final session = ref.read(sessionProvider).value!;
    final repo = ref.read(offerRepositoryProvider);
    final storage = ref.read(storageProvider);
    setState(() => _busy = true);
    try {
      final isNew = widget.initial == null;
      final id = widget.initial?.id ?? repo.newId();
      var imagePath = _imagePath;
      if (_image != null) {
        imagePath = StoragePaths.offerImage(id);
        await uploadPrivateFile(storage, imagePath, _image!);
        ref.invalidate(storageUrlProvider(imagePath)); // same path, new file
      }
      final base = widget.initial ?? const Offer(titleAr: '');
      final v = _validUntil;
      await repo.save(
        base.copyWith(
          titleAr: _title.text.trim(),
          body: _body.text.trim(),
          imagePath: imagePath,
          tripId: _tripId,
          validUntil: v == null ? null : DateTime(v.year, v.month, v.day),
          order: int.parse(_order.text.trim()),
          published: _published,
        ),
        id: id,
        uid: session.uid,
        isNew: isNew,
      );
      final oldImage = widget.initial?.imagePath;
      if (oldImage != null && imagePath == null) await deleteFileQuietly(storage, oldImage);
      if (mounted) context.go(Routes.offers);
    } catch (e) {
      if (mounted) {
        setState(() => _busy = false);
        await showMessage(context, errorMessage(e), error: true);
      }
    }
  }

  Future<void> _delete() async {
    if (!await confirmDialog(context, ContentStrings.confirmDelete, destructive: true)) return;
    final o = widget.initial!;
    setState(() => _busy = true);
    try {
      await ref.read(offerRepositoryProvider).delete(o.id);
      if (o.imagePath != null) await deleteFileQuietly(ref.read(storageProvider), o.imagePath!);
      if (mounted) context.go(Routes.offers);
    } catch (e) {
      if (mounted) {
        setState(() => _busy = false);
        await showMessage(context, errorMessage(e), error: true);
      }
    }
  }

  Future<void> _chooseTrip(List<Trip> trips) async {
    final chosen = await showCupertinoModalPopup<String>(
      context: context,
      builder: (ctx) => CupertinoActionSheet(
        title: const Text(OfferStrings.linkedTrip),
        actions: [
          CupertinoActionSheetAction(
            onPressed: () => Navigator.pop(ctx, ''),
            child: const Text(OfferStrings.noTrip),
          ),
          for (final t in trips)
            CupertinoActionSheetAction(
              onPressed: () => Navigator.pop(ctx, t.id),
              child: Text('${t.name} — ${Fmt.date(t.startDate)}'),
            ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.pop(ctx),
          child: const Text(CommonStrings.cancel),
        ),
      ),
    );
    if (chosen != null) setState(() => _tripId = chosen.isEmpty ? null : chosen);
  }

  @override
  Widget build(BuildContext context) {
    final canEdit = ref.watch(sessionProvider).value?.canManageContent ?? false;
    final isNew = widget.initial == null;
    final allTrips = ref.watch(tripsProvider).value ?? const <Trip>[];
    // Offers are public, so only trips guests can see may be linked.
    final linkable = allTrips.where((t) => t.status == TripStatus.published).toList();
    final linked = allTrips.where((t) => t.id == _tripId).firstOrNull;
    final hasImage = _image != null || _imagePath != null;

    return PageBody(
      maxWidth: 820,
      children: [
        PageHeader(
          title: isNew ? OfferStrings.add : OfferStrings.edit,
          leading: CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: () => context.go(Routes.offers),
            child: const Icon(CupertinoIcons.forward, size: 28),
          ),
          actions: [
            if (!canEdit)
              const StatusBadge(icon: CupertinoIcons.eye, label: CommonStrings.readOnly, color: AppColors.textSecondary)
            else if (!isNew)
              AppButton(
                label: CommonStrings.delete,
                icon: CupertinoIcons.trash,
                kind: ButtonKind.destructive,
                onPressed: _busy ? null : _delete,
              ),
          ],
        ),
        Form(
          key: _form,
          child: SectionCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                AppTextField(
                  label: ContentStrings.title,
                  controller: _title,
                  enabled: canEdit,
                  validator: Validators.required,
                ),
                AppTextField(
                  label: OfferStrings.body,
                  controller: _body,
                  enabled: canEdit,
                  maxLines: 6,
                ),
                FieldShell(
                  label: '${ContentStrings.image} ${CommonStrings.optional}',
                  child: Wrap(
                    spacing: AppDimens.spaceMd,
                    runSpacing: AppDimens.spaceSm,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      ContentThumb(bytes: _image?.bytes, path: _image == null ? _imagePath : null, size: 120),
                      if (canEdit)
                        AppButton(
                          label: hasImage ? CommonStrings.changePhoto : CommonStrings.choosePhoto,
                          icon: CupertinoIcons.photo,
                          kind: ButtonKind.secondary,
                          onPressed: _pickImage,
                        ),
                      if (canEdit && hasImage)
                        AppButton(
                          label: ContentStrings.removeImage,
                          icon: CupertinoIcons.xmark,
                          kind: ButtonKind.destructive,
                          onPressed: () => setState(() {
                            _image = null;
                            _imagePath = null;
                          }),
                        ),
                    ],
                  ),
                ),
                FieldShell(
                  label: '${OfferStrings.linkedTrip} ${CommonStrings.optional}',
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: AppButton(
                      label: linked?.name ?? OfferStrings.noTrip,
                      icon: CupertinoIcons.chevron_down,
                      kind: ButtonKind.secondary,
                      onPressed: canEdit ? () => _chooseTrip(linkable) : null,
                    ),
                  ),
                ),
                DateField(
                  label: '${OfferStrings.validUntil} ${CommonStrings.optional}',
                  value: _validUntil,
                  enabled: canEdit,
                  onChanged: (d) => setState(() => _validUntil = d),
                ),
                if (canEdit && _validUntil != null)
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: CupertinoButton(
                      padding: EdgeInsets.zero,
                      onPressed: () => setState(() => _validUntil = null),
                      child: const Text(OfferStrings.clearExpiry),
                    ),
                  ),
                IntField(label: ContentStrings.order, controller: _order, enabled: canEdit),
                PublishField(
                  value: _published,
                  enabled: canEdit,
                  onChanged: (v) => setState(() => _published = v),
                ),
                Text(ContentStrings.publishHint, style: AppTextStyles.secondary.copyWith(fontSize: 15)),
                const SizedBox(height: AppDimens.spaceMd),
                if (canEdit)
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: AppButton(
                      label: CommonStrings.save,
                      icon: CupertinoIcons.checkmark,
                      busy: _busy,
                      onPressed: _save,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
