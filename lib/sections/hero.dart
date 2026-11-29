import 'package:flutter/material.dart';
import '../core/config.dart';
import '../core/theme.dart';
import '../core/url_helpers.dart';
import '../i18n.dart';
import '../project_data.dart';
import '../widgets/common.dart';

class HeroSection extends StatelessWidget {
  const HeroSection(
      {super.key,
      required this.s,
      required this.onWork,
      required this.onContact});
  final AppStrings s;
  final VoidCallback onWork, onContact;

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    final wide = Bp.wide(context);
    final mobile = Bp.mobile(context);

    final text = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Reveal(child: _AvailableBadge(label: s.t('available'))),
          const SizedBox(height: 26),
          Reveal(
            delay: const Duration(milliseconds: 80),
            child: Semantics(
              header: true,
              child: Text(Site.name,
                  style: TextStyle(
                      fontSize: wide ? 64 : (mobile ? 38 : 50),
                      height: 1.04,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -2)),
            ),
          ),
          const SizedBox(height: 14),
          Reveal(
            delay: const Duration(milliseconds: 140),
            child: GradientText(s.t('role'),
                style: TextStyle(
                    fontSize: mobile ? 22 : 28, fontWeight: FontWeight.w800)),
          ),
          const SizedBox(height: 22),
          Reveal(
            delay: const Duration(milliseconds: 200),
            child: Text(s.t('intro'),
                style: TextStyle(
                    fontSize: mobile ? 19 : 23,
                    height: 1.4,
                    fontWeight: FontWeight.w700)),
          ),
          const SizedBox(height: 14),
          Reveal(
            delay: const Duration(milliseconds: 260),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 620),
              child: Text(s.t('summary'),
                  style: TextStyle(color: p.muted, fontSize: 16, height: 1.75)),
            ),
          ),
          const SizedBox(height: 30),
          Reveal(
            delay: const Duration(milliseconds: 320),
            child: Wrap(spacing: 12, runSpacing: 12, children: [
              PrimaryButton(
                  label: s.t('contact'),
                  icon: Icons.mail_outline_rounded,
                  onTap: onContact),
              GhostButton(
                  label: s.t('download'),
                  icon: Icons.download_rounded,
                  onTap: () => openUrl(Site.cvPath)),
              GhostButton(
                  label: s.t('view_work'),
                  icon: Icons.arrow_downward_rounded,
                  onTap: onWork),
            ]),
          ),
          const SizedBox(height: 26),
          Reveal(
            delay: const Duration(milliseconds: 380),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              _Social(
                  icon: Icons.link_rounded,
                  label: 'LinkedIn',
                  url: Site.linkedin),
              const SizedBox(width: 10),
              _Social(
                  icon: Icons.code_rounded, label: 'GitHub', url: Site.github),
              const SizedBox(width: 10),
              _Social(
                  icon: Icons.alternate_email_rounded,
                  label: s.t('email'),
                  url: 'mailto:${Site.email}'),
            ]),
          ),
        ]);

    final portrait = Reveal(
      delay: const Duration(milliseconds: 200),
      child: _Portrait(s: s),
    );

    return Stack(children: [
      // soft background glow
      Positioned.fill(
        child: IgnorePointer(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: RadialGradient(
                center: const Alignment(0.75, -0.6),
                radius: 1.0,
                colors: [p.glow, Colors.transparent],
              ),
            ),
          ),
        ),
      ),
      Section(
        child: Padding(
          padding: EdgeInsets.only(top: mobile ? 124 : 150, bottom: 56),
          child: Column(children: [
            wide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(flex: 6, child: text),
                      const SizedBox(width: 56),
                      Expanded(flex: 4, child: Center(child: portrait)),
                    ],
                  )
                : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Center(child: portrait),
                    const SizedBox(height: 40),
                    text,
                  ]),
            const SizedBox(height: 56),
            Reveal(child: StatsBar(s: s)),
          ]),
        ),
      ),
    ]);
  }
}

class _AvailableBadge extends StatefulWidget {
  const _AvailableBadge({required this.label});
  final String label;
  @override
  State<_AvailableBadge> createState() => _AvailableBadgeState();
}

class _AvailableBadgeState extends State<_AvailableBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
      vsync: this, duration: const Duration(milliseconds: 1600))
    ..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
      decoration: BoxDecoration(
        color: p.accent.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: p.accent.withValues(alpha: 0.35)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        AnimatedBuilder(
          animation: _c,
          builder: (_, __) => Container(
            width: 9,
            height: 9,
            decoration: BoxDecoration(
              color: p.accent,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                    color: p.accent.withValues(alpha: 0.6 * _c.value),
                    blurRadius: 10,
                    spreadRadius: 3 * _c.value)
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        Flexible(
          child: Text(widget.label,
              style: TextStyle(
                  color: p.accent, fontWeight: FontWeight.w800, fontSize: 13)),
        ),
      ]),
    );
  }
}

