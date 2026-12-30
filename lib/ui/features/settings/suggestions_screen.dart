import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../l10n/context_localizations.dart';
import 'settings_common.dart';

const String readlogIssuesUrl = 'https://github.com/Ikcraft22/readlog/issues';

class SuggestionsSettingsScreen extends StatelessWidget {
  const SuggestionsSettingsScreen({super.key, this.onLaunchUrl});

  /// Permite simular la apertura del navegador en pruebas de widget.
  final Future<bool> Function(Uri uri)? onLaunchUrl;

  Future<void> _openIssues(BuildContext context) async {
    final uri = Uri.parse(readlogIssuesUrl);
    final launched = await (onLaunchUrl?.call(uri) ??
        launchUrl(uri, mode: LaunchMode.externalApplication));
    if (!launched && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.suggestionsOpenError)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SettingsPage(
      title: l10n.settingsSuggestions,
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.chat_bubble_outline),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        l10n.settingsSuggestions,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  l10n.suggestionsIntro,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 16),
                SelectableText(
                  readlogIssuesUrl,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: () => _openIssues(context),
                  icon: const Icon(Icons.open_in_new_rounded),
                  label: Text(l10n.suggestionsOpenButton),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
