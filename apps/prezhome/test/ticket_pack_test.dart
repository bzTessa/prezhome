import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/services/fun_stats.dart';
import 'package:prezhome/services/product_search_service.dart';
import 'package:prezhome/utils/ticket_pack.dart';

void main() {
  test('tamaño del envase: misma clave para la misma medida', () {
    expect(ticketPackKey('500 g'), '500g');
    expect(ticketPackKey('0,5 kg'), '500g');
    expect(ticketPackKey('1,5 L'), '1500ml');
    expect(ticketPackKey('pack de 6'), isNull);
    expect(ticketPackLabel('1500 ml'), '1,5 L');
    expect(ticketPackLabel('250gr'), '250 g');
    expect(guessTicketPack('LECHE ENTERA 1,5L', 'Leche entera'), '1,5 L');
    expect(guessTicketPack('ENSALADILLA RUSA', 'Ensaladilla rusa'), isNull);
  });

  Map<String, dynamic> line(String date, double price, [String? pack]) => {
    'ticket_id': 't',
    'name': 'Ensaladilla rusa',
    'quantity': 1,
    'unit_price': price,
    'pack_size': pack,
    'tickets': {'purchased_at': date, 'merchant': 'Mercadona'},
  };

  FunStats stats(List<Map<String, Object?>> items) => FunStats.fromRows(
    now: DateTime(2026, 12, 6),
    tickets: const [
      {'id': 't', 'merchant': 'Mercadona', 'purchased_at': '2026-11-01'},
    ],
    ticketItems: items,
  );

  test('pequeña y grande sin tamaño no cuentan como subida', () {
    final s = stats([line('2026-09-01', 1.6), line('2026-11-20', 3.0)]);
    expect(s.priceUps, isEmpty);
  });

  test('con el tamaño apuntado cada formato va por su lado', () {
    final s = stats([
      line('2026-09-01', 1.6, '250 g'),
      line('2026-11-20', 3.0, '500 g'),
      line('2026-11-25', 1.7, '250 g'),
    ]);
    expect(s.priceUps.single.name, 'Ensaladilla rusa (250 g)');
    expect(s.priceUps.single.pct, closeTo(6.25, 0.01));
  });

  group('Precios por kg/L en tickets y catálogo', () {
    test('comparableTicketPrice normaliza envases y pesos decimales', () {
      final tray = comparableTicketPrice(
        quantity: 1,
        totalPrice: 4.85,
        packSize: '650 g',
        name: 'Pechuga de pollo',
      )!;
      expect(tray.unit, 'kg');
      expect(tray.price, closeTo(4.85 / 0.65, 0.01));
      expect(tray.packLabel, '650 g');

      final weighed = comparableTicketPrice(
        quantity: 0.582,
        unitPrice: 6.95,
        totalPrice: 4.04,
        packSize: '582 g',
        name: 'Pollo',
      )!;
      expect(weighed.unit, 'kg');
      // No divide dos veces por el peso si quantity ya venía en kg decimales.
      expect(weighed.price, closeTo(6.95, 0.01));

      final milk = comparableTicketPrice(
        quantity: 1,
        totalPrice: 1.20,
        packSize: '1,5 L',
        name: 'Leche',
      )!;
      expect(milk.unit, 'L');
      expect(milk.price, closeTo(0.80, 0.01));
    });

    test('isSoldByWeight distingue frescos al peso de productos de envase', () {
      expect(isSoldByWeight('Pechuga de pollo', 'Carne'), isTrue);
      expect(isSoldByWeight('Salmón fresco', null), isTrue);
      expect(isSoldByWeight('Leche entera', 'Lácteos'), isFalse);
    });

    test(
      'inferTicketPackFromCatalog deduce gramos desde el €/kg de la tienda',
      () {
        const pollo = SupermarketProduct(
          code: 'mercadona:10',
          name: 'Filetes pechuga de pollo',
          quantity: '500 g',
          price: 3.73,
          unitPrice: 7.45,
          unit: 'kg',
        );
        final res = inferTicketPackFromCatalog(
          name: 'Pechuga de pollo',
          quantity: 1,
          totalPrice: 4.85,
          catalog: const [pollo],
          variableWeight: true,
        )!;
        expect(res.fromUnitPrice, isTrue);
        expect(res.unit, 'kg');
        expect(res.unitPrice, closeTo(7.45, 0.01));
        expect(res.packLabel, '651 g');

        // Peso decimal ya en el ticket: no lo pisa el catálogo.
        expect(
          inferTicketPackFromCatalog(
            name: 'Pechuga de pollo',
            quantity: 0.582,
            totalPrice: 4.04,
            catalog: const [pollo],
            variableWeight: true,
          ),
          isNull,
        );

        // Envase fijo: elige 250 g antes que 500 g por el precio de caja.
        const small = SupermarketProduct(
          code: 'mercadona:1',
          name: 'Ensaladilla rusa',
          quantity: '250 g',
          price: 1.65,
          unitPrice: 6.60,
          unit: 'kg',
        );
        const big = SupermarketProduct(
          code: 'mercadona:2',
          name: 'Ensaladilla rusa',
          quantity: '500 g',
          price: 3.10,
          unitPrice: 6.20,
          unit: 'kg',
        );
        final fixed = inferTicketPackFromCatalog(
          name: 'Ensaladilla rusa',
          quantity: 1,
          totalPrice: 1.65,
          catalog: const [big, small],
          variableWeight: false,
        )!;
        expect(fixed.fromUnitPrice, isFalse);
        expect(fixed.packLabel, '250 g');
      },
    );

    test(
      'FunStats compara el pollo entre súpers por €/kg y oculta bandejas sin peso',
      () {
        final s = FunStats.fromRows(
          now: DateTime(2026, 12, 10),
          tickets: const [
            {'id': 't1', 'merchant': 'Mercadona', 'purchased_at': '2026-10-01'},
            {'id': 't2', 'merchant': 'Consum', 'purchased_at': '2026-11-15'},
            {'id': 't3', 'merchant': 'Mercadona', 'purchased_at': '2026-11-20'},
          ],
          ticketItems: const [
            // Pollo sin peso en Mercadona y Consum -> NO se compara a ciegas.
            {
              'ticket_id': 't1',
              'name': 'Contramuslos de pollo',
              'category': 'Carne',
              'quantity': 1,
              'total_price': 3.20,
              'tickets': {
                'purchased_at': '2026-10-01',
                'merchant': 'Mercadona',
              },
            },
            {
              'ticket_id': 't2',
              'name': 'Contramuslos de pollo',
              'category': 'Carne',
              'quantity': 1,
              'total_price': 4.80,
              'tickets': {'purchased_at': '2026-11-15', 'merchant': 'Consum'},
            },
            // Pechuga de pollo con pesos distintos: 650 g (7,46 €/kg) vs 450 g (8,67 €/kg).
            {
              'ticket_id': 't3',
              'name': 'Pechuga de pollo',
              'category': 'Carne',
              'quantity': 1,
              'total_price': 4.85,
              'pack_size': '650 g',
              'tickets': {
                'purchased_at': '2026-11-20',
                'merchant': 'Mercadona',
              },
            },
            {
              'ticket_id': 't2',
              'name': 'Pechuga de pollo',
              'category': 'Carne',
              'quantity': 1,
              'total_price': 3.90,
              'pack_size': '450 g',
              'tickets': {'purchased_at': '2026-11-15', 'merchant': 'Consum'},
            },
            // Leche de 1 L vs 1,5 L comparada por €/L.
            {
              'ticket_id': 't3',
              'name': 'Leche entera',
              'category': 'Lácteos',
              'quantity': 1,
              'total_price': 0.95,
              'pack_size': '1 L',
              'tickets': {
                'purchased_at': '2026-11-20',
                'merchant': 'Mercadona',
              },
            },
            {
              'ticket_id': 't2',
              'name': 'Leche entera',
              'category': 'Lácteos',
              'quantity': 1,
              'total_price': 1.20,
              'pack_size': '1,5 L',
              'tickets': {'purchased_at': '2026-11-15', 'merchant': 'Consum'},
            },
            // Subida de precio del pollo en Mercadona con pesos distintos (7,00 -> 8,00 €/kg).
            {
              'ticket_id': 't1',
              'name': 'Solomillo de pollo',
              'category': 'Carne',
              'quantity': 1,
              'total_price': 3.50,
              'pack_size': '500 g',
              'tickets': {
                'purchased_at': '2026-10-01',
                'merchant': 'Mercadona',
              },
            },
            {
              'ticket_id': 't3',
              'name': 'Solomillo de pollo',
              'category': 'Carne',
              'quantity': 0.62,
              'unit_price': 8.00,
              'total_price': 4.96,
              'tickets': {
                'purchased_at': '2026-11-20',
                'merchant': 'Mercadona',
              },
            },
          ],
        );

        final polloCheaper = s.cheaperAt.firstWhere(
          (c) => c.name == 'Pechuga de pollo',
        );
        expect(polloCheaper.unit, 'kg');
        expect(polloCheaper.cheapStore, 'Mercadona');
        expect(polloCheaper.cheap, closeTo(4.85 / 0.65, 0.02));
        expect(polloCheaper.dearStore, 'Consum');
        expect(polloCheaper.dear, closeTo(3.90 / 0.45, 0.02));

        // Sin peso no entra en comparar bandejas.
        expect(
          s.cheaperAt.where((c) => c.name == 'Contramuslos de pollo'),
          isEmpty,
        );

        final lecheCheaper = s.cheaperAt.firstWhere(
          (c) => c.name == 'Leche entera',
        );
        expect(lecheCheaper.unit, 'L');
        expect(lecheCheaper.cheapStore, 'Consum');
        expect(lecheCheaper.cheap, closeTo(0.80, 0.01));

        final polloUp = s.priceUps.single;
        expect(polloUp.name, 'Solomillo de pollo');
        expect(polloUp.unit, 'kg');
        expect(polloUp.before, closeTo(7.00, 0.01));
        expect(polloUp.now, closeTo(8.00, 0.01));
      },
    );
  });
}
