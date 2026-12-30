import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../l10n/context_localizations.dart';
import 'settings_common.dart';
import 'settings_search_index.dart';

class TipsSettingsScreen extends StatelessWidget {
  const TipsSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final tips = [
      (
        icon: Icons.collections_bookmark_outlined,
        title: l10n.tipShelfTitle,
        body: l10n.tipShelfBody,
        route: SettingsRoutes.shelf,
      ),
      (
        icon: Icons.menu_book_outlined,
        title: l10n.tipEbooksTitle,
        body: l10n.tipEbooksBody,
        route: SettingsRoutes.bookSources,
      ),
      (
        icon: Icons.cloud_outlined,
        title: l10n.tipSyncTitle,
        body: l10n.tipSyncBody,
        route: SettingsRoutes.sync,
      ),
      (
        icon: Icons.swap_vert_rounded,
        title: l10n.tipBackupTitle,
        body: l10n.tipBackupBody,
        route: SettingsRoutes.importExport,
      ),
      (
        icon: Icons.notifications_outlined,
        title: l10n.tipRemindersTitle,
        body: l10n.tipRemindersBody,
        route: SettingsRoutes.notifications,
      ),
    ];

    return SettingsPage(
      title: l10n.settingsTips,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Text(
            l10n.tipsIntro,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ),
        for (final tip in tips)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(tip.icon),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          tip.title,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    tip.body,
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      onPressed: () => context.push(tip.route),
                      icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                      label: Text(l10n.helpGoTo),
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
