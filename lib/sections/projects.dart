import 'package:flutter/material.dart';
import '../core/format.dart';
import '../core/theme.dart';
import '../i18n.dart';
import '../project_data.dart';
import '../project_model.dart';
import '../widgets/common.dart';

enum _Filter { all, mobile, web }

class ProjectsSection extends StatefulWidget {
  const ProjectsSection({super.key, required this.s, required this.onProject});
  final AppStrings s;
  final ValueChanged<AppProject> onProject;

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  _Filter _filter = _Filter.all;

  @override
  Widget build(BuildContext context) {
    final s = widget.s;
    final width = MediaQuery.sizeOf(context).width;
    final cols = width >= 1000 ? 3 : (width >= 640 ? 2 : 1);
    final list = allProjects.where((e) {
      switch (_filter) {
        case _Filter.all:
          return true;
        case _Filter.mobile:
          return e.hasMobile;
        case _Filter.web:
          return e.hasWeb;
      }
    }).toList();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 84),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Reveal(
            child: SectionHeading(
                eyebrow: '04 · ${s.t('projects').toUpperCase()}',
                title: s.t('projects'),
                subtitle: s.t('featured'))),
        const SizedBox(height: 26),
        Reveal(
          child: Wrap(spacing: 10, runSpacing: 10, children: [
            for (final f in _Filter.values)
              _FilterChip(
                label: switch (f) {
                  _Filter.all => s.t('filter_all'),
                  _Filter.mobile => s.t('filter_mobile'),
                  _Filter.web => s.t('filter_web'),
                },
                selected: _filter == f,
                onTap: () => setState(() => _filter = f),
              ),
          ]),
        ),
        const SizedBox(height: 28),
        LayoutBuilder(builder: (context, c) {
          const gap = 18.0;
          final w = (c.maxWidth - gap * (cols - 1)) / cols;
          return Wrap(spacing: gap, runSpacing: gap, children: [
            for (var i = 0; i < list.length; i++)
              SizedBox(
                key: ValueKey(list[i].slug),
                width: w,
                child: Reveal(
                  delay: Duration(milliseconds: 60 * (i % cols)),
                  child: ProjectCard(
                      project: list[i],
                      s: s,
                      onTap: () => widget.onProject(list[i])),
                ),
              ),
          ]);
        }),
      ]),
    );
  }
}

class _FilterChip extends StatelessWidget {
  const _FilterChip(
      {required this.label, required this.selected, required this.onTap});
  final String label;
  final bool selected;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
          decoration: BoxDecoration(
            color: selected ? p.accent : Colors.transparent,
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: selected ? p.accent : p.border),
          ),
          child: Text(label,
              style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 13.5,
                  color: selected ? p.onAccent : p.text)),
        ),
      ),
    );
  }
}

class ProjectCard extends StatelessWidget {
  const ProjectCard(
      {super.key, required this.project, required this.s, required this.onTap});
  final AppProject project;
  final AppStrings s;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    final stores = project.download
        .where((d) => d['slug'] == 'googleplay' || d['slug'] == 'appstore')
        .toList();
    return Semantics(
      link: true,
      label: '${project.name}. ${project.aboutFor(s.localeCode)}',
      child: HoverCard(
        onTap: onTap,
        padding: const EdgeInsets.all(22),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            ProjectIcon(project: project, size: 46),
            const SizedBox(width: 14),
            Expanded(
              child: Text(project.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.w800)),
            ),
            Icon(Icons.arrow_outward_rounded, color: p.accent),
          ]),
          const SizedBox(height: 16),
          Text(project.aboutFor(s.localeCode),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                  fontWeight: FontWeight.w700, fontSize: 15, height: 1.4)),
          const SizedBox(height: 8),
          Text(project.introductionFor(s.localeCode).trim(),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: p.muted, fontSize: 13.5, height: 1.6)),
          const SizedBox(height: 16),
          Wrap(spacing: 7, runSpacing: 7, children: [
            for (final t in project.techs.values.take(3))
              Pill(t, small: true, accent: true),
          ]),
          const SizedBox(height: 14),
          Row(children: [
            Expanded(
              child: Wrap(spacing: 10, runSpacing: 6, children: [
                for (final pl in project.platforms)
                  Text(platformLabel(pl, s),
                      style: TextStyle(
                          color: p.muted,
                          fontSize: 12,
                          fontWeight: FontWeight.w600)),
              ]),
            ),
            if (stores.isNotEmpty)
              Row(mainAxisSize: MainAxisSize.min, children: [
                Icon(Icons.verified_rounded, color: p.accent, size: 15),
                const SizedBox(width: 4),
                Text(stores.length > 1 ? 'Google Play · App Store' : stores.first['name'] ?? '',
                    style: TextStyle(
                        color: p.accent,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800)),
              ]),
          ]),
        ]),
      ),
    );
  }
}

class ProjectIcon extends StatelessWidget {
  const ProjectIcon({super.key, required this.project, required this.size});
  final AppProject project;
  final double size;

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
          color: p.surfaceHi,
          borderRadius: BorderRadius.circular(size * 0.28),
          border: Border.all(color: p.border)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(size * 0.28),
        child: Image.asset(
          project.iconPath,
          fit: BoxFit.contain,
          cacheWidth: (size * 3).round(),
          errorBuilder: (_, __, ___) => Center(
              child: Text(project.name.isEmpty ? '?' : project.name[0],
                  style: TextStyle(
                      color: p.accent,
                      fontWeight: FontWeight.w900,
                      fontSize: size * 0.45))),
        ),
      ),
    );
  }
}
