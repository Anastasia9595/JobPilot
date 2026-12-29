import '../core/ui/app_icons.dart';

/// One entry of the main navigation. [branchIndex] is the index of the
/// matching branch in the router's shell route.
class NavDestination {
  const NavDestination(this.label, this.icon, this.branchIndex);

  final String label;
  final String icon;
  final int branchIndex;
}

abstract final class NavDestinations {
  static const int moreBranch = 4;

  static const start = NavDestination(
    'Start',
    AppIcons.viewDashboardOutline,
    0,
  );
  static const applications = NavDestination(
    'Bewerben',
    AppIcons.clipboardTextOutline,
    1,
  );
  static const jobs = NavDestination('Jobs', AppIcons.briefcaseOutline, 2);
  static const training = NavDestination('Training', AppIcons.schoolOutline, 3);
  static const more = NavDestination(
    'Mehr',
    AppIcons.dotsHorizontal,
    moreBranch,
  );
  static const documents = NavDestination(
    'Dokumente',
    AppIcons.fileDocumentOutline,
    5,
  );
  static const calendar = NavDestination(
    'Kalender',
    AppIcons.calendarOutline,
    6,
  );
  static const settings = NavDestination(
    'Einstellungen',
    AppIcons.cogOutline,
    7,
  );

  /// Bottom bar on phones.
  static const phone = [start, applications, jobs, training, more];

  /// Side bar on wide screens: the "more" pages sit directly in the bar.
  static const desktop = [
    start,
    applications,
    jobs,
    training,
    documents,
    calendar,
    settings,
  ];

  /// Pages reachable from "Mehr" on phones.
  static const moreItems = [documents, calendar, settings];
}
