import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../themes/app_colors.dart';
import '../themes/app_icon_size.dart';

/// The only way to show an icon in the app. [name] is one of `AppIcons.*`.
class AppIcon extends StatelessWidget {
  const AppIcon(
    this.name, {
    super.key,
    this.size = AppIconSize.l,
    this.color = AppColors.textStrong,
    this.semanticLabel,
  });

  final String name;
  final double size;
  final Color color;

  /// Set for icons that carry meaning on their own; decorative icons stay silent.
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      name,
      width: size,
      height: size,
      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
      semanticsLabel: semanticLabel,
    );
  }
}
