import 'package:flutter/material.dart';

/// Light / dark choice. Starts with the visitor's system setting.
final ValueNotifier<ThemeMode> themeMode = ValueNotifier(ThemeMode.system);

void toggleTheme(BuildContext context) {
  final isDark = Theme.of(context).brightness == Brightness.dark;
  themeMode.value = isDark ? ThemeMode.light : ThemeMode.dark;
}
