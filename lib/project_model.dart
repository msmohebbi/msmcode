import 'project_localizations.dart';

class AppProject {
  AppProject({
    required this.id,
    required this.name,
    required this.slug,
    required this.platforms,
    required this.iconPath,
    required this.imageList,
    required this.download,
    required this.techs,
    required this.about,
    required this.introduction,
    this.start = '',
    this.end = '',
  });

  factory AppProject.fromMap(Map<String, dynamic> map) => AppProject(
        id: map['id']?.toString() ?? '',
        name: map['name']?.toString() ?? '',
        slug: map['slug']?.toString() ?? '',
        platforms: List<String>.from(map['platforms'] ?? const []),
        iconPath: map['iconPath']?.toString() ?? '',
        imageList: List<String>.from(map['imageList'] ?? const []),
        download: (map['download'] as List? ?? const [])
            .map((e) => Map<String, String>.from(e as Map))
            .toList(),
        techs: Map<String, String>.from(map['techs'] ?? const {}),
        about: map['about']?.toString() ?? '',
        introduction: map['introduction']?.toString() ?? '',
        start: map['start']?.toString() ?? '',
        end: map['end']?.toString() ?? '',
      );

  final String id, name, slug, iconPath, about, introduction, start, end;
  final List<String> platforms, imageList;
  final List<Map<String, String>> download;
  final Map<String, String> techs;

  /// Returns translated editorial content, falling back to English if a key is missing.
  String aboutFor(String languageCode) =>
      _localized(languageCode, 'about', about);
  String introductionFor(String languageCode) =>
      _localized(languageCode, 'introduction', introduction);

  String _localized(String languageCode, String field, String fallback) =>
      projectLocalizations[slug]?[languageCode]?[field] ??
      projectLocalizations[slug]?['en']?[field] ??
      fallback;

  // ---- helpers used by the redesigned UI -------------------------------

  bool get hasMobile =>
      platforms.contains('Android') || platforms.contains('iOS');
  bool get hasWeb => platforms.contains('Web');

  /// True when the app is published on Google Play or the App Store.
  bool get onOfficialStores =>
      download.any((d) => d['slug'] == 'googleplay' || d['slug'] == 'appstore');

  bool get isOngoing => end.isEmpty || end.toLowerCase() == 'present';

  /// "MM/YYYY" -> sortable int (YYYYMM). Missing -> 0.
  int get startKey => _key(start);
  int get endKey => isOngoing ? 999999 : _key(end);

  static int _key(String v) {
    final m = RegExp(r'^(\d{1,2})/(\d{4})$').firstMatch(v.trim());
    if (m == null) return 0;
    return int.parse(m.group(2)!) * 100 + int.parse(m.group(1)!);
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'slug': slug,
        'platforms': platforms,
        'iconPath': iconPath,
        'imageList': imageList,
        'download': download,
        'techs': techs,
        'about': about,
        'introduction': introduction,
        'start': start,
        'end': end,
      };
}
