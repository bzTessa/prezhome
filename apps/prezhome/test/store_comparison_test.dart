import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:prezhome/l10n/app_localizations.dart';
import 'package:prezhome/models/country.dart';
import 'package:prezhome/services/home_country.dart';
import 'package:prezhome/services/nearby_stores_service.dart';
import 'package:prezhome/services/product_search_service.dart';
import 'package:prezhome/services/store_comparison.dart';
import 'package:prezhome/widgets/shopping/store_comparison_sheet.dart';
import 'package:shared_preferences/shared_preferences.dart';

SupermarketProduct p(
  String store,
  String name,
  double price, {
  String? size,
  double? unitPrice,
  String? unit,
  String? brand,
  String? ean,
}) => SupermarketProduct(
  code: '$store:$name$size',
  name: name,
  brand: brand,
  quantity: size,
  price: price,
  unitPrice: unitPrice,
  unit: unit,
  ean: ean,
);

void main() {
  group('comparisonSearchQuery y comparisonRelaxedQuery', () {
    test('nombres de receta se buscan como en la estantería', () {
      expect(comparisonSearchQuery('Pasta corta'), 'macarrones');
      expect(comparisonSearchQuery('Pescado blanco'), 'merluza');
      expect(comparisonSearchQuery('Macarrones'), 'macarrones');
    });
    test('quita marcas blancas y porciones iniciales conservando variante', () {
      expect(
        comparisonSearchQuery('Aceite de oliva virgen extra Hacendado'),
        'aceite de oliva virgen extra',
      );
      expect(
        comparisonSearchQuery('Huevos camperos Milbona'),
        'huevos camperos',
      );
      expect(comparisonSearchQuery('Diente de ajo'), 'ajo');
      expect(
        comparisonSearchQuery('Bote de garbanzos cocidos Consum'),
        'garbanzos cocidos',
      );
      expect(comparisonSearchQuery('Leche entera Gadis IFA'), 'leche entera');
      expect(comparisonSearchQuery('Queso fresco HiperDino'), 'queso fresco');
      expect(comparisonSearchQuery('Aceite virgen Condis'), 'aceite virgen');
      expect(comparisonSearchQuery('Yogur natural Lidl REWE'), 'yogur natural');
    });

    test('relaja modificadores opcionales sin tocar palabras clave', () {
      expect(comparisonRelaxedQuery('espinacas frescas'), 'espinacas');
      expect(
        comparisonRelaxedQuery('garbanzos cocidos de bote'),
        'garbanzos cocidos',
      );
      expect(comparisonRelaxedQuery('leche'), isNull);
    });

    test('relaja el corte o tipo que cada súper llama distinto', () {
      expect(comparisonRelaxedQuery('lomos de merluza'), 'merluza');
      expect(comparisonRelaxedQuery('huevos camperos'), 'huevos');
      expect(comparisonRelaxedQuery('filete de salmon'), 'salmon');
    });
  });

  group('effectiveMeasure y effectiveUnitPrice', () {
    test('lee tamaño desde size, nombre o price/unitPrice', () {
      final m1 = effectiveMeasure(p('m', 'Leche', 0.9, size: '1 l'));
      expect(m1, (qty: 1000.0, unit: 'ml'));

      final m2 = effectiveMeasure(p('consum', 'Arroz Redondo 1 Kg', 1.25));
      expect(m2, (qty: 1000.0, unit: 'g'));

      final m3 = effectiveMeasure(
        p('consum', 'Aceite Oliva', 7.94, unitPrice: 15.88, unit: 'l'),
      );
      expect(m3!.unit, 'ml');
      expect(m3.qty, closeTo(500.0, 1e-3));
    });

    test('usa unitPrice del catálogo o lo calcula desde el envase', () {
      final up1 = effectiveUnitPrice(
        p('m', 'Aceite 1 L', 4.10, unitPrice: 4.10, unit: 'l'),
      );
      expect(up1, (pricePerBase: 4.10, displayUnit: 'L'));

      final up2 = effectiveUnitPrice(p('ahorramas', 'Arroz 500 g', 0.90));
      expect(up2!.displayUnit, 'kg');
      expect(up2.pricePerBase, closeTo(1.80, 1e-6));

      final up100g = effectiveUnitPrice(
        p('m', 'Orégano 25 g', 1.00, unitPrice: 4.00, unit: '100 g'),
      );
      expect(up100g!.displayUnit, 'kg');
      expect(up100g.pricePerBase, closeTo(40.0, 1e-6));

      final up100ml = effectiveUnitPrice(
        p('consum', 'Champú 400 ml', 2.99, unitPrice: 0.75, unit: '100 ml'),
      );
      expect(up100ml!.displayUnit, 'L');
      expect(up100ml.pricePerBase, closeTo(7.50, 1e-6));

      final upDocena = effectiveUnitPrice(
        p('dia', 'Huevos 12 ud', 2.64, unitPrice: 2.64, unit: 'docena'),
      );
      expect(upDocena!.displayUnit, 'ud');
      expect(upDocena.pricePerBase, closeTo(0.22, 1e-6));
    });

    test('descarta unitPrice corrupto (×100) pero respeta peso escurrido', () {
      // Dato antiguo de Consum en BD con unit="ml" (×1000 -> 750 €/L vs 7,475 €/L).
      final corrupt = effectiveUnitPrice(
        p('consum', 'Champú Niños 400 ml', 2.99, unitPrice: 0.75, unit: 'ml'),
      );
      expect(corrupt!.displayUnit, 'L');
      expect(corrupt.pricePerBase, closeTo(7.475, 1e-3));

      // Peso escurrido (~2× frente al peso neto/bruto): se conserva el del catálogo.
      final drained = effectiveUnitPrice(
        p('m', 'Aceitunas verdes 350 g', 1.80, unitPrice: 12.0, unit: 'kg'),
      );
      expect(drained!.displayUnit, 'kg');
      expect(drained.pricePerBase, closeTo(12.0, 1e-6));
    });
  });

  group('packsNeeded', () {
    test('a peso o volumen: cantidad entre envase, hacia arriba', () {
      expect(
        packsNeeded((
          name: 'Leche',
          quantity: 2,
          unit: 'l',
        ), p('m', 'Leche entera', 0.9, size: '1 l')),
        2,
      );
      expect(
        packsNeeded((
          name: 'Arroz',
          quantity: 1500,
          unit: 'g',
        ), p('m', 'Arroz redondo', 1.2, size: '1 kg')),
        2,
      );
    });

    test('filetes de unos 150 g: 3 de merluza con bandeja de 1 kg = 1', () {
      expect(
        packsNeeded((
          name: 'Merluza',
          quantity: 3,
          unit: 'filete',
        ), p('m', 'Merluza porciones', 15.93, size: '1 kg')),
        1,
      );
      expect(
        packsNeeded((
          name: 'Salmón',
          quantity: 3,
          unit: 'filetes',
        ), p('m', 'Lomos de salmón', 3.5, size: '250 g')),
        2,
      );
    });

    test('sin formato, el tamaño se lee del nombre (Consum)', () {
      expect(
        packsNeeded((
          name: 'Leche',
          quantity: 2,
          unit: 'l',
        ), p('consum', 'Leche Entera Brik 1 L', 0.96)),
        2,
      );
    });

    test('latas dentro de un pack: 2 latas de atún caben en uno de 480 g', () {
      expect(
        packsNeeded((
          name: 'Atún en lata',
          quantity: 2,
          unit: 'latas',
        ), p('m', 'Atún claro al natural Hacendado', 4.2, size: '0.48 kg')),
        1,
      );
      expect(
        packsNeeded((
          name: 'Atún en lata',
          quantity: 2,
          unit: 'latas',
        ), p('m', 'Atún claro en aceite de oliva', 1.55, size: '0.111 kg')),
        2,
      );
    });

    test('unidades con formato de varias: "6 huevos" es una docena', () {
      expect(
        packsNeeded((
          name: 'Huevos',
          quantity: 6,
          unit: 'ud',
        ), p('m', 'Huevos grandes', 2.5, size: '12 ud')),
        1,
      );
    });

    test('sin cantidad o con precio de ticket, un envase', () {
      expect(
        packsNeeded((
          name: 'Pan',
          quantity: null,
          unit: null,
        ), p('m', 'Pan', 1)),
        1,
      );
      final ticket = SupermarketProduct(
        code: 'dia:ticket:huevos',
        name: 'huevos',
        price: 2.8,
      );
      expect(isTicketPrice(ticket), isTrue);
      expect(packsNeeded((name: 'Huevos', quantity: 6, unit: 'ud'), ticket), 1);
    });
  });

  group('lo que pagas de verdad', () {
    test('junta líneas repetidas y suma cantidades compatibles', () {
      final m = mergeBasketItems([
        (name: 'Concentrado de tomate', quantity: null, unit: null),
        (name: 'Espárragos verdes', quantity: 200, unit: 'g'),
        (name: 'concentrado de tomate', quantity: null, unit: null),
        (name: 'Espárragos  verdes', quantity: 0.3, unit: 'kg'),
        (name: 'Pimentón dulce', quantity: 10, unit: 'g'),
        (name: 'Pimentón dulce', quantity: 10, unit: 'g'),
      ]);
      expect(m.items.length, 3);
      expect(m.groups, [
        [0, 2],
        [1, 3],
        [4, 5],
      ]);
      expect(m.items[1].quantity, 500);
      expect(m.items[1].unit, 'g');
      // Especias: con un bote basta, no se suman.
      expect(m.items[2].quantity, 10);
    });

    test('una especia es un bote aunque la receta pida mucho', () {
      expect(
        packsNeeded((
          name: 'Pimentón dulce',
          quantity: 233.33,
          unit: 'g',
        ), p('bonarea', 'Pimentón dulce', 0.59, size: '38 g')),
        1,
      );
    });

    test(
      'en caja: envases enteros, sin ajustar especias al tamaño de otros',
      () {
        final items = <BasketItem>[
          (name: 'Pimentón dulce', quantity: null, unit: null),
        ];
        final c = compareBaskets(items, {
          'bonarea': {
            0: [p('bonarea', 'Pimentón dulce', 0.59, size: '38 g')],
          },
          'mercadona': {
            0: [p('mercadona', 'Pimentón dulce', 1.6, size: '250 g')],
          },
          'consum': {
            0: [p('consum', 'Pimentón dulce', 1.5, size: '233 g')],
          },
        });
        final b = c.ranked.firstWhere((b) => b.store == 'bonarea');
        expect(b.lines[0]!.packs, 1);
        expect(
          b.totalForBasis(CompareBasis.checkoutTotal),
          closeTo(0.59, 1e-9),
        );
      },
    );

    test('el nombre del producto no repite el formato', () {
      expect(
        productLineText(p('b', 'Vino blanco 1 l', 1.45, size: '1 L'), '1 L'),
        'Vino blanco 1 l',
      );
      expect(
        productLineText(
          p('b', 'Tomate concentrado Mutti tubo', 2.5, size: '130 g'),
          '130 g',
        ),
        'Tomate concentrado Mutti tubo · 130 g',
      );
    });
  });

  group('pickBasketLine', () {
    test('elige el más barato para la cantidad pedida', () {
      final line = pickBasketLine(
        0,
        (name: 'Leche', quantity: 3, unit: 'l'),
        [
          p('m', 'Leche', 1.0, size: '1 l'),
          p('m', 'Leche', 1.4, size: '1.5 l'),
        ],
      );
      // 3 × 1,00 = 3,00 frente a 2 × 1,40 = 2,80.
      expect(line!.product.price, 1.4);
      expect(line.packs, 2);
      expect(line.checkoutCost, closeTo(2.8, 1e-9));
    });

    test('nada que no sea el producto', () {
      expect(
        pickBasketLine(
          0,
          (name: 'Leche', quantity: null, unit: null),
          [p('m', 'Chocolate con leche', 1.0)],
        ),
        isNull,
      );
    });

    test('prefiere variante normal antes que especialidad si existe', () {
      final line = pickBasketLine(
        0,
        (name: 'Leche semidesnatada Hacendado', quantity: null, unit: null),
        [
          p('consum', 'Leche Sin Lactosa Semidesnatada 1 L', 0.90, size: '1 l'),
          p('consum', 'Leche Semidesnatada Brik 1 L', 0.95, size: '1 l'),
        ],
      );
      expect(line!.product.name, 'Leche Semidesnatada Brik 1 L');
    });
  });

  group('compareBaskets (misma cantidad y formato)', () {
    test('no deja que un mini-envase de 200 ml gane a 1 L y normaliza €/L', () {
      final items = <BasketItem>[
        (
          name: 'Aceite de oliva virgen extra Hacendado',
          quantity: 1,
          unit: 'ud',
        ),
        (name: 'Leche semidesnatada', quantity: null, unit: null),
      ];
      final c = compareBaskets(items, {
        'mercadona': {
          0: [
            p(
              'mercadona',
              'Aceite de oliva virgen extra Hacendado',
              2.60,
              size: '0.2 l',
              unitPrice: 13.0,
              unit: 'l',
            ),
            p(
              'mercadona',
              'Aceite de oliva virgen extra Hacendado',
              4.10,
              size: '1 l',
              unitPrice: 4.10,
              unit: 'l',
            ),
            p(
              'mercadona',
              'Aceite de oliva virgen extra Hacendado',
              11.25,
              size: '3 l',
              unitPrice: 3.75,
              unit: 'l',
            ),
          ],
          1: [
            p(
              'mercadona',
              'Leche semidesnatada Hacendado',
              0.88,
              size: '1 l',
              unitPrice: 0.88,
              unit: 'l',
            ),
          ],
        },
        'consum': {
          0: [
            p(
              'consum',
              'Atún Claro Aceite Oliva Virgen Extra 3 x 52 Gr',
              4.49,
              unitPrice: 28.78,
              unit: 'kg',
            ),
            p(
              'consum',
              'Aceite de Oliva Virgen Extra 1 L',
              7.15,
              unitPrice: 7.15,
              unit: 'l',
            ),
          ],
          1: [
            p(
              'consum',
              'Leche Semidesnatada Brik 1 L',
              0.83,
              unitPrice: 0.83,
              unit: 'l',
            ),
          ],
        },
        'lidl': {
          0: [
            p(
              'lidl',
              'Aceite de oliva virgen extra 500 ml',
              4.59,
              size: '500 ml',
            ),
          ],
          1: [p('lidl', 'Leche semidesnatada 1 L', 0.90, size: '1 l')],
        },
      });

      final mLine = c.ranked
          .firstWhere((b) => b.store == 'mercadona')
          .lines[0]!;
      expect(mLine.product.quantity, '1 l');
      expect(mLine.cost, closeTo(4.10, 1e-6));

      final lLine = c.ranked.firstWhere((b) => b.store == 'lidl').lines[0]!;
      expect(lLine.sizeAdjusted, isTrue);
      expect(lLine.packs, 2);
      expect(lLine.cost, closeTo(9.18, 1e-6));
    });

    test('normaliza envases distintos (500 g vs 1 kg) en Misma cantidad', () {
      final items = <BasketItem>[
        (name: 'Arroz', quantity: null, unit: null),
        (name: 'Tomate', quantity: null, unit: null),
      ];
      final c = compareBaskets(items, {
        'a': {
          0: [p('a', 'Arroz 500 g', 0.90)], // 1,80 €/kg
          1: [p('a', 'Tomate 1 kg', 1.50)],
        },
        'b': {
          0: [p('b', 'Arroz 1 kg', 1.30)], // 1,30 €/kg
          1: [p('b', 'Tomate 1 kg', 1.50)],
        },
      });
      final b = c.rankedFor(CompareBasis.sameQuantity);
      expect(b.first.store, 'b');
    });

    test('ordena por el total de lo que hay en todos', () {
      final items = <BasketItem>[
        (name: 'Leche', quantity: null, unit: null),
        (name: 'Pan', quantity: null, unit: null),
        (name: 'Tomate', quantity: null, unit: null),
      ];
      final c = compareBaskets(items, {
        'caro': {
          0: [p('caro', 'Leche', 1.2)],
          1: [p('caro', 'Pan', 1.0)],
          2: [p('caro', 'Tomate', 2.0)],
        },
        'barato': {
          0: [p('barato', 'Leche', 0.9)],
          1: [p('barato', 'Pan', 0.8)],
        },
      });
      expect(c.ranked.map((b) => b.store), ['barato', 'caro']);
      expect(c.common, {0, 1});
      expect(c.comparableTotal(c.ranked.first), closeTo(1.7, 1e-9));
      expect(c.extraOver(c.ranked.last), closeTo(0.5, 1e-9));
      expect(c.ranked.last.total, closeTo(4.2, 1e-9));
    });

    test('los súpers con muy pocos productos van aparte', () {
      final items = <BasketItem>[
        (name: 'Leche', quantity: null, unit: null),
        (name: 'Pan', quantity: null, unit: null),
        (name: 'Tomate', quantity: null, unit: null),
      ];
      final c = compareBaskets(items, {
        'completo': {
          0: [p('completo', 'Leche', 1)],
          1: [p('completo', 'Pan', 1)],
          2: [p('completo', 'Tomate', 1)],
        },
        'ofertas': {
          0: [p('ofertas', 'Leche', 0.5)],
        },
      });
      expect(c.ranked.map((b) => b.store), ['completo']);
      expect(c.partial.map((b) => b.store), ['ofertas']);
      expect(c.common, isEmpty);
    });

    test('sin nada encontrado, vacío', () {
      expect(
        compareBaskets(
          [(name: 'Leche', quantity: null, unit: null)],
          {'x': {}},
        ).isEmpty,
        isTrue,
      );
    });
  });

  group('computeTwoStoreSplit', () {
    test('elige la pareja óptima y calcula ahorro real sobre comunes', () {
      final items = <BasketItem>[
        (name: 'Aceite', quantity: null, unit: null),
        (name: 'Leche', quantity: null, unit: null),
        (name: 'Pollo', quantity: null, unit: null),
      ];
      final c = compareBaskets(items, {
        'mercadona': {
          0: [
            p(
              'mercadona',
              'Aceite 1 L',
              4.00,
              size: '1 l',
              unitPrice: 4.0,
              unit: 'l',
            ),
          ],
          1: [
            p(
              'mercadona',
              'Leche 1 L',
              1.10,
              size: '1 l',
              unitPrice: 1.1,
              unit: 'l',
            ),
          ],
          2: [
            p(
              'mercadona',
              'Pollo 1 kg',
              6.50,
              size: '1 kg',
              unitPrice: 6.5,
              unit: 'kg',
            ),
          ],
        },
        'consum': {
          0: [
            p(
              'consum',
              'Aceite 1 L',
              5.20,
              size: '1 l',
              unitPrice: 5.2,
              unit: 'l',
            ),
          ],
          1: [
            p(
              'consum',
              'Leche 1 L',
              0.80,
              size: '1 l',
              unitPrice: 0.8,
              unit: 'l',
            ),
          ],
          2: [
            p(
              'consum',
              'Pollo 1 kg',
              7.00,
              size: '1 kg',
              unitPrice: 7.0,
              unit: 'kg',
            ),
          ],
        },
        'bonarea': {
          0: [
            p(
              'bonarea',
              'Aceite 1 L',
              4.80,
              size: '1 l',
              unitPrice: 4.8,
              unit: 'l',
            ),
          ],
          1: [
            p(
              'bonarea',
              'Leche 1 L',
              0.90,
              size: '1 l',
              unitPrice: 0.9,
              unit: 'l',
            ),
          ],
          2: [
            p(
              'bonarea',
              'Pollo 1 kg',
              5.20,
              size: '1 kg',
              unitPrice: 5.2,
              unit: 'kg',
            ),
          ],
        },
      });

      // Mejor pareja: mercadona (Aceite 4.00) + bonarea (Leche 0.90 + Pollo 5.20) = 10.10
      // vs comprar los 3 en bonarea (10.90) -> ahorras 0.80 €!
      final split = computeTwoStoreSplit(c)!;
      expect({split.storeA, split.storeB}, {'mercadona', 'bonarea'});
      expect(split.combinedTotal, closeTo(10.10, 1e-6));
      expect(split.savings, closeTo(0.80, 1e-6));
    });

    test('respeta pareja manual aunque no sea la más barata', () {
      final items = <BasketItem>[
        (name: 'Leche', quantity: null, unit: null),
        (name: 'Pan', quantity: null, unit: null),
      ];
      final c = compareBaskets(items, {
        'mercadona': {
          0: [p('mercadona', 'Leche 1 L', 1.00, size: '1 l')],
          1: [p('mercadona', 'Pan', 0.80)],
        },
        'consum': {
          0: [p('consum', 'Leche 1 L', 0.85, size: '1 l')],
          1: [p('consum', 'Pan', 1.10)],
        },
        'bonarea': {
          0: [p('bonarea', 'Leche 1 L', 0.95, size: '1 l')],
          1: [p('bonarea', 'Pan', 0.95)],
        },
      });
      final custom = computeTwoStoreSplit(
        c,
        storeA: 'consum',
        storeB: 'bonarea',
      )!;
      expect(custom.storeA, 'consum');
      expect(custom.storeB, 'bonarea');
      expect(custom.linesA.single.chosen.product.store, 'consum');
      expect(custom.linesB.single.chosen.product.store, 'bonarea');
    });
  });

  test('homeKeyForCatalog quita el país', () {
    expect(homeKeyForCatalog('lidl_fr'), 'lidl');
    expect(homeKeyForCatalog('mercadona'), 'mercadona');
  });

  testWidgets(
    'la hoja enseña 1 súper, Repartir en 2 y llama a onSplitIntoTwoLists',
    (tester) async {
      final c = compareBaskets(
        [
          (name: 'Leche', quantity: null, unit: null),
          (name: 'Pan', quantity: null, unit: null),
        ],
        {
          'consum': {
            0: [
              p(
                'consum',
                'Leche 1 L',
                0.85,
                size: '1 l',
                unitPrice: 0.85,
                unit: 'l',
              ),
            ],
            1: [p('consum', 'Pan', 1.20)],
          },
          'mercadona': {
            0: [
              p(
                'mercadona',
                'Leche 1 L',
                1.05,
                size: '1 l',
                unitPrice: 1.05,
                unit: 'l',
              ),
            ],
            1: [p('mercadona', 'Pan', 0.80)],
          },
        },
      );
      String? picked;
      TwoStoreSplit? splitResult;
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('es'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: StoreComparisonSheet(
              load: () async => c,
              itemNames: const ['Leche', 'Pan'],
              currentStore: 'mercadona',
              onPickStore: (k) => picked = k,
              onSplitIntoTwoLists: (s) async => splitResult = s,
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Mercadona'), findsOneWidget);
      expect(find.text('Lo más barato'), findsOneWidget);
      // Solo lo que pagas en caja: ya no hay selector de criterio.
      expect(find.text('Misma cantidad'), findsNothing);

      await tester.tap(find.text('Consum'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Comprar aquí'));
      expect(picked, 'consum');

      // Cambiar a la pestaña "Repartir en 2".
      await tester.tap(find.text('Repartir en 2'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Ahorras ≈ 0,20'), findsOneWidget);
      await tester.tap(find.text('Separar en 2 listas'));
      await tester.pumpAndSettle();
      expect(splitResult, isNotNull);
      expect(splitResult!.linesA.length + splitResult!.linesB.length, 2);
    },
  );

  testWidgets(
    'la hoja filtra por Cerca de ti, Tus súpers y ciudad de viaje (Lisboa)',
    (tester) async {
      SharedPreferences.setMockInitialValues({});
      HomeCountry.current.value = Country.all.first; // ES

      final calls =
          <
            ({List<String> catalogs, Set<String>? allowed, bool includeTickets})
          >[];

      final client = MockClient((req) async {
        final u = req.url.toString();
        if (u.contains('nominatim.openstreetmap.org/reverse')) {
          return http.Response(
            jsonEncode({
              'address': {
                'city': 'Barcelona',
                'state': 'Cataluña',
                'country_code': 'es',
              },
            }),
            200,
          );
        }
        if (u.contains('nominatim.openstreetmap.org/search')) {
          return http.Response(
            jsonEncode([
              {
                'lat': '38.7223',
                'lon': '-9.1393',
                'name': 'Lisboa',
                'address': {
                  'city': 'Lisboa',
                  'state': 'Lisboa',
                  'country_code': 'pt',
                },
              },
            ]),
            200,
          );
        }
        final q = req.bodyFields['data'] ?? req.body;
        if (q.contains('38.7223')) {
          return http.Response(
            jsonEncode({
              'elements': [
                {
                  'type': 'node',
                  'lat': 38.7250,
                  'lon': -9.1393,
                  'tags': {'brand': 'Pingo Doce'},
                },
                {
                  'type': 'node',
                  'lat': 38.7300,
                  'lon': -9.1400,
                  'tags': {'name': 'My Auchan'},
                },
                {
                  'type': 'node',
                  'lat': 38.7350,
                  'lon': -9.1450,
                  'tags': {'brand': 'Lidl'},
                },
              ],
            }),
            200,
          );
        }
        return http.Response(
          jsonEncode({
            'elements': [
              {
                'type': 'node',
                'lat': 41.3905,
                'lon': 2.1686,
                'tags': {'brand': 'Condis'},
              },
              {
                'type': 'node',
                'lat': 41.3920,
                'lon': 2.1686,
                'tags': {'brand': 'Mercadona'},
              },
              {
                'type': 'node',
                'lat': 41.3940,
                'lon': 2.1686,
                'tags': {'brand': 'Carrefour'},
              },
              {
                'type': 'node',
                'lat': 41.3960,
                'lon': 2.1686,
                'tags': {'brand': 'Alcampo'},
              },
            ],
          }),
          200,
        );
      });

      final nearbyService = NearbyStoresService(
        client: client,
        fetchPosition: () async => (lat: 41.3874, lon: 2.1686),
        overpassEndpoints: ['https://overpass.example/api'],
      );

      final esComparison = compareBaskets(
        [
          (name: 'Leche', quantity: null, unit: null),
          (name: 'Pan', quantity: null, unit: null),
        ],
        {
          'condis': {
            0: [
              p(
                'condis',
                'Leche 1 L',
                0.89,
                size: '1 l',
                unitPrice: 0.89,
                unit: 'l',
              ),
            ],
            1: [p('condis', 'Pan', 0.90)],
          },
          'mercadona': {
            0: [
              p(
                'mercadona',
                'Leche 1 L',
                0.95,
                size: '1 l',
                unitPrice: 0.95,
                unit: 'l',
              ),
            ],
            1: [p('mercadona', 'Pan', 0.85)],
          },
        },
      );

      final ptComparison = compareBaskets(
        [
          (name: 'Leche', quantity: null, unit: null),
          (name: 'Pan', quantity: null, unit: null),
        ],
        {
          'pingodoce': {
            0: [
              p(
                'pingodoce',
                'Leche 1 L',
                0.85,
                size: '1 l',
                unitPrice: 0.85,
                unit: 'l',
              ),
            ],
            1: [p('pingodoce', 'Pan', 0.80)],
          },
        },
      );

      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('es'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: Scaffold(
            body: StoreComparisonSheet(
              itemNames: const ['Leche', 'Pan'],
              currentStore: 'mercadona',
              homeStores: const ['consum', 'mercadona'],
              nearbyService: nearbyService,
              load: () async => esComparison,
              loadForStores:
                  (catalogs, {allowedHomeStores, includeTickets = true}) async {
                    calls.add((
                      catalogs: catalogs,
                      allowed: allowedHomeStores,
                      includeTickets: includeTickets,
                    ));
                    if (catalogs.contains('pingodoce')) return ptComparison;
                    return esComparison;
                  },
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.text('Cerca de ti'), findsOneWidget);
      expect(find.text('Tus súpers'), findsOneWidget);
      expect(find.text('Todos'), findsOneWidget);

      // 1. Cerca de ti (GPS -> Barcelona).
      await tester.tap(find.text('Cerca de ti'));
      await tester.pumpAndSettle();

      expect(calls.length, 1);
      expect(calls.last.catalogs, [
        'condis',
        'mercadona',
        'carrefour',
        'alcampo',
      ]);
      expect(calls.last.allowed, {
        'condis',
        'mercadona',
        'carrefour',
        'alcampo',
      });
      expect(calls.last.includeTickets, isTrue);
      expect(find.text('Barcelona'), findsOneWidget);
      expect(find.textContaining('350 m'), findsOneWidget);

      // 2. Tus súpers.
      await tester.tap(find.text('Tus súpers'));
      await tester.pumpAndSettle();

      expect(calls.length, 2);
      expect(calls.last.catalogs, ['consum', 'mercadona']);
      expect(calls.last.allowed, {'consum', 'mercadona'});

      // 3. Viaje a Lisboa (cambia zona y busca).
      await tester.tap(find.text('Cerca de ti'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Cambiar zona'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField), 'Lisboa');
      await tester.tap(find.text('Buscar'));
      await tester.pumpAndSettle();

      expect(calls.last.catalogs, ['pingodoce', 'auchan', 'lidl_pt']);
      expect(calls.last.includeTickets, isFalse);
      expect(find.text('Lisboa'), findsOneWidget);
      expect(find.text('Pingo Doce'), findsOneWidget);
    },
  );
  group('revisión en el móvil', () {
    BasketLine? pick(BasketItem it, List<SupermarketProduct> c) {
      final r = compareBaskets(
        [it],
        {
          'mercadona': {0: c},
        },
      );
      return [...r.ranked, ...r.partial].first.lines[0];
    }

    test('«Limón» no es limón exprimido', () {
      final line = pick(
        (name: 'Limón', quantity: 3, unit: 'ud'),
        [
          p('mercadona', 'Limón exprimido Hacendado', 1.4, size: '0.28 l'),
          p('mercadona', 'Limones', 1.9, size: '1 kg'),
        ],
      );
      expect(line?.product.name, 'Limones');
    });

    test('«Laurel» encuentra la hoja de laurel', () {
      final line = pick(
        (name: 'Laurel', quantity: 1, unit: 'ud'),
        [p('mercadona', 'Hoja de laurel Hacendado', 0.85, size: '0.012 kg')],
      );
      expect(line?.product.name, 'Hoja de laurel Hacendado');
    });

    test('11 patatas son una bolsa grande, no 11 bolsas de 1 kg', () {
      final line = pick(
        (name: 'Patata', quantity: 11, unit: 'ud'),
        [
          p('mercadona', 'Patatas guarnición', 2.55, size: '1 kg'),
          p('mercadona', 'Patatas', 4.2, size: '3 kg'),
        ],
      );
      expect(line?.product.name, 'Patatas');
      expect(line?.packs, 1);
    });
    test('la bolsa que da para todo y cuesta menos gana', () {
      final line = pick(
        (name: 'Espinacas', quantity: 150, unit: 'g'),
        [
          p('mercadona', 'Espinacas baby lavadas', 1.15, size: '0.1 kg'),
          p('mercadona', 'Espinacas cortadas y lavadas', 1.3, size: '0.3 kg'),
        ],
      );
      expect(line?.product.name, 'Espinacas cortadas y lavadas');
    });
    test('pieza fresca, no asada, troceada ni cortada para freír', () {
      final c = [
        p(
          'eci',
          'Pimientos rojos enteros asados tarrina',
          4.99,
          size: '0.29 kg',
        ),
        p('eci', 'Cebolla troceada bolsa 300 g', 0.65, size: '0.3 kg'),
        p('eci', 'Patatas corte fino bolsa 1 kg', 1.92, size: '1 kg'),
      ];
      for (final n in ['Pimiento rojo', 'Cebolla', 'Patata']) {
        final r = compareBaskets(
          [(name: n, quantity: 1, unit: 'ud')],
          {
            'eci': {0: c},
          },
        );
        expect(
          [...r.ranked, ...r.partial].any((b) => b.lines.isNotEmpty),
          isFalse,
          reason: n,
        );
      }
    });
  });
}
