import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../data/repositories/auth_repository.dart';
import '../ui/auth/widgets/login_screen.dart';
import '../ui/core/ui/app_icons.dart';
import '../ui/jobs/widgets/jobs_page.dart';
import '../ui/placeholder/placeholder_page.dart';
import '../ui/shell/app_shell.dart';
import '../ui/shell/more_page.dart';
import 'auth_refresh_notifier.dart';

const loginPath = '/login';

StatefulShellBranch _branch(String path, String title, String icon) {
  return StatefulShellBranch(
    routes: [
      GoRoute(
        path: path,
        builder: (context, state) => PlaceholderPage(title: title, icon: icon),
      ),
    ],
  );
}

final routerProvider = Provider<GoRouter>((ref) {
  final auth = ref.watch(authRepositoryProvider);
  final refresh = AuthRefreshNotifier(auth.signedInChanges);
  ref.onDispose(refresh.dispose);

  final router = GoRouter(
    initialLocation: '/',
    refreshListenable: refresh,
    redirect: (context, state) {
      final atLogin = state.matchedLocation == loginPath;
      if (!auth.isSignedIn) return atLogin ? null : loginPath;
      if (atLogin) return '/';
      return null;
    },
    routes: [
      GoRoute(path: loginPath, builder: (context, state) => const LoginScreen()),
      // Branch order must match NavDestination.branchIndex.
      StatefulShellRoute.indexedStack(
        builder: (context, state, shell) => AppShell(navigationShell: shell),
        branches: [
          _branch('/', 'Start', AppIcons.viewDashboardOutline),
          _branch('/applications', 'Bewerben', AppIcons.clipboardTextOutline),
          StatefulShellBranch(
            routes: [
              GoRoute(path: '/jobs', builder: (context, state) => const JobsPage()),
            ],
          ),
          _branch('/training', 'Training', AppIcons.schoolOutline),
          StatefulShellBranch(
            routes: [
              GoRoute(path: '/more', builder: (context, state) => const MorePage()),
            ],
          ),
          _branch('/documents', 'Dokumente', AppIcons.fileDocumentOutline),
          _branch('/calendar', 'Kalender', AppIcons.calendarOutline),
          _branch('/settings', 'Einstellungen', AppIcons.cogOutline),
        ],
      ),
    ],
  );
  ref.onDispose(router.dispose);
  return router;
});
