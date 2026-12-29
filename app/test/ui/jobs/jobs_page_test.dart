import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jobpilot/data/repositories/job_repository.dart';
import 'package:jobpilot/domain/models/job.dart';
import 'package:jobpilot/ui/core/themes/app_theme.dart';
import 'package:jobpilot/ui/jobs/widgets/jobs_page.dart';
import 'package:material_ui/material_ui.dart';

import '../../../testing/fakes/fake_job_repository.dart';

Future<void> pumpJobs(WidgetTester tester, FakeJobRepository repo) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [jobRepositoryProvider.overrideWithValue(repo)],
      child: MaterialApp(
        theme: AppTheme.light,
        home: const Scaffold(body: JobsPage()),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('shows new jobs first', (tester) async {
    final repo = FakeJobRepository([
      fakeJob('1'),
      fakeJob('2', status: JobStatus.saved),
    ]);
    await pumpJobs(tester, repo);

    expect(find.text('Flutter Developer 1'), findsOneWidget);
    expect(find.text('Flutter Developer 2'), findsNothing);
  });

  testWidgets('saving a job moves it to the "Gemerkt" tab', (tester) async {
    final repo = FakeJobRepository([fakeJob('1')]);
    await pumpJobs(tester, repo);

    await tester.tap(find.byKey(const Key('save-1')));
    await tester.pumpAndSettle();
    expect(repo.calls, contains('setStatus:1:saved'));
    expect(find.text('Flutter Developer 1'), findsNothing);

    await tester.tap(find.text('Gemerkt'));
    await tester.pumpAndSettle();
    expect(find.text('Flutter Developer 1'), findsOneWidget);
  });

  testWidgets('a dismissed job can be restored', (tester) async {
    final repo = FakeJobRepository([fakeJob('1', status: JobStatus.dismissed)]);
    await pumpJobs(tester, repo);

    await tester.tap(find.text('Abgelehnt'));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('restore-1')));
    await tester.pumpAndSettle();

    expect(repo.calls, contains('setStatus:1:new'));
  });

  testWidgets('an empty tab shows text and an action', (tester) async {
    await pumpJobs(tester, FakeJobRepository([]));

    expect(find.textContaining('Hier ist noch nichts'), findsOneWidget);
    expect(find.text('Aktualisieren'), findsOneWidget);
  });

  testWidgets('a load error offers to retry', (tester) async {
    final repo = FakeJobRepository([fakeJob('1')])..failWith = Exception('offline');
    await pumpJobs(tester, repo);
    expect(find.text('Erneut versuchen'), findsOneWidget);

    repo.failWith = null;
    await tester.tap(find.text('Erneut versuchen'));
    await tester.pumpAndSettle();
    expect(find.text('Flutter Developer 1'), findsOneWidget);
  });

  testWidgets('a failed status change keeps the job and shows a message', (tester) async {
    final repo = FakeJobRepository([fakeJob('1')]);
    await pumpJobs(tester, repo);

    repo.failWith = Exception('offline');
    await tester.tap(find.byKey(const Key('save-1')));
    await tester.pumpAndSettle();

    expect(find.text('Flutter Developer 1'), findsOneWidget);
    expect(find.textContaining('nicht geklappt'), findsOneWidget);
  });
}
