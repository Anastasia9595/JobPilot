import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jobpilot/data/repositories/auth_repository.dart';
import 'package:jobpilot/domain/models/auth_failure.dart';
import 'package:jobpilot/ui/auth/view_models/login_view_model.dart';

import '../../../testing/fakes/fake_auth_repository.dart';

ProviderContainer makeContainer(FakeAuthRepository auth) {
  final container = ProviderContainer(
    overrides: [authRepositoryProvider.overrideWithValue(auth)],
  );
  addTearDown(container.dispose);
  return container;
}

void main() {
  test(
    'rejects an e-mail address without @ and does not call the backend',
    () async {
      final auth = FakeAuthRepository();
      final container = makeContainer(auth);

      await container.read(loginViewModelProvider.notifier).submit('nope', 'x');

      expect(container.read(loginViewModelProvider).error, isNotNull);
      expect(auth.calls, isEmpty);
    },
  );

  test('rejects an empty password', () async {
    final auth = FakeAuthRepository();
    final container = makeContainer(auth);

    await container.read(loginViewModelProvider.notifier).submit('a@b.de', '');

    expect(container.read(loginViewModelProvider).error, isNotNull);
    expect(auth.calls, isEmpty);
  });

  test('registration needs a password of at least 8 characters', () async {
    final auth = FakeAuthRepository();
    final container = makeContainer(auth);
    final viewModel = container.read(loginViewModelProvider.notifier);

    viewModel.toggleMode();
    await viewModel.submit('a@b.de', '1234567');
    expect(container.read(loginViewModelProvider).error, isNotNull);
    expect(auth.calls, isEmpty);

    await viewModel.submit('a@b.de', '12345678');
    expect(auth.calls, ['signUp:a@b.de']);
  });

  test('shows the backend message when sign-in fails', () async {
    final auth = FakeAuthRepository()
      ..failWith = const AuthFailure('Falsches Passwort');
    final container = makeContainer(auth);

    await container
        .read(loginViewModelProvider.notifier)
        .submit('a@b.de', 'pw');

    final state = container.read(loginViewModelProvider);
    expect(state.error, 'Falsches Passwort');
    expect(state.isLoading, isFalse);
  });

  test('asks to confirm the e-mail when sign-up starts no session', () async {
    final auth = FakeAuthRepository()..signUpStartsSession = false;
    final container = makeContainer(auth);
    final viewModel = container.read(loginViewModelProvider.notifier);

    viewModel.toggleMode();
    await viewModel.submit('a@b.de', '12345678');

    expect(container.read(loginViewModelProvider).info, isNotNull);
  });

  test('trims the e-mail address', () async {
    final auth = FakeAuthRepository();
    final container = makeContainer(auth);

    await container
        .read(loginViewModelProvider.notifier)
        .submit('  a@b.de ', 'pw');

    expect(auth.calls, ['signIn:a@b.de']);
  });
}
