import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

/// En supabase/postgrest `.order('col')` ordena al REVÉS (descendente) si no
/// se dice nada. Por eso los pasillos de la compra y los ingredientes de las
/// recetas salían dados la vuelta. Toda llamada debe decir su dirección.
void main() {
  test('todas las .order() dicen si son ascendentes o no', () {
    final bare = RegExp(r"\.order\('[a-z_]+'\)");
    final offenders = <String>[];
    for (final f in Directory('lib').listSync(recursive: true)) {
      if (f is! File || !f.path.endsWith('.dart')) continue;
      final lines = f.readAsLinesSync();
      for (var i = 0; i < lines.length; i++) {
        final l = lines[i];
        // Búsqueda de productos: el orden solo sirve para que sea estable.
        if (bare.hasMatch(l) && !l.contains("order('product_id')")) {
          offenders.add('${f.path}:${i + 1}');
        }
      }
    }
    expect(offenders, isEmpty);
  });
}
