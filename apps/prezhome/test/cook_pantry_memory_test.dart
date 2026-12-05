import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/models/inventory_item.dart';
import 'package:prezhome/services/cook_pantry_memory.dart';
import 'package:prezhome/services/count_prefs.dart';
import 'package:prezhome/services/home_supermarkets.dart';
import 'package:prezhome/services/pantry_usage.dart';

InventoryItem _item(String id, String name, double qty, String unit) =>
    InventoryItem(
      id: id,
      homeId: 'h',
      name: name,
      category: 'Despensa',
      quantity: qty,
      unit: unit,
    );

void main() {
  final huevos = _item('1', 'Huevos', 12, 'unidades');
  final cebolla = _item('2', 'Cebolla', 3, 'unidades');
  final nata = _item('3', 'Nata para cocinar', 400, 'ml');
  final pantry = [huevos, cebolla, nata];

  group('lo que se aprende al cocinar', () {
    test('sin nada aprendido, la lista es la de la receta', () {
      final auto = [PantryUse(huevos, 2), PantryUse(cebolla, 1)];
      final rows = applyCookPrefs(auto, const {}, pantry);
      expect(rows.map((r) => (r.use.used, r.on)), [(2.0, true), (1.0, true)]);
    });

    test('lo corregido se recuerda y escala con las raciones', () {
      final auto = [PantryUse(huevos, 2), PantryUse(cebolla, 1)];
      // La receta dice 2 huevos, pero la usuaria gasta 3 y no la cebolla.
      final edited = [
        CookPantryRow(auto[0]).copyWith(used: 3),
        CookPantryRow(auto[1]).copyWith(on: false),
      ];
      final changes = cookPrefChanges(auto, edited);
      expect(
        changes[cookPantryKey('Huevos')],
        const CookPantryPref(perServing: 3, unit: 'unidades'),
      );
      expect(changes[cookPantryKey('Cebolla')]!.skip, isTrue);

      final prefs = {for (final e in changes.entries) e.key: e.value!};
      // La próxima vez, cocinando el doble.
      final next = applyCookPrefs(
        [PantryUse(huevos, 4), PantryUse(cebolla, 2)],
        prefs,
        pantry,
        factor: 2,
      );
      expect(next[0].use.used, 6);
      expect(next[0].on, isTrue);
      expect(next[1].on, isFalse);
    });

    test('nunca gasta más de lo que hay', () {
      final prefs = {
        cookPantryKey('Huevos'): const CookPantryPref(
          perServing: 10,
          unit: 'unidades',
        ),
      };
      final rows = applyCookPrefs(
        [PantryUse(huevos, 2)],
        prefs,
        pantry,
        factor: 2,
      );
      expect(rows.single.use.used, 12);
    });

    test('lo añadido a mano vuelve a salir si está en la despensa', () {
      final auto = [PantryUse(huevos, 2)];
      final edited = [
        CookPantryRow(auto[0]),
        CookPantryRow(PantryUse(nata, 200), added: true),
      ];
      final changes = cookPrefChanges(auto, edited);
      // Lo que quedó igual que la receta no se guarda.
      expect(changes[cookPantryKey('Huevos')], isNull);
      final nataPref = changes[cookPantryKey('Nata para cocinar')]!;
      expect(nataPref, const CookPantryPref(perServing: 200, unit: 'ml'));

      final rows = applyCookPrefs(
        [PantryUse(huevos, 2)],
        {cookPantryKey('Nata para cocinar'): nataPref},
        pantry,
      );
      expect(rows.length, 2);
      expect(rows.last.added, isTrue);
      expect(rows.last.use.item.id, '3');
      expect(rows.last.use.used, 200);
    });

    test('lo añadido que ya no está en la despensa no aparece', () {
      final rows = applyCookPrefs(const [], {
        cookPantryKey('Queso rallado'): const CookPantryPref(
          perServing: 50,
          unit: 'g',
        ),
      }, pantry);
      expect(rows, isEmpty);
    });

    test('quitar algo añadido a mano solo lo olvida', () {
      final changes = cookPrefChanges(const [], [
        CookPantryRow(PantryUse(nata, 200), added: true, on: false),
      ]);
      expect(changes.containsKey(cookPantryKey('Nata para cocinar')), isTrue);
      expect(changes[cookPantryKey('Nata para cocinar')], isNull);
    });
  });

  group('cookUsedNext', () {
    test('pasos redondos según la unidad', () {
      expect(cookUsedNext(2, 'unidades', up: true), 3);
      expect(cookUsedNext(1, 'unidades', up: false), 0);
      expect(cookUsedNext(0.5, 'bote', up: true), 1);
      expect(cookUsedNext(180, 'g', up: true), 200);
      expect(cookUsedNext(180, 'g', up: false), 150);
      expect(cookUsedNext(500, 'ml', up: true), 600);
      expect(cookUsedNext(500, 'ml', up: false), 450);
      expect(cookUsedNext(0.25, 'kg', up: true), 0.3);
      expect(cookUsedNext(0, 'g', up: true), 50);
    });
  });

  group('envases por súper', () {
    tearDown(() {
      CountPrefs.customPacks = const {};
      CountPrefs.storePacks = const {};
      HomeSupermarkets.lastKeys = const [];
    });

    test('el del súper de la lista manda sobre el general', () {
      CountPrefs.customPacks = {
        CountPrefs.key('Huevos'): (size: 12, unit: CountPrefs.unitPack),
      };
      CountPrefs.storePacks = {
        'mercadona': {
          CountPrefs.key('Huevos'): (size: 10, unit: CountPrefs.unitPack),
        },
      };
      expect(CountPrefs.customUnitPackOf('Huevos', store: 'mercadona'), 10);
      expect(CountPrefs.customUnitPackOf('Huevos', store: 'lidl'), 12);
      expect(CountPrefs.customUnitPackOf('Huevos'), 12);
    });

    test('sin súper, usa el de los súper de casa por orden', () {
      HomeSupermarkets.lastKeys = const ['lidl', 'mercadona'];
      CountPrefs.storePacks = {
        'mercadona': {CountPrefs.key('Garbanzos'): (size: 570, unit: 'g')},
        'lidl': {CountPrefs.key('Garbanzos'): (size: 400, unit: 'g')},
      };
      expect(CountPrefs.customPackOf('Garbanzos'), (size: 400.0, unit: 'g'));
      // En un súper sin envase propio ni general, manda su catálogo.
      expect(CountPrefs.customPackOf('Garbanzos', store: 'consum'), isNull);
    });
  });
}
