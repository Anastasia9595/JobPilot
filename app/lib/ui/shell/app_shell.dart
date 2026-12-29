import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/themes/app_colors.dart';
import '../core/themes/app_icon_size.dart';
import '../core/themes/app_sizes.dart';
import '../core/ui/app_icon.dart';
import 'nav_destinations.dart';

/// Responsive frame: bottom bar on phones, side bar on wide screens.
class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  void _goToBranch(int branchIndex) {
    navigationShell.goBranch(
      branchIndex,
      initialLocation: branchIndex == navigationShell.currentIndex,
    );
  }

  Widget _icon(NavDestination destination, {required bool selected}) {
    return AppIcon(
      destination.icon,
      size: AppIconSize.l,
      color: selected ? AppColors.primary : AppColors.textMuted,
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWide =
        MediaQuery.sizeOf(context).width >= AppSizes.desktopBreakpoint;
    final current = navigationShell.currentIndex;

    if (isWide) {
      final items = NavDestinations.desktop;
      final selected = items.indexWhere((d) => d.branchIndex == current);
      return Scaffold(
        body: Row(
          children: [
            SizedBox(
              width: AppSizes.sidebarWidth,
              child: NavigationRail(
                extended: true,
                selectedIndex: selected < 0 ? 0 : selected,
                onDestinationSelected: (i) => _goToBranch(items[i].branchIndex),
                destinations: [
                  for (final d in items)
                    NavigationRailDestination(
                      icon: _icon(d, selected: false),
                      selectedIcon: _icon(d, selected: true),
                      label: Text(d.label),
                    ),
                ],
              ),
            ),
            Expanded(child: navigationShell),
          ],
        ),
      );
    }

    final items = NavDestinations.phone;
    // Pages inside "Mehr" highlight the "Mehr" tab.
    final selected = items.indexWhere(
      (d) => d.branchIndex == (current > NavDestinations.moreBranch
          ? NavDestinations.moreBranch
          : current),
    );
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: NavigationBar(
        selectedIndex: selected < 0 ? 0 : selected,
        onDestinationSelected: (i) => _goToBranch(items[i].branchIndex),
        destinations: [
          for (final d in items)
            NavigationDestination(
              icon: _icon(d, selected: false),
              selectedIcon: _icon(d, selected: true),
              label: d.label,
            ),
        ],
      ),
    );
  }
}
