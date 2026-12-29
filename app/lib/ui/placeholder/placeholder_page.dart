import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

import '../core/themes/app_colors.dart';
import '../core/themes/app_icon_size.dart';
import '../core/themes/app_spacing.dart';
import '../core/ui/app_icon.dart';

/// Empty page used until the real feature exists.
class PlaceholderPage extends StatelessWidget {
  const PlaceholderPage({super.key, required this.title, required this.icon});

  final String title;
  final String icon;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.m),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppIcon(icon, size: AppIconSize.xl, color: AppColors.primary),
            const SizedBox(height: AppSpacing.s),
            Text(title, style: textTheme.headlineSmall),
            const SizedBox(height: AppSpacing.xs),
            Text('Diese Seite entsteht gerade.', style: textTheme.bodyMedium),
          ],
        ),
      ),
    );
  }
}
