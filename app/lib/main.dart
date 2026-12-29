import 'package:material_ui/material_ui.dart';

import 'ui/core/themes/app_spacing.dart';
import 'ui/core/themes/app_text_styles.dart';
import 'ui/core/themes/app_theme.dart';

void main() {
  runApp(const JobPilotApp());
}

/// Placeholder shell. Navigation and login come in a later pull request.
class JobPilotApp extends StatelessWidget {
  const JobPilotApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'JobPilot',
      theme: AppTheme.light,
      home: const Scaffold(
        body: Center(
          child: Padding(
            padding: EdgeInsets.all(AppSpacing.m),
            child: Text('JobPilot', style: AppTextStyles.h1),
          ),
        ),
      ),
    );
  }
}
