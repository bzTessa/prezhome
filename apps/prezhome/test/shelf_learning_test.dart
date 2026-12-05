import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/models/inventory_item.dart';
import 'package:prezhome/services/shelf_life.dart';
import 'package:prezhome/services/shelf_life_memory.dart';

InventoryItem _item(
  String name,
  String zone, {
  DateTime? expires,
  String kind = 'ingredient',
}) => InventoryItem(
  id: '1',
  homeId: 'h',
  name: name,
  category: zone,
  quantity: 1,
  unit: 'unidades',
  expirationDate: expires,
  kind: kind,
);

void main() {
  tearDown(() {
    ShelfLife.learned = const {};
    ShelfLife.learnedZones = const {};
  });

  group('días de vida aprendidos', () {
    test('al editar, cuenta desde el día en que entró en casa', () {
      final days = learnedShelfDays(
        picked: DateTime(2026, 12, 20),
        previous: DateTime(2026, 12, 8),
        estimatedDays: 7,
        added: DateTime(2026, 12, 1),
        today: DateTime(2026, 12, 5),
      );
      expect(days, 19);
    });

    test('sin fecha de entrada, como antes', () {
      final days = learnedShelfDays(
        picked: DateTime(2026, 12, 20),
        previous: DateTime(2026, 12, 8),
        estimatedDays: 7,
        today: DateTime(2026, 12, 5),
      );
      expect(days, 19);
      expect(
        learnedShelfDays(
          picked: DateTime(2026, 12, 9),
          today: DateTime(2026, 12, 5),
        ),
        4,
      );
    });
  });

  group('sitio aprendido', () {
    test('lo movido a mano manda sobre la regla', () {
      expect(ShelfLife.suggestLocation('Pan de molde'), isNot('Congelador'));
      ShelfLife.learnedZones = {
        ShelfLife.normalizedName('Pan de molde'): 'Congelador',
      };
      expect(ShelfLife.suggestLocation('Pan de molde'), 'Congelador');
      expect(
        ShelfLife.pantryZoneFor(name: 'Pan de molde', category: 'Panadería'),
        'Congelador',
      );
      // Si la fila ya dice su zona, se respeta.
      expect(
        ShelfLife.pantryZoneFor(name: 'Pan de molde', category: 'Despensa'),
        'Despensa',
      );
    });
  });

  group('fechas al cambiar de sitio', () {
    final today = DateTime(2026, 12, 5);

    test('al congelador: se congela hoy y dura lo del congelador', () {
      final c = zoneMoveDates(
        _item('Helado de vainilla', 'Nevera', expires: DateTime(2026, 12, 9)),
        'Congelador',
        today: today,
      );
      expect(c['frozen_on'], '2026-12-05');
      expect(c['expiration_date'], isNull);
      expect(c.containsKey('expiration_date'), isTrue);
      final best = DateTime.parse(c['best_before'] as String);
      expect(best.isAfter(DateTime(2027, 1, 1)), isTrue);
    });

    test('fuera del congelador: cuenta desde hoy en su nuevo sitio', () {
      final c = zoneMoveDates(
        _item('Pechuga de pollo', 'Congelador'),
        'Nevera',
        today: today,
      );
      final exp = DateTime.parse(c['expiration_date'] as String);
      expect(exp.isAfter(today), isTrue);
      expect(exp.isBefore(DateTime(2026, 12, 15)), isTrue);
      expect(c['frozen_on'], isNull);
    });

    test('de la despensa a la nevera se queda la fecha más cercana', () {
      final far = zoneMoveDates(
        _item('Nata para cocinar', 'Despensa', expires: DateTime(2027, 5, 1)),
        'Nevera',
        today: today,
      );
      expect(
        DateTime.parse(
          far['expiration_date'] as String,
        ).isBefore(DateTime(2027, 5, 1)),
        isTrue,
      );
      final near = zoneMoveDates(
        _item('Nata para cocinar', 'Despensa', expires: DateTime(2026, 12, 6)),
        'Nevera',
        today: today,
      );
      expect(near, isEmpty);
    });

    test('los tápers y platos no cambian', () {
      expect(
        zoneMoveDates(
          _item('Lentejas', 'Nevera', kind: 'dish'),
          'Congelador',
          today: today,
        ),
        isEmpty,
      );
    });
  });
}
