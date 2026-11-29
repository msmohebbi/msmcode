import 'package:web/web.dart' as web;
import 'config.dart';

/// Updates <title>, meta tags, canonical, hreflang and JSON-LD for the
/// current route so every URL has its own metadata.
void updateSeo({
  required String title,
  required String description,
  required String path,
  required String htmlLang,
  required bool isRtl,
  String ogType = 'website',
  String? jsonLd,
}) {
  final doc = web.document;
  final url = '${Site.url}$path';

  doc.title = title;
  doc.documentElement?.setAttribute('lang', htmlLang);
  doc.documentElement?.setAttribute('dir', isRtl ? 'rtl' : 'ltr');

  _meta('name', 'description', description);
  _meta('property', 'og:title', title);
  _meta('property', 'og:description', description);
  _meta('property', 'og:url', url);
  _meta('property', 'og:type', ogType);
  _meta('property', 'og:locale', htmlLang);
  _meta('name', 'twitter:title', title);
  _meta('name', 'twitter:description', description);

  _link('canonical', url);

  if (jsonLd != null) {
    var el = doc.getElementById('route-jsonld');
    if (el == null) {
      el = doc.createElement('script');
      el.id = 'route-jsonld';
      el.setAttribute('type', 'application/ld+json');
      doc.head?.append(el);
    }
    el.textContent = jsonLd;
  }
}

/// Fades out the static HTML splash once Flutter has rendered. The markup
/// stays in the DOM (visually hidden, aria-hidden) so crawlers that read raw
/// HTML still get the full text content.
void removeSplash() {
  final el = web.document.getElementById('seo-splash');
  if (el == null) return;
  el.classList.add('hide');
  Future.delayed(const Duration(milliseconds: 450), () {
    el.classList.add('sr');
    el.setAttribute('aria-hidden', 'true');
  });
}

void _meta(String attr, String key, String value) {
  final doc = web.document;
  var el = doc.querySelector('meta[$attr="$key"]');
  if (el == null) {
    el = doc.createElement('meta');
    el.setAttribute(attr, key);
    doc.head?.append(el);
  }
  el.setAttribute('content', value);
}

void _link(String rel, String href) {
  final doc = web.document;
  var el = doc.querySelector('link[rel="$rel"]');
  if (el == null) {
    el = doc.createElement('link');
    el.setAttribute('rel', rel);
    doc.head?.append(el);
  }
  el.setAttribute('href', href);
}

String? storageGet(String key) {
  try {
    return web.window.localStorage.getItem(key);
  } catch (_) {
    return null;
  }
}

void storageSet(String key, String value) {
  try {
    web.window.localStorage.setItem(key, value);
  } catch (_) {}
}
