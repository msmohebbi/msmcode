import 'dart:ui' show PlatformDispatcher;
import '../i18n.dart';

/// First browser language (navigator.languages) that we support and that is
/// not English. Returns null when nothing should be suggested.
AppLanguage? detectSuggestedLanguage() {
  for (final locale in PlatformDispatcher.instance.locales) {
    final match = languageFromCode(locale.languageCode);
    if (match == AppLanguage.en) return null; // visitor reads English: done
    if (match != null) return match;
  }
  return null;
}
