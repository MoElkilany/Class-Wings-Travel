import 'package:class_wings_core/class_wings_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers.dart';
import '../../../core/session.dart';
import '../../../core/widgets/form_fields.dart';
import '../../../core/widgets/ui.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_form.currentState!.validate()) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    final auth = ref.read(authProvider);
    try {
      await auth.signInWithEmailAndPassword(email: _email.text.trim(), password: _password.text);
      final session = await ref.read(sessionProvider.future);
      if (session == null) {
        await auth.signOut();
        _error = AuthStrings.notStaff;
      }
    } on FirebaseAuthException catch (e) {
      _error = switch (e.code) {
        'user-disabled' => AuthStrings.accountDisabled,
        'too-many-requests' => AuthStrings.tooManyAttempts,
        'invalid-credential' || 'invalid-login-credentials' || 'wrong-password' || 'user-not-found' || 'invalid-email' =>
          AuthStrings.wrongCredentials,
        _ => CommonStrings.genericError,
      };
    } catch (_) {
      _error = CommonStrings.genericError;
    }
    if (mounted) setState(() => _busy = false);
  }

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      backgroundColor: AppColors.primaryDark,
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppDimens.spaceLg),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440),
            child: Column(
              children: [
                const Icon(CupertinoIcons.airplane, size: 56, color: AppColors.gold),
                const SizedBox(height: AppDimens.spaceSm),
                Text(
                  AppStrings.dashboardTitle,
                  style: AppTextStyles.largeTitle.copyWith(color: AppColors.surface, fontSize: 26),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppDimens.spaceLg),
                SectionCard(
                  title: AuthStrings.loginTitle,
                  child: AutofillGroup(
                    child: Form(
                      key: _form,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          AppTextField(
                            label: AuthStrings.email,
                            controller: _email,
                            ltr: true,
                            keyboardType: TextInputType.emailAddress,
                            autofillHints: const [AutofillHints.email],
                            validator: Validators.required,
                          ),
                          AppTextField(
                            label: AuthStrings.password,
                            controller: _password,
                            ltr: true,
                            obscure: true,
                            autofillHints: const [AutofillHints.password],
                            validator: Validators.required,
                            onSubmitted: (_) => _submit(),
                          ),
                          if (_error != null)
                            Padding(
                              padding: const EdgeInsets.only(bottom: AppDimens.spaceMd),
                              child: StatusBadge(
                                icon: CupertinoIcons.exclamationmark_circle,
                                label: _error!,
                                color: AppColors.danger,
                              ),
                            ),
                          AppButton(
                            label: AuthStrings.login,
                            icon: CupertinoIcons.arrow_left_square,
                            busy: _busy,
                            onPressed: _submit,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const EnvironmentBadge(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
