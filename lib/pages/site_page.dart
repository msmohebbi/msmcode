import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../i18n.dart';

/// Applies per-language direction, fonts and text scale to a page.
class SitePage extends StatelessWidget {
  const SitePage({super.key, required this.lang, required this.child});
  final AppLanguage lang;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final s = AppStrings(lang);
    final brightness = Theme.of(context).brightness;
    return Theme(
      data: buildTheme(brightness, lang),
      child: Directionality(
        textDirection: s.isRtl ? TextDirection.rtl : TextDirection.ltr,
        child: MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(
                lang == AppLanguage.fa || lang == AppLanguage.ar ? 0.9 : 1),
          ),
          child: DefaultTextStyle.merge(
            style: const TextStyle(height: 1.3),
            child: child,
          ),
        ),
      ),
    );
  }
}

/// Navigates to the same page in another language.
String pathFor(AppLanguage lang, {String? projectSlug}) {
  final prefix = AppStrings(lang).pathPrefix;
  if (projectSlug == null) return prefix.isEmpty ? '/' : prefix;
  return '$prefix/projects/$projectSlug';
}
