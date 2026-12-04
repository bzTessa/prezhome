import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/scan_ticket_screen.dart';
import 'package:prezhome/services/barcode_memory.dart';
import 'package:prezhome/services/price_memory.dart';
import 'package:prezhome/services/product_search_service.dart';
import 'package:prezhome/utils/practical_quantity.dart';
import 'package:prezhome/widgets/product_search_sheet.dart';

void main() {
  group('precio repartido por el envase elegido', () {
    final prices = {
      PriceMemory.keyFor('Tomate'): const ProductPrice(
        nameNormalized: 'tomate',
        lastUnitPrice: 1.99,
        avgUnitPrice: 1.99,
      ),
    };
    ({double size, String unit})? mesh(String _) => (size: 1000, unit: 'g');

    double cost(double qty, String unit) => PriceMemory.estimateCost(
      [(name: 'Tomate', quantity: qty, unit: unit)],
      prices,
      packOf: mesh,
    ).total;

    test('2 tomates no son 2 mallas de 1 kg', () {
      expect(cost(2, 'ud'), closeTo(0.48, 0.01));
    });

    test('piezas, gramos y la malla entera cuadran entre sí', () {
      expect(cost(240, 'g'), closeTo(cost(2, 'ud'), 0.001));
      expect(cost(1000, 'g'), closeTo(1.99, 0.001));
      expect(cost(1, 'kg'), closeTo(1.99, 0.001));
    });

    test('sin envase se mantiene el cálculo de antes', () {
      final est = PriceMemory.estimateCost([
        (name: 'Tomate', quantity: 2, unit: 'ud'),
      ], prices);
      expect(est.total, greaterThan(1.9));
    });
  });

  group('pieceGrams', () {
    test('ajos, patatas y lechuga se pueden contar en piezas', () {
      expect(pieceGrams('Cabeza de ajo'), isNotNull);
      expect(pieceGrams('Malla de ajos'), isNotNull);
      expect(pieceGrams('Patata'), isNotNull);
      expect(pieceGrams('Lechuga'), isNotNull);
    });

    test('lo procesado no', () {
      expect(pieceGrams('Ajo en polvo'), isNull);
      expect(pieceGrams('Ajo picado'), isNull);
      expect(pieceGrams('Coulant de chocolate'), isNull);
    });

    test('recountLine pasa la cabeza de ajo a gramos y vuelve', () {
      final g = recountLine('Cabeza de ajo', 2, 'ud', toPieces: false);
      expect(g, (quantity: 100.0, unit: 'g'));
      final back = recountLine('Cabeza de ajo', 100, 'g', toPieces: true);
      expect(back, (quantity: 2.0, unit: 'ud'));
    });
  });

  group('filtro de súper en el buscador', () {
    const lidl = SupermarketProduct(
      code: 'lidl:1',
      name: 'Tomate canario malla 1 kg',
    );
    const bonarea = SupermarketProduct(
      code: 'bonarea:1',
      name: 'Tomate cherry 250 g',
    );

    test('con Lidl elegido solo salen los de Lidl si los tiene', () {
      final r = onlyStore(
        'Tomate',
        const ProductSearchResult([lidl, bonarea]),
        'lidl',
      );
      expect(r.products, [lidl]);
      expect(r.filteredByStore, isTrue);
    });

    test('si Lidl no lo tiene se deja todo', () {
      const base = ProductSearchResult([bonarea]);
      expect(onlyStore('Tomate', base, 'lidl'), same(base));
    });

    test('con "Todas" no se filtra', () {
      const base = ProductSearchResult([lidl, bonarea]);
      expect(onlyStore('Tomate', base, null), same(base));
    });
  });

  test('variantes del código de barras (UPC-A / EAN-13, ceros)', () {
    expect(eanVariants('012345678905'), contains('0012345678905'));
    expect(eanVariants('012345678905'), contains('12345678905'));
    expect(eanVariants('8410000000001'), contains('8410000000001'));
    expect(BarcodeMemory.keyFor('0012345678905'), 'ean:12345678905');
  });

  test('unidades por paquete del ticket', () {
    expect(ticketUnitsPerPack(2), 2);
    expect(ticketUnitsPerPack('4'), 4);
    expect(ticketUnitsPerPack(null), 1);
    expect(ticketUnitsPerPack(0), 1);
    expect(ticketUnitsPerPack(1.5), 1);
    expect(ticketUnitsPerPack(500), 1);
  });
}
