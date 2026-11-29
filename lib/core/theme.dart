import 'package:flutter/material.dart';
import '../i18n.dart';

/// Colour tokens that change with brightness.
class Palette {
  const Palette._({
    required this.bg,
    required this.surface,
    required this.surfaceHi,
    required this.border,
    required this.text,
    required this.muted,
    required this.accent,
    required this.accent2,
    required this.onAccent,
    required this.glow,
    required this.isDark,
  });

  final Color bg, surface, surfaceHi, border, text, muted;
  final Color accent, accent2, onAccent, glow;
  final bool isDark;

  static const dark = Palette._(
    bg: Color(0xFF080D0C),
    surface: Color(0xFF0F1715),
    surfaceHi: Color(0xFF16211E),
    border: Color(0xFF22322E),
    text: Color(0xFFF2F7F5),
    muted: Color(0xFF93A6A0),
    accent: Color(0xFF34E0B0),
    accent2: Color(0xFF5BA8FF),
    onAccent: Color(0xFF04120D),
    glow: Color(0x3334E0B0),
    isDark: true,
  );

  static const light = Palette._(
    bg: Color(0xFFF6F9F8),
    surface: Color(0xFFFFFFFF),
    surfaceHi: Color(0xFFEEF4F2),
    border: Color(0xFFDCE6E2),
    text: Color(0xFF0E1C18),
    muted: Color(0xFF5C6F68),
    accent: Color(0xFF0E8F73),
    accent2: Color(0xFF2563EB),
    onAccent: Color(0xFFFFFFFF),
    glow: Color(0x220E8F73),
    isDark: false,
  );

  static Palette of(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? dark : light;

  LinearGradient get gradient => LinearGradient(
      colors: [accent, accent2],
      begin: Alignment.topLeft,
      end: Alignment.bottomRight);
}

class Bp {
  static bool wide(BuildContext c) => MediaQuery.sizeOf(c).width >= 980;
  static bool mobile(BuildContext c) => MediaQuery.sizeOf(c).width < 640;
  static double pad(BuildContext c) => mobile(c) ? 20 : 40;
}

ThemeData buildTheme(Brightness brightness, AppLanguage lang) {
  final p = brightness == Brightness.dark ? Palette.dark : Palette.light;
  final base = ThemeData(
    useMaterial3: true,
    brightness: brightness,
    scaffoldBackgroundColor: p.bg,
    colorScheme: ColorScheme.fromSeed(
      seedColor: p.accent,
      brightness: brightness,
      surface: p.surface,
    ).copyWith(primary: p.accent, onPrimary: p.onAccent),
    splashFactory: NoSplash.splashFactory,
    highlightColor: Colors.transparent,
    hoverColor: Colors.transparent,
  );
  final tt = base.textTheme.apply(
      bodyColor: p.text,
      displayColor: p.text,
      fontFamily:
          lang == AppLanguage.fa || lang == AppLanguage.ar ? 'IRANSans' : null);
  return base.copyWith(textTheme: tt, primaryTextTheme: tt);
}
