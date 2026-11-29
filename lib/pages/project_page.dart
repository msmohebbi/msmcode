import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/app_state.dart';
import '../core/config.dart';
import '../core/format.dart';
import '../core/seo.dart';
import '../core/theme.dart';
import '../core/url_helpers.dart';
import '../i18n.dart';
import '../project_data.dart';
import '../project_model.dart';
import '../sections/contact.dart';
import '../sections/nav_bar.dart';
import '../sections/projects.dart';
import '../widgets/common.dart';
import 'site_page.dart';

class ProjectPage extends StatefulWidget {
  const ProjectPage({super.key, required this.lang, required this.project});
  final AppLanguage lang;
  final AppProject project;

  @override
  State<ProjectPage> createState() => _ProjectPageState();
}

class _ProjectPageState extends State<ProjectPage> {
  AppStrings get s => AppStrings(widget.lang);

  @override
  void initState() {
    super.initState();
    _applySeo();
  }

  @override
  void didUpdateWidget(covariant ProjectPage old) {
    super.didUpdateWidget(old);
    if (old.lang != widget.lang || old.project.slug != widget.project.slug) {
      _applySeo();
    }
  }

  void _applySeo() {
    final strings = s;
    final pr = widget.project;
    final about = pr.aboutFor(strings.localeCode);
    final intro = pr.introductionFor(strings.localeCode).trim();
    final desc = intro.length > 158 ? '${intro.substring(0, 155)}…' : intro;
    final path = pathFor(widget.lang, projectSlug: pr.slug);
    final ld = {
      '@context': 'https://schema.org',
      '@type': 'CreativeWork',
      'name': pr.name,
      'headline': about,
      'description': intro,
      'url': '${Site.url}$path',
      'inLanguage': strings.htmlLang,
      'keywords': pr.techs.values.join(', '),
      'author': {'@type': 'Person', 'name': Site.name, 'url': Site.url},
      if (pr.startKey > 0)
        'dateCreated':
            '${pr.start.split('/').last}-${pr.start.split('/').first.padLeft(2, '0')}',
    };
    updateSeo(
      title: '${pr.name} · $about | ${Site.name}',
      description: desc,
      path: path,
      htmlLang: strings.htmlLang,
      isRtl: strings.isRtl,
      ogType: 'article',
      jsonLd: jsonEncode(ld),
    );
  }

