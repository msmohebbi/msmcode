import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/app_state.dart';
import '../core/config.dart';
import '../core/seo.dart';
import '../core/theme.dart';
import '../core/url_helpers.dart';
import '../i18n.dart';
import '../sections/contact.dart';
import '../sections/content.dart';
import '../sections/hero.dart';
import '../sections/nav_bar.dart';
import '../sections/projects.dart';
import '../widgets/common.dart';
import 'site_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.lang});
  final AppLanguage lang;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _scroll = ScrollController();
  final _why = GlobalKey();
  final _skills = GlobalKey();
  final _journey = GlobalKey();
  final _projects = GlobalKey();
  final _contact = GlobalKey();

  AppStrings get s => AppStrings(widget.lang);

  @override
  void initState() {
    super.initState();
    _applySeo();
  }

  @override
  void didUpdateWidget(covariant HomePage old) {
    super.didUpdateWidget(old);
    if (old.lang != widget.lang) _applySeo();
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _applySeo() {
    final strings = s;
    final person = {
      '@context': 'https://schema.org',
      '@type': 'Person',
      'name': Site.name,
      'jobTitle': strings.t('role'),
      'url': Site.url,
      'email': 'mailto:${Site.email}',
      'image': '${Site.url}/og-image.png',
      'description': strings.t('seo_desc'),
      'sameAs': [Site.linkedin, Site.github],
      'knowsAbout': [
        'Flutter',
        'Dart',
        'Python',
        'Django',
        'Django REST Framework',
        'FastAPI',
        'PostgreSQL',
        'Docker',
        'AWS',
        'Microsoft Azure',
      ],
      'address': {
        '@type': 'PostalAddress',
        'addressLocality': 'Kerman',
        'addressCountry': 'IR'
      },
    };
    updateSeo(
      title: strings.t('seo_title'),
      description: strings.t('seo_desc'),
      path: pathFor(widget.lang),
      htmlLang: strings.htmlLang,
      isRtl: strings.isRtl,
      ogType: 'profile',
      jsonLd: jsonEncode(person),
    );
  }

  void _scrollTo(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx == null) return;
    Scrollable.ensureVisible(ctx,
        duration: const Duration(milliseconds: 750),
        curve: Curves.easeInOutCubic);
  }

  @override
  Widget build(BuildContext context) {
    final strings = s;
    return SitePage(
      lang: widget.lang,
      child: Builder(builder: (context) {
        final p = Palette.of(context);
        return Scaffold(
          backgroundColor: p.bg,
          body: SafeArea(
            child: Stack(children: [
              SelectionArea(
                child: SingleChildScrollView(
                  controller: _scroll,
                  child: Column(children: [
                    HeroSection(
                      s: strings,
                      onWork: () => _scrollTo(_projects),
                      onContact: () => _scrollTo(_contact),
                    ),
                    Section(id: _why, child: WhySection(s: strings)),
                    Section(id: _skills, child: SkillsSection(s: strings)),
                    Section(
                        id: _journey,
                        child: JourneySection(
                            s: strings,
                            onProject: (pr) => context.go(
                                pathFor(widget.lang, projectSlug: pr.slug)))),
                    Section(
                        id: _projects,
                        child: ProjectsSection(
                            s: strings,
                            onProject: (pr) => context.go(
                                pathFor(widget.lang, projectSlug: pr.slug)))),
                    Section(
                      id: _contact,
                      child: Column(children: [
                        TestimonialsSection(s: strings),
                        ContactSection(s: strings),
                        SiteFooter(s: strings),
                      ]),
                    ),
                  ]),
                ),
              ),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: SiteNav(
                  s: strings,
                  items: [
                    NavItem(strings.t('nav_why'), () => _scrollTo(_why)),
                    NavItem(strings.t('skills'), () => _scrollTo(_skills)),
                    NavItem(
                        strings.t('nav_journey'), () => _scrollTo(_journey)),
                    NavItem(strings.t('projects'), () => _scrollTo(_projects)),
                    NavItem(strings.t('contact'), () => _scrollTo(_contact)),
                  ],
                  onLogo: () => _scroll.animateTo(0,
                      duration: const Duration(milliseconds: 600),
                      curve: Curves.easeInOutCubic),
                  onHire: () => openUrl('mailto:${Site.email}'),
                  onLanguage: (l) => context.go(pathFor(l)),
                  onTheme: () => toggleTheme(context),
                ),
              ),
            ]),
          ),
        );
      }),
    );
  }
}
