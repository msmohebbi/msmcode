import 'package:flutter/material.dart';
import '../core/format.dart';
import '../core/theme.dart';
import '../i18n.dart';
import '../project_data.dart';
import '../project_model.dart';
import '../widgets/common.dart';

// ───────────────────────── Why hire me ─────────────────────────

class WhySection extends StatelessWidget {
  const WhySection({super.key, required this.s});
  final AppStrings s;

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    final wide = Bp.wide(context);
    const icons = [
      Icons.rocket_launch_outlined,
      Icons.account_tree_outlined,
      Icons.devices_outlined,
      Icons.speed_outlined,
    ];
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 84),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Reveal(
            child: SectionHeading(
                eyebrow: '01 · ${s.t('nav_why').toUpperCase()}',
                title: s.t('what'))),
        const SizedBox(height: 34),
        LayoutBuilder(builder: (context, c) {
          final cols = wide ? 2 : 1;
          const gap = 18.0;
          final w = (c.maxWidth - gap * (cols - 1)) / cols;
          return Wrap(spacing: gap, runSpacing: gap, children: [
            for (var i = 0; i < 4; i++)
              SizedBox(
                width: w,
                child: Reveal(
                  delay: Duration(milliseconds: 80 * i),
                  child: HoverCard(
                    padding: const EdgeInsets.all(26),
                    child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 52,
                            height: 52,
                            decoration: BoxDecoration(
                                color: p.accent.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(15)),
                            child: Icon(icons[i], color: p.accent, size: 26),
                          ),
                          const SizedBox(width: 18),
                          Expanded(
                            child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(s.t('what${i + 1}'),
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w800,
                                          fontSize: 18,
                                          height: 1.3)),
                                  const SizedBox(height: 8),
                                  Text(s.t('what${i + 1}_d'),
                                      style: TextStyle(
                                          color: p.muted,
                                          height: 1.65,
                                          fontSize: 14.5)),
                                ]),
                          ),
                        ]),
                  ),
                ),
              ),
          ]);
        }),
        const SizedBox(height: 22),
        Reveal(child: _Facts(s: s)),
      ]),
    );
  }
}

class _Facts extends StatelessWidget {
  const _Facts({required this.s});
  final AppStrings s;

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    final facts = [
      (Icons.place_outlined, s.t('location'), s.t('location')),
      (Icons.public_rounded, s.t('open_to'), s.t('open_to_v')),
      (Icons.layers_outlined, s.t('focus'), s.t('focus_v')),
    ];
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
          color: p.surface,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: p.border)),
      child: Wrap(spacing: 40, runSpacing: 18, children: [
        for (final f in facts)
          Row(mainAxisSize: MainAxisSize.min, children: [
            Icon(f.$1, color: p.accent, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (f.$2 != f.$3)
                      Text(f.$2,
                          style: TextStyle(
                              color: p.muted,
                              fontSize: 12,
                              fontWeight: FontWeight.w700)),
                    Text(f.$3,
                        style: const TextStyle(
                            fontWeight: FontWeight.w700, fontSize: 14.5)),
                  ]),
            ),
          ]),
      ]),
    );
  }
}

// ───────────────────────── Skills ─────────────────────────

