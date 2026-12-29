import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../core/themes/app_colors.dart';
import '../core/themes/app_icon_size.dart';
import '../core/themes/app_spacing.dart';
import '../core/ui/app_icon.dart';
import 'nav_destinations.dart';

/// Phone-only page behind the "Mehr" tab.
class MorePage extends StatelessWidget {
  const MorePage({super.key});

  static const _paths = {
    'Dokumente': '/documents',
    'Kalender': '/calendar',
    'Einstellungen': '/settings',
  };

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(AppSpacing.m),
        children: [
          Text('Mehr', style: textTheme.headlineMedium),
          const SizedBox(height: AppSpacing.s),
          for (final item in NavDestinations.moreItems)
            ListTile(
              leading: AppIcon(
                item.icon,
                size: AppIconSize.l,
                color: AppColors.primary,
              ),
              title: Text(item.label),
              onTap: () => context.go(_paths[item.label]!),
            ),
        ],
      ),
    );
  }
}
