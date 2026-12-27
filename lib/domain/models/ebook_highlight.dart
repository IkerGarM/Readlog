import 'dart:convert';

/// Resaltado de texto en un capítulo del ebook. Se guarda como texto (no
/// como posición) y se aplica al HTML del capítulo al renderizarlo.
class EbookHighlight {
  const EbookHighlight({
    required this.chapterIndex,
    required this.text,
    required this.color,
  });

  final int chapterIndex;
  final String text;

  /// Color ARGB (por ejemplo `0xFFFFF176`).
  final int color;

  factory EbookHighlight.fromJson(Map<String, dynamic> json) => EbookHighlight(
    chapterIndex: (json['c'] as num?)?.toInt() ?? 0,
    text: json['t'] as String? ?? '',
    color: (json['k'] as num?)?.toInt() ?? 0xFFFFF176,
  );

  Map<String, dynamic> toJson() => {
    'c': chapterIndex,
    't': text,
    'k': color,
  };
}

/// Resaltados de todos los libros, indexados por id de libro. Se persisten
/// como una cadena JSON en `AppSettings.ebookHighlightsJson`.
abstract final class EbookHighlights {
  static Map<String, List<EbookHighlight>> decode(String raw) {
    if (raw.trim().isEmpty) return {};
    try {
      final decoded = jsonDecode(raw);
      if (decoded is! Map<String, dynamic>) return {};
      return {
        for (final entry in decoded.entries)
          entry.key: [
            for (final item in (entry.value as List<dynamic>? ?? const []))
              if (item is Map<String, dynamic>) EbookHighlight.fromJson(item),
          ],
      };
    } on Object {
      return {};
    }
  }

  static String encode(Map<String, List<EbookHighlight>> all) => jsonEncode({
    for (final entry in all.entries)
      if (entry.value.isNotEmpty)
        entry.key: [for (final h in entry.value) h.toJson()],
  });

  static final _tag = RegExp(r'(<[^>]*>)');

  static String _hex(int argb) =>
      '#${(argb & 0xFFFFFF).toRadixString(16).padLeft(6, '0')}';

  /// Envuelve cada coincidencia del texto resaltado (dentro de un mismo
  /// nodo de texto, tolerando saltos de línea) con un `<span>` de color.
  /// Si el texto cruza varios párrafos o etiquetas no se aplica y el HTML
  /// vuelve igual.
  static String applyToHtml(String html, Iterable<EbookHighlight> highlights) {
    var result = html;
    for (final h in highlights) {
      final words = h.text
          .trim()
          .split(RegExp(r'\s+'))
          .where((w) => w.isNotEmpty)
          .toList();
      if (words.isEmpty) continue;
      final pattern = RegExp(words.map(RegExp.escape).join(r'\s+'));
      final style = 'background-color:${_hex(h.color)};color:#2B2B2B';
      result = _mapTextNodes(
        result,
        (text) => text.replaceAllMapped(
          pattern,
          (m) => '<span style="$style">${m[0]}</span>',
        ),
      );
    }
    return result;
  }

  /// Aplica [fn] solo al texto entre etiquetas, conservando las etiquetas.
  static String _mapTextNodes(String html, String Function(String) fn) {
    final out = StringBuffer();
    var last = 0;
    for (final m in _tag.allMatches(html)) {
      out.write(fn(html.substring(last, m.start)));
      out.write(m.group(0));
      last = m.end;
    }
    out.write(fn(html.substring(last)));
    return out.toString();
  }
}
