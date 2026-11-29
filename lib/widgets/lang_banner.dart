import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../i18n.dart';

/// Polite "also available in your language" prompt. Never redirects.
class LangBanner extends StatelessWidget {
  const LangBanner(
      {super.key,
      required this.suggested,
      required this.onSwitch,
      required this.onDismiss});
  final AppLanguage suggested;
  final VoidCallback onSwitch, onDismiss;

  @override
  Widget build(BuildContext context) {
    final s = AppStrings(suggested);
    final brightness = Theme.of(context).brightness;
    return Theme(
      data: buildTheme(brightness, suggested),
      child: Directionality(
        textDirection: s.isRtl ? TextDirection.rtl : TextDirection.ltr,
        child: Builder(builder: (context) {
          final p = Palette.of(context);
          return Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Material(
                color: p.surface,
                elevation: 10,
                shadowColor: Colors.black54,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: BorderSide(color: p.border)),
                child: Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(16, 8, 6, 8),
                  child: Row(children: [
                    Icon(Icons.language_rounded, color: p.accent, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(s.t('suggest_text'),
                          style: TextStyle(
                              color: p.text,
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600)),
                    ),
                    TextButton(
                      onPressed: onSwitch,
                      child: Text(s.t('suggest_switch'),
                          style: TextStyle(
                              color: p.accent, fontWeight: FontWeight.w800)),
                    ),
                    IconButton(
                      onPressed: onDismiss,
                      icon: Icon(Icons.close_rounded, size: 18, color: p.muted),
                    ),
                  ]),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
