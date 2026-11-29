import '../i18n.dart';
import '../project_model.dart';

/// "02/2025 — Present" with the end label localised.
String periodText(AppProject p, AppStrings s) {
  if (p.start.isEmpty && p.end.isEmpty) return '';
  final end = p.isOngoing ? s.t('present') : p.end;
  if (p.start.isEmpty) return end;
  return '${p.start} — $end';
}

String platformLabel(String value, AppStrings s) {
  if (value != 'Web') return value;
  const labels = {
    'fa': 'وب',
    'ar': 'الويب',
    'ru': 'Веб',
    'zh': '网页',
  };
  return labels[s.localeCode] ?? 'Web';
}

String storeLabel(String value, AppStrings s) {
  if (value != 'PWA') return value;
  const labels = {
    'fa': 'نسخه وب',
    'ar': 'نسخة الويب',
    'es': 'Aplicación web',
    'de': 'Web-App',
    'ru': 'Веб-приложение',
    'zh': '网页版',
  };
  return labels[s.localeCode] ?? 'Web app';
}