  void _showImage(BuildContext context, String asset) {
    showDialog<void>(
      context: context,
      barrierColor: Colors.black87,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(16),
        child: Stack(children: [
          Center(
            child: InteractiveViewer(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(asset, fit: BoxFit.contain),
              ),
            ),
          ),
          Positioned(
            top: 4,
            right: 4,
            child: IconButton.filled(
              style: IconButton.styleFrom(backgroundColor: Colors.black54),
              onPressed: () => Navigator.pop(ctx),
              icon: const Icon(Icons.close, color: Colors.white),
            ),
          ),
        ]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = s;
    final pr = widget.project;
    final homePath = pathFor(widget.lang);
    final idx = allProjects.indexWhere((e) => e.slug == pr.slug);
    final next = allProjects[(idx + 1) % allProjects.length];

    return SitePage(
      lang: widget.lang,
      child: Builder(builder: (context) {
        final p = Palette.of(context);
        final mobile = Bp.mobile(context);
        final galleryH = mobile ? 360.0 : 460.0;
        return Scaffold(
          backgroundColor: p.bg,
          body: SafeArea(
            child: Stack(children: [
              SelectionArea(
                child: SingleChildScrollView(
                  child: Section(
                    maxWidth: 1060,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 112, bottom: 40),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _BackLink(
                                label: strings.t('back'),
                                onTap: () => context.go(homePath)),
                            const SizedBox(height: 28),
                            Reveal(child: _Header(project: pr, s: strings)),
                            if (pr.imageList.isNotEmpty) ...[
                              const SizedBox(height: 40),
                              Reveal(
                                child: SizedBox(
                                  height: galleryH,
                                  child: ListView.separated(
                                    scrollDirection: Axis.horizontal,
                                    itemCount: pr.imageList.length,
                                    separatorBuilder: (_, __) =>
                                        const SizedBox(width: 14),
                                    itemBuilder: (_, i) => MouseRegion(
                                      cursor: SystemMouseCursors.zoomIn,
                                      child: GestureDetector(
                                        onTap: () => _showImage(
                                            context, pr.imageList[i]),
                                        child: ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(18),
                                          child: Container(
                                            color: p.surfaceHi,
                                            child: Image.asset(
                                              pr.imageList[i],
                                              height: galleryH,
                                              fit: BoxFit.fitHeight,
                                              cacheHeight: 920,
                                              semanticLabel:
                                                  '${pr.name} ${strings.t('gallery')} ${i + 1}',
                                              errorBuilder: (_, __, ___) =>
                                                  Container(
                                                      width: 220,
                                                      height: galleryH,
                                                      alignment:
                                                          Alignment.center,
                                                      child: Icon(
                                                          Icons
                                                              .image_not_supported_outlined,
                                                          color: p.muted,
                                                          size: 40)),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                            const SizedBox(height: 44),
                            Reveal(
                              child: _Block(
                                title: strings.t('overview'),
                                child: ConstrainedBox(
                                  constraints:
                                      const BoxConstraints(maxWidth: 760),
                                  child: Text(
                                      pr
                                          .introductionFor(strings.localeCode)
                                          .trim(),
                                      style: TextStyle(
                                          fontSize: 16.5,
                                          height: 1.85,
                                          color:
                                              p.text.withValues(alpha: 0.9))),
                                ),
                              ),
                            ),
                            const SizedBox(height: 34),
                            Reveal(
                              child: _Block(
                                title: strings.t('technology'),
                                child:
                                    Wrap(spacing: 9, runSpacing: 9, children: [
                                  for (final t in pr.techs.values)
                                    Pill(t, accent: true),
                                ]),
                              ),
                            ),
                            const SizedBox(height: 34),
                            Reveal(
                              child: _Block(
                                title: strings.t('platforms'),
                                child:
                                    Wrap(spacing: 9, runSpacing: 9, children: [
                                  for (final pl in pr.platforms)
                                    Pill(platformLabel(pl, strings)),
                                ]),
                              ),
                            ),
                            if (pr.download.isNotEmpty) ...[
                              const SizedBox(height: 34),
                              Reveal(
                                child: _Block(
                                  title: strings.t('links'),
                                  child: Wrap(
                                      spacing: 12,
                                      runSpacing: 12,
                                      children: [
                                        for (final d in pr.download)
                                          GhostButton(
                                            label: storeLabel(
                                                d['name'] ??
                                                    d['slug'] ??
                                                    'Open',
                                                strings),
                                            icon: Icons.open_in_new_rounded,
                                            onTap: () =>
                                                openUrl(d['link'] ?? ''),
                                          ),
                                      ]),
                                ),
                              ),
                            ],
                            const SizedBox(height: 56),
                            Reveal(
                              child: _NextProject(
                                  s: strings,
                                  project: next,
                                  onTap: () => context.go(pathFor(widget.lang,
                                      projectSlug: next.slug))),
                            ),
                            const SizedBox(height: 40),
                            ContactSection(s: strings),
                            SiteFooter(s: strings),
                          ]),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: SiteNav(
                  s: strings,
                  items: [
                    NavItem(
                        strings.t('all_projects'), () => context.go(homePath)),
                  ],
                  onLogo: () => context.go(homePath),
                  onHire: () => openUrl('mailto:${Site.email}'),
                  onLanguage: (l) =>
                      context.go(pathFor(l, projectSlug: pr.slug)),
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

class _BackLink extends StatelessWidget {
  const _BackLink({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(rtl ? Icons.arrow_forward_rounded : Icons.arrow_back_rounded,
              size: 18, color: p.accent),
          const SizedBox(width: 8),
          Text(label,
              style: TextStyle(
                  color: p.accent, fontWeight: FontWeight.w800, fontSize: 14)),
        ]),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.project, required this.s});
  final AppProject project;
  final AppStrings s;

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    final mobile = Bp.mobile(context);
    final period = periodText(project, s);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [
        ProjectIcon(project: project, size: mobile ? 56 : 72),
        const SizedBox(width: 18),
        Expanded(
          child: Semantics(
            header: true,
            child: Text(project.name,
                style: TextStyle(
                    fontSize: mobile ? 34 : 52,
                    fontWeight: FontWeight.w900,
                    letterSpacing: -1.4,
                    height: 1.05)),
          ),
        ),
      ]),
      const SizedBox(height: 18),
      Text(project.aboutFor(s.localeCode),
          style: TextStyle(
              fontSize: mobile ? 18 : 22,
              fontWeight: FontWeight.w700,
              color: p.accent,
              height: 1.35)),
      if (period.isNotEmpty) ...[
        const SizedBox(height: 14),
        Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.event_outlined, size: 16, color: p.muted),
          const SizedBox(width: 7),
          Text('${s.t('period')}: $period',
              style: TextStyle(color: p.muted, fontWeight: FontWeight.w600)),
        ]),
      ],
    ]);
  }
}

class _Block extends StatelessWidget {
  const _Block({required this.title, required this.child});
  final String title;
  final Widget child;
  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title.toUpperCase(),
          style: TextStyle(
              color: p.muted,
              fontWeight: FontWeight.w800,
              fontSize: 12.5,
              letterSpacing: 1.5)),
      const SizedBox(height: 14),
      child,
    ]);
  }
}

class _NextProject extends StatelessWidget {
  const _NextProject(
      {required this.s, required this.project, required this.onTap});
  final AppStrings s;
  final AppProject project;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    return HoverCard(
      onTap: onTap,
      padding: const EdgeInsets.all(26),
      child: Row(children: [
        ProjectIcon(project: project, size: 56),
        const SizedBox(width: 18),
        Expanded(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(s.t('next_project').toUpperCase(),
                style: TextStyle(
                    color: p.muted,
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                    letterSpacing: 1.4)),
            const SizedBox(height: 4),
            Text(project.name,
                style:
                    const TextStyle(fontWeight: FontWeight.w900, fontSize: 24)),
            const SizedBox(height: 2),
            Text(project.aboutFor(s.localeCode),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: p.muted)),
          ]),
        ),
        Icon(Icons.arrow_outward_rounded, color: p.accent, size: 26),
      ]),
    );
  }
}
