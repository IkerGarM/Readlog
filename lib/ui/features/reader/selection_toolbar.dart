import 'package:flutter/material.dart';

import '../../../l10n/context_localizations.dart';
import '../../../l10n/generated/app_localizations.dart';

/// Acciones de la barra flotante que aparece al seleccionar texto en el
/// lector de ebooks.
enum EbookPopupAction {
  note('note', Icons.edit_note_rounded, Color(0xFF2E9E6B)),
  highlight('highlight', Icons.border_color_rounded, Color(0xFF6C7CFF)),
  translate('translate', Icons.translate_rounded, Color(0xFFF0626D)),
  copy('copy', Icons.content_copy_rounded, Color(0xFFFF9F1C)),
  searchBook('search_book', Icons.find_in_page_outlined, Color(0xFF7C6BE0)),
  dictionary('dictionary', Icons.book_rounded, Color(0xFF3B8EEA)),
  web('web', Icons.explore_rounded, Color(0xFF1FB5A8)),
  narrate('narrate', Icons.volume_up_rounded, Color(0xFFB06AD8)),
  readFrom('read_from', Icons.headphones_rounded, Color(0xFFF0626D)),
  askAi('ask_ai', Icons.auto_awesome_rounded, Color(0xFF1FB5A8));

  const EbookPopupAction(this.id, this.icon, this.color);

  final String id;
  final IconData icon;
  final Color color;

  /// Máximo de acciones activas a la vez.
  static const int maxEnabled = 11;

  static EbookPopupAction? fromId(String id) {
    for (final action in values) {
      if (action.id == id) return action;
    }
    return null;
  }

  String label(AppLocalizations l10n) => switch (this) {
    note => l10n.ebookActionNote,
    highlight => l10n.ebookActionHighlight,
    translate => l10n.ebookActionTranslate,
    copy => l10n.ebookActionCopy,
    searchBook => l10n.ebookActionSearchBook,
    dictionary => l10n.ebookActionDictionary,
    web => l10n.ebookActionWeb,
    narrate => l10n.ebookActionNarrate,
    readFrom => l10n.ebookActionReadFrom,
    askAi => l10n.ebookActionAskAi,
  };
}

/// Barra flotante: iconos de acción, rueda de ajustes y, si "Resaltar" está
/// activo, una fila de colores para resaltar la selección.
class EbookSelectionToolbar extends StatelessWidget {
  const EbookSelectionToolbar({
    super.key,
    required this.actions,
    required this.onAction,
    required this.onHighlight,
    required this.onCustomize,
  });

  final List<EbookPopupAction> actions;
  final ValueChanged<EbookPopupAction> onAction;
  final ValueChanged<int> onHighlight;
  final VoidCallback onCustomize;

  static const double width = 268;
  static const int _perRow = 5;
  static const List<int> highlightColors = [
    0xFFFFF176,
    0xFFA5D6A7,
    0xFF90CAF9,
    0xFFF48FB1,
    0xFFFFCC80,
  ];

  /// Alto aproximado para colocar la barra sin que se salga de la pantalla.
  static double estimatedHeight(int iconCount, bool hasHighlight) {
    final rows = (iconCount / _perRow).ceil();
    return 16 + rows * 48 + (hasHighlight ? 40 : 0);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final icons = [
      for (final a in actions)
        if (a != EbookPopupAction.highlight) a,
    ];
    final hasHighlight = actions.contains(EbookPopupAction.highlight);

    return Material(
      color: const Color(0xFF2B2F36),
      elevation: 8,
      borderRadius: BorderRadius.circular(14),
      child: SizedBox(
        width: width,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Wrap(
                children: [
                  for (final a in icons)
                    IconButton(
                      tooltip: a.label(l10n),
                      icon: Icon(a.icon, color: a.color),
                      onPressed: () => onAction(a),
                    ),
                  IconButton(
                    tooltip: l10n.ebookPopupCustomize,
                    icon: const Icon(Icons.settings_outlined),
                    color: Colors.white70,
                    onPressed: onCustomize,
                  ),
                ],
              ),
              if (hasHighlight)
                Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      for (final color in highlightColors)
                        Tooltip(
                          message: l10n.ebookActionHighlight,
                          child: InkWell(
                            customBorder: const CircleBorder(),
                            onTap: () => onHighlight(color),
                            child: Padding(
                              padding: const EdgeInsets.all(5),
                              child: CircleAvatar(
                                radius: 11,
                                backgroundColor: Color(color),
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Diálogo "Personalizar menú emergente": activar/desactivar y reordenar las
/// acciones. [onChanged] recibe las acciones activas, en orden, tras cada
/// cambio.
Future<void> showEbookPopupCustomizeDialog(
  BuildContext context, {
  required List<String> enabled,
  required ValueChanged<List<String>> onChanged,
}) {
  final order = <EbookPopupAction>[
    for (final id in enabled)
      if (EbookPopupAction.fromId(id) case final a?) a,
  ];
  for (final a in EbookPopupAction.values) {
    if (!order.contains(a)) order.add(a);
  }
  final active = <String>{
    for (final id in enabled)
      if (EbookPopupAction.fromId(id) != null) id,
  };

  return showDialog<void>(
    context: context,
    builder: (dialogContext) => StatefulBuilder(
      builder: (dialogContext, setState) {
        final l10n = dialogContext.l10n;
        void notify() => onChanged([
          for (final a in order)
            if (active.contains(a.id)) a.id,
        ]);

        return Dialog(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 440, maxHeight: 640),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 8, 0),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          l10n.ebookPopupCustomize,
                          style: Theme.of(dialogContext).textTheme.titleMedium,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close),
                        onPressed: () => Navigator.pop(dialogContext),
                      ),
                    ],
                  ),
                ),
                Flexible(
                  child: ReorderableListView.builder(
                    shrinkWrap: true,
                    buildDefaultDragHandles: false,
                    itemCount: order.length,
                    onReorderItem: (oldIndex, newIndex) {
                      setState(() {
                        final item = order.removeAt(oldIndex);
                        order.insert(newIndex, item);
                      });
                      notify();
                    },
                    itemBuilder: (context, i) {
                      final a = order[i];
                      return ListTile(
                        key: ValueKey(a.id),
                        leading: Icon(a.icon, color: a.color),
                        title: Text(a.label(l10n)),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Switch(
                              value: active.contains(a.id),
                              onChanged: (on) {
                                if (on &&
                                    active.length >=
                                        EbookPopupAction.maxEnabled) {
                                  return;
                                }
                                setState(() {
                                  if (on) {
                                    active.add(a.id);
                                  } else {
                                    active.remove(a.id);
                                  }
                                });
                                notify();
                              },
                            ),
                            ReorderableDragStartListener(
                              index: i,
                              child: const Padding(
                                padding: EdgeInsets.all(8),
                                child: Icon(Icons.drag_handle),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 14),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Text(
                          l10n.ebookPopupLimitHint(
                            EbookPopupAction.maxEnabled,
                          ),
                          style: Theme.of(dialogContext).textTheme.bodySmall,
                        ),
                      ),
                      Text(
                        l10n.ebookPopupDragHint,
                        style: Theme.of(dialogContext).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    ),
  );
}
