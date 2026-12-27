import 'package:flutter_test/flutter_test.dart';
import 'package:readlog/domain/models/ebook_highlight.dart';
import 'package:readlog/domain/models/goal_and_profile.dart';

void main() {
  test('applyToHtml wraps text inside a single text node', () {
    const html = '<p>Hola <b>mundo</b> cruel,\n  dijo don Quijote.</p>';
    final result = EbookHighlights.applyToHtml(html, const [
      EbookHighlight(chapterIndex: 0, text: 'cruel, dijo', color: 0xFFFFF176),
    ]);
    expect(result, contains('<span style="background-color:#fff176'));
    expect(result, contains('cruel,\n  dijo</span>'));
  });

  test('applyToHtml leaves html untouched when text crosses tags', () {
    const html = '<p>Hola <b>mundo</b> cruel</p>';
    final result = EbookHighlights.applyToHtml(html, const [
      EbookHighlight(chapterIndex: 0, text: 'Hola mundo', color: 0xFFFFF176),
    ]);
    expect(result, html);
  });

  test('highlights encode and decode per book', () {
    final encoded = EbookHighlights.encode({
      'b1': const [
        EbookHighlight(chapterIndex: 2, text: 'frase', color: 0xFFA5D6A7),
      ],
    });
    final decoded = EbookHighlights.decode(encoded);
    expect(decoded['b1']!.single.chapterIndex, 2);
    expect(decoded['b1']!.single.text, 'frase');
    expect(decoded['b1']!.single.color, 0xFFA5D6A7);
    expect(EbookHighlights.decode('no es json'), isEmpty);
  });

  test('popup actions and highlights survive settings json', () {
    final settings = const AppSettings().copyWith(
      ebookPopupActions: const ['copy', 'note'],
      ebookHighlightsJson: '{"b":[]}',
    );
    final restored = AppSettings.fromJson(settings.toJson());
    expect(restored.ebookPopupActions, ['copy', 'note']);
    expect(restored.ebookHighlightsJson, '{"b":[]}');
    expect(
      AppSettings.fromJson(const AppSettings().toJson()).ebookPopupActions,
      AppSettings.defaultEbookPopupActions,
    );
  });
}
