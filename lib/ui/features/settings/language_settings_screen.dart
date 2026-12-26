import 'package:flutter/material.dart';

import '../../../data/repositories/readlog_repository.dart';
import '../../../l10n/context_localizations.dart';
import 'settings_common.dart';

/// Idioma de la aplicación. El cambio se aplica en caliente.
class LanguageSettingsScreen extends StatelessWidget {
  const LanguageSettingsScreen({super.key, required this.repository});

  final ReadlogRepository repository;

  static const _languages = [('es', 'Español'), ('en', 'English')];

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListenableBuilder(
      listenable: repository,
      builder: (context, _) {
        final settings = repository.settings;
        return SettingsPage(
          title: l10n.language,
          children: [
            Card(
              child: RadioGroup<String>(
                groupValue: settings.localeCode,
                onChanged: (value) {
                  if (value == null) return;
                  repository.updateSettings(
                    settings.copyWith(localeCode: value),
                  );
                },
                child: Column(
                  children: [
                    for (final (code, name) in _languages)
                      RadioListTile<String>(
                        key: ValueKey('language-$code'),
                        value: code,
                        title: Text(name),
                      ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
