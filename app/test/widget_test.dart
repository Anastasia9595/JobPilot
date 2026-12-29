import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jobpilot/data/repositories/auth_repository.dart';
import 'package:jobpilot/main.dart';

import '../testing/fakes/fake_auth_repository.dart';

Future<void> pumpApp(WidgetTester tester, FakeAuthRepository auth) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [authRepositoryProvider.overrideWithValue(auth)],
      child: const JobPilotApp(),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('signed-out people land on the login screen', (tester) async {
    await pumpApp(tester, FakeAuthRepository());
    expect(find.text('Melde dich mit deinem Konto an.'), findsOneWidget);
  });

  testWidgets('signed-in people land on the start page', (tester) async {
    await pumpApp(tester, FakeAuthRepository(isSignedIn: true));
    expect(find.text('Diese Seite entsteht gerade.'), findsOneWidget);
  });

  testWidgets('signing in moves from login to the start page', (tester) async {
    final auth = FakeAuthRepository();
    await pumpApp(tester, auth);

    await tester.enterText(find.byKey(const Key('email')), 'a@example.com');
    await tester.enterText(
      find.byKey(const Key('password')),
      'secret-password',
    );
    await tester.tap(find.byKey(const Key('submit')));
    await tester.pumpAndSettle();

    expect(auth.calls, ['signIn:a@example.com']);
    expect(find.text('Diese Seite entsteht gerade.'), findsOneWidget);
  });

  testWidgets('signing out sends people back to the login', (tester) async {
    final auth = FakeAuthRepository(isSignedIn: true);
    await pumpApp(tester, auth);

    await auth.signOut();
    await tester.pumpAndSettle();

    expect(find.text('Melde dich mit deinem Konto an.'), findsOneWidget);
  });
}
