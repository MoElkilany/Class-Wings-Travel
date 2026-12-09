import 'package:class_wings_core/class_wings_core.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/widgets.dart';
import '../guest/guest_providers.dart';
import 'access_code_login.dart';
import '../../core/telemetry.dart';

/// Phone + access code. On success the router leaves guest mode by itself.
class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _phone = TextEditingController();
  final _code = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _phone.dispose();
    _code.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    FocusScope.of(context).unfocus();
    final phone = PhoneNumbers.normalize(_phone.text);
    if (phone == null) return setState(() => _error = LoginStrings.invalidPhone);
    if (!AccessCodeRules.looksValid(_code.text)) {
      return setState(() => _error = LoginStrings.invalidCode);
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final role = await ref
          .read(accessCodeLoginProvider)
          .signIn(phone: phone, code: AccessCodeRules.canonical(_code.text));
      ref.read(analyticsProvider).login(role.name);
    } on LoginException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } catch (_) {
      if (mounted) setState(() => _error = LoginStrings.failed);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(middle: Text(LoginStrings.title)),
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(AppDimens.spaceLg),
          children: [
            const Icon(CupertinoIcons.person_crop_circle_fill, size: 80, color: AppColors.gold),
            const SizedBox(height: AppDimens.spaceMd),
            Text(LoginStrings.intro, style: AppTextStyles.body, textAlign: TextAlign.center),
            const SizedBox(height: AppDimens.spaceLg),
            _Label(LoginStrings.phone),
            CupertinoTextField(
              key: const Key('login-phone'),
              controller: _phone,
              placeholder: LoginStrings.phoneHint,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.telephoneNumber],
              // Numbers read left to right even in the Arabic layout.
              textDirection: TextDirection.ltr,
              textAlign: TextAlign.center,
              style: AppTextStyles.title.copyWith(color: AppColors.textPrimary, letterSpacing: 1.5),
              padding: const EdgeInsets.all(AppDimens.spaceMd),
              enabled: !_busy,
            ),
            const SizedBox(height: AppDimens.spaceMd),
            _Label(LoginStrings.code),
            CupertinoTextField(
              key: const Key('login-code'),
              controller: _code,
              placeholder: LoginStrings.codeHint,
              // Letter spacing would break the Arabic joins of the hint.
              placeholderStyle: AppTextStyles.title.copyWith(color: CupertinoColors.placeholderText, letterSpacing: 0),
              textCapitalization: TextCapitalization.characters,
              autocorrect: false,
              enableSuggestions: false,
              textDirection: TextDirection.ltr,
              textAlign: TextAlign.center,
              textInputAction: TextInputAction.done,
              inputFormatters: [
                FilteringTextInputFormatter.allow(RegExp(r'[A-Za-z0-9 ]')),
                LengthLimitingTextInputFormatter(AccessCodeRules.length + 2),
              ],
              style: AppTextStyles.largeTitle.copyWith(color: AppColors.textPrimary, letterSpacing: 6),
              padding: const EdgeInsets.all(AppDimens.spaceMd),
              enabled: !_busy,
              onSubmitted: (_) => _submit(),
            ),
            if (_error != null) ...[const SizedBox(height: AppDimens.spaceMd), _ErrorBox(message: _error!)],
            const SizedBox(height: AppDimens.spaceLg),
            BigButton(
              label: _busy ? LoginStrings.signingIn : LoginStrings.submit,
              icon: CupertinoIcons.arrow_left_circle_fill,
              busy: _busy,
              onPressed: _submit,
            ),
            const SizedBox(height: AppDimens.spaceMd),
            const WhatsappButton(message: GuestStrings.whatsappGeneralMessage, label: LoginStrings.noCode),
            const SizedBox(height: AppDimens.spaceMd),
            const PrivacyPolicyLink(),
          ],
        ),
      ),
    );
  }
}

class _Label extends StatelessWidget {
  const _Label(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: AppDimens.spaceXs),
    child: Text(text, style: AppTextStyles.navTitle),
  );
}

/// Red box with an icon and words (never color alone).
class _ErrorBox extends StatelessWidget {
  const _ErrorBox({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppDimens.spaceMd),
      decoration: BoxDecoration(
        color: AppColors.danger.withValues(alpha: 0.08),
        border: Border.all(color: AppColors.danger),
        borderRadius: BorderRadius.circular(AppDimens.radiusMd),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(CupertinoIcons.exclamationmark_circle_fill, color: AppColors.danger),
          const SizedBox(width: AppDimens.spaceSm),
          Expanded(
            child: Semantics(
              liveRegion: true,
              child: Text(message, style: AppTextStyles.body.copyWith(color: AppColors.danger)),
            ),
          ),
        ],
      ),
    );
  }
}
