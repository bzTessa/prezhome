import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/models/supermarket.dart';
import 'package:prezhome/services/price_memory.dart';
import 'package:prezhome/services/product_photo_resolver.dart';
import 'package:prezhome/services/product_search_service.dart';

void main() {
  final now = DateTime(2026, 12, 5);

  SupermarketProduct p({
    double? price,
    double? unitPrice,
    String? unit,
    DateTime? updatedAt,
  }) => SupermarketProduct(
    code: 'lidl:1',
    name: 'Leche',
    price: price,
    unitPrice: unitPrice,
    unit: unit,
    updatedAt: updatedAt,
  );

  test('precio de catálogo con sentido: reciente y no disparatado', () {
    expect(
      plausibleCatalogPrice(p(price: 1.2, updatedAt: now), now: now),
      isTrue,
    );
    expect(
      plausibleCatalogPrice(
        p(price: 1.2, updatedAt: now.subtract(const Duration(days: 40))),
        now: now,
      ),
      isFalse,
    );
    expect(plausibleCatalogPrice(p(price: 0), now: now), isFalse);
    expect(plausibleCatalogPrice(p(price: 900), now: now), isFalse);
    expect(
      plausibleCatalogPrice(
        p(price: 2, unitPrice: 900, unit: 'kg', updatedAt: now),
        now: now,
      ),
      isFalse,
    );
  });

  test('el ticket reciente manda; el viejo cede si el catálogo se parece', () {
    expect(
      catalogBeatsTicket(
        catalogPrice: 1.5,
        ticketPrice: 1.2,
        ticketSeen: now.subtract(const Duration(days: 10)),
        now: now,
      ),
      isFalse,
    );
    expect(
      catalogBeatsTicket(
        catalogPrice: 1.5,
        ticketPrice: 1.2,
        ticketSeen: now.subtract(const Duration(days: 200)),
        now: now,
      ),
      isTrue,
    );
    // Viejo pero muy distinto: seguramente otro envase, se queda el ticket.
    expect(
      catalogBeatsTicket(
        catalogPrice: 9.9,
        ticketPrice: 1.2,
        ticketSeen: now.subtract(const Duration(days: 200)),
        now: now,
      ),
      isFalse,
    );
  });

  test('el súper de una lista sale de su nombre', () {
    final home = ['mercadona', 'tienda:Frutería Mari'];
    expect(Supermarket.keyForListName('Lidl', home), 'lidl');
    expect(
      Supermarket.keyForListName('Compra del Mercadona', home),
      'mercadona',
    );
    expect(
      Supermarket.keyForListName('Frutería Mari', home),
      'tienda:Frutería Mari',
    );
    expect(Supermarket.keyForListName('Compra semanal', home), isNull);
  });

  test('foto hecha por alguien con el móvil', () {
    expect(
      isCommunityPhoto(
        'https://abc.supabase.co/storage/v1/object/public/recipe-images/'
        '0b1c2d3e-0000-4000-8000-000000000001/shop_1733400000000.jpg',
      ),
      isTrue,
    );
    expect(isCommunityPhoto('https://images.openfoodfacts.org/a.jpg'), isFalse);
  });
}
