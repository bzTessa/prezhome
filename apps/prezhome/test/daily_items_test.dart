import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/models/daily_item.dart';
import 'package:prezhome/models/ingredient.dart';
import 'package:prezhome/models/inventory_item.dart';
import 'package:prezhome/services/daily_items.dart';

DailyItem _kefir({int? every = 1, DateTime? created}) => DailyItem(
  id: 'k',
  homeId: 'h',
  name: 'Kéfir',
  recipeId: every == null ? null : 'r',
  everyDays: every,
  batchQty: 1000,
  unit: 'ml',
  portionQty: 250,
  takers: const ['me', 'guest'],
  portionKcal: 150,
  createdAt: created ?? DateTime(2026, 12, 1),
);

InventoryItem _pantry(String name, double qty, String unit) => InventoryItem(
  id: name,
  homeId: 'h',
  name: name,
  category: 'Nevera',
  quantity: qty,
  unit: unit,
);

void main() {
  final today = DateTime(2026, 12, 7, 9);

  test('toca hacerlo según sus días desde la última tanda', () {
    expect(dailyDue(_kefir(), null, today), isTrue);
    expect(dailyDue(_kefir(), DateTime(2026, 12, 7), today), isFalse);
    expect(dailyDue(_kefir(), DateTime(2026, 12, 6), today), isTrue);
    expect(dailyDue(_kefir(every: 2), DateTime(2026, 12, 6), today), isFalse);
    expect(dailyDue(_kefir(every: null), null, today), isFalse);
  });

  test('días ya terminados: desde que se creó y como mucho 7', () {
    final days = dailyPastDays(_kefir(created: DateTime(2026, 12, 5)), today);
    expect(days, [DateTime(2026, 12, 5), DateTime(2026, 12, 6)]);
    expect(
      dailyPastDays(_kefir(created: DateTime(2026, 1, 1)), today).length,
      7,
    );
    expect(
      dailyPastDays(_kefir(created: DateTime(2026, 12, 7)), today),
      isEmpty,
    );
  });

  test('lo casero gasta su receta repartida entre sus días', () {
    final needs = dailyNeeds(_kefir(every: 2), [
      Ingredient(name: 'Leche entera', quantity: 1, unit: 'l'),
    ], days: 2);
    expect(needs.single.quantity, 1);
    final bought = dailyNeeds(_kefir(every: null), const [], days: 2);
    expect(bought.single.quantity, 1000); // 250 ml × 2 personas × 2 días
  });

  test('avisa de lo que no llega, no de lo que sobra', () {
    final needs = [
      Ingredient(name: 'Leche entera', quantity: 2, unit: 'l'),
      Ingredient(name: 'Sal', quantity: 1, unit: 'g'),
    ];
    expect(dailyShort(needs, [_pantry('Leche entera', 3, 'l')]), isEmpty);
    expect(dailyShort(needs, [_pantry('Leche entera', 1500, 'ml')]), [
      'Leche entera',
    ]);
    expect(dailyShort(needs, const []), ['Leche entera']);
  });

  test('no pide comprar lo que se reutiliza ni lo que va a cucharadas', () {
    final needs = [
      Ingredient(name: 'Leche entera', quantity: 2, unit: 'l'),
      Ingredient(name: 'Nódulos de kéfir', quantity: 4, unit: 'cucharadas'),
      Ingredient(name: 'Granos de kéfir', quantity: 20, unit: 'g'),
    ];
    expect(
      dailyShort(needs, [_pantry('Leche entera', 1, 'ud')], making: 'Kéfir'),
      ['Leche entera'],
    );
  });

  test('diario: una toma al día de quien lo toma, pasada su hora', () {
    final since = DateTime(2026, 12, 6, 12);
    final rows = DailyItems.diaryDue([_kefir()], 'me', since, today);
    // Ayer el desayuno ya había pasado a las 12; hoy a las 9 ya pasó.
    expect(rows.map((r) => r.logDate.day), [7]);
    expect(rows.single.calories, 150);
    expect(DailyItems.diaryDue([_kefir()], 'otro', since, today), isEmpty);
  });
}
