import 'package:filmexplore/core/extensions/context_extensions.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// Bağlantıyı harici uygulamada açar; açılamazsa kullanıcıya bildirir.
Future<void> openExternalLink(BuildContext context, String url) async {
  final messenger = context.l10n.couldNotOpenLink;
  final ok = await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  if (!ok && context.mounted) context.showSnack(messenger);
}
