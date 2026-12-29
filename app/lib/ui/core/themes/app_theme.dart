import 'package:material_ui/material_ui.dart';

import 'app_colors.dart';
import 'app_text_styles.dart';

/// The single place where Material's ThemeData is built from our tokens.
abstract final class AppTheme {
  static ThemeData get light {
    const scheme = ColorScheme(
      brightness: Brightness.light,
      primary: AppColors.primary,
      onPrimary: AppColors.onPrimary,
      secondary: AppColors.accent,
      onSecondary: AppColors.textStrong,
      error: AppColors.error,
      onError: AppColors.onPrimary,
      surface: AppColors.surfaceBase,
      onSurface: AppColors.textStrong,
      outline: AppColors.borderStrong,
      outlineVariant: AppColors.borderSubtle,
    );
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      scaffoldBackgroundColor: AppColors.surfaceAlt,
      fontFamily: AppTextStyles.fontFamily,
      textTheme: const TextTheme(
        headlineLarge: AppTextStyles.h1,
        headlineMedium: AppTextStyles.h2,
        headlineSmall: AppTextStyles.h3,
        bodyLarge: AppTextStyles.reading,
        bodyMedium: AppTextStyles.body,
        bodySmall: AppTextStyles.small,
        labelLarge: AppTextStyles.bodyBold,
      ),
    );
  }
}
