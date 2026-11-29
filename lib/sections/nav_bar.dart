import 'dart:ui';
import 'package:flutter/material.dart';
import '../core/config.dart';
import '../core/theme.dart';
import '../i18n.dart';

class NavItem {
  const NavItem(this.label, this.onTap);
  final String label;
  final VoidCallback onTap;
}

/// Sticky glass navigation bar.
class SiteNav extends StatelessWidget {
  const SiteNav({
    super.key,
    required this.s,
    required this.items,
    required this.onLogo,
    required this.onHire,
    required this.onLanguage,
    required this.onTheme,
  });

  final AppStrings s;
  final List<NavItem> items;
  final VoidCallback onLogo, onHire, onTheme;
  final ValueChanged<AppLanguage> onLanguage;

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    final wide = Bp.wide(context);
    final mobile = Bp.mobile(context);
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          height: 68,
          decoration: BoxDecoration(
            color: p.bg.withValues(alpha: 0.74),
            border: Border(bottom: BorderSide(color: p.border)),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1160),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: Bp.pad(context)),
                child: Row(children: [
                  _Logo(onTap: onLogo),
                  const Spacer(),
                  if (wide)
                    for (final i in items)
                      _NavLink(label: i.label, onTap: i.onTap),
                  if (wide) const SizedBox(width: 14),
                  _LangMenu(s: s, onChanged: onLanguage),
                  const SizedBox(width: 6),
                  IconButton(
                    tooltip: s.t('theme'),
                    onPressed: onTheme,
                    icon: Icon(
                        p.isDark
                            ? Icons.light_mode_outlined
                            : Icons.dark_mode_outlined,
                        size: 20,
                        color: p.text),
                  ),
                  if (!wide)
                    PopupMenuButton<int>(
                      color: p.surface,
                      icon: Icon(Icons.menu_rounded, color: p.text),
                      onSelected: (i) {
                        if (i == -1) {
                          onHire();
                        } else {
                          items[i].onTap();
                        }
                      },
                      itemBuilder: (_) => [
                        for (var i = 0; i < items.length; i++)
                          PopupMenuItem(value: i, child: Text(items[i].label)),
                        PopupMenuItem(
                            value: -1,
                            child: Text(s.t('cta_hire'),
                                style: TextStyle(
                                    color: p.accent,
                                    fontWeight: FontWeight.w800))),
                      ],
                    ),
                  if (!mobile) ...[
                    const SizedBox(width: 8),
                    _HireButton(label: s.t('cta_hire'), onTap: onHire),
                  ],
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget {
  const _Logo({required this.onTap});
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Semantics(
          button: true,
          label: Site.name,
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Container(
              width: 38,
              height: 38,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                  gradient: p.gradient,
                  borderRadius: BorderRadius.circular(12)),
              child: Text(Site.initials,
                  style: TextStyle(
                      color: p.onAccent,
                      fontWeight: FontWeight.w900,
                      fontSize: 20)),
            ),
            if (!Bp.mobile(context)) ...[
              const SizedBox(width: 12),
              Text(Site.name,
                  style: const TextStyle(
                      fontWeight: FontWeight.w800, fontSize: 15)),
            ],
          ]),
        ),
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  const _NavLink({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;
  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
          child: AnimatedDefaultTextStyle(
            duration: const Duration(milliseconds: 150),
            style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: _h ? p.accent : p.muted),
            child: Text(widget.label),
          ),
        ),
      ),
    );
  }
}

class _HireButton extends StatelessWidget {
  const _HireButton({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 11),
          decoration: BoxDecoration(
              gradient: p.gradient, borderRadius: BorderRadius.circular(12)),
          child: Text(label,
              style: TextStyle(
                  color: p.onAccent,
                  fontWeight: FontWeight.w800,
                  fontSize: 13.5)),
        ),
      ),
    );
  }
}

class _LangMenu extends StatelessWidget {
  const _LangMenu({required this.s, required this.onChanged});
  final AppStrings s;
  final ValueChanged<AppLanguage> onChanged;

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    final current =
        supportedLanguages.firstWhere((l) => l.code == s.language);
    return PopupMenuButton<AppLanguage>(
      tooltip: s.t('language'),
      color: p.surface,
      initialValue: s.language,
      onSelected: onChanged,
      itemBuilder: (_) => [
        for (final l in supportedLanguages)
          PopupMenuItem(
              value: l.code,
              child: Text('${l.nativeName}  ·  ${l.label}',
                  style: TextStyle(
                      fontWeight: l.code == s.language
                          ? FontWeight.w800
                          : FontWeight.w500))),
      ],
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
        decoration: BoxDecoration(
            border: Border.all(color: p.border),
            borderRadius: BorderRadius.circular(11)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.language_rounded, size: 17, color: p.muted),
          const SizedBox(width: 6),
          Text(current.nativeName,
              style:
                  const TextStyle(fontWeight: FontWeight.w700, fontSize: 13)),
          Icon(Icons.keyboard_arrow_down, size: 16, color: p.muted),
        ]),
      ),
    );
  }
}
