import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../app/router.dart';
import '../../../core/errors.dart';
import '../../../core/providers.dart';
import '../../../core/session.dart';
import '../../../core/storage_upload.dart';
import '../../../core/widgets/form_fields.dart';
import '../../../core/widgets/ui.dart';
import '../../shell/presentation/dashboard_shell.dart';
import '../data/content_providers.dart';
import 'content_widgets.dart';

/// Add (no id) or edit a guide item.
class GuideFormScreen extends ConsumerWidget {
  const GuideFormScreen({super.key, this.guideId});
  final String? guideId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (guideId == null) return const _GuideForm(initial: null);
    return ref.watch(guideProvider(guideId!)).when(
          loading: () => const CenteredMessage.loading(),
          error: (e, _) => CenteredMessage(message: errorMessage(e), isError: true),
          data: (g) => g == null
              ? const CenteredMessage(message: CommonStrings.empty, isError: true)
              : _GuideForm(key: ValueKey(g.id), initial: g),
        );
  }
}

/// A guide file: already stored ([path]) or picked and waiting for upload.
class _Entry {
  const _Entry.stored(String this.path) : picked = null;
  const _Entry.picked(PickedFile this.picked) : path = null;
  final String? path;
  final PickedFile? picked;
}

class _GuideForm extends ConsumerStatefulWidget {
  const _GuideForm({super.key, required this.initial});
  final Guide? initial;

  @override
  ConsumerState<_GuideForm> createState() => _GuideFormState();
}

class _GuideFormState extends ConsumerState<_GuideForm> {
  final _form = GlobalKey<FormState>();
  late final _title = TextEditingController(text: widget.initial?.titleAr);
  late final _order = TextEditingController(text: '${widget.initial?.order ?? 0}');
  late GuideContentType _type = widget.initial?.contentType ?? GuideContentType.images;
  late bool _published = widget.initial?.published ?? false;
  late final List<_Entry> _files = [for (final p in widget.initial?.files ?? const <String>[]) _Entry.stored(p)];
  late String? _coverPath = widget.initial?.coverPath;
  PickedFile? _cover;
  String? _filesError;
  bool _busy = false;

  @override
  void dispose() {
    _title.dispose();
    _order.dispose();
    super.dispose();
  }

  Future<void> _pickCover() async {
    final f = await pickImage();
    if (f == null || !mounted) return;
    if (f.bytes.length > maxImageBytes) {
      await showMessage(context, ContentStrings.imageTooBig, error: true);
      return;
    }
    setState(() => _cover = f);
  }

  Future<void> _addImages() async {
    final picked = await pickImages();
    if (!mounted || picked.isEmpty) return;
    final ok = picked.where((f) => f.bytes.length <= maxImageBytes).toList();
    setState(() {
      _files.addAll(ok.map(_Entry.picked));
      _filesError = null;
    });
    if (ok.length < picked.length) await showMessage(context, ContentStrings.imageTooBig, error: true);
  }

  Future<void> _pickPdf() async {
    final f = await pickDocument(allowImage: false, allowPdf: true);
    if (f == null || !mounted) return;
    if (f.bytes.length > maxDocumentBytes) {
      await showMessage(context, ContentStrings.fileTooBig, error: true);
      return;
    }
    setState(() {
      _files
        ..clear()
        ..add(_Entry.picked(f));
      _filesError = null;
    });
  }

  Future<void> _changeType(GuideContentType type) async {
    if (type == _type) return;
    if (_files.isNotEmpty && !await confirmDialog(context, GuideStrings.switchTypeWarning)) return;
    setState(() {
      _type = type;
      _files.clear();
    });
  }

  void _move(int i, int delta) => setState(() {
        final e = _files.removeAt(i);
        _files.insert(i + delta, e);
      });

  Future<void> _open(String path) async {
    final url = await downloadUrl(ref.read(storageProvider), path);
    await launchUrl(Uri.parse(url), webOnlyWindowName: '_blank');
  }

