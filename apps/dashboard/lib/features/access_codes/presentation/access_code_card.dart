import 'package:class_wings_core/class_wings_core.dart';
import 'package:cloud_functions/cloud_functions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/errors.dart';
import '../../../core/session.dart';
import '../../../core/widgets/ui.dart';
import '../data/access_code_functions.dart';

/// Issues a code (asking before moving a phone's code from another account)
/// and shows it once with the WhatsApp button. Returns false on failure.
Future<bool> issueAndShowAccessCode(
  BuildContext context,
  WidgetRef ref, {
  required AccessSubjectType type,
  required String subjectId,
  required String name,
}) async {
  final functions = ref.read(accessCodeFunctionsProvider);
  try {
    IssuedCode issued;
    try {
      issued = await functions.issue(type, subjectId);
    } on FirebaseFunctionsException catch (e) {
      if (e.code != 'already-exists' || !context.mounted) rethrow;
      if (!await confirmDialog(context, AccessCodeStrings.phoneTaken)) return false;
      issued = await functions.issue(type, subjectId, replace: true);
    }
    if (context.mounted) {
      await showCupertinoDialog<void>(
        context: context,
        builder: (_) => AccessCodeDialog(code: issued.code, phone: issued.phone, name: name),
      );
    }
    return true;
  } catch (e) {
    if (context.mounted) await showMessage(context, errorMessage(e), error: true);
    return false;
  }
}

/// Shows the plain code once, with copy and "send on WhatsApp".
class AccessCodeDialog extends StatelessWidget {
  const AccessCodeDialog({super.key, required this.code, required this.phone, required this.name});

  final String code;
  final String phone;
  final String name;

  String get message => AccessCodeStrings.whatsappMessage(
        name: name,
        phone: _localPhone(phone),
        code: code,
        appLink: AppLinks.appDownload,
      );

  Uri get whatsappUri => AppLinks.whatsapp(phone, message);

  /// `+201011111111` → `01011111111`, the way customers know their number.
  static String _localPhone(String e164) =>
      e164.startsWith('+20') ? '0${e164.substring(3)}' : e164;

  @override
  Widget build(BuildContext context) {
    return CupertinoAlertDialog(
      title: const Text(AccessCodeStrings.showOnceTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(height: AppDimens.spaceSm),
          Text('$name — ${_localPhone(phone)}', style: AppTextStyles.secondary, textDirection: TextDirection.rtl),
          const SizedBox(height: AppDimens.spaceMd),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              border: Border.all(color: AppColors.gold),
              borderRadius: BorderRadius.circular(AppDimens.radiusMd),
            ),
            child: Text(
              code,
              key: const ValueKey('access-code'),
              textDirection: TextDirection.ltr,
              style: AppTextStyles.largeTitle.copyWith(letterSpacing: 6, color: AppColors.primaryDark),
            ),
          ),
          const SizedBox(height: AppDimens.spaceMd),
          Row(
            children: [
              const Icon(CupertinoIcons.exclamationmark_circle, color: AppColors.warning, size: 20),
              const SizedBox(width: AppDimens.spaceXs),
              Expanded(
                child: Text(
                  AccessCodeStrings.showOnceNote,
                  style: AppTextStyles.body.copyWith(fontSize: 15, color: AppColors.warning),
                ),
              ),
            ],
          ),
        ],
      ),
      actions: [
        CupertinoDialogAction(
          isDefaultAction: true,
          onPressed: () => launchUrl(whatsappUri, webOnlyWindowName: '_blank'),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(CupertinoIcons.chat_bubble_2_fill, size: 20),
              SizedBox(width: AppDimens.spaceXs),
              Text(AccessCodeStrings.sendWhatsapp),
            ],
          ),
        ),
        CupertinoDialogAction(
          onPressed: () async {
            await Clipboard.setData(ClipboardData(text: message));
            if (context.mounted) await showMessage(context, AccessCodeStrings.copied);
          },
          child: const Text(AccessCodeStrings.copy),
        ),
        CupertinoDialogAction(
          onPressed: () => Navigator.pop(context),
          child: const Text(CommonStrings.close),
        ),
      ],
    );
  }
}

/// Code state for a booking or supervisor, with issue / regenerate / revoke.
class AccessCodeCard extends ConsumerStatefulWidget {
  const AccessCodeCard({super.key, required this.type, required this.subjectId, required this.name});

  final AccessSubjectType type;
  final String subjectId;
  final String name;

  @override
  ConsumerState<AccessCodeCard> createState() => _AccessCodeCardState();
}

class _AccessCodeCardState extends ConsumerState<AccessCodeCard> {
  bool _busy = false;

  Future<void> _run(Future<void> Function() action) async {
    setState(() => _busy = true);
    try {
      await action();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _issue({required bool regenerate}) async {
    if (regenerate && !await confirmDialog(context, AccessCodeStrings.confirmRegenerate)) return;
    if (!mounted) return;
    await _run(() => issueAndShowAccessCode(
          context,
          ref,
          type: widget.type,
          subjectId: widget.subjectId,
          name: widget.name,
        ));
  }

  Future<void> _revoke() async {
    if (!await confirmDialog(context, AccessCodeStrings.confirmRevoke, destructive: true)) return;
    await _run(() async {
      try {
        await ref.read(accessCodeFunctionsProvider).revoke(widget.type, widget.subjectId);
      } catch (e) {
        if (mounted) await showMessage(context, errorMessage(e), error: true);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final canEdit = ref.watch(sessionProvider).value?.canEditBookings ?? false;
    final status = ref.watch(accessCodeStatusProvider((widget.type, widget.subjectId)));
    return SectionCard(
      title: AccessCodeStrings.title,
      child: status.when(
        loading: () => const CenteredMessage.loading(),
        error: (e, _) => CenteredMessage(message: errorMessage(e), isError: true),
        data: (s) {
          final live = s != null && !s.revoked;
          return Wrap(
            spacing: AppDimens.spaceMd,
            runSpacing: AppDimens.spaceSm,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              if (s == null)
                const StatusBadge(icon: CupertinoIcons.minus_circle, label: AccessCodeStrings.none, color: AppColors.textSecondary)
              else if (s.revoked)
                const StatusBadge(icon: CupertinoIcons.xmark_circle, label: AccessCodeStrings.revoked, color: AppColors.danger)
              else
                StatusBadge(
                  icon: CupertinoIcons.checkmark_seal,
                  label: s.issuedAt == null
                      ? AccessCodeStrings.activeSince
                      : '${AccessCodeStrings.activeSince} ${Fmt.date(s.issuedAt!)}',
                  color: AppColors.success,
                ),
              if (s != null)
                Text(
                  '${AccessCodeStrings.boundTo} ${s.phone}',
                  style: AppTextStyles.secondary,
                ),
              if (canEdit) ...[
                AppButton(
                  label: live ? AccessCodeStrings.regenerate : AccessCodeStrings.issue,
                  icon: CupertinoIcons.lock_rotation,
                  busy: _busy,
                  kind: live ? ButtonKind.secondary : ButtonKind.primary,
                  onPressed: () => _issue(regenerate: live),
                ),
                if (live)
                  AppButton(
                    label: AccessCodeStrings.revoke,
                    icon: CupertinoIcons.lock_slash,
                    kind: ButtonKind.destructive,
                    onPressed: _busy ? null : _revoke,
                  ),
              ],
            ],
          );
        },
      ),
    );
  }
}
