import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../data/repositories/auth_repository.dart';
import '../../../domain/models/auth_failure.dart';

class LoginState {
  const LoginState({
    this.isRegister = false,
    this.isLoading = false,
    this.error,
    this.info,
  });

  final bool isRegister;
  final bool isLoading;
  final String? error;
  final String? info;
}

class LoginViewModel extends Notifier<LoginState> {
  static const int minPasswordLength = 8;

  @override
  LoginState build() => const LoginState();

  void toggleMode() {
    state = LoginState(isRegister: !state.isRegister);
  }

  /// Returns an error text for invalid input, or null when it is fine.
  String? validate(String email, String password) {
    if (!email.contains('@')) {
      return 'Bitte gib eine gültige E-Mail-Adresse ein.';
    }
    if (password.isEmpty) {
      return 'Bitte gib ein Passwort ein.';
    }
    if (state.isRegister && password.length < minPasswordLength) {
      return 'Das Passwort braucht mindestens $minPasswordLength Zeichen.';
    }
    return null;
  }

  Future<void> submit(String email, String password) async {
    final problem = validate(email.trim(), password);
    if (problem != null) {
      state = LoginState(isRegister: state.isRegister, error: problem);
      return;
    }
    state = LoginState(isRegister: state.isRegister, isLoading: true);
    final repository = ref.read(authRepositoryProvider);
    try {
      if (state.isRegister) {
        final started = await repository.signUp(email.trim(), password);
        state = LoginState(
          isRegister: true,
          info: started ? null : 'Fast geschafft: Bitte bestätige deine E-Mail-Adresse über den Link, den wir dir geschickt haben.',
        );
      } else {
        await repository.signIn(email.trim(), password);
        state = const LoginState();
      }
    } on AuthFailure catch (failure) {
      state = LoginState(isRegister: state.isRegister, error: failure.message);
    }
  }
}

final loginViewModelProvider = NotifierProvider<LoginViewModel, LoginState>(
  LoginViewModel.new,
);
