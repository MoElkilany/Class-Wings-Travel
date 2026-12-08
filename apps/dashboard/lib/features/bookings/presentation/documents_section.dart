import 'package:class_wings_core/class_wings_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart' show FieldValue;
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/errors.dart';
import '../../../core/providers.dart';
import '../../../core/session.dart';
import '../../../core/storage_upload.dart';
import '../../../core/widgets/ui.dart';
import '../data/booking_providers.dart';
import 'booking_labels.dart';

/// One pilgrim's required documents + the visa: status, upload (image/PDF),
/// view, accept, reject with a reason.
class DocumentsSection extends ConsumerWidget {
  const DocumentsSection({super.key, required this.pilgrim, required this.types});
  final Pilgrim pilgrim;
  final List<DocumentType> types;

  /// Required types in the configured order, then the visa (always listed).
  List<DocumentType> get rows {
    final byKey = {for (final t in types) t.key: t};
    DocumentType typeFor(String key) => byKey[key] ?? DocumentType(key: key, nameAr: key);
    final required = pilgrim.requiredDocumentTypes.where((k) => k != visaType).map(typeFor).toList()
      ..sort((a, b) => a.order.compareTo(b.order));
    final visa = byKey[visaType] ??
        const DocumentType(key: visaType, nameAr: DocumentStrings.visa, acceptsImage: false, order: 999);
    return [...required, visa];
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final docs = ref.watch(pilgrimDocumentsProvider(pilgrim.id));
    return SectionCard(
      title: DocumentStrings.title,
      child: docs.when(
        loading: () => const CenteredMessage.loading(),
        error: (e, _) => CenteredMessage(message: errorMessage(e), isError: true),
        data: (byType) => Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (pilgrim.requiredDocumentTypes.isEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: AppDimens.spaceMd),
                child: Text(DocumentStrings.noRequired, style: AppTextStyles.secondary),
              ),
            for (final t in rows) DocumentRow(pilgrimId: pilgrim.id, type: t, doc: byType[t.key]),
          ],
        ),
      ),
    );
  }
}

class DocumentRow extends ConsumerStatefulWidget {
  const DocumentRow({super.key, required this.pilgrimId, required this.type, required this.doc});
  final String pilgrimId;
  final DocumentType type;
  final PilgrimDocument? doc;

  @override
  ConsumerState<DocumentRow> createState() => _DocumentRowState();
}

class _DocumentRowState extends ConsumerState<DocumentRow> {
  bool _busy = false;

  bool get _isVisa => widget.type.key == visaType;
  bool get _allowImage => !_isVisa && widget.type.acceptsImage;
  bool get _allowPdf => _isVisa || widget.type.acceptsPdf;
  DocumentStatus get _status => widget.doc?.status ?? DocumentStatus.missing;
  bool get _hasFile => widget.doc?.filePath != null;

  CollectionRepository<PilgrimDocument> get _repo =>
      ref.read(pilgrimRepositoryProvider).documents(widget.pilgrimId);