  Future<void> _save() async {
    final valid = _form.currentState!.validate();
    final needsFiles = _published && _files.isEmpty;
    setState(() => _filesError = needsFiles ? GuideStrings.needFilesToPublish : null);
    if (!valid || needsFiles) return;

    final session = ref.read(sessionProvider).value!;
    final repo = ref.read(guideRepositoryProvider);
    final storage = ref.read(storageProvider);
    setState(() => _busy = true);
    try {
      final isNew = widget.initial == null;
      final id = widget.initial?.id ?? repo.newId();
      final old = <String>[...?widget.initial?.files, ?widget.initial?.coverPath];
      var n = ContentHelpers.nextGuideFileIndex(old);

      final files = <String>[];
      for (final e in _files) {
        if (e.path != null) {
          files.add(e.path!);
        } else {
          final path = StoragePaths.guideFile(id, n++, e.picked!.extension);
          await uploadPrivateFile(storage, path, e.picked!);
          files.add(path);
        }
      }
      var coverPath = _coverPath;
      if (_cover != null) {
        coverPath = StoragePaths.guideFile(id, n++, _cover!.extension);
        await uploadPrivateFile(storage, coverPath, _cover!);
      }

      final base = widget.initial ?? Guide(titleAr: '', contentType: _type);
      await repo.save(
        base.copyWith(
          titleAr: _title.text.trim(),
          contentType: _type,
          files: files,
          coverPath: coverPath,
          order: int.parse(_order.text.trim()),
          published: _published,
        ),
        id: id,
        uid: session.uid,
        isNew: isNew,
      );
      // Files no longer referenced (removed pages, replaced cover/PDF).
      final keep = {...files, ?coverPath};
      for (final p in old.where((p) => !keep.contains(p))) {
        await deleteFileQuietly(storage, p);
      }
      if (mounted) context.go(Routes.guides);
    } catch (e) {
      if (mounted) {
        setState(() => _busy = false);
        await showMessage(context, errorMessage(e), error: true);
      }
    }
  }

