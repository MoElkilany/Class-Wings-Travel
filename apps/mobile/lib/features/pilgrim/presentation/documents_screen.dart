import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../app/routes.dart';
import '../../../core/widgets.dart';
import '../data/document_picker.dart';
import '../data/document_uploader.dart';
import '../pilgrim_providers.dart';
import '../../../core/telemetry.dart';

/// أوراقي: for each pilgrim of the booking, the required documents with their
/// status (icon + word), the reject reason, and an upload button; then the visa.
class DocumentsScreen extends ConsumerWidget {
  const DocumentsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pilgrims = ref.watch(myPilgrimsProvider);
    final types = ref.watch(documentTypesProvider).value ?? const <DocumentType>[];
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text(PilgrimModeStrings.documentsTitle)),
      child: SafeArea(
        child: AsyncBody(
          value: pilgrims,
          onRetry: () => ref.invalidate(myPilgrimsProvider),
          data: (list) => list.isEmpty
              ? const MessageView(icon: CupertinoIcons.person_2, message: PilgrimModeStrings.noPilgrims)
              : ListView(
                  padding: const EdgeInsets.all(AppDimens.spaceMd),
                  children: [for (final p in list) _PilgrimDocuments(pilgrim: p, types: types)],
                ),
        ),
      ),
    );
  }
}

class _PilgrimDocuments extends ConsumerWidget {
  const _PilgrimDocuments({required this.pilgrim, required this.types});

  final Pilgrim pilgrim;
  final List<DocumentType> types;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final docs = ref.watch(pilgrimDocumentsProvider(pilgrim.id)).value ?? const <String, PilgrimDocument>{};
    final rows = DocumentRules.rowsFor(pilgrim, types);
    final needed = DocumentRules.needsAction(pilgrim, docs);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(icon: CupertinoIcons.person_fill, title: pilgrim.fullNameAr),
        if (needed == 0 && pilgrim.requiredDocumentTypes.any((k) => k != DocumentRules.visa))
          Padding(
            padding: const EdgeInsets.only(bottom: AppDimens.spaceSm),
            child: Row(
              children: [
                const Icon(CupertinoIcons.checkmark_circle_fill, color: AppColors.success),
                const SizedBox(width: AppDimens.spaceXs),
                Expanded(
                  child: Text(
                    PilgrimModeStrings.allDocsDone,
                    style: AppTextStyles.body.copyWith(color: AppColors.success),
                  ),
                ),
              ],
            ),
          ),
        for (final t in rows)
          Padding(
            padding: const EdgeInsets.only(bottom: AppDimens.spaceSm),
            child: t.key == DocumentRules.visa
                ? _VisaRow(pilgrim: pilgrim, doc: docs[t.key])
                : _DocumentRow(pilgrim: pilgrim, type: t, doc: docs[t.key]),
          ),
      ],
    );
  }
}

/// Status as icon + word + color (never color alone).
(IconData, String, Color) statusLook(DocumentStatus s) => switch (s) {
  DocumentStatus.missing => (
    CupertinoIcons.exclamationmark_circle_fill,
    DocumentStrings.statusMissing,
    AppColors.danger,
  ),
  DocumentStatus.pending => (CupertinoIcons.clock_fill, DocumentStrings.statusPending, AppColors.warning),
  DocumentStatus.accepted => (CupertinoIcons.checkmark_circle_fill, DocumentStrings.statusAccepted, AppColors.success),
  DocumentStatus.rejected => (CupertinoIcons.xmark_circle_fill, DocumentStrings.statusRejected, AppColors.danger),
};

class _StatusLine extends StatelessWidget {
  const _StatusLine({required this.icon, required this.label, required this.color});

  final IconData icon;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Icon(icon, color: color, size: 24),
      const SizedBox(width: AppDimens.spaceXs),
      Text(label, style: AppTextStyles.navTitle.copyWith(color: color)),
    ],
  );
}

class _DocumentRow extends ConsumerStatefulWidget {
  const _DocumentRow({required this.pilgrim, required this.type, required this.doc});

  final Pilgrim pilgrim;
  final DocumentType type;
  final PilgrimDocument? doc;

  @override
  ConsumerState<_DocumentRow> createState() => _DocumentRowState();
}

class _DocumentRowState extends ConsumerState<_DocumentRow> {
  bool _busy = false;