  Future<void> _run(Future<void> Function(String uid) action) async {
    final uid = ref.read(sessionProvider).value!.uid;
    setState(() => _busy = true);
    try {
      await action(uid);
    } catch (e) {
      if (mounted) await showMessage(context, errorMessage(e), error: true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _upload() async {
    final file = await pickDocument(allowImage: _allowImage, allowPdf: _allowPdf);
    if (file == null || !mounted) return;
    if (file.bytes.length > maxDocumentBytes) {
      await showMessage(context, DocumentStrings.fileTooBig, error: true);
      return;
    }
    if (_isVisa && !file.isPdf) {
      await showMessage(context, DocumentStrings.visaPdfOnly, error: true);
      return;
    }
    await _run((uid) async {
      final key = widget.type.key;
      final storage = ref.read(storageProvider);
      final path = StoragePaths.pilgrimDocument(widget.pilgrimId, key, file.extension);
      await uploadPrivateFile(storage, path, file);
      final old = widget.doc?.filePath;
      if (old != null && old != path) {
        await storage.ref(old).delete().catchError((_) {}); // best effort
      }
      final existing = widget.doc;
      await _repo.save(
        PilgrimDocument(
          type: key,
          filePath: path,
          // The company's own visa needs no review; everything else does.
          status: _isVisa ? DocumentStatus.accepted : DocumentStatus.pending,
          uploadedBy: UploadedBy.staff,
          uploadedAt: DateTime.now(),
          createdAt: existing?.createdAt,
          createdBy: existing?.createdBy,
        ),
        id: key,
        uid: uid,
        isNew: existing == null,
      );
    });
  }

  Future<void> _view() async {
    final url = await downloadUrl(ref.read(storageProvider), widget.doc!.filePath!);
    await launchUrl(Uri.parse(url), webOnlyWindowName: '_blank');
  }

  Future<void> _accept() => _run((uid) => _repo.update(
        widget.type.key,
        {'status': DocumentStatus.accepted.name, 'rejectReason': FieldValue.delete()},
        uid: uid,
      ));

  Future<void> _reject() async {
    final reason = await showCupertinoDialog<String>(
      context: context,
      builder: (_) => const _RejectDialog(),
    );
    if (reason == null || reason.trim().isEmpty) return;
    await _run((uid) => _repo.update(
          widget.type.key,
          {'status': DocumentStatus.rejected.name, 'rejectReason': reason.trim()},
          uid: uid,
        ));
  }

  @override
  Widget build(BuildContext context) {
    final canEdit = ref.watch(sessionProvider).value?.canEditBookings ?? false;
    final doc = widget.doc;
    final accepts = [if (_allowImage) DocumentStrings.image, if (_allowPdf) DocumentStrings.pdf].join(' / ');
    return Container(
      padding: const EdgeInsets.symmetric(vertical: AppDimens.spaceMd),
      decoration: const BoxDecoration(border: Border(bottom: BorderSide(color: Color(0xFFECE7F0)))),
      child: Wrap(
        spacing: AppDimens.spaceMd,
        runSpacing: AppDimens.spaceSm,
        crossAxisAlignment: WrapCrossAlignment.center,
        alignment: WrapAlignment.spaceBetween,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 260, maxWidth: 420),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(_isVisa ? CupertinoIcons.airplane : CupertinoIcons.doc_text, color: AppColors.gold),
                    const SizedBox(width: AppDimens.spaceSm),
                    Flexible(
                      child: Text(widget.type.nameAr, style: AppTextStyles.body.copyWith(fontWeight: FontWeight.w700)),
                    ),
                    const SizedBox(width: AppDimens.spaceSm),
                    DocumentStatusBadge(status: _status),
                  ],
                ),
                Text(
                  [
                    '${DocumentStrings.accepts}: $accepts',
                    if (doc?.uploadedBy == UploadedBy.staff) DocumentStrings.uploadedByStaff,
                    if (doc?.uploadedBy == UploadedBy.pilgrim) DocumentStrings.uploadedByPilgrim,
                    if (doc?.uploadedAt != null) Fmt.date(doc!.uploadedAt!),
                  ].join(' · '),
                  style: AppTextStyles.secondary.copyWith(fontSize: 15),
                ),
                if (_status == DocumentStatus.rejected && (doc?.rejectReason ?? '').isNotEmpty)
                  Text(
                    '${DocumentStrings.rejectReason}: ${doc!.rejectReason}',
                    style: AppTextStyles.body.copyWith(color: AppColors.danger, fontSize: 15),
                  ),
              ],
            ),
          ),
          Wrap(
            spacing: AppDimens.spaceSm,
            runSpacing: AppDimens.spaceSm,
            children: [
              if (_busy) const CupertinoActivityIndicator(),
              if (_hasFile)
                AppButton(
                  label: DocumentStrings.view,
                  icon: CupertinoIcons.eye,
                  kind: ButtonKind.secondary,
                  onPressed: _busy ? null : _view,
                ),
              if (canEdit) ...[
                AppButton(
                  label: _isVisa
                      ? DocumentStrings.uploadVisa
                      : (_hasFile ? DocumentStrings.reupload : DocumentStrings.upload),
                  icon: CupertinoIcons.cloud_upload,
                  kind: _hasFile ? ButtonKind.secondary : ButtonKind.primary,
                  onPressed: _busy ? null : _upload,
                ),
                if (_hasFile && _status != DocumentStatus.accepted)
                  AppButton(
                    label: DocumentStrings.accept,
                    icon: CupertinoIcons.checkmark_alt,
                    kind: ButtonKind.secondary,
                    onPressed: _busy ? null : _accept,
                  ),
                if (_hasFile && _status != DocumentStatus.rejected)
                  AppButton(
                    label: DocumentStrings.reject,
                    icon: CupertinoIcons.xmark,
                    kind: ButtonKind.destructive,
                    onPressed: _busy ? null : _reject,
                  ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

class _RejectDialog extends StatefulWidget {
  const _RejectDialog();

  @override
  State<_RejectDialog> createState() => _RejectDialogState();
}

class _RejectDialogState extends State<_RejectDialog> {
  final _reason = TextEditingController();

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoAlertDialog(
      title: const Text(DocumentStrings.rejectTitle),
      content: Padding(
        padding: const EdgeInsets.only(top: AppDimens.spaceSm),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(DocumentStrings.rejectHint, style: AppTextStyles.secondary.copyWith(fontSize: 15)),
            const SizedBox(height: AppDimens.spaceSm),
            CupertinoTextField(
              controller: _reason,
              autofocus: true,
              maxLines: 3,
              minLines: 2,
              style: AppTextStyles.body,
              placeholder: DocumentStrings.rejectReason,
              onChanged: (_) => setState(() {}),
            ),
          ],
        ),
      ),
      actions: [
        CupertinoDialogAction(
          onPressed: () => Navigator.pop(context),
          child: const Text(CommonStrings.cancel),
        ),
        CupertinoDialogAction(
          isDestructiveAction: true,
          onPressed: _reason.text.trim().isEmpty ? null : () => Navigator.pop(context, _reason.text),
          child: const Text(DocumentStrings.reject),
        ),
      ],
    );
  }
}
