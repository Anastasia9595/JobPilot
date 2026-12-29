import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/themes/app_colors.dart';
import '../../core/themes/app_sizes.dart';
import '../../core/themes/app_spacing.dart';
import '../view_models/login_view_model.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    unawaited(
      ref
          .read(loginViewModelProvider.notifier)
          .submit(_email.text, _password.text),
    );
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(loginViewModelProvider);
    final viewModel = ref.read(loginViewModelProvider.notifier);
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppSpacing.m),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: AppSizes.formMaxWidth),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text('JobPilot', style: textTheme.headlineLarge),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  state.isRegister
                      ? 'Erstelle dein Konto.'
                      : 'Melde dich mit deinem Konto an.',
                  style: textTheme.bodyMedium,
                ),
                const SizedBox(height: AppSpacing.l),
                TextField(
                  key: const Key('email'),
                  controller: _email,
                  keyboardType: TextInputType.emailAddress,
                  autofillHints: const [AutofillHints.email],
                  decoration: const InputDecoration(labelText: 'E-Mail'),
                ),
                const SizedBox(height: AppSpacing.m),
                TextField(
                  key: const Key('password'),
                  controller: _password,
                  obscureText: true,
                  autofillHints: [
                    state.isRegister
                        ? AutofillHints.newPassword
                        : AutofillHints.password,
                  ],
                  onSubmitted: (_) => _submit(),
                  decoration: const InputDecoration(labelText: 'Passwort'),
                ),
                if (state.error != null) ...[
                  const SizedBox(height: AppSpacing.s),
                  Text(
                    state.error!,
                    key: const Key('login-error'),
                    style: textTheme.bodyMedium?.copyWith(
                      color: AppColors.error,
                    ),
                  ),
                ],
                if (state.info != null) ...[
                  const SizedBox(height: AppSpacing.s),
                  Text(state.info!, key: const Key('login-info')),
                ],
                const SizedBox(height: AppSpacing.l),
                FilledButton(
                  key: const Key('submit'),
                  onPressed: state.isLoading ? null : _submit,
                  child: Text(state.isRegister ? 'Registrieren' : 'Anmelden'),
                ),
                const SizedBox(height: AppSpacing.xs),
                TextButton(
                  key: const Key('toggle-mode'),
                  onPressed: state.isLoading ? null : viewModel.toggleMode,
                  child: Text(
                    state.isRegister
                        ? 'Ich habe schon ein Konto'
                        : 'Neues Konto erstellen',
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
