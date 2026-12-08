import 'package:class_wings_core/class_wings_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart' show FieldValue, Timestamp;
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors.dart';
import '../../../core/providers.dart';
import '../../../core/session.dart';
import '../../../core/storage_upload.dart';
import '../../../core/widgets/form_fields.dart';
import '../../../core/widgets/ui.dart';
import 'payment_actions.dart';
import 'payment_labels.dart';

/// Upload cap for receipt images (mirrors storage.rules `imageUpload`).
const maxReceiptBytes = 10 * 1024 * 1024;

DateTime _today() {
  final now = DateTime.now();
  return DateTime(now.year, now.month, now.day);
}

/// Record a payment (starts pending) or fix one that is still pending.
Future<void> showPaymentForm(BuildContext context, {required String bookingId, Payment? payment}) =>
    showCupertinoDialog<void>(
      context: context,
      builder: (_) => PaymentFormDialog(bookingId: bookingId, payment: payment),
    );

class PaymentFormDialog extends ConsumerStatefulWidget {
  const PaymentFormDialog({super.key, required this.bookingId, this.payment});
  final String bookingId;
  final Payment? payment;

  @override
  ConsumerState<PaymentFormDialog> createState() => _PaymentFormDialogState();
}

class _PaymentFormDialogState extends ConsumerState<PaymentFormDialog> {
  final _form = GlobalKey<FormState>();
  late final _amount = TextEditingController(text: widget.payment?.amount.toString() ?? '');
  late final _note = TextEditingController(text: widget.payment?.note ?? '');
  late DateTime _paidAt = widget.payment?.paidAt ?? _today();
  late PaymentMethod _method = widget.payment?.method ?? PaymentMethod.cash;
  PickedFile? _receipt;
  String? _receiptError;
  bool _busy = false;

  bool get _isNew => widget.payment == null;

  @override
  void dispose() {
    _amount.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _pickReceipt() async {
    final file = await pickImage();
    if (file == null || !mounted) return;
    if (file.bytes.length > maxReceiptBytes) {
      setState(() => _receiptError = PaymentStrings.imageTooBig);
      return;
    }
    setState(() {
      _receipt = file;
      _receiptError = null;
    });
  }

  Future<void> _save() async {
    final valid = _form.currentState!.validate();
    if (_isNew && _receipt == null) setState(() => _receiptError = PaymentStrings.receiptRequired);
    if (!valid || (_isNew && _receipt == null)) return;

    final uid = ref.read(sessionProvider).value!.uid;
    final repo = ref.read(bookingRepositoryProvider).payments(widget.bookingId);
    final amount = int.parse(_amount.text.trim());
    final note = _note.text.trim();
    setState(() => _busy = true);
    try {
      final id = widget.payment?.id ?? repo.newId();
      final receiptPath = StoragePaths.receipt(widget.bookingId, id);
      if (_receipt != null) {
        await uploadPrivateFile(ref.read(storageProvider), receiptPath, _receipt!);
      }
      if (_isNew) {
        await repo.save(
          Payment(
            amount: amount,
            paidAt: _paidAt,
            method: _method,
            note: note.isEmpty ? null : note,
            receiptPath: receiptPath,
            recordedBy: uid,
          ),
          id: id,
          uid: uid,
          isNew: true,
        );
      } else {
        await repo.update(
          id,
          {
            'amount': amount,
            'paidAt': Timestamp.fromDate(_paidAt),
            'method': _method.name,
            'note': note.isEmpty ? FieldValue.delete() : note,
            'receiptPath': receiptPath,
          },
          uid: uid,
        );
      }
      if (mounted) Navigator.pop(context);
    } catch (e) {
      if (mounted) await showMessage(context, errorMessage(e), error: true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final existingReceipt = widget.payment?.receiptPath;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: CupertinoPopupSurface(
          child: Padding(
            padding: const EdgeInsets.all(AppDimens.spaceLg),
            child: Form(
              key: _form,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(_isNew ? PaymentStrings.record : PaymentStrings.editTitle, style: AppTextStyles.title),
                    const SizedBox(height: AppDimens.spaceSm),
                    Text(PaymentStrings.recordedNote, style: AppTextStyles.secondary.copyWith(fontSize: 15)),
                    const SizedBox(height: AppDimens.spaceMd),
                    IntField(label: PaymentStrings.amount, controller: _amount, min: 1),
                    DateField(
                      label: PaymentStrings.paidAt,
                      value: _paidAt,
                      lastDate: _today().add(const Duration(days: 1)),
                      onChanged: (d) => setState(() => _paidAt = d),
                    ),
                    ChoiceField<PaymentMethod>(
                      label: PaymentStrings.method,
                      value: _method,
                      options: {for (final m in PaymentMethod.values) m: paymentMethodLabel(m)},
                      onChanged: (m) => setState(() => _method = m),
                    ),
                    AppTextField(label: PaymentStrings.note, controller: _note, maxLines: 2),
                    FieldShell(
                      label: PaymentStrings.receipt,
                      error: _receiptError,
                      child: Wrap(
                        spacing: AppDimens.spaceSm,
                        runSpacing: AppDimens.spaceSm,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          if (_receipt != null)
                            ClipRRect(
                              borderRadius: BorderRadius.circular(AppDimens.radiusMd),
                              child: Image.memory(_receipt!.bytes, height: 96, fit: BoxFit.cover),
                            )
                          else if (existingReceipt != null)
                            AppButton(
                              label: PaymentStrings.viewReceipt,
                              icon: CupertinoIcons.eye,
                              kind: ButtonKind.secondary,
                              onPressed: () => openReceipt(ref, existingReceipt),
                            ),
                          AppButton(
                            label: _receipt == null && existingReceipt == null
                                ? PaymentStrings.chooseReceipt
                                : PaymentStrings.changeReceipt,
                            icon: CupertinoIcons.photo,
                            kind: ButtonKind.secondary,
                            onPressed: _busy ? null : _pickReceipt,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: AppDimens.spaceMd),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        AppButton(
                          label: CommonStrings.cancel,
                          kind: ButtonKind.secondary,
                          onPressed: _busy ? null : () => Navigator.pop(context),
                        ),
                        const SizedBox(width: AppDimens.spaceSm),
                        AppButton(
                          label: CommonStrings.save,
                          icon: CupertinoIcons.checkmark_alt,
                          busy: _busy,
                          onPressed: _save,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
