/// No-op on non-web platforms.
void updateSeo({
  required String title,
  required String description,
  required String path,
  required String htmlLang,
  required bool isRtl,
  String ogType = 'website',
  String? jsonLd,
}) {}

void removeSplash() {}

String? storageGet(String key) => null;
void storageSet(String key, String value) {}
