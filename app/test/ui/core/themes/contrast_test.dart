import 'package:flutter/painting.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jobpilot/ui/core/themes/app_colors.dart';

double contrast(Color a, Color b) {
  final la = a.computeLuminance();
  final lb = b.computeLuminance();
  final hi = la > lb ? la : lb;
  final lo = la > lb ? lb : la;
  return (hi + 0.05) / (lo + 0.05);
}

void main() {
  group('text colours reach 4.5:1 (WCAG AA)', () {
    final pairs = <String, (Color, Color)>{
      'textStrong on surfaceBase': (
        AppColors.textStrong,
        AppColors.surfaceBase,
      ),
      'textStrong on surfaceAlt': (AppColors.textStrong, AppColors.surfaceAlt),
      'textMuted on surfaceBase': (AppColors.textMuted, AppColors.surfaceBase),
      'textMuted on surfaceAlt': (AppColors.textMuted, AppColors.surfaceAlt),
      'onPrimary on primary': (AppColors.onPrimary, AppColors.primary),
      'success on surfaceBase': (AppColors.success, AppColors.surfaceBase),
      'warning on surfaceBase': (AppColors.warning, AppColors.surfaceBase),
      'error on surfaceBase': (AppColors.error, AppColors.surfaceBase),
      'info on surfaceBase': (AppColors.info, AppColors.surfaceBase),
    };
    pairs.forEach((name, pair) {
      test(name, () {
        expect(contrast(pair.$1, pair.$2), greaterThanOrEqualTo(4.5));
      });
    });
  });

  test('input borders reach 3:1 on white', () {
    expect(
      contrast(AppColors.borderStrong, AppColors.surfaceBase),
      greaterThanOrEqualTo(3.0),
    );
  });
}
