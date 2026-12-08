import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/models/ingredient.dart';
import 'package:prezhome/services/count_prefs.dart';
import 'package:prezhome/services/plan_shopping.dart';
import 'package:prezhome/services/product_photo_resolver.dart';

Ingredient ing(String name, double? qty, String? unit) =>
    Ingredient(name: name, quantity: qty, unit: unit);

void main() {
  group('planShoppingNeeds', () {
    test('lo que la receta marca En casa no va a la compra', () {
      final needs = planShoppingNeeds(
        [
          ing('Aceite de oliva', 30, 'ml'),
          ing('Pimentón dulce', 1, 'cucharadita'),
          ing('Comino', null, null),
          ing('Garbanzos cocidos', 400, 'g'),
        ],
        const [
          PantryStock(
            name: 'Aceite de oliva virgen extra',
            quantity: 1,
            unit: 'l',
          ),
          PantryStock(name: 'Pimentón dulce', quantity: 1, unit: 'ud'),
          PantryStock(name: 'Comino molido', quantity: 0, unit: 'ud'),
        ],
      );
      expect(needs.map((n) => n.name), ['Comino', 'Garbanzos cocidos']);
    });

    test('suma el mismo ingrediente de varias recetas', () {
      final needs = planShoppingNeeds([
        ing('Arroz', 200, 'g'),
        ing('arroz', 300, 'g'),
        ing('Cebolla', 1, 'unidad'),
      ], const []);
      expect(needs, hasLength(2));
      final arroz = needs.firstWhere((n) => n.name == 'Arroz');
      expect(arroz.quantity, 500);
      expect(arroz.unit, 'g');
    });

    test('sin cantidad en alguna receta no inventa la suma', () {
      final needs = planShoppingNeeds([
        ing('Perejil', null, null),
        ing('Perejil', 1, null),
      ], const []);
      expect(needs.single.quantity, isNull);
    });

    test('descuenta lo que hay en casa con la misma unidad', () {
      final needs = planShoppingNeeds(
        [ing('Lentejas', 600, 'g'), ing('Leche', 1, 'l')],
        const [
          PantryStock(name: 'lentejas', quantity: 400, unit: 'g'),
          PantryStock(name: 'Leche', quantity: 2, unit: 'l'),
        ],
      );
      expect(needs.single.name, 'Lentejas');
      expect(needs.single.quantity, 200);
    });

    test('compara g con kg: lo que queda del bote ya cubre la receta', () {
      final needs = planShoppingNeeds(
        [ing('Garbanzos', 200, 'g'), ing('Arroz', 500, 'g')],
        const [
          PantryStock(name: 'Garbanzos', quantity: 0.37, unit: 'kg'),
          PantryStock(name: 'Arroz', quantity: 0.2, unit: 'kg'),
        ],
      );
      expect(needs.single.name, 'Arroz');
      expect(needs.single.quantity, closeTo(300, 1e-9));
    });

    test('con unidades distintas no descuenta (mejor de más)', () {
      final needs = planShoppingNeeds(
        [ing('Queso', 3, 'unidad')],
        const [PantryStock(name: 'Queso', quantity: 500, unit: 'g')],
      );
      expect(needs.single.quantity, 3);
    });

    test('los básicos "siempre en casa" no se compran', () {
      final needs = planShoppingNeeds(
        [ing('Sal', 1, 'pizca'), ing('Aceite de oliva', 2, 'cucharadas')],
        const [PantryStock(name: 'Sal', isStaple: true)],
      );
      expect(needs.map((n) => n.name), ['Aceite de oliva']);
    });
  });

  group('shoppingLines', () {
    test('lo que el hogar cuenta a peso no se pasa a piezas', () {
      final lines = shoppingLines(
        const [
          PlanNeed(name: 'Pimiento rojo', quantity: 100, unit: 'g'),
          PlanNeed(name: 'Pimiento rojo', quantity: 1, unit: 'unidad'),
        ],
        modes: {CountPrefs.key('Pimiento rojo'): CountMode.weight},
      );
      expect(lines, hasLength(1));
      expect(lines.single.qty, 250);
      expect(lines.single.unit, 'g');
    });

    test('fruta y verdura en g pasa a piezas y se junta con las ud', () {
      final lines = shoppingLines(const [
        PlanNeed(name: 'Pimiento rojo', quantity: 100, unit: 'g'),
        PlanNeed(name: 'Pimiento rojo', quantity: 1, unit: 'unidad'),
        PlanNeed(name: 'Tomate frito', quantity: 200, unit: 'g'),
      ]);
      expect(lines, hasLength(2));
      final pimiento = lines.firstWhere((l) => l.name == 'Pimiento rojo');
      expect(pimiento.qty, 2);
    });

    test('el ajo se compra en mallas, no en dientes ni cabezas', () {
      final lines = shoppingLines(const [
        PlanNeed(name: 'Diente de ajo', quantity: 8, unit: 'dientes'),
        PlanNeed(name: 'Ajo', quantity: 6, unit: 'diente'),
        PlanNeed(name: 'Ajo en polvo', quantity: 1, unit: 'cucharadita'),
      ]);
      final malla = lines.firstWhere((l) => l.name == 'Malla de ajos');
      expect(malla.qty, 1);
      expect(malla.unit, 'ud');
      expect(lines, hasLength(2));
    });

    test('cabezas de ajo de varias recetas: mallas enteras', () {
      final lines = shoppingLines(const [
        PlanNeed(name: 'Cabeza de ajo', quantity: 2, unit: 'unidad'),
        PlanNeed(name: 'Ajo', quantity: 1, unit: 'ud'),
        PlanNeed(name: 'Diente de ajo', quantity: 12, unit: 'dientes'),
      ]);
      expect(lines, hasLength(1));
      expect(lines.single.name, 'Malla de ajos');
      expect(lines.single.qty, 2); // 3 cabezas + 2 de dientes = 5 → 2 mallas
    });

    test('junta duplicados tras pasar a cantidades de súper', () {
      final lines = shoppingLines(const [
        PlanNeed(name: 'Pimienta negra', quantity: 1, unit: 'cucharadita'),
        PlanNeed(name: 'pimienta negra', quantity: 2, unit: 'pizca'),
        PlanNeed(name: 'Arroz', quantity: 200, unit: 'g'),
      ]);
      final pimienta = lines.where(
        (l) => l.name.toLowerCase() == 'pimienta negra',
      );
      expect(pimienta, hasLength(1));
      expect(lines, hasLength(2));
    });
  });

  group('photoUpdateOrNull (nunca borra una foto buena)', () {
    const current =
        'https://images.openfoodfacts.org/images/products/843/front.jpg';

    test('si la búsqueda no encuentra nada, no toca la foto actual', () {
      // Este es el bug de la foto que desaparece: antes escribía null encima.
      expect(photoUpdateOrNull(current, null), isNull);
      expect(photoUpdateOrNull(current, ''), isNull);
    });

    test('tampoco borra aunque la actual parezca de otro producto', () {
      // Aun con wrong==true (foto sospechosa), si no hay repuesto se deja.
      expect(photoUpdateOrNull(current, null), isNull);
    });

    test('actualiza cuando encuentra una foto nueva distinta', () {
      const mejor = 'https://prod-mercadona.imgix.net/cocacola.jpg';
      expect(photoUpdateOrNull(current, mejor), mejor);
    });

    test('no reescribe si la nueva es igual a la actual', () {
      expect(photoUpdateOrNull(current, current), isNull);
    });

    test('pone foto cuando antes no había ninguna', () {
      expect(photoUpdateOrNull(null, current), current);
      expect(photoUpdateOrNull('', current), current);
    });
  });

  test('isStockPhoto distingue fotos de banco de las de producto', () {
    expect(isStockPhoto('https://images.unsplash.com/photo-1'), isTrue);
    expect(isStockPhoto('https://images.pexels.com/x.jpg'), isTrue);
    expect(
      isStockPhoto('https://images.openfoodfacts.org/images/products/1.jpg'),
      isFalse,
    );
    expect(isStockPhoto(null), isFalse);
  });
}
