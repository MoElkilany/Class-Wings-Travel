import 'dart:io';

import 'package:class_wings_core/class_wings_core.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pdfx/pdfx.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/file_cache.dart';
import '../../../core/widgets.dart';
import '../domain/pilgrim_logic.dart';
import '../pilgrim_providers.dart';
import 'pilgrim_widgets.dart';

/// Saves a file through the system "save to Files" dialog. Replaced in tests.
final saveFileProvider = Provider<Future<bool> Function(String fileName, File file)>(
  (_) =>
      (name, file) async =>
          await FilePicker.saveFile(fileName: name, bytes: await file.readAsBytes(), mimeType: 'application/pdf') !=
          null,
);

/// One pilgrim's visa PDF, from the device copy (works offline once it has
/// been downloaded), with save and share.
class VisaScreen extends ConsumerWidget {
  const VisaScreen({super.key, required this.pilgrimId});

  final String pilgrimId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pilgrim = (ref.watch(myPilgrimsProvider).value ?? const <Pilgrim>[])
        .where((p) => p.id == pilgrimId)
        .firstOrNull;
    final docs = ref.watch(pilgrimDocumentsProvider(pilgrimId));
    final visa = docs.value?[DocumentRules.visa];
    final ready = visa != null && visa.status == DocumentStatus.accepted && (visa.filePath ?? '').isNotEmpty;
    final key = ready ? (visa.filePath!, PilgrimLogic.visaVersion(visa)) : null;
    final file = key == null ? null : ref.watch(cachedFileProvider(key));
    final title = pilgrim == null
        ? PilgrimModeStrings.visaTitle
        : '${PilgrimModeStrings.visaTitle} — ${pilgrim.fullNameAr}';

    Widget body;
    if (!docs.hasValue) {
      body = docs.hasError
          ? MessageView(
              icon: CupertinoIcons.wifi_exclamationmark,
              message: PilgrimModeStrings.loadFailed,
              actionLabel: GuestStrings.retry,
              onAction: () => ref.invalidate(pilgrimDocumentsProvider(pilgrimId)),
            )
          : const Center(child: CupertinoActivityIndicator(radius: 16));
    } else if (file == null) {
      body = const MessageView(icon: CupertinoIcons.hourglass, message: PilgrimModeStrings.visaPendingBody);
    } else {
      body = file.when(
        loading: () => const Center(child: CupertinoActivityIndicator(radius: 16)),
        error: (_, _) => MessageView(
          icon: CupertinoIcons.wifi_exclamationmark,
          message: PilgrimModeStrings.visaOffline,
          actionLabel: GuestStrings.retry,
          onAction: () => ref.invalidate(cachedFileProvider(key!)),
        ),
        data: (f) => Column(
          children: [
            Expanded(
              child: _Pdf(key: ValueKey(f.path), file: f),
            ),
            Container(
              color: AppColors.surface,
              padding: const EdgeInsets.all(AppDimens.spaceMd),
              child: Row(
                children: [
                  Expanded(
                    child: BigButton(
                      label: PilgrimModeStrings.saveToPhone,
                      icon: CupertinoIcons.arrow_down_doc_fill,
                      onPressed: () async {
                        final name = 'visa-${pilgrim?.fullNameEn.replaceAll(RegExp(r'\s+'), '-') ?? pilgrimId}.pdf';
                        try {
                          final ok = await ref.read(saveFileProvider)(name, f);
                          if (ok && context.mounted) await showMessage(context, PilgrimModeStrings.saved);
                        } catch (e) {
                          debugPrint('Visa: save failed: $e');
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: AppDimens.spaceSm),
                  Expanded(
                    child: BigButton(
                      label: PilgrimModeStrings.share,
                      icon: CupertinoIcons.share,
                      filled: false,
                      onPressed: () => ref.read(shareProvider)(
                        ShareParams(
                          files: [XFile(f.path, mimeType: 'application/pdf')],
                          title: title,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(middle: Text(title)),
      child: SafeArea(child: body),
    );
  }
}

class _Pdf extends StatefulWidget {
  const _Pdf({super.key, required this.file});

  final File file;

  @override
  State<_Pdf> createState() => _PdfState();
}

class _PdfState extends State<_Pdf> {
  // The controller owns (and closes) the document it opens.
  late final _controller = PdfControllerPinch(document: PdfDocument.openFile(widget.file.path));

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => PdfViewPinch(controller: _controller);
}
