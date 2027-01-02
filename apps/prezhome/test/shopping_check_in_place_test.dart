import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/l10n/app_localizations.dart';
import 'package:prezhome/services/local_store.dart';
import 'package:prezhome/services/offline_provider.dart';
import 'package:prezhome/services/offline_repository.dart';
import 'package:prezhome/shopping_list_screen.dart';
import 'package:prezhome/widgets/food_image.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class _Offline implements RemoteSender {
  @override
  Future<void> sendInsert(String t, Map<String, dynamic> p) async => throw 'x';
  @override
  Future<void> sendUpdate(String t, Map<String, dynamic> p, String id) async =>
      throw 'x';
  @override
  Future<void> sendDelete(String t, String id) async => throw 'x';
  @override
  Future<List<Map<String, dynamic>>> fetch(String t) async => throw 'x';
}

const names = [
  'Leche',
  'Huevos',
  'Pan',
  'Tomate',
  'Cebolla',
  'Pollo',
  'Arroz',
  'Yogur',
  'Manzana',
  'Plátano',
  'Queso',
  'Aceite',
  'Pasta',
  'Lechuga',
  'Zanahoria',
  'Patata',
  'Ajo',
  'Atún',
  'Café',
  'Galletas',
  'Mantequilla',
  'Jamón',
];

/// Marcar un producto ("al carro") daba cortes: la fila desaparecía de golpe
/// y la lista volvía a montar desde cero todas las de debajo, con sus fotos.
/// Ahora se tacha en su sitio y el resto de filas conserva su widget.
void main() {
  testWidgets('marcar tacha en su sitio sin remontar las demás filas', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({});
    await tester.runAsync(
      () => Supabase.initialize(url: 'http://127.0.0.1:9', publishableKey: 'k'),
    );
    final store = InMemoryLocalStore();
    final rows = [
      for (var i = 0; i < names.length; i++)
        {
          'id': 'id-$i',
          'home_id': kDefaultLocalHome,
          'name': names[i],
          'quantity': 1,
          'checked': false,
          'source': 'manual',
          'created_at': DateTime(2026, 1, 1, 0, i).toIso8601String(),
          'updated_at': DateTime(2026, 1, 1, 0, i).toIso8601String(),
        },
    ];
    await store.write(
      'cache:shopping_list_items:$kDefaultLocalHome',
      jsonEncode(rows),
    );
    OfflineProvider.instance.configureForTest(store: store, sender: _Offline());
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('es'),
        home: const Scaffold(body: ShoppingListScreen(embedded: true)),
      ),
    );
    await tester.pump(const Duration(seconds: 2));
    // Las filas acaban de entrar antes de medir dónde están.
    await tester.pump(const Duration(seconds: 1));

    Map<String, Element> photos() => {
      for (final e in find.byType(FoodImage).evaluate())
        (e.widget as FoodImage).name: e,
    };
    final before = photos();
    expect(before.length, greaterThan(2));
    final target = find.text('Cebolla');
    final yBefore = tester.getTopLeft(target).dy;

    await tester.tap(target);
    for (var i = 0; i < 30; i++) {
      await tester.pump(const Duration(milliseconds: 50));
    }

    // Sigue en el mismo sitio (no salta al carro ni se pliega).
    expect(tester.getTopLeft(find.text('Cebolla')).dy, yBefore);
    // Ninguna otra fila se ha vuelto a montar.
    final after = photos();
    for (final e in after.entries) {
      if (before[e.key] == null) continue;
      expect(identical(before[e.key], e.value), isTrue, reason: e.key);
    }
    // El carro de abajo aparece con lo marcado.
    expect(find.text('1 en el carro'), findsOneWidget);
    expect(find.text('Guardar en casa'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
  });
}
