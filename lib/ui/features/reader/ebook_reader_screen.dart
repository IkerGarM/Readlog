import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:epub_pro/epub_pro.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:uuid/uuid.dart';

import '../../../data/repositories/readlog_repository.dart';
import '../../../data/services/ebook_service.dart';
import '../../../domain/models/book.dart';
import '../../../domain/models/ebook_highlight.dart';
import '../../../domain/models/ebook_reader_prefs.dart';
import '../../../domain/models/reading_activity.dart';
import '../../../l10n/context_localizations.dart';
import '../../../l10n/generated/app_localizations.dart';
import 'paged_html_view.dart';
import 'selection_toolbar.dart';

/// Lector de ebooks: capítulos del EPUB con `epub_pro`, render HTML con
/// `flutter_widget_from_html_core` paginado como libro (una página en vertical,
/// dos en horizontal), posición capítulo + fracción y sesiones de lectura
/// igual que en la lectura física.
class EbookReaderScreen extends StatefulWidget {
  const EbookReaderScreen({
    super.key,
    required this.repository,
    required this.bookId,
    this.ebookService,
    this.initialChapterIndex,
    this.initialScrollFraction,
  });

  final ReadlogRepository repository;
  final String bookId;

  /// Posición de salto (por ejemplo desde un marcador de la ficha).
  final int? initialChapterIndex;
  final double? initialScrollFraction;

  /// Inyectable en pruebas.
  final EbookService? ebookService;

  @override
  State<EbookReaderScreen> createState() => _EbookReaderScreenState();
}

class _EbookReaderScreenState extends State<EbookReaderScreen> {
  late final EbookService _ebookService = widget.ebookService ?? EbookService();

  Book? _book;
  List<EpubChapter> _chapters = const [];
  int _index = 0;
  bool _loading = true;
  String? _error;

  final _fractionNotifier = ValueNotifier<double>(0);
  final _scrollFractions = <int, double>{};
  final _focusNode = FocusNode();
  Timer? _ticker;
  List<int> _chapterWords = const [];

  /// Primera página visible (base 0) y total de páginas del capítulo.
  int _page = 0;
  int _pageCount = 1;
  int _columns = 1;
  double? _dragProgress;

  // Barra flotante de selección y resaltados.
  OverlayEntry? _toolbarEntry;
  Timer? _toolbarTimer;
  String _selectedText = '';
  Offset _anchor = Offset.zero;
  Map<String, List<EbookHighlight>> _highlights = {};
  final _htmlCache = <int, String>{};
  List<String>? _plainChapters;

  EbookReaderPrefs _prefs = const EbookReaderPrefs(
    fontScale: 1,
    lineHeight: 1.5,
    theme: 'sepia',
  );
  bool _customPrefs = false;

  final _stopwatch = Stopwatch()..start();
  late final DateTime _sessionStart;
  final _visitedChapters = <int>{};

  @override
  void initState() {
    super.initState();
    _sessionStart = DateTime.now().toUtc();
    // Refresca los minutos de lectura/restantes sin depender de interacción.
    _ticker = Timer.periodic(const Duration(seconds: 30), (_) {
      if (mounted) setState(() {});
    });
    // Tras el primer frame: context.l10n necesita los inherited widgets.
    WidgetsBinding.instance.addPostFrameCallback((_) => _load());
  }

  Book? _findBook() {
    for (final book in widget.repository.books) {
      if (book.id == widget.bookId) return book;
    }
    return null;
  }

