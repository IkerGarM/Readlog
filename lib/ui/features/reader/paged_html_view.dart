import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';

/// Capítulo HTML paginado como un libro: una página en vertical y dos
/// (pliego) en horizontal. El contenido se maqueta una vez a su altura
/// natural y cada página es una ventana recortada de esa columna.
///
/// Los cortes de página se calculan con las líneas reales del texto (y las
/// imágenes) para no partir ninguna línea por la mitad, y cada página usa
/// toda la altura disponible. El total de páginas se informa por
/// [onPageCount] cuando cambia el contenido o el tamaño.
class PagedHtmlView extends StatefulWidget {
  const PagedHtmlView({
    super.key,
    required this.html,
    required this.textStyle,
    required this.columns,
    required this.page,
    required this.onPageCount,
    this.dividerColor,
  });

  final String html;
  final TextStyle textStyle;

  /// 1 = una página, 2 = pliego de dos páginas.
  final int columns;

  /// Índice (base 0) de la primera página visible.
  final int page;

  final ValueChanged<int> onPageCount;
  final Color? dividerColor;

  static const double horizontalPadding = 24;
  static const double verticalPadding = 6;
  static const double gutter = 48;

  @override
  State<PagedHtmlView> createState() => _PagedHtmlViewState();
}

typedef _Block = ({double top, double bottom});

class _PagedHtmlViewState extends State<PagedHtmlView> {
  final _contentKey = GlobalKey();

  /// Inicio y alto de cada página dentro del contenido (vacío = sin medir).
  List<double> _starts = const [];
  List<double> _heights = const [];

  double _pageHeight = 1;
  double _pageWidth = 1;
  bool _dirty = true;
  bool _scheduled = false;

  void _invalidate() {
    _dirty = true;
    if (_scheduled) return;
    _scheduled = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scheduled = false;
      if (mounted && _dirty) _measure();
    });
  }

  void _collect(RenderBox root, List<_Block> out) {
    void visit(RenderObject o) {
      if (o is RenderParagraph && o.hasSize) {
        final origin = o.localToGlobal(Offset.zero, ancestor: root).dy;
        final length = o.text.toPlainText().length;
        if (length > 0) {
          final seen = <int>{};
          final boxes = o.getBoxesForSelection(
            TextSelection(baseOffset: 0, extentOffset: length),
            boxHeightStyle: ui.BoxHeightStyle.max,
          );
          for (final b in boxes) {
            // Varias cajas por línea comparten tope: se deduplica.
            if (!seen.add((b.top * 10).round())) continue;
            out.add((top: origin + b.top, bottom: origin + b.bottom));
          }
        }
        return;
      }
      if (o is RenderImage && o.hasSize) {
        final origin = o.localToGlobal(Offset.zero, ancestor: root).dy;
        out.add((top: origin, bottom: origin + o.size.height));
        return;
      }
      o.visitChildren(visit);
    }

    root.visitChildren(visit);
  }

  void _measure() {
    final box = _contentKey.currentContext?.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;
    _dirty = false;

    final blocks = <_Block>[];
    _collect(box, blocks);
    blocks
      ..removeWhere((b) => b.bottom - b.top < 1)
      ..sort((a, b) => a.top.compareTo(b.top));

    final starts = <double>[];
    final heights = <double>[];
    if (blocks.isEmpty) {
      final count = math.max(1, ((box.size.height - 1) / _pageHeight).ceil());
      for (var i = 0; i < count; i++) {
        starts.add(i * _pageHeight);
        heights.add(_pageHeight);
      }
    } else {
      var start = 0.0;
      var i = 0;
      var guard = 0;
      while (i < blocks.length && guard++ < 200000) {
        final limit = start + _pageHeight;
        var next = i;
        while (next < blocks.length && blocks[next].bottom <= limit + 0.5) {
          next++;
        }
        double end;
        var split = false;
        if (next == i) {
          // Un bloque más alto que la página (imagen grande): se parte.
          end = limit;
          split = true;
        } else {
          end = blocks[next - 1].bottom;
          i = next;
        }
        starts.add(start);
        heights.add(math.min(_pageHeight, math.max(1.0, end - start)));
        if (i >= blocks.length) break;
        start = split ? end : math.max(end, blocks[i].top);
      }
    }

    final changed = starts.length != _starts.length;
    setState(() {
      _starts = starts;
      _heights = heights;
    });
    if (changed) widget.onPageCount(starts.length);
  }

  @override
  void didUpdateWidget(PagedHtmlView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.html != widget.html ||
        oldWidget.textStyle != widget.textStyle) {
      _starts = const [];
      _heights = const [];
      _invalidate();
    }
  }

  Widget _content({Key? key}) => SizeChangedLayoutNotifier(
    child: Container(
      key: key,
      child: HtmlWidget(widget.html, textStyle: widget.textStyle),
    ),
  );

  @override
  void initState() {
    super.initState();
    _invalidate();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = widget.columns;
        const padH = PagedHtmlView.horizontalPadding;
        const padV = PagedHtmlView.verticalPadding;
        final gutter = columns > 1 ? PagedHtmlView.gutter : 0.0;
        final pageWidth =
            (constraints.maxWidth - 2 * padH - gutter * (columns - 1)) /
            columns;
        final pageHeight = math.max(1.0, constraints.maxHeight - 2 * padV);

        if (pageHeight != _pageHeight || pageWidth != _pageWidth) {
          _pageHeight = pageHeight;
          _pageWidth = pageWidth;
          _starts = const [];
          _heights = const [];
          _invalidate();
        }

        Widget pageAt(int slot) {
          final index = widget.page + slot;
          final measured = _starts.isNotEmpty;
          final beyondEnd = slot > 0 && measured && index >= _starts.length;
          final start = measured && index < _starts.length
              ? _starts[index]
              : index * pageHeight;
          final height = measured && index < _heights.length
              ? _heights[index]
              : pageHeight;
          return SizedBox(
            width: pageWidth,
            height: pageHeight,
            child: beyondEnd
                ? null
                : Align(
                    alignment: Alignment.topLeft,
                    child: ClipRect(
                      child: SizedBox(
                        width: pageWidth,
                        height: height,
                        child: OverflowBox(
                          alignment: Alignment.topLeft,
                          minWidth: pageWidth,
                          maxWidth: pageWidth,
                          minHeight: 0,
                          maxHeight: double.infinity,
                          child: Transform.translate(
                            offset: Offset(0, -start),
                            child: _content(
                              key: slot == 0 ? _contentKey : null,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
          );
        }

        return NotificationListener<SizeChangedLayoutNotification>(
          onNotification: (_) {
            _invalidate();
            return false;
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: padH,
              vertical: padV,
            ),
            child: Align(
              alignment: Alignment.topCenter,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (var i = 0; i < columns; i++) ...[
                    if (i > 0)
                      SizedBox(
                        width: gutter,
                        height: pageHeight,
                        child: Center(
                          child: VerticalDivider(
                            width: 1,
                            thickness: 1,
                            color:
                                widget.dividerColor ??
                                widget.textStyle.color?.withValues(alpha: 0.15),
                          ),
                        ),
                      ),
                    pageAt(i),
                  ],
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
