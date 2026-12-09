import 'dart:io';
import 'dart:ui' as ui;

import 'package:class_wings_core/class_wings_core.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/providers.dart';
import '../../../core/widgets.dart';
import '../pilgrim_providers.dart';
import 'pilgrim_widgets.dart';
import '../../../core/telemetry.dart';

/// Logical size of the certificate artwork; captured at [_pixelRatio] it
/// becomes a 1080×1350 PNG (4:5, shows in full on WhatsApp).
const certificateSize = Size(360, 450);
const _pixelRatio = 3.0;

/// Turns the certificate on screen into PNG bytes. Replaced in tests
/// (widget tests can't rasterise).
final certificateCaptureProvider = Provider<Future<Uint8List> Function(GlobalKey key)>(
  (_) => (key) async {
    final boundary = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: _pixelRatio);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    image.dispose();
    return data!.buffer.asUint8List();
  },
);

/// Writes [bytes] to a temp file for the share sheet. Replaced in tests.
final tempImageFileProvider = Provider<Future<XFile> Function(String fileName, Uint8List bytes)>(
  (_) => (name, bytes) async {
    final dir = await getTemporaryDirectory();
    final file = File('${dir.path}/$name');
    await file.writeAsBytes(bytes, flush: true);
    return XFile(file.path, mimeType: 'image/png', name: name);
  },
);

/// Saves an image through the system "save to Files" dialog. Replaced in tests.
final saveImageProvider = Provider<Future<bool> Function(String fileName, Uint8List bytes)>(
  (_) =>
      (name, bytes) async => await FilePicker.saveFile(fileName: name, bytes: bytes, mimeType: 'image/png') != null,
);

/// One pilgrim's Umrah certificate, with save and share (as a PNG image).
class CertificateScreen extends ConsumerStatefulWidget {
  const CertificateScreen({super.key, required this.pilgrimId});

  final String pilgrimId;

  @override
  ConsumerState<CertificateScreen> createState() => _CertificateScreenState();
}

class _CertificateScreenState extends ConsumerState<CertificateScreen> {
  final _key = GlobalKey();
  bool _busy = false;

  /// Captures the certificate and runs [action]; its result (if any) and
  /// errors are shown after the spinner stops.
  Future<void> _run(Pilgrim p, Future<String?> Function(String name, Uint8List png) action) async {
    if (_busy) return;
    setState(() => _busy = true);
    String? message;
    try {
      final png = await ref.read(certificateCaptureProvider)(_key);
      message = await action(CertificateRules.fileName(p), png);
    } catch (e) {
      debugPrint('Certificate: $e');
      message = PilgrimModeStrings.certificateFailed;
    }
    if (!mounted) return;
    setState(() => _busy = false);
    if (message != null) await showMessage(context, message);
  }

  Future<void> _share(Pilgrim p) => _run(p, (name, png) async {
    final file = await ref.read(tempImageFileProvider)(name, png);
    await ref.read(shareProvider)(ShareParams(files: [file]));
    ref.read(analyticsProvider).event(AnalyticsEvents.certificateShared);
    return null;
  });

  Future<void> _save(Pilgrim p) => _run(p, (name, png) async {
    if (!await ref.read(saveImageProvider)(name, png)) return null;
    ref.read(analyticsProvider).event(AnalyticsEvents.certificateSaved);
    return PilgrimModeStrings.saved;
  });