class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key, required this.s});
  final AppStrings s;

  static const _groups = <(String, IconData, List<String>)>[
    ('sk_mobile', Icons.phone_iphone_rounded, ['Flutter', 'Dart', 'Firebase']),
    (
      'sk_backend',
      Icons.dns_outlined,
      ['Python', 'Django', 'Django REST Framework', 'FastAPI', 'Celery']
    ),
    (
      'sk_data',
      Icons.storage_rounded,
      [
        'PostgreSQL',
        'MySQL',
        'MongoDB',
        'Redis',
      ]
    ),
    (
      'sk_cloud',
      Icons.cloud_outlined,
      [
        'Docker',
        'NGINX',
        'AWS',
        'Microsoft Azure',
        'Git',
      ]
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    final wide = Bp.wide(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 84),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Reveal(
            child: SectionHeading(
                eyebrow: '02 · ${s.t('skills').toUpperCase()}',
                title: s.t('skills'))),
        const SizedBox(height: 34),
        LayoutBuilder(builder: (context, c) {
          final cols = wide ? 2 : 1;
          const gap = 18.0;
          final w = (c.maxWidth - gap * (cols - 1)) / cols;
          return Wrap(spacing: gap, runSpacing: gap, children: [
            for (var i = 0; i < _groups.length; i++)
              SizedBox(
                width: w,
                child: Reveal(
                  delay: Duration(milliseconds: 70 * i),
                  child: Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                        color: p.surface,
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(color: p.border)),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(children: [
                            Icon(_groups[i].$2, color: p.accent, size: 22),
                            const SizedBox(width: 10),
                            Text(s.t(_groups[i].$1),
                                style: const TextStyle(
                                    fontWeight: FontWeight.w800, fontSize: 16)),
                          ]),
                          const SizedBox(height: 16),
                          Wrap(spacing: 9, runSpacing: 9, children: [
                            for (final k in _groups[i].$3) Pill(k),
                          ]),
                        ]),
                  ),
                ),
              ),
          ]);
        }),
      ]),
    );
  }
}

// ───────────────────────── Journey ─────────────────────────

class JourneySection extends StatelessWidget {
  const JourneySection({super.key, required this.s, required this.onProject});
  final AppStrings s;
  final ValueChanged<AppProject> onProject;

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    final wide = Bp.wide(context);
    final list = [...allProjects]..sort((a, b) {
        final c = b.endKey.compareTo(a.endKey);
        return c != 0 ? c : b.startKey.compareTo(a.startKey);
      });
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 84),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Reveal(
            child: SectionHeading(
                eyebrow: '03 · ${s.t('nav_journey').toUpperCase()}',
                title: s.t('journey'),
                subtitle: s.t('journey_sub'))),
        const SizedBox(height: 38),
        for (var i = 0; i < list.length; i++)
          Reveal(
            child: IntrinsicHeight(
              child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (wide)
                      SizedBox(
                        width: 170,
                        child: Padding(
                          padding: const EdgeInsets.only(top: 22),
                          child: Text(periodText(list[i], s),
                              style: TextStyle(
                                  color: p.muted,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 13.5)),
                        ),
                      ),
                    SizedBox(
                      width: 34,
                      child: Column(children: [
                        const SizedBox(height: 26),
                        Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: i == 0 ? p.accent : p.bg,
                              border: Border.all(color: p.accent, width: 2)),
                        ),
                        Expanded(
                            child: Container(
                                width: 2,
                                color: i == list.length - 1
                                    ? Colors.transparent
                                    : p.border)),
                      ]),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: HoverCard(
                          onTap: () => onProject(list[i]),
                          padding: const EdgeInsets.all(20),
                          radius: 18,
                          child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (!wide)
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 6),
                                    child: Text(periodText(list[i], s),
                                        style: TextStyle(
                                            color: p.muted,
                                            fontWeight: FontWeight.w700,
                                            fontSize: 12.5)),
                                  ),
                                Row(children: [
                                  Expanded(
                                    child: Text(list[i].name,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.w800,
                                            fontSize: 18)),
                                  ),
                                  Icon(Icons.arrow_outward_rounded,
                                      color: p.accent, size: 20),
                                ]),
                                const SizedBox(height: 4),
                                Text(list[i].aboutFor(s.localeCode),
                                    style: TextStyle(
                                        color: p.muted,
                                        height: 1.5,
                                        fontSize: 14)),
                                const SizedBox(height: 12),
                                Wrap(spacing: 7, runSpacing: 7, children: [
                                  for (final t in list[i].techs.values.take(4))
                                    Pill(t, small: true, accent: true),
                                ]),
                              ]),
                        ),
                      ),
                    ),
                  ]),
            ),
          ),
      ]),
    );
  }
}