  Future<void> _upload() async {
    final t = widget.type;
    final source = await showCupertinoModalPopup<PickSource>(
      context: context,
      builder: (ctx) => CupertinoActionSheet(
        title: Text(PilgrimModeStrings.chooseSource, style: AppTextStyles.body),
        message: Text(t.nameAr, style: AppTextStyles.secondary),
        actions: [
          if (t.acceptsImage) ...[
            CupertinoActionSheetAction(
              onPressed: () => Navigator.of(ctx).pop(PickSource.camera),
              child: const _SheetLabel(CupertinoIcons.camera_fill, PilgrimModeStrings.camera),
            ),
            CupertinoActionSheetAction(
              onPressed: () => Navigator.of(ctx).pop(PickSource.gallery),
              child: const _SheetLabel(CupertinoIcons.photo_fill, PilgrimModeStrings.gallery),
            ),
          ],
          if (t.acceptsPdf || t.acceptsImage)
            CupertinoActionSheetAction(
              onPressed: () => Navigator.of(ctx).pop(PickSource.files),
              child: const _SheetLabel(CupertinoIcons.folder_fill, PilgrimModeStrings.files),
            ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.of(ctx).pop(),
          child: const Text(CommonStrings.cancel),
        ),
      ),
    );
    if (source == null || !mounted) return;
    PickedDocument? file;
    try {
      file = await ref.read(documentPickerProvider)(source, allowImages: t.acceptsImage);
    } catch (e) {
      debugPrint('Documents: picking failed: $e');
    }
    if (file == null || !mounted) return;
    final isPdf = file.ext == 'pdf';
    if ((isPdf && !t.acceptsPdf) || (!isPdf && !t.acceptsImage) || !['pdf', 'jpg', 'png'].contains(file.ext)) {
      await showMessage(context, PilgrimModeStrings.wrongType);
      return;
    }
    if (file.bytes.length >= DocumentRules.maxBytes) {
      await showMessage(context, PilgrimModeStrings.fileTooBig);
      return;
    }
    setState(() => _busy = true);
    String message;
    try {
      await ref
          .read(documentUploaderProvider)
          .upload(
            pilgrimId: widget.pilgrim.id,
            type: t.key,
            bytes: file.bytes,
            ext: file.ext,
            exists: widget.doc != null,
          );
      message = PilgrimModeStrings.uploaded;
      ref.read(analyticsProvider).event(AnalyticsEvents.documentUploaded, {'type': t.key});
    } catch (e) {
      debugPrint('Documents: upload failed: $e');
      message = PilgrimModeStrings.uploadFailed;
    }
    if (!mounted) return;
    setState(() => _busy = false);
    await showMessage(context, message);
  }

  @override
  Widget build(BuildContext context) {
    final status = widget.doc?.status ?? DocumentStatus.missing;
    final (icon, word, color) = statusLook(status);
    final reason = widget.doc?.rejectReason ?? '';
    final canUpload = DocumentRules.pilgrimCanUpload(widget.type.key, status);
    return InfoCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(widget.type.nameAr, style: AppTextStyles.title),
          if (widget.type.descriptionAr.isNotEmpty) Text(widget.type.descriptionAr, style: AppTextStyles.secondary),
          const SizedBox(height: AppDimens.spaceXs),
          _StatusLine(icon: icon, label: word, color: color),
          if (status == DocumentStatus.rejected && reason.isNotEmpty) ...[
            const SizedBox(height: AppDimens.spaceXs),
            Text('${PilgrimModeStrings.rejectedBecause}: $reason', style: AppTextStyles.body),
          ],
          if (canUpload) ...[
            const SizedBox(height: AppDimens.spaceSm),
            BigButton(
              label: _busy
                  ? PilgrimModeStrings.uploading
                  : status == DocumentStatus.missing
                  ? PilgrimModeStrings.upload
                  : PilgrimModeStrings.reupload,
              icon: CupertinoIcons.cloud_upload_fill,
              filled: status == DocumentStatus.missing || status == DocumentStatus.rejected,
              busy: _busy,
              onPressed: _upload,
            ),
          ],
        ],
      ),
    );
  }
}

class _SheetLabel extends StatelessWidget {
  const _SheetLabel(this.icon, this.label);

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(icon, color: AppColors.primary),
      const SizedBox(width: AppDimens.spaceSm),
      Text(label, style: AppTextStyles.body.copyWith(color: AppColors.primary)),
    ],
  );
}

class _VisaRow extends StatelessWidget {
  const _VisaRow({required this.pilgrim, required this.doc});

  final Pilgrim pilgrim;
  final PilgrimDocument? doc;

  @override
  Widget build(BuildContext context) {
    final ready = doc != null && doc!.status == DocumentStatus.accepted && (doc!.filePath ?? '').isNotEmpty;
    return InfoCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(DocumentStrings.visa, style: AppTextStyles.title),
          const SizedBox(height: AppDimens.spaceXs),
          if (ready) ...[
            const _StatusLine(
              icon: CupertinoIcons.checkmark_seal_fill,
              label: PilgrimModeStrings.visaReady,
              color: AppColors.success,
            ),
            const SizedBox(height: AppDimens.spaceSm),
            BigButton(
              label: PilgrimModeStrings.openVisa,
              icon: CupertinoIcons.doc_text_fill,
              onPressed: () => context.go(Routes.pilgrimVisa(pilgrim.id)),
            ),
          ] else
            const _StatusLine(
              icon: CupertinoIcons.hourglass,
              label: PilgrimModeStrings.visaNotYet,
              color: AppColors.warning,
            ),
        ],
      ),
    );
  }
}