  Future<void> _delete() async {
    if (!await confirmDialog(context, ContentStrings.confirmDelete, destructive: true)) return;
    final g = widget.initial!;
    setState(() => _busy = true);
    try {
      await ref.read(guideRepositoryProvider).delete(g.id);
      final storage = ref.read(storageProvider);
      for (final p in [...g.files, ?g.coverPath]) {
        await deleteFileQuietly(storage, p);
      }
      if (mounted) context.go(Routes.guides);
    } catch (e) {
      if (mounted) {
        setState(() => _busy = false);
        await showMessage(context, errorMessage(e), error: true);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final canEdit = ref.watch(sessionProvider).value?.canManageContent ?? false;
    final isNew = widget.initial == null;
    return PageBody(
      maxWidth: 820,
      children: [
        PageHeader(
          title: isNew ? GuideStrings.add : GuideStrings.edit,
          leading: CupertinoButton(
            padding: EdgeInsets.zero,
            onPressed: () => context.go(Routes.guides),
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
                FieldShell(
                  label: GuideStrings.cover,
                  child: Wrap(
                    spacing: AppDimens.spaceMd,
                    runSpacing: AppDimens.spaceSm,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      ContentThumb(bytes: _cover?.bytes, path: _coverPath, size: 120),
                      if (canEdit)
                        AppButton(
                          label: (_cover != null || _coverPath != null)
                              ? CommonStrings.changePhoto
                              : CommonStrings.choosePhoto,
                          icon: CupertinoIcons.photo,
                          kind: ButtonKind.secondary,
                          onPressed: _pickCover,
                        ),
                      if (canEdit && (_cover != null || _coverPath != null))
                        AppButton(
                          label: ContentStrings.removeImage,
                          icon: CupertinoIcons.xmark,
                          kind: ButtonKind.destructive,
                          onPressed: () => setState(() {
                            _cover = null;
                            _coverPath = null;
                          }),
                        ),
                    ],
                  ),
                ),
                ChoiceField<GuideContentType>(
                  label: GuideStrings.contentType,
                  value: _type,
                  enabled: canEdit,
                  options: const {
                    GuideContentType.images: GuideStrings.typeImages,
                    GuideContentType.pdf: GuideStrings.typePdf,
                  },
                  onChanged: _changeType,
                ),
                FieldShell(
                  label: _type == GuideContentType.pdf ? GuideStrings.pdf : GuideStrings.images,
                  error: _filesError,
                  child: _type == GuideContentType.pdf ? _pdfSection(canEdit) : _imagesSection(canEdit),
                ),
                IntField(label: ContentStrings.order, controller: _order, enabled: canEdit),
                PublishField(
                  value: _published,
                  enabled: canEdit,
                  onChanged: (v) => setState(() {
                    _published = v;
                    if (!v) _filesError = null;
                  }),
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

  Widget _pdfSection(bool canEdit) {
    final e = _files.isEmpty ? null : _files.first;
    return Wrap(
      spacing: AppDimens.spaceMd,
      runSpacing: AppDimens.spaceSm,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(CupertinoIcons.doc_text, color: AppColors.gold),
            const SizedBox(width: AppDimens.spaceSm),
            Text(
              e == null ? GuideStrings.noFiles : (e.picked?.name ?? e.path!.split('/').last),
              style: AppTextStyles.body,
              textDirection: e == null ? null : TextDirection.ltr,
            ),
          ],
        ),
        if (e?.path != null)
          AppButton(
            label: GuideStrings.openFile,
            icon: CupertinoIcons.arrow_up_right_square,
            kind: ButtonKind.secondary,
            onPressed: () => _open(e!.path!),
          ),
        if (canEdit)
          AppButton(
            label: e == null ? GuideStrings.choosePdf : GuideStrings.replacePdf,
            icon: CupertinoIcons.doc,
            kind: ButtonKind.secondary,
            onPressed: _pickPdf,
          ),
      ],
    );
  }

  Widget _imagesSection(bool canEdit) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_files.isEmpty)
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppDimens.spaceSm),
            child: Text(GuideStrings.noFiles, style: AppTextStyles.secondary),
          ),
        for (var i = 0; i < _files.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: AppDimens.spaceSm),
            child: Row(
              children: [
                SizedBox(
                  width: 32,
                  child: Text('${i + 1}', style: AppTextStyles.title.copyWith(fontSize: 20, color: AppColors.goldText)),
                ),
                ContentThumb(bytes: _files[i].picked?.bytes, path: _files[i].path, size: 72),
                const Spacer(),
                if (canEdit) ...[
                  _IconAction(
                    icon: CupertinoIcons.arrow_up,
                    label: GuideStrings.moveUp,
                    onPressed: i == 0 ? null : () => _move(i, -1),
                  ),
                  _IconAction(
                    icon: CupertinoIcons.arrow_down,
                    label: GuideStrings.moveDown,
                    onPressed: i == _files.length - 1 ? null : () => _move(i, 1),
                  ),
                  _IconAction(
                    icon: CupertinoIcons.trash,
                    label: GuideStrings.remove,
                    color: AppColors.danger,
                    onPressed: () => setState(() => _files.removeAt(i)),
                  ),
                ],
              ],
            ),
          ),
        if (canEdit)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: AppButton(
              label: GuideStrings.addImages,
              icon: CupertinoIcons.photo_on_rectangle,
              kind: ButtonKind.secondary,
              onPressed: _addImages,
            ),
          ),
      ],
    );
  }
}

/// Small icon + word button for list rows (≥ 48pt tall).
class _IconAction extends StatelessWidget {
  const _IconAction({required this.icon, required this.label, required this.onPressed, this.color});
  final IconData icon;
  final String label;
  final VoidCallback? onPressed;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = onPressed == null ? const Color(0xFFB9B2C2) : (color ?? AppColors.primary);
    return CupertinoButton(
      minimumSize: const Size(AppDimens.minTapTarget, AppDimens.minTapTarget),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      onPressed: onPressed,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 20, color: c),
          const SizedBox(width: 4),
          Text(label, style: AppTextStyles.body.copyWith(fontSize: 15, color: c)),
        ],
      ),
    );
  }
}