  @override
  Widget build(BuildContext context) {
    // Watched so the template is ready when the screen opens (see CLAUDE.md:
    // stream providers pause when nobody watches them).
    final template = ref.watch(appSettingsProvider).value?.certificateTemplate ?? const CertificateTemplate();
    final milestones = ref.watch(tripMilestonesProvider).value ?? const <Milestone>[];
    final pilgrims = ref.watch(myPilgrimsProvider).value ?? const <Pilgrim>[];
    final pilgrim = pilgrims.where((p) => p.id == widget.pilgrimId).firstOrNull;

    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text(PilgrimModeStrings.certificate)),
      child: SafeArea(
        child: PilgrimDataBody(
          builder: (booking, trip) {
            if (!CertificateRules.isReady(trip)) {
              return const MessageView(icon: CupertinoIcons.rosette, message: PilgrimModeStrings.certificateNotReady);
            }
            if (pilgrim == null) {
              return const MessageView(
                icon: CupertinoIcons.person_crop_circle_badge_exclam,
                message: PilgrimModeStrings.noPilgrims,
              );
            }
            return ListView(
              padding: const EdgeInsets.all(AppDimens.spaceMd),
              children: [
                AspectRatio(
                  aspectRatio: certificateSize.aspectRatio,
                  child: FittedBox(
                    child: RepaintBoundary(
                      key: _key,
                      child: CertificateView(
                        title: CertificateRules.title(template),
                        name: pilgrim.fullNameAr,
                        body: CertificateRules.body(template, pilgrim, trip),
                        date: Fmt.date(CertificateRules.umrahDate(trip, milestones)),
                        tripName: trip.name,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: AppDimens.spaceLg),
                BigButton(
                  label: PilgrimModeStrings.shareCertificate,
                  icon: CupertinoIcons.share,
                  onPressed: _busy ? null : () => _share(pilgrim),
                ),
                const SizedBox(height: AppDimens.spaceSm),
                BigButton(
                  label: PilgrimModeStrings.saveToPhone,
                  icon: CupertinoIcons.arrow_down_doc,
                  filled: false,
                  onPressed: _busy ? null : () => _save(pilgrim),
                ),
                if (_busy) ...[const SizedBox(height: AppDimens.spaceMd), const CupertinoActivityIndicator()],
              ],
            );
          },
        ),
      ),
    );
  }
}

/// The certificate artwork at a fixed [certificateSize]: purple ground, gold
/// frame, text wordmark (until the logo file exists), title, name, body and
/// date. Ignores the system text size so the image is always the same.
class CertificateView extends StatelessWidget {
  const CertificateView({
    super.key,
    required this.title,
    required this.name,
    required this.body,
    required this.date,
    required this.tripName,
  });

  final String title;
  final String name;
  final String body;
  final String date;
  final String tripName;

  static TextStyle _style(
    double size,
    Color color, {
    FontWeight weight = FontWeight.w400,
    double height = 1.5,
    double spacing = 0,
  }) => TextStyle(
    fontFamily: AppFonts.family,
    package: AppFonts.package,
    fontSize: size,
    fontWeight: weight,
    color: color,
    height: height,
    letterSpacing: spacing,
    decoration: TextDecoration.none,
  );

  @override
  Widget build(BuildContext context) {
    const gold = AppColors.gold;
    const ivory = Color(0xFFFDF8EF);
    return MediaQuery(
      data: MediaQuery.of(context).copyWith(textScaler: TextScaler.noScaling),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: SizedBox.fromSize(
          size: certificateSize,
          child: DecoratedBox(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [AppColors.primary, AppColors.primaryDark],
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.all(color: gold, width: 2),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(4),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      border: Border.all(color: gold.withValues(alpha: 0.5)),
                      borderRadius: BorderRadius.circular(3),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(22, 18, 22, 16),
                      child: Column(
                        children: [
                          const Icon(CupertinoIcons.moon_stars_fill, color: gold, size: 26),
                          const SizedBox(height: 4),
                          Text(
                            CertificateStrings.wordmark,
                            style: _style(17, ivory, weight: FontWeight.w700, height: 1.3),
                          ),
                          Text(
                            CertificateStrings.wordmarkEn,
                            textDirection: TextDirection.ltr,
                            style: _style(7.5, gold, spacing: 3, height: 1.4),
                          ),
                          const SizedBox(height: 10),
                          const _GoldRule(),
                          const SizedBox(height: 12),
                          Text(
                            title,
                            textAlign: TextAlign.center,
                            style: _style(22, gold, weight: FontWeight.w700, height: 1.3),
                          ),
                          const SizedBox(height: 14),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              name,
                              maxLines: 1,
                              style: _style(26, CupertinoColors.white, weight: FontWeight.w700, height: 1.3),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Expanded(
                            child: Center(
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: SizedBox(
                                  width: 290,
                                  child: Text(
                                    body,
                                    textAlign: TextAlign.center,
                                    style: _style(12.5, ivory, height: 1.8),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          const _GoldRule(),
                          const SizedBox(height: 8),
                          Text(CertificateStrings.dateLine(date), style: _style(12, gold, weight: FontWeight.w700)),
                          Text(
                            tripName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: _style(10, ivory.withValues(alpha: 0.8)),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _GoldRule extends StatelessWidget {
  const _GoldRule();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Container(height: 1, color: AppColors.gold.withValues(alpha: 0.6))),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: Icon(CupertinoIcons.star_fill, color: AppColors.gold, size: 9),
        ),
        Expanded(child: Container(height: 1, color: AppColors.gold.withValues(alpha: 0.6))),
      ],
    );
  }
}
