import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/services/product_search_service.dart';
import 'package:prezhome/services/store_comparison.dart';

SupermarketProduct _p(String store, String name, double price, String size) =>
    SupermarketProduct(
      code: '$store:$name$size',
      name: name,
      quantity: size,
      price: price,
    );

void main() {
  test(
    'la lista cuenta lo mismo que Comparar súpers en el súper de la lista',
    () {
      final items = <BasketItem>[
        (name: 'Coulant de chocolate', quantity: 4, unit: 'ud'),
        (name: 'Leche entera', quantity: 3, unit: 'l'),
        (name: 'Azafrán', quantity: 1, unit: 'ud'),
      ];
      final res = compareBaskets(items, {
        'mercadona': {
          0: [_p('mercadona', 'Coulant de chocolate', 2.5, '2 x 90 g')],
          1: [_p('mercadona', 'Leche entera', 0.95, '1 l')],
        },
        'dia': {
          0: [_p('dia', 'Coulant de chocolate', 2.2, '2 x 90 g')],
        },
      });
      final costs = storeLineCosts('mercadona', items, res);
      // 4 coulants = 2 cajas de 2; 3 L = 3 briks. El azafrán no está: fuera.
      expect(costs[storeCostKey('mercadona', items[0])], closeTo(5.0, 0.001));
      expect(costs[storeCostKey('mercadona', items[1])], closeTo(2.85, 0.001));
      expect(costs.containsKey(storeCostKey('mercadona', items[2])), isFalse);
      // Otro súper: solo lo suyo.
      expect(storeLineCosts('dia', items, res).length, 1);
      expect(storeLineCosts('lidl', items, res), isEmpty);
    },
  );
}
