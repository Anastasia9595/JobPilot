import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:jobpilot/ui/core/themes/app_icon_size.dart';
import 'package:jobpilot/ui/core/ui/app_icon.dart';
import 'package:jobpilot/ui/core/ui/app_icons.dart';

void main() {
  test('every AppIcons constant points to an existing SVG', () {
    for (final path in AppIcons.all) {
      expect(File(path).existsSync(), isTrue, reason: '$path is missing');
    }
  });

  test('AppIcons has no duplicate paths', () {
    expect(AppIcons.all.toSet().length, AppIcons.all.length);
  });

  testWidgets('AppIcon renders an SVG with the default token size', (
    tester,
  ) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: AppIcon(AppIcons.plus),
      ),
    );
    await tester.pump();
    final svg = tester.widget<SvgPicture>(find.byType(SvgPicture));
    expect(svg.width, AppIconSize.l);
    expect(svg.height, AppIconSize.l);
  });
}
