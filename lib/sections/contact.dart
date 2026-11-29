import 'package:flutter/material.dart';
import '../core/config.dart';
import '../core/theme.dart';
import '../core/url_helpers.dart';
import '../i18n.dart';
import '../widgets/common.dart';

class TestimonialsSection extends StatelessWidget {
  const TestimonialsSection({super.key, required this.s});
  final AppStrings s;

  @override
  Widget build(BuildContext context) {
    if (Site.testimonials.isEmpty) return const SizedBox.shrink();
    final p = Palette.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 84),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Reveal(
            child: SectionHeading(
                eyebrow: s.t('testimonials').toUpperCase(),
                title: s.t('testimonials'))),
        const SizedBox(height: 30),
        Wrap(spacing: 18, runSpacing: 18, children: [
          for (final t in Site.testimonials)
            SizedBox(
              width: 360,
              child: Reveal(
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                      color: p.surface,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: p.border)),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.format_quote_rounded,
                            color: p.accent, size: 30),
                        const SizedBox(height: 8),
                        Text(t.quote, style: const TextStyle(height: 1.7)),
                        const SizedBox(height: 16),
                        Text(t.author,
                            style: const TextStyle(fontWeight: FontWeight.w800)),
                        Text(t.role, style: TextStyle(color: p.muted, fontSize: 13)),
                      ]),
                ),
              ),
            ),
        ]),
      ]),
    );
  }
}

class ContactSection extends StatelessWidget {
  const ContactSection({super.key, required this.s});
  final AppStrings s;

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    final mobile = Bp.mobile(context);
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 64),
      child: Reveal(
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(mobile ? 28 : 54),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32),
            border: Border.all(color: p.accent.withValues(alpha: 0.35)),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                p.accent.withValues(alpha: p.isDark ? 0.16 : 0.10),
                p.accent2.withValues(alpha: p.isDark ? 0.10 : 0.06),
              ],
            ),
          ),
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Semantics(
                  header: true,
                  child: Text(s.t('footer'),
                      style: TextStyle(
                          fontSize: mobile ? 30 : 46,
                          fontWeight: FontWeight.w900,
                          height: 1.1,
                          letterSpacing: -1)),
                ),
                const SizedBox(height: 14),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 620),
                  child: Text(s.t('contact_sub'),
                      style: TextStyle(
                          color: p.muted, fontSize: 17, height: 1.6)),
                ),
                const SizedBox(height: 30),
                Wrap(spacing: 12, runSpacing: 12, children: [
                  PrimaryButton(
                      label: Site.email,
                      icon: Icons.mail_outline_rounded,
                      onTap: () => openUrl('mailto:${Site.email}')),
                  GhostButton(
                      label: s.t('copy_email'),
                      icon: Icons.copy_rounded,
                      onTap: () async {
                        await copyText(Site.email);
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                              content: Text(s.t('copied')),
                              duration: const Duration(seconds: 2)));
                        }
                      }),
                  GhostButton(
                      label: s.t('download'),
                      icon: Icons.download_rounded,
                      onTap: () => openUrl(Site.cvPath)),
                ]),
                const SizedBox(height: 26),
                Wrap(spacing: 22, runSpacing: 12, children: [
                  _Link(Icons.link_rounded, 'linkedin.com/in/msmohebbi',
                      Site.linkedin),
                  _Link(Icons.code_rounded, 'github.com/msmohebbi', Site.github),
                  _Link(Icons.phone_outlined, Site.phone, Site.phoneUri),
                ]),
              ]),
        ),
      ),
    );
  }
}

class _Link extends StatelessWidget {
  const _Link(this.icon, this.text, this.url);
  final IconData icon;
  final String text, url;
  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () => openUrl(url),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(icon, size: 18, color: p.accent),
          const SizedBox(width: 8),
          Text(text,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
        ]),
      ),
    );
  }
}

class SiteFooter extends StatelessWidget {
  const SiteFooter({super.key, required this.s});
  final AppStrings s;
  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 36),
      child: Center(
        child: Text(
            '© ${DateTime.now().year} ${Site.name}  •  ${s.t('role_note')}',
            textAlign: TextAlign.center,
            style: TextStyle(color: p.muted, fontSize: 12.5)),
      ),
    );
  }
}
