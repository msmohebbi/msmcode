import 'package:flutter/material.dart';
import '../core/theme.dart';

/// Max-width centred content column with responsive side padding.
class Section extends StatelessWidget {
  const Section({super.key, required this.child, this.id, this.maxWidth = 1160});
  final Widget child;
  final GlobalKey? id;
  final double maxWidth;

  @override
  Widget build(BuildContext context) => Center(
        key: id,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: maxWidth),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: Bp.pad(context)),
            child: child,
          ),
        ),
      );
}

/// Fades + slides its child in the first time it scrolls into view.
class Reveal extends StatefulWidget {
  const Reveal(
      {super.key,
      required this.child,
      this.delay = Duration.zero,
      this.slide = 0.05});
  final Widget child;
  final Duration delay;

  /// Fraction of the child's height it travels while fading in.
  final double slide;

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> {
  bool _scheduled = false;
  bool _visible = false;
  ScrollPosition? _pos;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _pos?.removeListener(_check);
    _pos = Scrollable.maybeOf(context)?.position;
    _pos?.addListener(_check);
    WidgetsBinding.instance.addPostFrameCallback((_) => _check());
  }

  @override
  void dispose() {
    _pos?.removeListener(_check);
    super.dispose();
  }

  void _check() {
    if (!mounted || _scheduled) return;
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.attached || !box.hasSize) return;
    final top = box.localToGlobal(Offset.zero).dy;
    final h = MediaQuery.sizeOf(context).height;
    if (top < h * 0.94) {
      _scheduled = true;
      Future.delayed(widget.delay, () {
        if (mounted) setState(() => _visible = true);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return widget.child;
    return AnimatedOpacity(
      duration: const Duration(milliseconds: 650),
      curve: Curves.easeOutCubic,
      opacity: _visible ? 1 : 0,
      child: AnimatedSlide(
        duration: const Duration(milliseconds: 650),
        curve: Curves.easeOutCubic,
        offset: _visible ? Offset.zero : Offset(0, widget.slide),
        child: widget.child,
      ),
    );
  }
}

/// Card that lifts and glows on hover.
class HoverCard extends StatefulWidget {
  const HoverCard(
      {super.key,
      required this.child,
      this.onTap,
      this.padding = const EdgeInsets.all(22),
      this.radius = 22});
  final Widget child;
  final VoidCallback? onTap;
  final EdgeInsets padding;
  final double radius;

  @override
  State<HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<HoverCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    return MouseRegion(
      cursor:
          widget.onTap != null ? SystemMouseCursors.click : MouseCursor.defer,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          transform: Matrix4.translationValues(0, _hover ? -4 : 0, 0),
          padding: widget.padding,
          decoration: BoxDecoration(
            color: _hover ? p.surfaceHi : p.surface,
            borderRadius: BorderRadius.circular(widget.radius),
            border: Border.all(
                color: _hover ? p.accent.withValues(alpha: 0.55) : p.border),
            boxShadow: [
              BoxShadow(
                  color: _hover ? p.glow : Colors.transparent,
                  blurRadius: 36,
                  offset: const Offset(0, 16)),
            ],
          ),
          child: widget.child,
        ),
      ),
    );
  }
}

class SectionHeading extends StatelessWidget {
  const SectionHeading(
      {super.key, required this.eyebrow, required this.title, this.subtitle});
  final String eyebrow;
  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    final mobile = Bp.mobile(context);
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(mainAxisSize: MainAxisSize.min, children: [
        Container(width: 22, height: 2, color: p.accent),
        const SizedBox(width: 10),
        Text(eyebrow,
            style: TextStyle(
                color: p.accent,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.6,
                fontSize: 12)),
      ]),
      const SizedBox(height: 14),
      Semantics(
        header: true,
        child: Text(title,
            style: TextStyle(
                fontSize: mobile ? 28 : 40,
                fontWeight: FontWeight.w800,
                height: 1.12,
                letterSpacing: -0.8)),
      ),
      if (subtitle != null) ...[
        const SizedBox(height: 12),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 640),
          child: Text(subtitle!,
              style: TextStyle(color: p.muted, fontSize: 16, height: 1.6)),
        ),
      ],
    ]);
  }
}

class GradientText extends StatelessWidget {
  const GradientText(this.text, {super.key, required this.style});
  final String text;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    return ShaderMask(
      blendMode: BlendMode.srcIn,
      shaderCallback: (r) => p.gradient.createShader(r),
      child: Text(text, style: style.copyWith(color: Colors.white)),
    );
  }
}

class Pill extends StatelessWidget {
  const Pill(this.text, {super.key, this.accent = false, this.small = false});
  final String text;
  final bool accent;
  final bool small;

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    return Container(
      padding: EdgeInsets.symmetric(
          horizontal: small ? 9 : 13, vertical: small ? 5 : 8),
      decoration: BoxDecoration(
        color: accent ? p.accent.withValues(alpha: 0.12) : p.surfaceHi,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
            color: accent ? p.accent.withValues(alpha: 0.35) : p.border),
      ),
      child: Text(text,
          style: TextStyle(
              fontSize: small ? 11 : 13,
              fontWeight: FontWeight.w600,
              color: accent ? p.accent : p.text)),
    );
  }
}

class PrimaryButton extends StatelessWidget {
  const PrimaryButton(
      {super.key, required this.label, required this.icon, required this.onTap});
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    return _Btn(
      onTap: onTap,
      decoration: BoxDecoration(
          gradient: p.gradient,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
                color: p.glow, blurRadius: 28, offset: const Offset(0, 10))
          ]),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 18, color: p.onAccent),
        const SizedBox(width: 9),
        Text(label,
            style: TextStyle(
                color: p.onAccent, fontWeight: FontWeight.w800, fontSize: 14.5)),
      ]),
    );
  }
}

class GhostButton extends StatelessWidget {
  const GhostButton(
      {super.key, required this.label, required this.icon, required this.onTap});
  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = Palette.of(context);
    return _Btn(
      onTap: onTap,
      decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: p.border, width: 1.2)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(icon, size: 18, color: p.text),
        const SizedBox(width: 9),
        Text(label,
            style: TextStyle(
                color: p.text, fontWeight: FontWeight.w700, fontSize: 14.5)),
      ]),
    );
  }
}

class _Btn extends StatefulWidget {
  const _Btn(
      {required this.child, required this.onTap, required this.decoration});
  final Widget child;
  final VoidCallback onTap;
  final BoxDecoration decoration;

  @override
  State<_Btn> createState() => _BtnState();
}

class _BtnState extends State<_Btn> {
  bool _hover = false;
  @override
  Widget build(BuildContext context) => MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _hover = true),
        onExit: (_) => setState(() => _hover = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedScale(
            scale: _hover ? 1.04 : 1,
            duration: const Duration(milliseconds: 160),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
              decoration: widget.decoration,
              child: widget.child,
            ),
          ),
        ),
      );
}

/// Counts up to [value] when first built.
class CountUp extends StatelessWidget {
  const CountUp(
      {super.key,
      required this.value,
      required this.format,
      required this.style});
  final int value;
  final String Function(int) format;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) {
      return Text(format(value), style: style);
    }
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: value.toDouble()),
      duration: const Duration(milliseconds: 1400),
      curve: Curves.easeOutCubic,
      builder: (_, v, __) => Text(format(v.round()), style: style),
    );
  }
}
