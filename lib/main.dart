import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:url_launcher/url_launcher.dart';
import 'i18n.dart';
import 'project_data.dart';
import 'project_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  if (kIsWeb) usePathUrlStrategy();
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatefulWidget {
  const PortfolioApp({super.key});
  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  AppLanguage language = AppLanguage.en;

  @override
  Widget build(BuildContext context) {
    final strings = AppStrings(language);
    return MaterialApp(
      title: 'Mohammad Saeid Mohebbi | Software Engineer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorScheme: ColorScheme.fromSeed(
            seedColor: const Color(0xFF176B5B),
            surface: const Color(0xFFF8FAF9)),
        scaffoldBackgroundColor: const Color(0xFFF8FAF9),
        fontFamily: language == AppLanguage.fa ? 'IRANSans' : null,
        appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFFF8FAF9),
            surfaceTintColor: Colors.transparent),
        cardTheme: CardThemeData(
            color: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
                side: const BorderSide(color: Color(0xFFE7ECE9)))),
      ),
      builder: (context, child) => Directionality(
        textDirection: strings.isRtl ? TextDirection.rtl : TextDirection.ltr,
        child: MediaQuery(
            data: MediaQuery.of(context).copyWith(
              textScaler:
                  TextScaler.linear(language == AppLanguage.fa ? 0.9 : 1),
              alwaysUse24HourFormat: true,
            ),
            child: child ?? const SizedBox.shrink()),
      ),
      onGenerateRoute: (settings) {
        final uri = Uri.tryParse(settings.name ?? '/');
        if (uri != null &&
            uri.pathSegments.length == 2 &&
            uri.pathSegments.first == 'projects') {
          final slug = uri.pathSegments.last;
          final matches = allProjects.where((p) => p.slug == slug);
          if (matches.isNotEmpty) {
            final project = matches.first;
            return MaterialPageRoute(
                builder: (_) =>
                    ProjectScreen(project: project, strings: strings));
          }
        }
        return MaterialPageRoute(
            builder: (_) => PortfolioHome(
                  strings: strings,
                  language: language,
                  onLanguageChanged: (value) =>
                      setState(() => language = value),
                ));
      },
      home: PortfolioHome(
          strings: strings,
          language: language,
          onLanguageChanged: (value) => setState(() => language = value)),
    );
  }
}

class PortfolioHome extends StatelessWidget {
  const PortfolioHome(
      {super.key,
      required this.strings,
      required this.language,
      required this.onLanguageChanged});
  final AppStrings strings;
  final AppLanguage language;
  final ValueChanged<AppLanguage> onLanguageChanged;

  static const _ink = Color(0xFF142923);
  static const _muted = Color(0xFF66756F);
  static const _accent = Color(0xFF176B5B);

