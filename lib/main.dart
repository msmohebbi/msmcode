import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter_web_plugins/url_strategy.dart';
import 'package:go_router/go_router.dart';
import 'core/app_state.dart';
import 'core/config.dart';
import 'core/seo.dart';
import 'core/theme.dart';
import 'i18n.dart';
import 'pages/home_page.dart';
import 'pages/project_page.dart';
import 'project_data.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  if (kIsWeb) {
    usePathUrlStrategy();
    // Builds the accessibility/semantics DOM so text is readable by screen
    // readers and by crawlers that render the page.
    SemanticsBinding.instance.ensureSemantics();
  }
  runApp(const PortfolioApp());
  WidgetsBinding.instance.addPostFrameCallback((_) => removeSplash());
}

String? _langRedirect(GoRouterState state) {
  final code = state.pathParameters['lang'];
  if (code == null) return null;
  if (code == 'en') {
    final rest = state.uri.path.replaceFirst('/en', '');
    return rest.isEmpty ? '/' : rest;
  }
  return languageFromCode(code) == null ? '/' : null;
}

CustomTransitionPage<void> _page(GoRouterState state, Widget child) =>
    CustomTransitionPage<void>(
      key: state.pageKey,
      child: child,
      transitionDuration: const Duration(milliseconds: 240),
      transitionsBuilder: (_, a, __, c) => FadeTransition(
          opacity: CurvedAnimation(parent: a, curve: Curves.easeOut), child: c),
    );

Widget _project(AppLanguage lang, String? slug) {
  final match = allProjects.where((p) => p.slug == slug);
  return match.isEmpty
      ? HomePage(lang: lang)
      : ProjectPage(lang: lang, project: match.first);
}

final GoRouter _router = GoRouter(
  errorPageBuilder: (context, state) =>
      _page(state, const HomePage(lang: AppLanguage.en)),
  routes: [
    GoRoute(
      path: '/',
      pageBuilder: (c, s) => _page(s, const HomePage(lang: AppLanguage.en)),
    ),
    GoRoute(
      path: '/projects/:slug',
      pageBuilder: (c, s) =>
          _page(s, _project(AppLanguage.en, s.pathParameters['slug'])),
    ),
    GoRoute(
      path: '/:lang',
      redirect: (c, s) => _langRedirect(s),
      pageBuilder: (c, s) =>
          _page(s, HomePage(lang: languageFromCode(s.pathParameters['lang'])!)),
    ),
    GoRoute(
      path: '/:lang/projects/:slug',
      redirect: (c, s) => _langRedirect(s),
      pageBuilder: (c, s) => _page(
          s,
          _project(languageFromCode(s.pathParameters['lang'])!,
              s.pathParameters['slug'])),
    ),
  ],
);

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: themeMode,
      builder: (context, mode, _) => MaterialApp.router(
        title: '${Site.name} | Software Engineer',
        debugShowCheckedModeBanner: false,
        themeMode: mode,
        theme: buildTheme(Brightness.light, AppLanguage.en),
        darkTheme: buildTheme(Brightness.dark, AppLanguage.en),
        routerConfig: _router,
      ),
    );
  }
}
