import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/models/shopping_list_item.dart';
import 'package:prezhome/services/count_prefs.dart';
import 'package:prezhome/services/pantry_usage.dart';
import 'package:prezhome/services/plan_shopping.dart';
import 'package:prezhome/services/price_memory.dart';
import 'package:prezhome/services/product_search_service.dart';
import 'package:prezhome/utils/shopping_display.dart';

SupermarketProduct _p(String name, [String? size]) =>
    SupermarketProduct(code: name, name: name, quantity: size);

void main() {
  group('packUnitCount', () {
    test('lee las unidades de los formatos reales de los súper', () {
      expect(packUnitCount('12 ud'), 12);
      expect(packUnitCount('6 u.'), 6);
      expect(packUnitCount('Huevos camperos Alipende 12 unidades'), 12);
      expect(packUnitCount('Huevos ecológicos Alipende 6u "clase m-l"'), 6);
      expect(packUnitCount('Huevos L Grandes 1/2 Docena 0,5 Dc'), 6);
      expect(packUnitCount('Huevos L Grandes Docena 1 Dc'), 12);
      expect(packUnitCount('Huevos camperos 1/2 docena'), 6);
      expect(packUnitCount('Huevos euskolabel decena'), 10);
      expect(packUnitCount('Coulant de chocolate Deluxe 2x90 g'), 2);
      expect(packUnitCount('Coulant de Chocolate 2 x 90 Gr'), 2);
      expect(packUnitCount('Coulant de chocolate 2 u. 160 g'), 2);
      expect(packUnitCount('Yogur natural Danone pack 4'), 4);
      expect(packUnitCount('Coulant de chocolate Hacendado'), isNull);
      expect(packUnitCount('0.18 kg'), isNull);
      expect(packUnitCount(null), isNull);
    });
  });

  group('unitsPerCatalogPack', () {
    test('cajas de huevos y coulants; una sola unidad no es caja', () {
      expect(unitsPerCatalogPack(_p('Huevos grandes L', '12 ud')), 12);
      expect(
        unitsPerCatalogPack(_p('Coulant de chocolate 2 u. 160 g', '160 g')),
        2,
      );
      expect(unitsPerCatalogPack(_p('Aguacate', '1 ud')), isNull);
      expect(unitsPerCatalogPack(_p('Huevos Paquete', 'Paquete')), isNull);
      expect(unitsPerCatalogPack(null), isNull);
    });
  });

  group('compra en cajas de unidades', () {
    test('2 huevos con cajas de 6: se compra 1 caja y entran 6', () {
      expect(shoppingPacks(2, 'unidades', 6), 1);
      expect(shoppingQtyLabel(2, 'unidades', packSize: 6), '1 × 6 ud');
      final item = ShoppingListItem(
        homeId: 'h',
        name: 'Huevos',
        quantity: 2,
        unit: 'unidades',
        packSize: 6,
      );
      expect(item.boughtQuantity, 6);
    });

    test('14 huevos con docenas: 2 cajas, y + / − van de caja en caja', () {
      expect(shoppingQtyLabel(14, 'ud', packSize: 12), '2 × 12 ud');
      expect(shoppingQtyNext(14, 'ud', up: true, packSize: 12), 36);
      expect(shoppingQtyNext(14, 'ud', up: false, packSize: 12), 12);
      expect(shoppingQtyNext(12, 'ud', up: false, packSize: 12), isNull);
    });

    test('sin caja conocida sigue contando de uno en uno', () {
      expect(shoppingPacks(2, 'unidades', null), isNull);
      expect(shoppingQtyLabel(2, 'unidades'), '2 ud');
      // Las cajas solo valen en unidades: "dientes" no.
      expect(shoppingPacks(2, 'dientes', 6), isNull);
    });

    test('la despensa suma las unidades de la caja y la receta resta', () {
      final bought = ShoppingListItem(
        homeId: 'h',
        name: 'Huevos',
        quantity: 2,
        unit: 'unidades',
        packSize: 12,
      ).boughtQuantity!;
      final merged = mergePantryQuantity(0, 'unidades', bought, 'unidades');
      expect(merged, (quantity: 12.0, unit: 'unidades'));
    });

    test('el precio de la caja se multiplica por cajas, no por huevos', () {
      final prices = {
        'huevos': ProductPrice(
          nameNormalized: 'huevos',
          lastUnitPrice: 3.05,
          avgUnitPrice: 3.05,
          samples: 2,
        ),
      };
      final est = PriceMemory.estimateCost(
        [(name: 'Huevos', quantity: 24, unit: 'unidades')],
        prices,
        boxesOf: (n) => n == 'Huevos' ? 2 : null,
      );
      expect(est.total, closeTo(6.10, 1e-9));
    });
  });

  group('envase propio en unidades', () {
    tearDown(() => CountPrefs.customPacks = const {});

    test('"2 ud" de coulant no se toma como peso', () {
      CountPrefs.customPacks = {
        CountPrefs.key('Coulant'): (size: 2, unit: CountPrefs.unitPack),
        CountPrefs.key('Garbanzos'): (size: 570, unit: 'g'),
      };
      expect(CountPrefs.customUnitPackOf('Coulant'), 2);
      expect(CountPrefs.customPackOf('Coulant'), isNull);
      expect(CountPrefs.customPackOf('Garbanzos'), (size: 570.0, unit: 'g'));
      expect(CountPrefs.customUnitPackOf('Garbanzos'), isNull);
    });
  });
}