  Future<void> _load() async {
    final book = _findBook();
    final l10n = context.l10n;
    if (book == null || book.ebookPath == null || book.ebookPath!.isEmpty) {
      setState(() {
        _loading = false;
        _error = l10n.ebookNoEpub;
      });
      return;
    }
    if (kIsWeb) {
      setState(() {
        _loading = false;
        _error = l10n.ebookLoadError;
      });
      return;
    }
    try {
      final bytes = await _ebookService.loadEpub(book.ebookPath!);
      final epub = await _ebookService.parseEpub(bytes);
      final chapters = EbookService.flattenChapters(epub);
      if (chapters.isEmpty) throw const FormatException('sin capítulos');

      final savedIndex =
          widget.initialChapterIndex ?? book.ebookChapterIndex ?? 0;
      final index = savedIndex.clamp(0, chapters.length - 1);
      final prefs = EbookReaderPrefs.fromJsonString(book.ebookReaderPrefsJson);
      final scrollFraction =
          widget.initialScrollFraction ?? book.ebookScrollFraction;
      _highlights = EbookHighlights.decode(
        widget.repository.settings.ebookHighlightsJson,
      );
      final words = [
        for (final c in chapters) _countWords(c.htmlContent ?? ''),
      ];

      setState(() {
        _book = book;
        _chapters = chapters;
        _index = index;
        _prefs = prefs ?? _prefsFromSettings();
        _customPrefs = prefs != null;
        _visitedChapters.add(index);
        _scrollFractions[index] = scrollFraction;
        _fractionNotifier.value = scrollFraction;
        _chapterWords = words;
        _page = 0;
        _pageCount = 1;
        _loading = false;
      });
    } on Object {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _error = l10n.ebookLoadError;
      });
    }
  }

  EbookReaderPrefs _prefsFromSettings() {
    final s = widget.repository.settings;
    return EbookReaderPrefs(
      fontScale: s.ebookFontScale,
      lineHeight: s.ebookLineHeight,
      theme: s.ebookTheme,
    );
  }

  static int _countWords(String html) => html
      .replaceAll(RegExp(r'<[^>]*>'), ' ')
      .split(RegExp(r'\s+'))
      .where((w) => w.isNotEmpty)
      .length;

  int get _visibleStart => _page - (_page % _columns);

  /// Fracción (0–1) del capítulo actual según el pliego visible. El último
  /// pliego cuenta como 1 para que la lectura pueda llegar al 100 %.
  double _fractionForPage(int page) {
    if (_pageCount <= 1) return 0;
    final start = page - (page % _columns);
    final lastVisible = math.min(start + _columns - 1, _pageCount - 1);
    if (lastVisible >= _pageCount - 1) return 1;
    return start / (_pageCount - 1);
  }

  double _currentScrollFraction() => _scrollFractions[_index] ?? 0;

  /// El contenido terminó de maquetarse (o cambió: fuente, rotación,
  /// imágenes): se conserva la posición por fracción.
  void _onPageCount(int count) {
    if (!mounted || count == _pageCount) return;
    setState(() {
      _pageCount = count;
      _page = ((_currentScrollFraction()) * (count - 1)).round().clamp(
        0,
        count - 1,
      );
    });
  }

  void _setPage(int page) {
    _hideToolbar();
    final clamped = page.clamp(0, _pageCount - 1);
    final fraction = _fractionForPage(clamped);
    setState(() {
      _page = clamped;
      _scrollFractions[_index] = fraction;
      _fractionNotifier.value = fraction;
    });
  }

  /// Avanza (+1) o retrocede (-1) un pliego; al llegar al borde cambia de
  /// capítulo.
  void _stepPage(int direction) {
    final target = _visibleStart + direction * _columns;
    if (target >= _pageCount) {
      if (_index < _chapters.length - 1) unawaited(_goToChapter(_index + 1));
    } else if (target < 0) {
      if (_index > 0) {
        _scrollFractions[_index - 1] = 1;
        unawaited(_goToChapter(_index - 1));
      }
    } else {
      _setPage(target);
    }
  }

  /// Salta a una posición del libro (capítulo + fracción), por ejemplo
  /// desde el deslizador de progreso.
  Future<void> _jumpTo(int chapter, double fraction) async {
    _scrollFractions[chapter] = fraction.clamp(0.0, 1.0);
    if (chapter == _index) {
      _fractionNotifier.value = _scrollFractions[chapter]!;
      setState(() {
        _page = (_scrollFractions[chapter]! * (_pageCount - 1)).round().clamp(
          0,
          math.max(0, _pageCount - 1),
        );
      });
      return;
    }
    await _goToChapter(chapter);
  }

  int get _minutesRead => _stopwatch.elapsed.inMinutes;

  int get _minutesLeft {
    if (_chapterWords.isEmpty) return 0;
    final inChapter = (_chapterWords[_index] * (1 - _currentScrollFraction()));
    var words = inChapter;
    for (var i = _index + 1; i < _chapterWords.length; i++) {
      words += _chapterWords[i];
    }
    return (words / 230).ceil();
  }

  double get _bookProgress => _chapters.isEmpty
      ? 0
      : ((_index + _currentScrollFraction()) / _chapters.length).clamp(
          0.0,
          1.0,
        );

  Future<void> _savePosition() async {
    final book = _book;
    if (book == null) return;
    final updated = await widget.repository.upsertBook(
      book.copyWith(
        ebookChapterIndex: _index,
        ebookPositionCfi: jsonEncode({'scroll': _currentScrollFraction()}),
      ),
      cacheCover: false,
    );
    _book = updated;
  }

  Future<void> _goToChapter(int index) async {
    if (index == _index || index < 0 || index >= _chapters.length) return;
    _hideToolbar();
    await _savePosition();
    if (!mounted) return;
    final fraction = _scrollFractions[index] ?? 0;
    setState(() {
      _index = index;
      _visitedChapters.add(index);
      _fractionNotifier.value = fraction;
      // Se reinicia hasta que el capítulo nuevo informe su total de páginas.
      _pageCount = 1;
      _page = 0;
    });
  }

  Future<void> _onClose(Duration elapsed) async {
    try {
      final minutes = elapsed.inMinutes;
      if (minutes >= 1 && _book != null) {
        await widget.repository.logReadingSession(
          bookId: widget.bookId,
          durationMinutes: minutes,
          pagesRead: 0,
          chaptersRead: _visitedChapters.length,
          startedAt: _sessionStart,
        );
      }
      await _savePosition();
    } on Object {
      // Salir del lector nunca debe fallar por un error de guardado.
    }
  }

  List<EbookBookmark> get _bookBookmarks => widget.repository.bookmarks
      .where((b) => b.bookId == widget.bookId)
      .toList();

  EbookBookmark? get _currentBookmark {
    for (final b in _bookBookmarks) {
      if (b.chapterIndex == _index) return b;
    }
    return null;
  }

  Future<void> _toggleBookmark() async {
    final book = _book;
    if (book == null) return;
    final existing = _currentBookmark;
    if (existing != null) {
      await widget.repository.deleteBookmark(existing.id);
    } else {
      final now = DateTime.now().toUtc();
      await widget.repository.upsertBookmark(
        EbookBookmark(
          id: const Uuid().v4(),
          bookId: book.id,
          chapterIndex: _index,
          scrollFraction: _currentScrollFraction(),
          createdAt: now,
          updatedAt: now,
        ),
      );
    }
    if (mounted) setState(() {});
  }

  /// Cita/nota desde el lector: el texto se toma del portapapeles tras
  /// copiarlo con la selección del capítulo (SelectionArea).
  Future<void> _saveQuote({
    String? selected,
    QuoteNoteKind initialKind = QuoteNoteKind.quote,
  }) async {
    final book = _book;
    if (book == null) return;
    final l10n = context.l10n;
    var text = selected ?? '';
    if (selected == null) {
      try {
        text = (await Clipboard.getData(Clipboard.kTextPlain))?.text ?? '';
      } on Object {
        text = '';
      }
    }
    text = text.trim();
    if (text.isEmpty) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.ebookQuoteCopyFirst)));
      return;
    }

    QuoteNoteKind kind = initialKind;
    final controller = TextEditingController(text: text);
    final saved = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          title: Text(l10n.addQuoteOrNote),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SegmentedButton<QuoteNoteKind>(
                segments: [
                  ButtonSegment(
                    value: QuoteNoteKind.quote,
                    label: Text(l10n.quote),
                  ),
                  ButtonSegment(
                    value: QuoteNoteKind.note,
                    label: Text(l10n.note),
                  ),
                ],
                selected: {kind},
                onSelectionChanged: (s) => setDialogState(() => kind = s.first),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: controller,
                maxLines: 4,
                decoration: InputDecoration(labelText: l10n.text),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(l10n.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(l10n.save),
            ),
          ],
        ),
      ),
    );
    final content = controller.text.trim();
    controller.dispose();
    if (saved != true || content.isEmpty || !mounted) return;

    final now = DateTime.now().toUtc();
    await widget.repository.upsertQuoteNote(
      QuoteNote(
        id: const Uuid().v4(),
        bookId: book.id,
        content: content,
        chapterIndex: _index,
        kind: kind,
        createdAt: now,
        updatedAt: now,
      ),
    );
    if (mounted) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(l10n.quoteSaved)));
    }
  }

  @override
  void dispose() {
    _stopwatch.stop();
    final elapsed = _stopwatch.elapsed;
    unawaited(_onClose(elapsed));
    _ticker?.cancel();
    _toolbarTimer?.cancel();
    _toolbarEntry?.remove();
    _toolbarEntry = null;
    _focusNode.dispose();
    _fractionNotifier.dispose();
    super.dispose();
  }

  // ---------------------------------------------------------------------
  // Barra flotante al seleccionar texto
  // ---------------------------------------------------------------------

  List<EbookPopupAction> _popupActions() => [
    for (final id in widget.repository.settings.ebookPopupActions)
      if (EbookPopupAction.fromId(id) case final action?) action,
  ];

  void _hideToolbar() {
    _toolbarTimer?.cancel();
    _toolbarEntry?.remove();
    _toolbarEntry = null;
  }

  void _showToolbar() {
    _hideToolbar();
    final actions = _popupActions();
    if (!mounted || actions.isEmpty) return;
    final size = MediaQuery.sizeOf(context);
    final hasHighlight = actions.contains(EbookPopupAction.highlight);
    final iconCount = actions.length - (hasHighlight ? 1 : 0) + 1;
    final height = EbookSelectionToolbar.estimatedHeight(
      iconCount,
      hasHighlight,
    );
    const width = EbookSelectionToolbar.width;
    final left = (_anchor.dx - width / 2)
        .clamp(8.0, math.max(8.0, size.width - width - 8))
        .toDouble();
    var top = _anchor.dy - height - 28;
    if (top < 8) top = _anchor.dy + 28;
    top = top
        .clamp(8.0, math.max(8.0, size.height - height - 8))
        .toDouble();

    _toolbarEntry = OverlayEntry(
      builder: (_) => Positioned(
        left: left,
        top: top,
        child: EbookSelectionToolbar(
          actions: actions,
          onAction: (a) => unawaited(_onToolbarAction(a)),
          onHighlight: (color) => unawaited(_highlightSelection(color)),
          onCustomize: _customizeToolbar,
        ),
      ),
    );
    Overlay.of(context).insert(_toolbarEntry!);
  }

  void _customizeToolbar() {
    _hideToolbar();
    unawaited(
      showEbookPopupCustomizeDialog(
        context,
        enabled: widget.repository.settings.ebookPopupActions,
        onChanged: (ids) => unawaited(
          widget.repository.updateSettings(
            widget.repository.settings.copyWith(ebookPopupActions: ids),
          ),
        ),
      ),
    );
  }

  void _snack(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _openUrl(String url) async {
    try {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } on Object {
      // Sin navegador disponible: no se hace nada.
    }
  }

  Future<void> _onToolbarAction(EbookPopupAction action) async {
    final text = _selectedText.trim();
    _hideToolbar();
    if (text.isEmpty) return;
    final l10n = context.l10n;
    final language = Localizations.localeOf(context).languageCode;
    final query = Uri.encodeComponent(text);
    switch (action) {
      case EbookPopupAction.note:
        await _saveQuote(selected: text, initialKind: QuoteNoteKind.note);
      case EbookPopupAction.copy:
        await Clipboard.setData(ClipboardData(text: text));
        _snack(l10n.ebookCopied);
      case EbookPopupAction.translate:
        await _openUrl(
          'https://translate.google.com/?sl=auto&tl=$language'
          '&text=$query&op=translate',
        );
      case EbookPopupAction.dictionary:
        final word = text
            .split(RegExp(r'\s+'))
            .first
            .replaceAll(RegExp(r'[^\p{L}\p{N}-]', unicode: true), '')
            .toLowerCase();
        if (word.isEmpty) return;
        await _openUrl(
          language == 'es'
              ? 'https://dle.rae.es/${Uri.encodeComponent(word)}'
              : 'https://en.wiktionary.org/wiki/${Uri.encodeComponent(word)}',
        );
      case EbookPopupAction.web:
        await _openUrl('https://www.google.com/search?q=$query');
      case EbookPopupAction.searchBook:
        await _searchInBook(text);
      case EbookPopupAction.highlight:
        break;
      case EbookPopupAction.narrate:
      case EbookPopupAction.readFrom:
      case EbookPopupAction.askAi:
        _snack(l10n.ebookComingSoon);
    }
  }

  String _chapterHtml(int index) {
    final raw = _chapters[index].htmlContent ?? '';
    return _htmlCache.putIfAbsent(index, () {
      final items = [
        for (final h in _highlights[widget.bookId] ?? const <EbookHighlight>[])
          if (h.chapterIndex == index) h,
      ];
      return items.isEmpty ? raw : EbookHighlights.applyToHtml(raw, items);
    });
  }

  Future<void> _highlightSelection(int color) async {
    final text = _selectedText.trim().replaceAll(RegExp(r'\s+'), ' ');
    _hideToolbar();
    if (text.isEmpty || _chapters.isEmpty) return;
    final highlight = EbookHighlight(
      chapterIndex: _index,
      text: text,
      color: color,
    );
    final raw = _chapters[_index].htmlContent ?? '';
    if (EbookHighlights.applyToHtml(raw, [highlight]) == raw) {
      _snack(context.l10n.ebookHighlightFailed);
      return;
    }
    final list = _highlights.putIfAbsent(widget.bookId, () => []);
    list.add(highlight);
    setState(() {
      _selectedText = '';
      _htmlCache.remove(_index);
    });
    await widget.repository.updateSettings(
      widget.repository.settings.copyWith(
        ebookHighlightsJson: EbookHighlights.encode(_highlights),
      ),
    );
  }

  static String _plainText(String html) => html
      .replaceAll(RegExp(r'<[^>]*>'), ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();

  List<({int chapter, double fraction, String snippet})> _searchResults(
    String query,
  ) {
    final needle = query.trim().toLowerCase();
    if (needle.length < 2) return const [];
    final plain = _plainChapters ??= [
      for (final c in _chapters) _plainText(c.htmlContent ?? ''),
    ];
    final results = <({int chapter, double fraction, String snippet})>[];
    for (var c = 0; c < plain.length && results.length < 100; c++) {
      final text = plain[c];
      final lower = text.toLowerCase();
      if (lower.length != text.length) continue;
      var from = 0;
      while (results.length < 100) {
        final at = lower.indexOf(needle, from);
        if (at < 0) break;
        results.add((
          chapter: c,
          fraction: text.isEmpty ? 0 : at / text.length,
          snippet: text.substring(
            math.max(0, at - 40),
            math.min(text.length, at + needle.length + 60),
          ),
        ));
        from = at + needle.length;
      }
    }
    return results;
  }

  Future<void> _searchInBook(String initial) async {
    final l10n = context.l10n;
    final controller = TextEditingController(text: initial);
    var results = _searchResults(initial);
    final picked = await showDialog<({int chapter, double fraction})>(
      context: context,
      builder: (dialogContext) => StatefulBuilder(
        builder: (dialogContext, setDialogState) => AlertDialog(
          title: Text(l10n.ebookActionSearchBook),
          content: SizedBox(
            width: 460,
            height: 420,
            child: Column(
              children: [
                TextField(
                  controller: controller,
                  autofocus: true,
                  onChanged: (value) =>
                      setDialogState(() => results = _searchResults(value)),
                ),
                const SizedBox(height: 8),
                Expanded(
                  child: results.isEmpty
                      ? Center(child: Text(l10n.ebookSearchNoResults))
                      : ListView.builder(
                          itemCount: results.length,
                          itemBuilder: (context, i) {
                            final r = results[i];
                            return ListTile(
                              dense: true,
                              title: Text(
                                _chapters[r.chapter].title ??
                                    l10n.ebookChapterNumber(r.chapter + 1),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              subtitle: Text(
                                r.snippet,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              onTap: () => Navigator.pop(dialogContext, (
                                chapter: r.chapter,
                                fraction: r.fraction,
                              )),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: Text(l10n.cancel),
            ),
          ],
        ),
      ),
    );
    controller.dispose();
    if (picked != null && mounted) {
      await _jumpTo(picked.chapter, picked.fraction);
    }
  }

  Future<void> _openSettings() async {
    var fontScale = _prefs.fontScale;
    var lineHeight = _prefs.lineHeight;
    var theme = _prefs.theme;
    final l10n = context.l10n;

    // La hoja devuelve EbookReaderPrefs para aplicar, 'global' para volver a
    // los ajustes globales y null para cancelar.
    final result = await showModalBottomSheet<Object>(
      context: context,
      isScrollControlled: true,
      builder: (sheetContext) => StatefulBuilder(
        builder: (sheetContext, setSheetState) => Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(sheetContext).viewInsets.bottom + 20,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.ebookReaderSettings,
                  style: Theme.of(sheetContext).textTheme.titleLarge,
                ),
                const SizedBox(height: 16),
                Text('${l10n.ebookFontSize}: ${(fontScale * 100).round()}%'),
                Slider(
                  value: fontScale.clamp(
                    EbookReaderPrefs.minFontScale,
                    EbookReaderPrefs.maxFontScale,
                  ),
                  min: EbookReaderPrefs.minFontScale,
                  max: EbookReaderPrefs.maxFontScale,
                  divisions: 24,
                  onChanged: (value) => setSheetState(() => fontScale = value),
                ),
                Text('${l10n.ebookLineHeight}: ${(lineHeight * 100).round()}%'),
                Slider(
                  value: lineHeight.clamp(
                    EbookReaderPrefs.minLineHeight,
                    EbookReaderPrefs.maxLineHeight,
                  ),
                  min: EbookReaderPrefs.minLineHeight,
                  max: EbookReaderPrefs.maxLineHeight,
                  divisions: 20,
                  onChanged: (value) => setSheetState(() => lineHeight = value),
                ),
                Text(l10n.ebookTheme),
                const SizedBox(height: 8),
                SegmentedButton<String>(
                  segments: [
                    ButtonSegment(
                      value: 'light',
                      label: Text(l10n.ebookThemeLight),
                    ),
                    ButtonSegment(
                      value: 'sepia',
                      label: Text(l10n.ebookThemeSepia),
                    ),
                    ButtonSegment(
                      value: 'dark',
                      label: Text(l10n.ebookThemeDark),
                    ),
                  ],
                  selected: {theme},
                  onSelectionChanged: (values) =>
                      setSheetState(() => theme = values.first),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    if (_customPrefs)
                      TextButton(
                        onPressed: () => Navigator.pop(sheetContext, 'global'),
                        child: Text(l10n.ebookUseGlobalSettings),
                      ),
                    const Spacer(),
                    TextButton(
                      onPressed: () {
                        final settings = widget.repository.settings;
                        unawaited(
                          widget.repository.updateSettings(
                            settings.copyWith(
                              ebookFontScale: fontScale,
                              ebookLineHeight: lineHeight,
                              ebookTheme: theme,
                            ),
                          ),
                        );
                        Navigator.pop(sheetContext, null);
                      },
                      child: Text(l10n.ebookSaveAsDefaults),
                    ),
                    const SizedBox(width: 8),
                    FilledButton(
                      onPressed: () => Navigator.pop(
                        sheetContext,
                        EbookReaderPrefs(
                          fontScale: fontScale,
                          lineHeight: lineHeight,
                          theme: theme,
                        ),
                      ),
                      child: Text(l10n.done),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );

    if (result == 'global') {
      await _useGlobalPrefs();
      return;
    }
    if (result is! EbookReaderPrefs) return;
    await _applyPrefs(result);
  }

  Future<void> _applyPrefs(EbookReaderPrefs prefs) async {
    setState(() {
      _prefs = prefs;
      _customPrefs = true;
    });
    final book = _book;
    if (book == null) return;
    final updated = await widget.repository.upsertBook(
      book.copyWith(ebookReaderPrefsJson: prefs.toJsonString()),
      cacheCover: false,
    );
    _book = updated;
  }

  Future<void> _useGlobalPrefs() async {
    setState(() {
      _prefs = _prefsFromSettings();
      _customPrefs = false;
    });
    final book = _book;
    if (book == null) return;
    final updated = await widget.repository.upsertBook(
      book.copyWith(clearEbookReaderPrefsJson: true),
      cacheCover: false,
    );
    _book = updated;
  }

  ({Color background, Color foreground}) _themeColors() =>
      switch (_prefs.theme) {
        'light' => (
          background: const Color(0xFFFBF8F1),
          foreground: const Color(0xFF2B2B2B),
        ),
        'dark' => (
          background: const Color(0xFF1D1B18),
          foreground: const Color(0xFFD9D4C7),
        ),
        _ => (
          background: const Color(0xFFF3EAD3),
          foreground: const Color(0xFF4A3B2A),
        ),
      };

  KeyEventResult _onKey(FocusNode node, KeyEvent event) {
    if (event is KeyUpEvent || _chapters.isEmpty) return KeyEventResult.ignored;
    final key = event.logicalKey;
    if (key == LogicalKeyboardKey.arrowRight ||
        key == LogicalKeyboardKey.pageDown ||
        key == LogicalKeyboardKey.space) {
      _stepPage(1);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.arrowLeft ||
        key == LogicalKeyboardKey.pageUp) {
      _stepPage(-1);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  @override
  Widget build(BuildContext context) {
    final colors = _themeColors();
    final l10n = context.l10n;
    final chapter = _chapters.isEmpty ? null : _chapters[_index];

    return Scaffold(
      backgroundColor: colors.background,
      appBar: AppBar(
        backgroundColor: colors.background,
        foregroundColor: colors.foreground,
        scrolledUnderElevation: 0,
        leading: IconButton(
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          icon: const Icon(Icons.exit_to_app),
          onPressed: () => Navigator.maybePop(context),
        ),
        titleSpacing: 0,
        title: Text(
          '${l10n.ebookReadingTime(_minutesRead)}   '
          '${l10n.ebookTimeLeft(_minutesLeft)}',
          style: const TextStyle(fontSize: 13),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          IconButton(
            tooltip: l10n.ebookQuote,
            icon: const Icon(Icons.format_quote_outlined),
            onPressed: _chapters.isEmpty ? null : _saveQuote,
          ),
          IconButton(
            tooltip: _currentBookmark != null
                ? l10n.ebookBookmarkRemove
                : l10n.ebookBookmarkAdd,
            icon: Icon(
              _currentBookmark != null ? Icons.bookmark : Icons.bookmark_border,
            ),
            onPressed: _chapters.isEmpty ? null : _toggleBookmark,
          ),
          IconButton(
            tooltip: l10n.ebookChapters,
            icon: const Icon(Icons.grid_view_outlined),
            onPressed: _chapters.isEmpty ? null : _openChapterList,
          ),
          IconButton(
            tooltip: l10n.ebookReaderSettings,
            icon: const Icon(Icons.text_fields_outlined),
            onPressed: _loading ? null : _openSettings,
          ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(_error!, textAlign: TextAlign.center),
              ),
            )
          : Focus(
              focusNode: _focusNode,
              autofocus: true,
              onKeyEvent: _onKey,
              child: Column(
                children: [
                  if (chapter?.title != null && chapter!.title!.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 0),
                      child: Text(
                        chapter.title!,
                        textAlign: TextAlign.center,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: colors.foreground.withValues(alpha: 0.7),
                          fontSize: 13 * _prefs.fontScale,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                  Expanded(
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        // Pliego de dos páginas solo en formato horizontal.
                        _columns =
                            constraints.maxWidth > constraints.maxHeight &&
                                constraints.maxWidth >= 560
                            ? 2
                            : 1;
                        return Listener(
                          onPointerDown: (_) => _hideToolbar(),
                          onPointerUp: (event) {
                            _anchor = event.position;
                            _toolbarTimer?.cancel();
                            _toolbarTimer = Timer(
                              const Duration(milliseconds: 250),
                              () {
                                if (mounted && _selectedText.trim().isNotEmpty) {
                                  _showToolbar();
                                }
                              },
                            );
                          },
                          child: GestureDetector(
                          behavior: HitTestBehavior.translucent,
                          supportedDevices: const {PointerDeviceKind.touch},
                          onHorizontalDragEnd: (details) {
                            final velocity = details.primaryVelocity ?? 0;
                            if (velocity < -250) _stepPage(1);
                            if (velocity > 250) _stepPage(-1);
                          },
                          child: SelectionArea(
                            contextMenuBuilder: (context, state) =>
                                const SizedBox.shrink(),
                            onSelectionChanged: (content) {
                              _selectedText = content?.plainText ?? '';
                              if (_selectedText.trim().isEmpty) _hideToolbar();
                            },
                            child: PagedHtmlView(
                              key: ValueKey('chapter-$_index'),
                              html: chapter == null ? '' : _chapterHtml(_index),
                              columns: _columns,
                              page: _visibleStart,
                              onPageCount: _onPageCount,
                              dividerColor: colors.foreground.withValues(
                                alpha: 0.15,
                              ),
                              textStyle: TextStyle(
                                color: colors.foreground,
                                fontSize: 16 * _prefs.fontScale,
                                height: _prefs.lineHeight,
                              ),
                            ),
                          ),
                          ),
                        );
                      },
                    ),
                  ),
                  _buildBottomBar(colors, l10n),
                ],
              ),
            ),
    );
  }

  Widget _circleButton({
    required Color color,
    required IconData icon,
    required String tooltip,
    required VoidCallback? onPressed,
  }) {
    return IconButton(
      tooltip: tooltip,
      icon: Icon(icon),
      color: color,
      style: IconButton.styleFrom(
        side: BorderSide(color: color.withValues(alpha: 0.7), width: 1.5),
        shape: const CircleBorder(),
      ),
      onPressed: onPressed,
    );
  }

  Widget _numberField({
    required Key key,
    required int value,
    required Color color,
    required ValueChanged<int> onSubmitted,
  }) {
    return SizedBox(
      width: 56,
      height: 32,
      child: TextFormField(
        key: key,
        initialValue: '$value',
        textAlign: TextAlign.center,
        keyboardType: TextInputType.number,
        style: TextStyle(color: color, fontSize: 14),
        decoration: InputDecoration(
          isDense: true,
          filled: true,
          fillColor: color.withValues(alpha: 0.1),
          contentPadding: const EdgeInsets.symmetric(vertical: 6),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(6),
            borderSide: BorderSide.none,
          ),
        ),
        onFieldSubmitted: (text) {
          final parsed = int.tryParse(text.trim());
          if (parsed != null) onSubmitted(parsed);
        },
      ),
    );
  }

  Widget _buildBottomBar(
    ({Color background, Color foreground}) colors,
    AppLocalizations l10n,
  ) {
    final total = _chapters.length;
    final fg = colors.foreground;
    final percent = NumberFormat.decimalPatternDigits(
      locale: Localizations.localeOf(context).toString(),
      decimalDigits: 2,
    ).format(_bookProgress * 100);
    final shownPage = math.min(_visibleStart + 1, _pageCount);

    final info = Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      alignment: WrapAlignment.center,
      spacing: 6,
      runSpacing: 4,
      children: [
        Text(
          l10n.ebookProgressPercent(percent),
          style: TextStyle(color: fg, fontSize: 14),
        ),
        const SizedBox(width: 6),
        Text(l10n.pages, style: TextStyle(color: fg, fontSize: 14)),
        _numberField(
          key: ValueKey('page-$_index-$shownPage'),
          value: shownPage,
          color: fg,
          onSubmitted: (n) => _setPage(n - 1),
        ),
        Text('/ $_pageCount', style: TextStyle(color: fg, fontSize: 14)),
        const SizedBox(width: 6),
        Text(l10n.ebookChapters, style: TextStyle(color: fg, fontSize: 14)),
        _numberField(
          key: ValueKey('chapter-field-$_index'),
          value: _index + 1,
          color: fg,
          onSubmitted: (n) => _jumpTo((n - 1).clamp(0, total - 1), 0),
        ),
        Text('/ $total', style: TextStyle(color: fg, fontSize: 14)),
      ],
    );

    final slider = ValueListenableBuilder<double>(
      valueListenable: _fractionNotifier,
      builder: (context, _, _) => SliderTheme(
        data: SliderTheme.of(context).copyWith(
          trackHeight: 2,
          activeTrackColor: fg,
          inactiveTrackColor: fg.withValues(alpha: 0.25),
          thumbColor: fg,
          overlayColor: fg.withValues(alpha: 0.12),
        ),
        child: Slider(
          value: (_dragProgress ?? _bookProgress).clamp(0.0, 1.0),
          onChanged: total == 0
              ? null
              : (value) => setState(() => _dragProgress = value),
          onChangeEnd: total == 0
              ? null
              : (value) {
                  _dragProgress = null;
                  final position = value * total;
                  final chapter = position.floor().clamp(0, total - 1);
                  unawaited(_jumpTo(chapter, position - chapter));
                },
        ),
      ),
    );

    final prevPage = _circleButton(
      color: fg,
      icon: Icons.chevron_left,
      tooltip: l10n.ebookPreviousPage,
      onPressed: (_visibleStart > 0 || _index > 0) ? () => _stepPage(-1) : null,
    );
    final prevChapter = _circleButton(
      color: fg,
      icon: Icons.keyboard_double_arrow_left,
      tooltip: l10n.ebookPreviousChapter,
      onPressed: _index > 0 ? () => _goToChapter(_index - 1) : null,
    );
    final nextChapter = _circleButton(
      color: fg,
      icon: Icons.keyboard_double_arrow_right,
      tooltip: l10n.ebookNextChapter,
      onPressed: _index < total - 1 ? () => _goToChapter(_index + 1) : null,
    );
    final nextPage = _circleButton(
      color: fg,
      icon: Icons.chevron_right,
      tooltip: l10n.ebookNextPage,
      onPressed: (_visibleStart + _columns < _pageCount || _index < total - 1)
          ? () => _stepPage(1)
          : null,
    );

    return Container(
      color: colors.background,
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 10),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final wide = constraints.maxWidth >= 1000;
          if (wide) {
            return Row(
              children: [
                prevPage,
                prevChapter,
                Expanded(child: slider),
                info,
                nextChapter,
                nextPage,
              ],
            );
          }
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  prevPage,
                  prevChapter,
                  Expanded(child: slider),
                  nextChapter,
                  nextPage,
                ],
              ),
              info,
            ],
          );
        },
      ),
    );
  }

  Future<void> _openChapterList() async {
    final index = await showModalBottomSheet<int>(
      context: context,
      builder: (sheetContext) => SafeArea(
        child: ListView.builder(
          shrinkWrap: true,
          itemCount: _chapters.length,
          itemBuilder: (context, i) {
            final title =
                _chapters[i].title ?? context.l10n.ebookChapterNumber(i + 1);
            final current = i == _index;
            return ListTile(
              dense: true,
              selected: current,
              title: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: current
                    ? const TextStyle(fontWeight: FontWeight.bold)
                    : null,
              ),
              trailing: current ? const Icon(Icons.bookmark) : null,
              onTap: () => Navigator.pop(sheetContext, i),
            );
          },
        ),
      ),
    );
    if (index != null) await _goToChapter(index);
  }
}
