// Fails when UI code uses hard-coded design values instead of tokens.
// Run from `app/`:  dart run tool/check_tokens.dart
import 'dart:io';

/// Directories whose files may define raw values (the token files themselves).
const allowedDirs = ['lib/ui/core/themes/'];

final rules = <String, RegExp>{
  'hard-coded colour (use AppColors)': RegExp(r'Color\(\s*0x|\bColors\.'),
  'hard-coded spacing (use AppSpacing)': RegExp(
    r'EdgeInsets\.(all|symmetric|only|fromLTRB)\(\s*[^)]*\b\d+(\.\d+)?\b',
  ),
  'hard-coded radius (use AppRadius)': RegExp(
    r'Radius\.circular\(\s*\d|BorderRadius\.circular\(\s*\d',
  ),
  'hard-coded font size (use AppTextStyles)': RegExp(r'fontSize:\s*\d'),
  'hard-coded font family (use AppTextStyles)': RegExp(
    r'fontFamily:\s*[\x27"]',
  ),
  'Material icon (use AppIcon with MDI)': RegExp(r'\bIcons\.\w+'),
  'hard-coded icon size (use AppIconSize)': RegExp(r'size:\s*\d'),
};

void main() {
  final violations = <String>[];
  for (final entity in Directory('lib').listSync(recursive: true)) {
    if (entity is! File || !entity.path.endsWith('.dart')) continue;
    final path = entity.path.replaceAll(r'\', '/');
    if (allowedDirs.any(path.startsWith)) continue;
    final lines = entity.readAsLinesSync();
    for (var i = 0; i < lines.length; i++) {
      final line = lines[i];
      if (line.trimLeft().startsWith('//')) continue;
      if (line.contains('check_tokens:ignore')) continue;
      rules.forEach((message, pattern) {
        if (pattern.hasMatch(line)) {
          violations.add('$path:${i + 1}: $message\n    ${line.trim()}');
        }
      });
    }
  }
  if (violations.isEmpty) {
    stdout.writeln('Token check passed.');
    return;
  }
  stderr.writeln('Token check failed:\n');
  stderr.writeln(violations.join('\n'));
  exit(1);
}
