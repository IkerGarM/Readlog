import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('app_es.arb no tiene claves duplicadas', () {
    final lines = File('lib/l10n/app_es.arb').readAsLinesSync();
    final key = RegExp(r'^  "([^"]+)":');
    final seen = <String>{};
    final duplicated = <String>[];
    for (final line in lines) {
      final match = key.firstMatch(line);
      if (match == null) continue;
      if (!seen.add(match.group(1)!)) duplicated.add(match.group(1)!);
    }
    expect(duplicated, isEmpty);
  });

  test('app_en.arb tiene exactamente las mismas claves que app_es.arb', () {
    Set<String> keysOf(String path) {
      final text = File(path).readAsStringSync();
      final decoded = jsonDecode(text) as Map<String, dynamic>;
      return decoded.keys
          .where((k) => !k.startsWith('@'))
          .toSet();
    }

    final es = keysOf('lib/l10n/app_es.arb');
    final en = keysOf('lib/l10n/app_en.arb');
    expect(en, es, reason: 'las claves de app_en.arb deben coincidir con app_es.arb');
  });
}
