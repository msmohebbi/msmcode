import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

Future<void> openUrl(String value) async {
  final uri = value.startsWith('/') ? Uri.base.resolve(value) : Uri.parse(value);
  final isHttp = uri.scheme == 'http' || uri.scheme == 'https';
  await launchUrl(
    uri,
    mode: LaunchMode.platformDefault,
    webOnlyWindowName: isHttp ? '_blank' : '_self',
  );
}

Future<void> copyText(String value) =>
    Clipboard.setData(ClipboardData(text: value));