class _Portrait extends StatelessWidget {
  const _Portrait({required this.s});
  final AppStrings s;

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    final w = Bp.mobile(context) ? 250.0 : 330.0;
    final h = w * 1.14;
    return SizedBox(
      width: w + 50,
      height: h + 60,
      child: Stack(clipBehavior: Clip.none, children: [
        Positioned(
          left: 25,
          top: 20,
          child: Container(
            width: w,
            height: h,
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              gradient: p.gradient,
              borderRadius: BorderRadius.circular(34),
              boxShadow: [
                BoxShadow(
                    color: p.glow, blurRadius: 70, offset: const Offset(0, 24))
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(31),
              child: Semantics(
                label: Site.name,
                image: true,
                child: Image.asset(
                  Site.portraitAsset,
                  fit: BoxFit.cover,
                  cacheWidth: 720,
                  errorBuilder: (_, __, ___) => Container(
                    color: p.surfaceHi,
                    alignment: Alignment.center,
                    child: Text(Site.initials,
                        style: TextStyle(
                            fontSize: 96,
                            fontWeight: FontWeight.w900,
                            color: p.accent)),
                  ),
                ),
              ),
            ),
          ),
        ),
        const Positioned(left: 0, top: 46, child: _Chip('Flutter')),
        const PositionedDirectional(end: 0, top: 120, child: _Chip('Django')),
        Positioned(
            left: 8,
            bottom: 38,
            child: _Chip(s.t('location'), icon: Icons.place_outlined)),
      ]),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip(this.text, {this.icon});
  final String text;
  final IconData? icon;
  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
      decoration: BoxDecoration(
        color: p.surface.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: p.border),
        boxShadow: const [
          BoxShadow(
              color: Color(0x33000000), blurRadius: 24, offset: Offset(0, 10))
        ],
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        if (icon != null) ...[
          Icon(icon, size: 15, color: p.accent),
          const SizedBox(width: 6)
        ],
        Text(text,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
      ]),
    );
  }
}

class _Social extends StatefulWidget {
  const _Social({required this.icon, required this.label, required this.url});
  final IconData icon;
  final String label, url;
  @override
  State<_Social> createState() => _SocialState();
}

class _SocialState extends State<_Social> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    return Tooltip(
      message: widget.label,
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _h = true),
        onExit: (_) => setState(() => _h = false),
        child: GestureDetector(
          onTap: () => openUrl(widget.url),
          child: Semantics(
            link: true,
            label: widget.label,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: _h ? p.accent.withValues(alpha: 0.14) : p.surface,
                borderRadius: BorderRadius.circular(13),
                border: Border.all(color: _h ? p.accent : p.border),
              ),
              child: Icon(widget.icon,
                  size: 20, color: _h ? p.accent : p.text),
            ),
          ),
        ),
      ),
    );
  }
}

/// Four proof points. Values are derived from the project list where possible.
class StatsBar extends StatelessWidget {
  const StatsBar({super.key, required this.s});
  final AppStrings s;

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    final stores = allProjects.where((e) => e.onOfficialStores).length;
    final yrs = s.t('years_word');
    final items = <_StatData>[
      _StatData(7, '+', '$yrs · ${s.t('web_label')}'),
      _StatData(6, '+', '$yrs · ${s.t('app_label')}'),
      _StatData(allProjects.length, '+', s.t('projects_label')),
      _StatData(stores, '', s.t('store_label')),
    ];
    final wide = Bp.wide(context);
    final cols = wide ? 4 : 2;
    return Container(
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: p.border),
      ),
      padding: const EdgeInsets.symmetric(vertical: 26, horizontal: 12),
      child: LayoutBuilder(builder: (context, c) {
        final w = c.maxWidth / cols;
        return Wrap(
          runSpacing: 22,
          children: [
            for (final i in items)
              SizedBox(
                width: w,
                child: Column(children: [
                  Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      textBaseline: TextBaseline.alphabetic,
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      children: [
                        CountUp(
                          value: i.value,
                          format: (v) => s.digits(v),
                          style: const TextStyle(
                              fontSize: 40,
                              fontWeight: FontWeight.w900,
                              letterSpacing: -1),
                        ),
                        if (i.suffix.isNotEmpty)
                          Text(i.suffix,
                              style: TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w900,
                                  color: p.accent)),
                      ]),
                  const SizedBox(height: 6),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Text(i.label,
                        textAlign: TextAlign.center,
                        style:
                            TextStyle(color: p.muted, fontSize: 13, height: 1.4)),
                  ),
                ]),
              ),
          ],
        );
      }),
    );
  }
}

class _StatData {
  const _StatData(this.value, this.suffix, this.label);
  final int value;
  final String suffix, label;
}
