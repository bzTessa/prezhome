import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/models/ingredient.dart';
import 'package:prezhome/services/plan_shopping.dart';
import 'package:prezhome/utils/practical_quantity.dart';

Ingredient ing(String name, double? qty, String? unit) =>
    Ingredient(name: name, quantity: qty, unit: unit);

void main() {
  test('los huevos de casa cubren "Huevo" en singular', () {
    final needs = planShoppingNeeds(
      [ing('Huevo', 2, 'ud'), ing('Huevos', 3, 'unidades')],
      const [PantryStock(name: 'Huevos camperos', quantity: 12, unit: 'ud')],
    );
    expect(needs, isEmpty);
  });

  test('suma todas las filas del mismo producto', () {
    final needs = planShoppingNeeds(
      [ing('Leche', 2500, 'ml')],
      const [
        PantryStock(name: 'Leche', quantity: 1, unit: 'L'),
        PantryStock(name: 'Leche semidesnatada', quantity: 1, unit: 'L'),
      ],
    );
    expect(needs.single.quantity, closeTo(500, 1e-6));
  });

  test('tomates en piezas cubren gramos de la receta', () {
    final needs = planShoppingNeeds(
      [ing('Tomates', 300, 'g')],
      const [PantryStock(name: 'Tomate', quantity: 4, unit: 'ud')],
    );
    expect(needs, isEmpty);
  });

  test('el tomate frito no cuenta como tomate', () {
    final needs = planShoppingNeeds(
      [ing('Tomate', 2, 'ud')],
      const [PantryStock(name: 'Tomate frito', quantity: 1, unit: 'bote')],
    );
    expect(needs.single.quantity, 2);
  });

  test('una malla de ajos en casa cubre unos dientes', () {
    final needs = planShoppingNeeds(
      [ing('Ajo', 3, 'dientes'), ing('Diente de ajo', 2, 'ud')],
      const [PantryStock(name: 'Malla de ajos', quantity: 1, unit: 'ud')],
    );
    expect(needs, isEmpty);
  });

  test('sin ajo en casa se compra una malla', () {
    final lines = shoppingLines(
      planShoppingNeeds([ing('Ajo', 3, 'dientes')], const []),
    );
    expect(lines.single.name, 'Malla de ajos');
    expect(lines.single.qty, 1);
  });

  test('el atún en aceite se compra por latas, no como condimento', () {
    final lines = shoppingLines(
      planShoppingNeeds([ing('Atún en aceite', 3, 'lata')], const []),
    );
    expect(lines.single.qty, 3);
    expect(isCondiment('Yogur de vainilla'), isFalse);
    expect(isCondiment('Pollo al curry'), isFalse);
    expect(isCondiment('Hojas de laurel'), isTrue);
    expect(isCondiment('Extracto de vainilla'), isTrue);
  });

  test('singular y plural salen en una sola fila', () {
    final lines = shoppingLines(
      planShoppingNeeds([
        ing('Huevo', 2, 'ud'),
        ing('Huevos', 3, 'ud'),
      ], const []),
    );
    expect(lines.single.qty, 5);
  });

  test('una comida para 2 de una receta de 4 compra la mitad', () {
    final scaled = scaleIngredients([ing('Arroz', 400, 'g')], 2, 4);
    expect(scaled.single.quantity, 200);
    expect(
      scaleIngredients([ing('Arroz', 400, 'g')], null, 4).single.quantity,
      400,
    );
  });

  test('media unidad se redondea a una entera', () {
    expect(makePractical('Huevo', 1.5, 'ud').quantity, 2);
  });

  test('elige el envase que cuadra con lo que hace falta', () {
    expect(fittingPack([24, 6, 12], 12), 12);
    expect(fittingPack([24, 6, 12], 8), 12);
    expect(fittingPack([6, 12], 30), 12);
    expect(fittingPack([1000, 500], 400), 500);
    expect(fittingPack([12], null), isNull);
  });
}
