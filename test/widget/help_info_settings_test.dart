import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:readlog/l10n/generated/app_localizations.dart';
import 'package:readlog/ui/features/settings/markdown_asset_screen.dart';
import 'package:readlog/ui/features/settings/settings_search_index.dart';
import 'package:readlog/ui/features/settings/suggestions_screen.dart';
import 'package:readlog/ui/features/settings/tips_screen.dart';

Widget _wrapWithLocale(Widget child) => MaterialApp(
  locale: const Locale('es'),
  localizationsDelegates: const [
    AppLocalizations.delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
  ],
  supportedLocales: AppLocalizations.supportedLocales,
  home: child,
);

void main() {
  testWidgets('TipsSettingsScreen renders tips and navigates on Go To', (
    tester,
  ) async {
    String? pushedRoute;
    final router = GoRouter(
      initialLocation: SettingsRoutes.tips,
      routes: [
        GoRoute(
          path: SettingsRoutes.tips,
          builder: (_, _) => const TipsSettingsScreen(),
        ),
        GoRoute(
          path: SettingsRoutes.shelf,
          builder: (_, _) {
            pushedRoute = SettingsRoutes.shelf;
            return const Scaffold(body: Text('Shelf destination'));
          },
        ),
      ],
    );

    await tester.pumpWidget(
      MaterialApp.router(
        locale: const Locale('es'),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        routerConfig: router,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Organiza tu estantería'), findsOneWidget);
    expect(find.text('Ir a'), findsWidgets);

    await tester.tap(find.text('Ir a').first);
    await tester.pumpAndSettle();

    expect(pushedRoute, SettingsRoutes.shelf);
  });

  testWidgets('SuggestionsSettingsScreen launches GitHub issues URL', (
    tester,
  ) async {
    Uri? launchedUri;
    await tester.pumpWidget(
      _wrapWithLocale(
        SuggestionsSettingsScreen(
          onLaunchUrl: (uri) async {
            launchedUri = uri;
            return true;
          },
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Abrir incidencias en GitHub'));
    await tester.pumpAndSettle();

    expect(launchedUri?.toString(), readlogIssuesUrl);
  });

  testWidgets('MarkdownAssetScreen renders headings, bold text and bullets', (
    tester,
  ) async {
    await tester.pumpWidget(
      _wrapWithLocale(
        MarkdownAssetScreen(
          title: 'Política de privacidad',
          assetPath: 'assets/legal/privacy.md',
          assetLoader: (_) async =>
              '# Título\n\n## Sección\n\n- **Dato:** valor local\n',
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Título'), findsOneWidget);
    expect(find.text('Sección'), findsOneWidget);
    expect(find.textContaining('Dato: valor local'), findsOneWidget);
  });
}
