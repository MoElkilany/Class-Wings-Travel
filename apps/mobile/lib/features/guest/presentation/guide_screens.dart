import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:pdfx/pdfx.dart';

import '../../../app/routes.dart';
import '../../../core/providers.dart';
import '../../../core/widgets.dart';
import '../guest_providers.dart';

/// Guide topics (published, with files). Shared by the guest and pilgrim
/// "دليلك" tabs; [basePath] is that tab's route.
class GuideListScreen extends ConsumerWidget {
  const GuideListScreen({super.key, required this.basePath});

  final String basePath;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final guides = ref.watch(publishedGuidesProvider);
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text(GuideStrings.title)),
      child: SafeArea(
        child: AsyncBody(
          value: guides,
          onRetry: () => ref.invalidate(publishedGuidesProvider),
          data: (list) => list.isEmpty
              ? const MessageView(icon: CupertinoIcons.book, message: GuestStrings.noGuides)
              : ListView.separated(
                  padding: const EdgeInsets.all(AppDimens.spaceMd),
                  itemCount: list.length,
                  separatorBuilder: (_, _) => const SizedBox(height: AppDimens.spaceMd),
                  itemBuilder: (_, i) =>
                      _GuideTile(guide: list[i], onTap: () => context.go(Routes.guide(basePath, list[i].id))),
                ),
        ),
      ),
    );
  }
}

class _GuideTile extends StatelessWidget {
  const _GuideTile({required this.guide, required this.onTap});

  final Guide guide;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final g = guide;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Semantics(
        button: true,
        label: g.titleAr,
        child: InfoCard(
          padding: EdgeInsets.zero,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppDimens.radiusLg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (g.coverPath != null) StorageImage(path: g.coverPath!, height: 150),
                Padding(
                  padding: const EdgeInsets.all(AppDimens.spaceMd),
                  child: Row(
                    children: [
                      Icon(
                        g.isPdf ? CupertinoIcons.doc_text_fill : CupertinoIcons.photo_on_rectangle,
                        color: AppColors.gold,
                        size: 30,
                      ),
                      const SizedBox(width: AppDimens.spaceMd),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(g.titleAr, style: AppTextStyles.title),
                            Text(
                              g.isPdf ? GuideStrings.pdf : '${g.files.length} ${GuestStrings.guidePages}',
                              style: AppTextStyles.secondary,
                            ),
                          ],
                        ),
                      ),
                      const Icon(CupertinoIcons.chevron_left, color: AppColors.primary),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// One guide topic: its pages as zoomable images, or its PDF.
class GuideScreen extends ConsumerWidget {
  const GuideScreen({super.key, required this.guideId});

  final String guideId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final guide = ref.watch(guideProvider(guideId));
    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(middle: Text(guide.value?.titleAr ?? GuideStrings.title)),
      child: SafeArea(
        child: AsyncBody(
          value: guide,
          onRetry: () => ref.invalidate(publishedGuidesProvider),
          data: (g) {
            if (g == null) {
              return const MessageView(icon: CupertinoIcons.book, message: GuestStrings.noGuides);
            }
            if (g.isPdf) return _GuidePdf(path: g.files.first);
            return ListView.separated(
              padding: const EdgeInsets.all(AppDimens.spaceMd),
              itemCount: g.files.length,
              separatorBuilder: (_, _) => const SizedBox(height: AppDimens.spaceMd),
              itemBuilder: (_, i) => InteractiveViewer(
                maxScale: 4,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(AppDimens.radiusMd),
                  child: StorageImage(path: g.files[i], fit: BoxFit.contain),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

/// PDF bytes of a guide file (≤ 15 MB, the upload limit).
final _pdfBytesProvider = FutureProvider.autoDispose.family<Uint8List, String>((ref, path) async {
  final bytes = await ref.watch(storageProvider).ref(path).getData(16 * 1024 * 1024);
  if (bytes == null) throw StateError('empty file');
  return bytes;
});

class _GuidePdf extends ConsumerStatefulWidget {
  const _GuidePdf({required this.path});

  final String path;

  @override
  ConsumerState<_GuidePdf> createState() => _GuidePdfState();
}

class _GuidePdfState extends ConsumerState<_GuidePdf> {
  PdfControllerPinch? _controller;

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final doc = ref.watch(_pdfBytesProvider(widget.path));
    return doc.when(
      loading: () => const Center(child: CupertinoActivityIndicator(radius: 16)),
      error: (_, _) => MessageView(
        icon: CupertinoIcons.doc_text,
        message: GuestStrings.fileFailed,
        actionLabel: GuestStrings.retry,
        onAction: () => ref.invalidate(_pdfBytesProvider(widget.path)),
      ),
      data: (d) {
        // The controller owns (and closes) the document it opens.
        _controller ??= PdfControllerPinch(document: PdfDocument.openData(d));
        return PdfViewPinch(controller: _controller!);
      },
    );
  }
}
