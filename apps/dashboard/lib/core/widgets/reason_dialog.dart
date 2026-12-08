import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';

/// Asks for a required reason (rejecting a document or a payment).
/// Returns the trimmed reason, or null when cancelled.
Future<String?> askReason(
  BuildContext context, {
  required String title,
  required String hint,
  required String placeholder,
  required String confirmLabel,
}) async {
  final reason = await showCupertinoDialog<String>(
    context: context,
    builder: (_) => ReasonDialog(title: title, hint: hint, placeholder: placeholder, confirmLabel: confirmLabel),
  );
  final r = reason?.trim() ?? '';
  return r.isEmpty ? null : r;
}

class ReasonDialog extends StatefulWidget {
  const ReasonDialog({
    super.key,
    required this.title,
    required this.hint,
    required this.placeholder,
    required this.confirmLabel,
  });

  final String title;
  final String hint;
  final String placeholder;
  final String confirmLabel;

  @override
  State<ReasonDialog> createState() => _ReasonDialogState();
}

class _ReasonDialogState extends State<ReasonDialog> {
  final _reason = TextEditingController();

  @override
  void dispose() {
    _reason.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoAlertDialog(
      title: Text(widget.title),
      content: Padding(
        padding: const EdgeInsets.only(top: AppDimens.spaceSm),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(widget.hint, style: AppTextStyles.secondary.copyWith(fontSize: 15)),
            const SizedBox(height: AppDimens.spaceSm),
            CupertinoTextField(
              controller: _reason,
              autofocus: true,
              maxLines: 3,
              minLines: 2,
              style: AppTextStyles.body,
              placeholder: widget.placeholder,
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
          child: Text(widget.confirmLabel),
        ),
      ],
    );
  }
}
