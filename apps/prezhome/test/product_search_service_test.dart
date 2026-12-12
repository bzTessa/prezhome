import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:prezhome/models/country.dart';
import 'package:prezhome/services/home_country.dart';
import 'package:prezhome/services/product_search_service.dart';

Map<String, dynamic> _off(List<Map<String, dynamic>> products) => {
  'count': products.length,
  'hits': products,
};

void main() {
  setUp(ProductSearchService.resetForTest);

  group('buildProductSearchUri', () {
    test('filtra por España y, si se pide, por tienda', () {
      final uri = buildProductSearchUri('leche', storeTag: 'mercadona');
      expect(uri.host, 'search.openfoodfacts.org');
      expect(
        uri.queryParameters['q'],
        'leche countries:"en:spain" stores:"mercadona"',
      );
      expect(uri.queryParameters['langs'], 'es');
    });

    test('sin tienda no filtra por tienda y limpia la sintaxis', () {
      final uri = buildProductSearchUri('jamón: "serrano"');
      expect(
        uri.queryParameters['q'],
        'jamón serrano countries:"en:spain"',
      );
    });
  });

  test('offStoreTag traduce las claves del hogar', () {
    expect(offStoreTag('elcorteingles'), 'el-corte-ingles');
    expect(offStoreTag('mercadona'), 'mercadona');
    expect(offStoreTag('otro'), isNull);
    expect(offStoreTag(null), isNull);
  });

  test(
    'parseProductSearch prefiere el nombre en español, limpia y deduplica',
    () {
      final products = parseProductSearch(
        _off([
          {
            'code': '1',
            'product_name_es': 'Leche semidesnatada',
            'product_name': 'Semi-skimmed milk',
            'brands': 'Hacendado, Mercadona',
            'quantity': '1 l',
            'image_front_small_url': 'https://img/1.jpg',
          },
          {'code': '2', 'product_name': '', 'brands': 'X'},
          {
            'code': '3',
            'product_name_es': 'Leche semidesnatada',
            'brands': 'Hacendado',
          },
          {'code': '4', 'product_name': 'Yogur griego'},
        ]),
      );
      expect(products.map((p) => p.code), ['1', '4']);
      expect(products.first.brand, 'Hacendado');
      expect(products.first.displayName, 'Leche semidesnatada · Hacendado');
      expect(products.first.imageUrl, 'https://img/1.jpg');
      expect(products.last.displayName, 'Yogur griego');
    },
  );

  test('parseProductSearch acepta marcas en lista (search-a-licious)', () {
    final products = parseProductSearch(
      _off([
        {
          'code': '1',
          'product_name': 'Jamón serrano',
          'brands': ['Hacendado', 'Mercadona'],
        },
      ]),
    );
    expect(products.single.brand, 'Hacendado');
  });

  test('parsePackageQuantity entiende los formatos habituales', () {
    expect(parsePackageQuantity('1 l'), (quantity: 1.0, unit: 'litros'));
    expect(parsePackageQuantity('500 g'), (quantity: 500.0, unit: 'g'));
    expect(parsePackageQuantity('1,5 kg'), (quantity: 1.5, unit: 'kg'));
    expect(parsePackageQuantity('33 cl'), (quantity: 330.0, unit: 'ml'));
    expect(parsePackageQuantity('pack de 6'), isNull);
    expect(parsePackageQuantity('6 x 125 g'), (quantity: 750.0, unit: 'g'));
    expect(parsePackageQuantity('4 × 33 cl'), (quantity: 1320.0, unit: 'ml'));
    expect(parsePackageQuantity('6 x 1,5 l'), (quantity: 9.0, unit: 'litros'));
    expect(parsePackageQuantity('6 x 12 fl oz'), (
      quantity: 2129.0,
      unit: 'ml',
    ));
    expect(parsePackageQuantity('16 oz'), (quantity: 454.0, unit: 'g'));
    expect(parsePackageQuantity('1 lb'), (quantity: 454.0, unit: 'g'));
    expect(parsePackageQuantity('12 fl oz'), (quantity: 355.0, unit: 'ml'));
    expect(parsePackageQuantity('1 gal'), (quantity: 3785.0, unit: 'ml'));
    expect(parsePackageQuantity(null), isNull);
  });

  test(
    'offStoreTag y búsqueda OFF soportan países e idiomas internacionales',
    () {
      addTearDown(() => HomeCountry.current.value = Country.of('ES'));

      expect(offStoreTag('rewe'), 'rewe');
      expect(offStoreTag('leclerc'), 'e-leclerc');
      expect(offStoreTag('esselunga'), 'esselunga');
      expect(offStoreTag('pingodoce'), 'pingo-doce');
      expect(offStoreTag('tesco'), 'tesco');
      expect(offStoreTag('mands'), 'marks-spencer');
      expect(offStoreTag('walmart'), 'walmart');
      expect(offStoreTag('traderjoes'), 'trader-joes');
      expect(offStoreTag('bodegaaurrera'), 'bodega-aurrera');
      expect(offStoreTag('konzum'), 'konzum');
      expect(offStoreTag('billa'), 'billa');

      HomeCountry.current.value = Country.of('DE');
      final uriDe = buildProductSearchUri(
        'milch',
        storeTag: offStoreTag('rewe'),
      );
      expect(
        uriDe.queryParameters['q'],
        'milch countries:"en:germany" stores:"rewe"',
      );
      expect(uriDe.queryParameters['langs'], 'de');
      expect(uriDe.queryParameters['fields'], contains('product_name_de'));
      final parsedDe = parseProductSearch(
        _off([
          {
            'code': 'de1',
            'product_name_de': 'Vollmilch',
            'product_name_en': 'Whole milk',
            'brands': 'JA!',
          },
        ]),
      );
      expect(parsedDe.single.name, 'Vollmilch');

      HomeCountry.current.value = Country.of('GB');
      final uriGb = buildProductSearchUri(
        'milk',
        storeTag: offStoreTag('tesco'),
      );
      expect(
        uriGb.queryParameters['q'],
        'milk countries:"en:united-kingdom" stores:"tesco"',
      );
      expect(uriGb.queryParameters['langs'], 'en');
      final parsedGb = parseProductSearch(
        _off([
          {
            'code': 'gb1',
            'product_name_en': 'Semi-skimmed milk',
            'product_name_es': 'Leche semi',
            'brands': 'Tesco',
          },
        ]),
      );
      expect(parsedGb.single.name, 'Semi-skimmed milk');
    },
  );

  test('los catálogos son los del país del hogar', () {
    addTearDown(() => HomeCountry.current.value = Country.of('ES'));
    expect(catalogSearchOrder('bonarea').first, 'bonarea');
    expect(catalogKeyFor('gadis'), 'gadis');
    expect(catalogKeyFor('condis'), 'condis');
    expect(catalogKeyFor('hiperdino'), 'hiperdino');
    expect(catalogKeyFor('elcorteingles'), 'elcorteingles');
    expect(catalogKeyFor('eroski'), 'eroski');
    expect(catalogKeyFor('caprabo'), 'caprabo');
    expect(catalogKeyFor('carrefour'), 'carrefour');
    expect(catalogKeyFor('alcampo'), 'alcampo');
    expect(catalogKeyFor('bonpreu'), 'bonpreu');
    expect(catalogSearchOrder('gadis').first, 'gadis');
    expect(catalogSearchOrder('condis').first, 'condis');
    expect(catalogSearchOrder('hiperdino').first, 'hiperdino');
    expect(catalogSearchOrder('elcorteingles').first, 'elcorteingles');
    expect(catalogSearchOrder('eroski').first, 'eroski');
    expect(catalogSearchOrder('caprabo').first, 'caprabo');
    HomeCountry.current.value = Country.of('PT');
    expect(catalogSearchOrder('auchan'), ['auchan', 'pingodoce', 'lidl_pt']);
    // "auchan" de Francia no busca en el catálogo de Portugal.
    HomeCountry.current.value = Country.of('FR');
    expect(catalogSearchOrder('auchan'), ['lidl_fr']);
    // Lidl de Francia busca en su propio catálogo.
    expect(catalogSearchOrder('lidl'), ['lidl_fr']);
    expect(catalogKeyFor('lidl'), 'lidl_fr');
    HomeCountry.current.value = Country.of('IT');
    expect(catalogSearchOrder('conad'), ['coop_it', 'carrefour_it', 'lidl_it']);
    expect(catalogKeyFor('coop'), 'coop_it');
    expect(catalogKeyFor('carrefour'), 'carrefour_it');
    HomeCountry.current.value = Country.of('GB');
    expect(catalogKeyFor('morrisons'), 'morrisons');
    expect(catalogSearchOrder('tesco'), ['morrisons']);
    HomeCountry.current.value = Country.of('HR');
    expect(catalogKeyFor('konzum'), 'konzum');
    expect(catalogSearchOrder('plodine'), ['konzum']);
    HomeCountry.current.value = Country.of('BA');
    expect(catalogKeyFor('dm'), 'dm_ba');
    expect(catalogKeyFor('konzum'), 'konzum');
    expect(catalogSearchOrder('bingo'), ['dm_ba', 'konzum']);
    HomeCountry.current.value = Country.of('DE');
    expect(catalogKeyFor('dm'), 'dm_de');
  });

  test('después del principal van los demás súper del hogar', () {
    // Lidl principal y luego un súper sin catálogo y bonÀrea: bonÀrea va
    // antes que Mercadona, que no es de este hogar.
    final order = catalogSearchOrder('lidl', ['lidl', 'otro_super', 'bonarea']);
    expect(order.take(2), ['lidl', 'bonarea']);
    expect(order, contains('mercadona'));
    expect(order.toSet().length, order.length);
    expect(homeCatalogs(null, ['otro_super', 'sin_catalogo']), isEmpty);
  });

  group('bestCatalogMatch', () {
    test('elige el producto de catálogo que es justo lo buscado', () {
      final best = bestCatalogMatch('cerveza', const [
        SupermarketProduct(
          code: 'mercadona:1',
          name: 'Cerveza Heineken',
          price: 0.68,
          imageUrl: 'https://prod-mercadona.imgix.net/heineken.jpg',
        ),
        SupermarketProduct(code: 'mercadona:2', name: 'Patatas fritas'),
      ]);
      expect(best, isNotNull);
      expect(best!.name, 'Cerveza Heineken');
      expect(best.price, 0.68);
      expect(best.imageUrl, 'https://prod-mercadona.imgix.net/heineken.jpg');
    });

    test('devuelve null si nada encaja con lo buscado', () {
      final best = bestCatalogMatch('cerveza', const [
        SupermarketProduct(code: 'mercadona:1', name: 'Agua mineral'),
        SupermarketProduct(code: 'mercadona:2', name: 'Zumo de naranja'),
      ]);
      expect(best, isNull);
    });

    test('a igualdad de puntuación, gana el que trae precio y foto', () {
      final best = bestCatalogMatch('leche', const [
        // Mismo score (0 palabras de más) pero sin precio ni foto.
        SupermarketProduct(code: 'off:1', name: 'Leche'),
        SupermarketProduct(
          code: 'mercadona:1',
          name: 'Leche',
          price: 1.05,
          imageUrl: 'https://prod-mercadona.imgix.net/leche.jpg',
        ),
      ]);
      expect(best, isNotNull);
      expect(best!.code, 'mercadona:1');
      expect(best.price, 1.05);
    });

    test('confidentProductPhoto usa el mismo producto más probable', () {
      const products = [
        SupermarketProduct(
          code: 'mercadona:1',
          name: 'Cerveza Heineken',
          price: 0.68,
          imageUrl: 'https://prod-mercadona.imgix.net/heineken.jpg',
        ),
      ];
      expect(
        confidentProductPhoto('cerveza', products),
        bestCatalogMatch('cerveza', products)!.imageUrl,
      );
    });

    test(
      'confidentProductPhoto no pierde foto si el top por tie-break no la trae',
      () {
        // El top elegido por bestCatalogMatch es el de catálogo con precio
        // (sin foto); otro producto empatado en score sí trae foto de OFF.
        // confidentProductPhoto debe devolver esa foto, no null.
        const products = [
          SupermarketProduct(code: 'mercadona:1', name: 'Leche', price: 1.05),
          SupermarketProduct(
            code: 'off:9',
            name: 'Leche',
            imageUrl:
                'https://images.openfoodfacts.org/images/products/111/front_es.3.200.jpg',
          ),
        ];
        // El top por tie-break es el que tiene precio (sin foto).
        expect(bestCatalogMatch('leche', products)!.code, 'mercadona:1');
        expect(bestCatalogMatch('leche', products)!.imageUrl, isNull);
        // Pero la foto se encuentra en el otro empatado: nunca menos fotos.
        expect(
          confidentProductPhoto('leche', products),
          'https://images.openfoodfacts.org/images/products/111/front_es.3.200.jpg',
        );
      },
    );

    test('confidentProductPhoto devuelve la foto del top cuando la trae', () {
      const products = [
        SupermarketProduct(
          code: 'mercadona:1',
          name: 'Leche',
          price: 1.05,
          imageUrl: 'https://prod-mercadona.imgix.net/leche.jpg',
        ),
        SupermarketProduct(
          code: 'off:9',
          name: 'Leche',
          imageUrl:
              'https://images.openfoodfacts.org/images/products/111/front_es.3.200.jpg',
        ),
      ];
      expect(
        confidentProductPhoto('leche', products),
        'https://prod-mercadona.imgix.net/leche.jpg',
      );
    });
  });

  group('ProductSearchService.search', () {
    test('si el súper no tiene resultados, busca en todos', () async {
      final calls = <Uri>[];
      final client = MockClient((req) async {
        calls.add(req.url);
        final inStore = req.url.queryParameters['q']!.contains('stores:');
        return http.Response.bytes(
          utf8.encode(
            jsonEncode(
              _off(
                !inStore
                    ? [
                        {'code': '9', 'product_name': 'Kéfir'},
                      ]
                    : [],
              ),
            ),
          ),
          200,
        );
      });
      final r = await ProductSearchService(
        client: client,
      ).search('kéfir', supermarketKey: 'lidl');
      expect(calls, hasLength(2));
      expect(r.filteredByStore, isFalse);
      expect(r.products.single.name, 'Kéfir');
    });

    test('cachea y frena las búsquedas seguidas', () async {
      var calls = 0;
      final client = MockClient((req) async {
        calls++;
        return http.Response(jsonEncode(_off([])), 200);
      });
      final service = ProductSearchService(client: client);
      await service.search('pan');
      await service.search('pan');
      expect(calls, 1);
      for (var i = 0; i < 7; i++) {
        await service.search('producto $i');
      }
      expect(calls, 8);
      final r = await service.search('uno más');
      expect(r.throttled, isTrue);
      expect(calls, 8);
    });

    test('las fotos en segundo plano no agotan las búsquedas', () async {
      var calls = 0;
      final client = MockClient((req) async {
        calls++;
        return http.Response(jsonEncode(_off([])), 200);
      });
      final service = ProductSearchService(client: client);
      for (var i = 0; i < 10; i++) {
        await service.search('foto $i', background: true);
      }
      expect(calls, 4);
      final r = await service.search('zanahoria');
      expect(r.throttled, isFalse);
      expect(calls, 5);
    });

    test('sin conexión no lanza y lo dice', () async {
      final client = MockClient(
        (_) async => throw http.ClientException('sin red'),
      );
      final r = await ProductSearchService(client: client).search('arroz');
      expect(r.failed, isTrue);
      expect(r.offline, isTrue);
      expect(r.products, isEmpty);
    });

    test('si OFF falla no es falta de conexión', () async {
      final client = MockClient((_) async => http.Response('caído', 503));
      final r = await ProductSearchService(client: client).search('arroz');
      expect(r.failed, isTrue);
      expect(r.offline, isFalse);
    });

    test('Mercadona: usa su catálogo sin llamar a OFF', () async {
      var calls = 0;
      final client = MockClient((_) async {
        calls++;
        return http.Response(jsonEncode(_off([])), 200);
      });
      final r = await ProductSearchService(
        client: client,
        catalog: (q, store, {freshOnly = false}) async => [
          if (store == 'mercadona')
            const SupermarketProduct(
              code: 'mercadona:1',
              name: 'Leche entera Hacendado',
              quantity: '1 l',
              price: 1.15,
            ),
        ],
      ).search('leche', supermarketKey: 'mercadona');
      expect(calls, 0);
      expect(r.filteredByStore, isTrue);
      expect(r.products.single.price, 1.15);
      expect(r.products.single.store, 'mercadona');
    });

    test('súper sin catálogo: busca en los catálogos oficiales, el suyo '
        'primero, sin llamar a OFF', () async {
      var calls = 0;
      final asked = <String>[];
      final r = await ProductSearchService(
        client: MockClient((_) async {
          calls++;
          return http.Response(jsonEncode(_off([])), 200);
        }),
        catalog: (q, store, {freshOnly = false}) async {
          asked.add(store);
          return [
            if (store != 'mercadona')
              SupermarketProduct(code: '$store:1', name: 'Queso azul'),
          ];
        },
      ).search('queso azul', supermarketKey: 'dia');
      expect(calls, 0);
      expect(asked.first, 'dia');
      expect(asked, containsAll(['mercadona', 'consum']));
      expect(r.products.map((p) => p.store), [
        'dia',
        'consum',
        'bonarea',
        'lidl',
        'ahorramas',
        'bm',
        'aldi',
        'gadis',
        'condis',
        'hiperdino',
        'elcorteingles',
        'eroski',
        'caprabo',
        'carrefour',
        'alcampo',
        'bonpreu',
      ]);
      expect(r.filteredByStore, isTrue);
    });

    test('Open Food Facts va siempre detrás de los catálogos', () async {
      final r = await ProductSearchService(
        client: MockClient((req) async {
          final inStore = req.url.queryParameters['q']!.contains('stores:');
          return http.Response.bytes(
            utf8.encode(
              jsonEncode(
                _off(
                  inStore
                      ? const []
                      : [
                          {'code': '9', 'product_name': 'Espinacas frescas'},
                        ],
                ),
              ),
            ),
            200,
          );
        }),
        catalog: (q, store, {freshOnly = false}) async => [
          if (store == 'mercadona')
            const SupermarketProduct(
              code: 'mercadona:1',
              name: 'Crema de espinacas',
            ),
        ],
      ).search('espinacas frescas', supermarketKey: 'bonarea');
      expect(r.products.map((p) => p.code), ['mercadona:1', '9']);
      expect(r.filteredByStore, isFalse);
    });

    test('si el catálogo falla o no lo tiene, sigue con OFF', () async {
      var calls = 0;
      final client = MockClient((_) async {
        calls++;
        return http.Response.bytes(
          utf8.encode(
            jsonEncode(
              _off([
                {'code': '9', 'product_name': 'Kéfir'},
              ]),
            ),
          ),
          200,
        );
      });
      final r = await ProductSearchService(
        client: client,
        catalog: (q, store, {freshOnly = false}) async =>
            throw Exception('sin red'),
      ).search('kéfir', supermarketKey: 'mercadona');
      expect(calls, greaterThan(0));
      expect(r.products.single.name, 'Kéfir');
    });

    test('foto de frescos del súper para lo genérico', () async {
      bool? fresh;
      final service = ProductSearchService(
        client: MockClient((_) async => http.Response('', 500)),
        catalog: (q, store, {freshOnly = false}) async {
          fresh = freshOnly;
          return [
            const SupermarketProduct(
              code: 'mercadona:1',
              name: 'Cebolla tierna',
              imageUrl: 'https://prod-mercadona.imgix.net/a.jpg',
            ),
          ];
        },
      );
      expect(
        await service.freshPhoto('cebolla', 'mercadona'),
        'https://prod-mercadona.imgix.net/a.jpg',
      );
      expect(fresh, isTrue);
      expect(await service.freshPhoto('patata', 'mercadona'), isNull);
    });

    test('la caché se separa por país del hogar', () async {
      addTearDown(() => HomeCountry.current.value = Country.of('ES'));
      final queries = <String>[];
      final client = MockClient((req) async {
        final q = req.url.queryParameters['q'] ?? '';
        queries.add(q);
        final isDe = q.contains('en:germany');
        return http.Response.bytes(
          utf8.encode(
            jsonEncode(
              _off([
                {
                  'code': isDe ? 'de-1' : 'es-1',
                  'product_name': isDe ? 'Leche DE' : 'Leche ES',
                },
              ]),
            ),
          ),
          200,
        );
      });
      final service = ProductSearchService(client: client);
      HomeCountry.current.value = Country.of('ES');
      final es = await service.search('leche');
      HomeCountry.current.value = Country.of('DE');
      final de = await service.search('leche');

      expect(queries, hasLength(2));
      expect(es.products.single.name, 'Leche ES');
      expect(de.products.single.name, 'Leche DE');
    });
  });

  test('bolsas de basura: "bolsa" cuenta y el tamaño no', () {
    const bag = SupermarketProduct(
      code: 'mercadona:1',
      name: 'Bolsas de basura 30L Bosque Verde perfumadas',
    );
    expect(isProductFor('Bolsas de basura', bag), isTrue);
    expect(isProductFor('bolsa de basura', bag), isTrue);
    const box = SupermarketProduct(
      code: 'mercadona:2',
      name: 'Recipiente de plástico redondo 1L Bosque Verde',
    );
    expect(isProductFor('Bolsa de plástico', box), isFalse);
  });

  test('las filas de Open Food Facts del catálogo se reconocen y son de su súper', () {
    expect(isOffCatalogId('off:4056489123456'), isTrue);
    expect(isOffCatalogId('11000881'), isFalse);
    expect(isOffCatalogId(null), isFalse);
    final p = catalogProductFromRow('lidl', {
      'product_id': 'off:4056489123456',
      'name': 'Yogur griego Milbona 4 x 125 g',
    });
    expect(p.store, 'lidl');
    expect(p.price, isNull);
  });

  test('las marcas de OFF en etiqueta se enseñan bonitas', () {
    expect(offBrandLabel('xx:chef-select'), 'Chef Select');
    expect(offBrandLabel('Milbona'), 'Milbona');
    expect(offBrandLabel(null), isNull);
    final products = parseProductSearch({
      'hits': [
        {
          'code': '00239851',
          'product_name_es': 'Crema fresca de verduras',
          'brands': ['xx:chef-select'],
        },
      ],
    }, lang: 'es');
    expect(products.single.brand, 'Chef Select');
  });
}