  Future<void> _open(String value) async {
    final uri = Uri.parse(value);
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final wide = width >= 900;
    return Scaffold(
      body: SafeArea(
        child: SelectionArea(
          child: CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                  child: Center(
                      child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1200),
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: width < 600 ? 20 : 42),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 22),
                        _topBar(context),
                        const SizedBox(height: 46),
                        _hero(context, wide),
                        const SizedBox(height: 34),
                        _stats(context, wide),
                        const SizedBox(height: 74),
                        _sectionHeading(strings.t('skills'), '01'),
                        const SizedBox(height: 20),
                        _skills(context),
                        const SizedBox(height: 74),
                        _sectionHeading(strings.t('what'), '02'),
                        const SizedBox(height: 20),
                        _valueGrid(context, wide),
                        const SizedBox(height: 74),
                        _sectionHeading(strings.t('projects'), '03'),
                        const SizedBox(height: 10),
                        Text(strings.t('featured'),
                            style:
                                const TextStyle(color: _muted, fontSize: 15)),
                        const SizedBox(height: 22),
                        _projects(context, wide),
                        const SizedBox(height: 72),
                        _contactPanel(context),
                        const SizedBox(height: 26),
                        Center(
                            child: Padding(
                          padding: const EdgeInsets.only(bottom: 28),
                          child: Text(
                              '© ${DateTime.now().year} Mohammad Saeid Mohebbi  •  ${strings.t('role_note')}',
                              textAlign: TextAlign.center,
                              style:
                                  const TextStyle(color: _muted, fontSize: 12)),
                        )),
                      ]),
                ),
              ))),
            ],
          ),
        ),
      ),
    );
  }

  Widget _topBar(BuildContext context) {
    return Row(children: [
      Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
              color: _ink, borderRadius: BorderRadius.circular(13)),
          alignment: Alignment.center,
          child: const Text('M',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 23,
                  fontWeight: FontWeight.w800))),
      const SizedBox(width: 12),
      Expanded(
          child: Text(strings.t('all_projects'),
              style: TextStyle(
                  letterSpacing: 1.8,
                  fontWeight: FontWeight.w800,
                  fontSize: 12,
                  color: _ink))),
      PopupMenuButton<AppLanguage>(
        tooltip: strings.t('language'),
        initialValue: language,
        onSelected: onLanguageChanged,
        itemBuilder: (_) => supportedLanguages
            .map((l) => PopupMenuItem(
                value: l.code, child: Text('${l.nativeName}  ·  ${l.label}')))
            .toList(),
        child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
            decoration: BoxDecoration(
                border: Border.all(color: const Color(0xFFDCE5E0)),
                borderRadius: BorderRadius.circular(12)),
            child: Row(children: [
              const Icon(Icons.language_rounded, size: 18),
              const SizedBox(width: 7),
              Text(
                  supportedLanguages
                      .firstWhere((l) => l.code == language)
                      .nativeName,
                  style: const TextStyle(fontWeight: FontWeight.w600)),
              const SizedBox(width: 4),
              const Icon(Icons.keyboard_arrow_down, size: 17),
            ])),
      ),
    ]);
  }

  Widget _hero(BuildContext context, bool wide) {
    final intro =
        Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
              color: const Color(0xFFE7F2EE),
              borderRadius: BorderRadius.circular(30)),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Container(
                width: 7,
                height: 7,
                decoration: const BoxDecoration(
                    color: _accent, shape: BoxShape.circle)),
            const SizedBox(width: 8),
            Text(strings.t('available'),
                style: const TextStyle(
                    color: _accent, fontSize: 12, fontWeight: FontWeight.w700)),
          ])),
      const SizedBox(height: 24),
      Text('Mohammad Saeid\nMohebbi',
          style: TextStyle(
              fontSize: wide ? 58 : 42,
              height: 1.06,
              fontWeight: FontWeight.w800,
              letterSpacing: -2.0,
              color: _ink)),
      const SizedBox(height: 18),
      Text(strings.t('role'),
          style: const TextStyle(
              fontSize: 19, color: _accent, fontWeight: FontWeight.w700)),
      const SizedBox(height: 12),
      Text(strings.t('intro'),
          style: TextStyle(
              fontSize: wide ? 23 : 19,
              height: 1.45,
              fontWeight: FontWeight.w600,
              color: _ink)),
      const SizedBox(height: 14),
      ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 650),
          child: Text(strings.t('summary'),
              style:
                  const TextStyle(fontSize: 15, height: 1.85, color: _muted))),
      const SizedBox(height: 25),
      Wrap(spacing: 10, runSpacing: 10, children: [
        FilledButton.icon(
            onPressed: () => _open('mailto:msmohebbi76@gmail.com'),
            icon: const Icon(Icons.mail_outline, size: 18),
            label: Text(strings.t('contact')),
            style: FilledButton.styleFrom(
                backgroundColor: _ink,
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 16))),
        OutlinedButton.icon(
            onPressed: () => _open('/assets/resume/MOHAMMAD_SAEID_MOHEBBI.pdf'),
            icon: const Icon(Icons.download_rounded, size: 18),
            label: Text(strings.t('download')),
            style: OutlinedButton.styleFrom(
                foregroundColor: _ink,
                side: const BorderSide(color: Color(0xFFD6E0DB)),
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 16))),
      ]),
      const SizedBox(height: 23),
      Wrap(spacing: 17, runSpacing: 10, children: [
        _social(
            Icons.link, 'LinkedIn', 'https://www.linkedin.com/in/msmohebbi'),
        _social(Icons.code, 'GitHub', 'https://github.com/msmohebbi'),
        _social(Icons.alternate_email, 'Email', 'mailto:msmohebbi76@gmail.com'),
      ]),
    ]);
    final portrait = Container(
        width: wide ? 310 : 230,
        height: wide ? 350 : 250,
        decoration: BoxDecoration(
            color: const Color(0xFFE5ECE8),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: const Color(0xFFDCE5E0))),
        child: ClipRRect(
            borderRadius: BorderRadius.circular(27),
            child: Image.asset('assets/images/msmicon.jpg',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => const Center(
                    child: Icon(Icons.person_outline_rounded,
                        size: 90, color: Color(0xFF8A9B93))))));
    return wide
        ? Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
            Expanded(child: intro),
            const SizedBox(width: 55),
            Column(children: [
              portrait,
              const SizedBox(height: 13),
              Text(strings.t('location'),
                  style: const TextStyle(color: _muted, fontSize: 13))
            ]),
          ])
        : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Center(child: portrait),
            const SizedBox(height: 34),
            intro
          ]);
  }

  Widget _social(IconData icon, String label, String url) => InkWell(
      onTap: () => _open(url),
      borderRadius: BorderRadius.circular(8),
      child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 2),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(icon, size: 16, color: _accent),
            const SizedBox(width: 6),
            Text(label,
                style: const TextStyle(
                    fontWeight: FontWeight.w600, fontSize: 13, color: _ink))
          ])));

  Widget _stats(BuildContext context, bool wide) {
    final items = [
      (strings.t('years_web'), strings.t('web_label')),
      (strings.t('years_app'), strings.t('app_label')),
      (strings.t('projects_count'), strings.t('projects_label'))
    ];
    return Container(
        padding: const EdgeInsets.symmetric(vertical: 25, horizontal: 24),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: const Color(0xFFE6ECE8))),
        child: wide
            ? Row(
                children: items
                    .map((e) => Expanded(child: _stat(e.$1, e.$2)))
                    .toList())
            : Column(
                children: items
                    .map((e) => Padding(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        child: _stat(e.$1, e.$2)))
                    .toList()));
  }

  Widget _stat(String value, String label) => Column(children: [
        Text(value,
            style: const TextStyle(
                fontSize: 29, fontWeight: FontWeight.w800, color: _ink)),
        const SizedBox(height: 5),
        Text(label,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13, color: _muted))
      ]);

  Widget _sectionHeading(String title, String number) => Row(children: [
        Text(number,
            style: const TextStyle(
                color: _accent,
                fontSize: 12,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.5)),
        const SizedBox(width: 13),
        Expanded(
            child: Text(title,
                style: const TextStyle(
                    color: _ink, fontSize: 25, fontWeight: FontWeight.w800))),
        const SizedBox(width: 20),
        Container(width: 50, height: 1, color: const Color(0xFFD8E2DD))
      ]);

  Widget _skills(BuildContext context) {
    const skills = [
      'Flutter',
      'Dart',
      'Python',
      'Django',
      'Django REST Framework',
      'FastAPI',
      'PostgreSQL',
      'MySQL',
      'MongoDB',
      'Firebase',
      'Docker',
      'NGINX',
      'AWS',
      'Microsoft Azure',
      'Redis',
      'Celery',
      'Git'
    ];
    return Wrap(
        spacing: 9,
        runSpacing: 9,
        children: skills
            .map((s) => Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border.all(color: const Color(0xFFE2E9E5)),
                    borderRadius: BorderRadius.circular(10)),
                child: Text(s,
                    style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        color: _ink))))
            .toList());
  }

  Widget _valueGrid(BuildContext context, bool wide) {
    final items = [
      strings.t('what1'),
      strings.t('what2'),
      strings.t('what3'),
      strings.t('what4')
    ];
    return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: items.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: wide ? 2 : 1,
            crossAxisSpacing: 14,
            mainAxisSpacing: 14,
            mainAxisExtent: 82),
        itemBuilder: (_, i) => Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
                color: Colors.white,
                border: Border.all(color: const Color(0xFFE5ECE8)),
                borderRadius: BorderRadius.circular(16)),
            child: Row(children: [
              Icon(
                  [
                    Icons.rocket_launch_outlined,
                    Icons.account_tree_outlined,
                    Icons.devices_outlined,
                    Icons.speed_outlined
                  ][i],
                  color: _accent),
              const SizedBox(width: 13),
              Expanded(
                  child: Text(items[i],
                      style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          color: _ink,
                          fontSize: 14)))
            ])));
  }

  Widget _projects(BuildContext context, bool wide) {
    final featured = allProjects.take(6).toList();
    return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: featured.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: wide ? 2 : 1,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            mainAxisExtent: 220),
        itemBuilder: (_, i) {
          final p = featured[i];
          return InkWell(
              onTap: () =>
                  Navigator.of(context).pushNamed('/projects/${p.slug}'),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                  padding: const EdgeInsets.all(21),
                  decoration: BoxDecoration(
                      color: Colors.white,
                      border: Border.all(color: const Color(0xFFE5ECE8)),
                      borderRadius: BorderRadius.circular(20)),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(children: [
                          SizedBox(
                            height: kToolbarHeight * 0.4,
                            child: Image(
                              image: ExactAssetImage(
                                p.iconPath,
                              ),
                              fit: BoxFit.contain,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                              child: Text(p.name,
                                  style: const TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.w800,
                                      color: _ink))),
                          const Icon(Icons.arrow_outward, color: _accent)
                        ]),
                        Text(p.aboutFor(strings.localeCode),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: _muted, height: 1.5)),
                        // const Spacer(),
                        Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: p.techs.values
                                .take(3)
                                .map((t) => Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 9, vertical: 6),
                                    decoration: BoxDecoration(
                                        color: const Color(0xFFF0F5F2),
                                        borderRadius: BorderRadius.circular(7)),
                                    child: Text(t,
                                        style: const TextStyle(
                                            fontSize: 11,
                                            color: _accent,
                                            fontWeight: FontWeight.w600))))
                                .toList()),
                        Text(strings.t('view_project'),
                            style: const TextStyle(
                                color: _accent,
                                fontWeight: FontWeight.w700,
                                fontSize: 13)),
                      ])));
        });
  }

  Widget _contactPanel(BuildContext context) => Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration:
          BoxDecoration(color: _ink, borderRadius: BorderRadius.circular(24)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(strings.t('footer'),
            style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 26)),
        const SizedBox(height: 18),
        Wrap(spacing: 10, runSpacing: 10, children: [
          _contactChip(Icons.mail_outline, 'msmohebbi76@gmail.com',
              'mailto:msmohebbi76@gmail.com'),
          _contactChip(
              Icons.phone_outlined, '+98 913 503 4803', 'tel:+989135034803'),
          _contactChip(Icons.link, 'linkedin.com/in/msmohebbi',
              'https://www.linkedin.com/in/msmohebbi'),
          _contactChip(Icons.code, 'github.com/msmohebbi',
              'https://github.com/msmohebbi'),
        ]),
      ]));
  Widget _contactChip(IconData icon, String text, String url) => ActionChip(
      avatar: Icon(icon, size: 16, color: Colors.white),
      label:
          Text(text, style: const TextStyle(color: Colors.white, fontSize: 12)),
      backgroundColor: const Color(0xFF29463E),
      side: BorderSide.none,
      onPressed: () => _open(url));
}
