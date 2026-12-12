import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/services/product_search_service.dart';
import 'package:prezhome/services/store_comparison.dart';
import 'package:prezhome/utils/catalan_catalog.dart';

SupermarketProduct _p(String name, {String? brand}) =>
    SupermarketProduct(code: 'x:$name', name: name, brand: brand, price: 1);

void main() {
  group('un ingrediente no es un plato ni un snack', () {
    test('arroz no es arroz con leche ni 3 delicias', () {
      expect(
        isProductFor('arroz', _p('Arroz con leche Milbona', brand: 'Milbona')),
        isFalse,
      );
      expect(
        isProductFor(
          'arroz',
          _p('Arroz 3 delicias Chef Select', brand: 'Chef Select'),
        ),
        isFalse,
      );
      expect(
        isProductFor(
          'arroz con leche',
          _p('Arroz con leche Milbona', brand: 'Milbona'),
        ),
        isTrue,
      );
    });
    test('patata no son patatas de bolsa', () {
      expect(
        isProductFor(
          'patata',
          _p('Patatas gourmet Snack Day', brand: 'Snack Day'),
        ),
        isFalse,
      );
      expect(
        isProductFor(
          'patata',
          _p('Patatas gajo Harvest Basket', brand: 'Harvest Basket'),
        ),
        isFalse,
      );
      expect(
        isProductFor(
          'patata',
          _p(
            'Patata para freír Qualité Suisse 2,5 kg',
            brand: 'Qualité Suisse',
          ),
        ),
        isTrue,
      );
    });
    test('cebolla no es chalota', () {
      expect(
        isProductFor(
          'cebolla',
          _p('Cebolla Echalotte Ryneczek Lidla 250 g', brand: 'Ryneczek Lidla'),
        ),
        isFalse,
      );
      expect(isProductFor('cebolla', _p('Cebolla malla 2kg 2 kg')), isTrue);
    });
    test('atún en aceite sigue valiendo', () {
      expect(
        isProductFor('atun', _p('Atún claro con aceite de oliva')),
        isTrue,
      );
    });
  });

  group('Bonpreu en catalán', () {
    test('la consulta se traduce', () {
      expect(catalanQuery('arroz redondo'), 'arros rodo');
      expect(catalanQuery('garbanzos cocidos'), 'cigrons cuits');
      expect(catalanQuery('salsa soja'), isNull);
    });
    test('el nombre se compara en castellano', () {
      expect(
        isProductFor(
          'arroz redondo',
          _p(spanishFromCatalan('NOMEN Arròs rodó'), brand: 'NOMEN'),
        ),
        isTrue,
      );
      expect(
        isProductFor(
          'garbanzos cocidos',
          _p(spanishFromCatalan('LUENGO Cigrons cuits'), brand: 'LUENGO'),
        ),
        isTrue,
      );
      expect(
        isProductFor(
          'laurel',
          _p(spanishFromCatalan('MONTSANT Llorer'), brand: 'MONTSANT'),
        ),
        isTrue,
      );
      expect(
        isProductFor(
          'arroz',
          _p(spanishFromCatalan("DANONE Arròs amb llet"), brand: 'DANONE'),
        ),
        isFalse,
      );
    });
    test('las líneas enseñan el nombre real', () {
      final items = <BasketItem>[
        (name: 'Arroz redondo', quantity: 1, unit: 'kg'),
      ];
      final res = compareBaskets(items, {
        'bonpreu': {
          0: [
            SupermarketProduct(
              code: 'bonpreu:1',
              name: spanishFromCatalan('NOMEN Arròs rodó'),
              brand: 'NOMEN',
              quantity: '1 kg',
              price: 1.89,
            ),
          ],
        },
      });
      final fixed = withShownNames(res, {'bonpreu:1': 'NOMEN Arròs rodó'});
      expect(fixed.ranked.first.lines[0]!.product.name, 'NOMEN Arròs rodó');
      expect(fixed.ranked.first.lines[0]!.checkoutCost, closeTo(1.89, 0.001));
    });
  });

  group('líneas repetidas', () {
    test('arroz y arroz redondo, garbanzos cocidos con y sin bote', () {
      final m = mergeBasketItems([
        (name: 'Arroz', quantity: 200, unit: 'g'),
        (name: 'Garbanzos cocidos', quantity: 400, unit: 'g'),
        (name: 'Arroz redondo', quantity: 300, unit: 'g'),
        (name: 'Garbanzos cocidos de bote', quantity: 1, unit: 'bote'),
        (name: 'Arroz basmati', quantity: 100, unit: 'g'),
      ]);
      expect(m.items.length, 3);
      expect(m.items[0].name, 'Arroz redondo');
      expect(m.items[0].quantity, 500);
      expect(m.groups[0], [0, 2]);
      expect(m.groups[1], [1, 3]);
      expect(m.items[2].name, 'Arroz basmati');
    });
  });
}
