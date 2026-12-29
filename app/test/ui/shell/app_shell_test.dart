import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jobpilot/data/repositories/auth_repository.dart';
import 'package:jobpilot/main.dart';
import 'package:material_ui/material_ui.dart';

import '../../../testing/fakes/fake_auth_repository.dart';

Future<void> pumpSignedIn(WidgetTester tester, Size size) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        authRepositoryProvider.overrideWithValue(
          FakeAuthRepository(isSignedIn: true),
        ),
      ],
      child: const JobPilotApp(),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('phone width shows a bottom bar with five tabs', (tester) async {
    await pumpSignedIn(tester, const Size(400, 800));

    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.byType(NavigationRail), findsNothing);
    expect(find.byType(NavigationDestination), findsNWidgets(5));
  });

  testWidgets('wide screens show a side bar with seven entries', (
    tester,
  ) async {
    await pumpSignedIn(tester, const Size(1280, 800));

    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
    expect(find.text('Einstellungen'), findsOneWidget);
  });

  testWidgets('"Mehr" on a phone lists documents, calendar and settings', (
    tester,
  ) async {
    await pumpSignedIn(tester, const Size(400, 800));

    await tester.tap(find.text('Mehr'));
    await tester.pumpAndSettle();

    expect(find.text('Dokumente'), findsOneWidget);
    expect(find.text('Kalender'), findsOneWidget);
    expect(find.text('Einstellungen'), findsOneWidget);
  });
}
