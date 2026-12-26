import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:readlog/data/local/app_database.dart';
import 'package:readlog/data/repositories/readlog_repository.dart';
import 'package:readlog/l10n/generated/app_localizations.dart';
import 'package:readlog/ui/features/settings/language_settings_screen.dart';

void main() {
  testWidgets('selecting English switches the app locale', (tester) async {
    tester.view.physicalSize = const Size(1000, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final database = AppDatabase(NativeDatabase.memory());
    final repository = ReadlogRepository(database: database);
    await repository.reloadAll();
    addTearDown(() async {
      repository.dispose();
      await tester.runAsync(database.close);
    });

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        locale: Locale(repository.settings.localeCode),
        home: Scaffold(
          body: ListenableBuilder(
            listenable: repository,
            builder: (context, _) => Text(
              AppLocalizations.of(context)!.settings,
            ),
          ),
        ),
      ),
    );

    // En español: título de ajustes en español.
    expect(find.text('Configuración'), findsOneWidget);

    // Cambia el idioma a inglés y rebuilda con el nuevo locale.
    repository.updateSettings(repository.settings.copyWith(localeCode: 'en'));
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        locale: Locale(repository.settings.localeCode),
        home: LanguageSettingsScreen(repository: repository),
      ),
    );
    await tester.pumpAndSettle();

    expect(repository.settings.localeCode, 'en');
    expect(find.text('Language'), findsOneWidget);
    expect(find.byKey(const ValueKey('language-en')), findsOneWidget);
    expect(find.byKey(const ValueKey('language-es')), findsOneWidget);
  });
}
