import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../l10n/context_localizations.dart';
import 'settings_common.dart';

/// Muestra un documento Markdown empaquetado en `assets/` (changelog, términos
/// o política de privacidad) sin añadir dependencias de renderizado externas.
class MarkdownAssetScreen extends StatefulWidget {
  const MarkdownAssetScreen({
    super.key,
    required this.title,
    required this.assetPath,
    this.assetLoader,
  });

  final String title;
  final String assetPath;

  /// Permite sustituir la carga de assets en pruebas de widget.
  final Future<String> Function(String path)? assetLoader;

  @override
  State<MarkdownAssetScreen> createState() => _MarkdownAssetScreenState();
}

class _MarkdownAssetScreenState extends State<MarkdownAssetScreen> {
  late final Future<String> _content =
      (widget.assetLoader ?? rootBundle.loadString)(widget.assetPath);

  @override
  Widget build(BuildContext context) {
    return SettingsPage(
      title: widget.title,
      children: [
        FutureBuilder<String>(
          future: _content,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.all(24),
                  child: CircularProgressIndicator(),
                ),
              );
            }
            if (snapshot.hasError || !snapshot.hasData) {
              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(context.l10n.helpLoadError),
                ),
              );
            }
            return _MarkdownBody(markdown: snapshot.data!);
          },
        ),
      ],
    );
  }
}

class _MarkdownBody extends StatelessWidget {
  const _MarkdownBody({required this.markdown});

  final String markdown;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final lines = markdown.replaceAll('\r\n', '\n').split('\n');
    final widgets = <Widget>[];

    for (final rawLine in lines) {
      final line = rawLine.trim();
      if (line.isEmpty) {
        widgets.add(const SizedBox(height: 8));
        continue;
      }
      if (line.startsWith('# ')) {
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(top: 4, bottom: 8),
            child: SelectableText(
              line.substring(2).trim(),
              style: textTheme.headlineSmall,
            ),
          ),
        );
      } else if (line.startsWith('## ')) {
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(top: 16, bottom: 6),
            child: SelectableText(
              line.substring(3).trim(),
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        );
      } else if (line.startsWith('- ')) {
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(left: 8, bottom: 4),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('• ', style: textTheme.bodyMedium),
                Expanded(
                  child: SelectableText.rich(
                    _inlineSpan(line.substring(2).trim(), textTheme.bodyMedium),
                  ),
                ),
              ],
            ),
          ),
        );
      } else {
        widgets.add(
          Padding(
            padding: const EdgeInsets.only(bottom: 4),
            child: SelectableText.rich(
              _inlineSpan(line, textTheme.bodyMedium),
            ),
          ),
        );
      }
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: widgets,
        ),
      ),
    );
  }

  TextSpan _inlineSpan(String text, TextStyle? baseStyle) {
    final spans = <TextSpan>[];
    final pattern = RegExp(r'\*\*(.+?)\*\*');
    var start = 0;
    for (final match in pattern.allMatches(text)) {
      if (match.start > start) {
        spans.add(
          TextSpan(
            text: text.substring(start, match.start),
            style: baseStyle,
          ),
        );
      }
      spans.add(
        TextSpan(
          text: match.group(1),
          style: baseStyle?.copyWith(fontWeight: FontWeight.w600),
        ),
      );
      start = match.end;
    }
    if (start < text.length) {
      spans.add(TextSpan(text: text.substring(start), style: baseStyle));
    }
    return TextSpan(children: spans);
  }
}
