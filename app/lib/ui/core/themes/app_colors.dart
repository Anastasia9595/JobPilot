import 'package:flutter/painting.dart';

/// Colour tokens (Palette A, lavender). Mirrors the Penpot tokens `color.*`.
/// Use these instead of hard-coded colours anywhere outside `themes/`.
abstract final class AppColors {
  static const Color primary = Color(0xFF6C5FC7);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color focus = Color(0xFF8377D9);
  static const Color accent = Color(0xFFF2C48D);

  static const Color textStrong = Color(0xFF1A1733);
  static const Color textMuted = Color(0xFF595673);

  static const Color borderStrong = Color(0xFF8B87A8);
  static const Color borderSubtle = Color(0xFFDDDAF2);

  static const Color surfaceBase = Color(0xFFFFFFFF);
  static const Color surfaceAlt = Color(0xFFF6F5FC);

  static const Color success = Color(0xFF2F7A5C);
  static const Color warning = Color(0xFF8A6414);
  static const Color error = Color(0xFFB5413C);
  static const Color info = Color(0xFF256890);
}
