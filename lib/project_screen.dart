import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'i18n.dart';
import 'project_model.dart';

class ProjectScreen extends StatelessWidget {
  const ProjectScreen(
      {super.key, required this.project, required this.strings});
  final AppProject project;
  final AppStrings strings;

  Future<void> _open(String? value) async {
    if (value == null || value.isEmpty) return;
    await launchUrl(Uri.parse(value), mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final wide = width > 850;
    return Scaffold(
      appBar: AppBar(
          title: Text(project.name),
          leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.maybePop(context))),
      body: Center(
          child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1080),
              child: ListView(
                  padding: EdgeInsets.all(width < 600 ? 20 : 40),
                  children: [
                    Text(project.name,
                        style: const TextStyle(
                            fontSize: 34, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 8),
                    Text(project.aboutFor(strings.localeCode),
                        style: const TextStyle(
                            fontSize: 17,
                            color: Color(0xFF176B5B),
                            fontWeight: FontWeight.w600)),
                    const SizedBox(height: 24),
                    if (project.imageList.isNotEmpty)
                      SizedBox(
                          height: wide ? 270 : 190,
                          child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: project.imageList.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(width: 12),
                              itemBuilder: (_, i) => ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: InkWell(
                                      onTap: () {
                                        showDialog(
                                          context: context,
                                          barrierDismissible: true,
                                          builder: (context) {
                                            return Dialog(
                                              backgroundColor:
                                                  Theme.of(context).cardColor,
                                              insetPadding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 8),
                                              child: Stack(
                                                children: [
                                                  ClipRRect(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            4),
                                                    child: IntrinsicHeight(
                                                      child: InteractiveViewer(
                                                        child: Image.asset(
                                                          project.imageList[i],
                                                          fit: BoxFit.contain,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                  Positioned(
                                                    top: 8,
                                                    right: 8,
                                                    child: IconButton(
                                                      style: ButtonStyle(
                                                          backgroundColor:
                                                              WidgetStatePropertyAll(
                                                                  Colors.black
                                                                      .withAlpha(
                                                                          50))),
                                                      onPressed: () =>
                                                          Navigator.pop(
                                                              context),
                                                      icon: const Icon(
                                                          Icons.close,
                                                          size: 25),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            );
                                          },
                                        );
                                      },
                                      child: Image.asset(project.imageList[i],
                                          fit: BoxFit.cover,
                                          errorBuilder: (_, __, ___) => Container(
                                              width: 260,
                                              color: const Color(0xFFE8EFEB),
                                              alignment: Alignment.center,
                                              child: const Icon(
                                                  Icons
                                                      .image_not_supported_outlined,
                                                  size: 42))))))),
                    const SizedBox(height: 30),
                    _heading(strings.t('overview')),
                    Text(project.introductionFor(strings.localeCode).trim(),
                        style: const TextStyle(fontSize: 15, height: 1.8)),
                    const SizedBox(height: 28),
                    _heading(strings.t('technology')),
                    Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: project.techs.values
                            .map((e) => Chip(label: Text(e)))
                            .toList()),
                    const SizedBox(height: 24),
                    _heading(strings.t('platforms')),
                    Wrap(
                        spacing: 8,
                        children: project.platforms
                            .map((e) => Chip(
                                label: Text(
                                    _platformLabel(e, strings.localeCode))))
                            .toList()),
                    if (project.start.isNotEmpty || project.end.isNotEmpty) ...[
                      const SizedBox(height: 24),
                      _heading(strings.t('period')),
                      Text(
                          '${project.start} — ${project.end.isEmpty ? strings.t('present') : project.end}'),
                    ],
                    if (project.download.isNotEmpty) ...[
                      const SizedBox(height: 28),
                      _heading(strings.t('links')),
                      Wrap(
                          spacing: 10,
                          runSpacing: 10,
                          children: project.download
                              .map((e) => OutlinedButton.icon(
                                  onPressed: () => _open(e['link']),
                                  icon: const Icon(Icons.open_in_new, size: 16),
                                  label: Text(_downloadLabel(
                                      e['name'] ?? e['slug'] ?? 'Open',
                                      strings.localeCode))))
                              .toList()),
                    ],
                    const SizedBox(height: 35),
                    TextButton.icon(
                        onPressed: () => Navigator.maybePop(context),
                        icon: const Icon(Icons.arrow_back),
                        label: Text(strings.t('back'))),
                  ]))),
    );
  }

  String _platformLabel(String value, String lang) {
    if (value == 'Android' || value == 'iOS') return value;
    if (value != 'Web') return value;
    const labels = {
      'fa': 'وب',
      'ar': 'الويب',
      'es': 'Web',
      'de': 'Web',
      'ru': 'Веб',
      'zh': '网页',
      'en': 'Web',
    };
    return labels[lang] ?? labels['en']!;
  }

  String _downloadLabel(String value, String lang) {
    if (value != 'PWA') return value;
    const labels = {
      'fa': 'نسخه وب',
      'ar': 'نسخة الويب',
      'es': 'Aplicación web',
      'de': 'Web-App',
      'ru': 'Веб-приложение',
      'zh': '网页版',
      'en': 'Web app',
    };
    return labels[lang] ?? labels['en']!;
  }

  Widget _heading(String text) => Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Text(text,
          style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800)));
}
