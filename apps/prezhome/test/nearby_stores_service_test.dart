import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:prezhome/services/home_country.dart';
import 'package:prezhome/models/country.dart';
import 'package:prezhome/services/nearby_stores_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    HomeCountry.current.value = Country.all.first; // ES
  });

  group('matchOsmSupermarket', () {
    test('reconoce cadenas de Barcelona, Bilbao, Canarias y extranjeras', () {
      expect(
        matchOsmSupermarket({'brand': 'Condis', 'name': 'Condis'}),
        'condis',
      );
      expect(matchOsmSupermarket({'name': 'BonÀrea'}), 'bonarea');
      expect(matchOsmSupermarket({'name': 'Charter'}), 'consum');
      expect(matchOsmSupermarket({'brand': 'Caprabo'}), 'caprabo');
      expect(matchOsmSupermarket({'brand': 'Mercadona'}), 'mercadona');
      expect(matchOsmSupermarket({'brand': 'Dia'}), 'dia');
      expect(matchOsmSupermarket({'brand': 'Aldi'}), 'aldi');
      expect(matchOsmSupermarket({'brand': 'Lidl'}), 'lidl');

      expect(matchOsmSupermarket({'brand': 'BM Supermercados'}), 'bm');
      expect(matchOsmSupermarket({'brand': 'BM'}), 'bm');
      expect(matchOsmSupermarket({'brand': 'Eroski City'}), 'eroski');
      expect(matchOsmSupermarket({'brand': 'Supercor'}), 'elcorteingles');

      expect(matchOsmSupermarket({'brand': 'SuperDino'}), 'hiperdino');
      expect(matchOsmSupermarket({'brand': 'Hipercor'}), 'elcorteingles');

      // Continente Bom Dia no puede caer en Dia.
      expect(
        matchOsmSupermarket({'brand': 'Continente Bom Dia'}, countryCode: 'PT'),
        'continente',
      );
      expect(
        matchOsmSupermarket({'brand': 'Pingo Doce'}, countryCode: 'PT'),
        'pingodoce',
      );
      expect(
        matchOsmSupermarket({'name': 'My Auchan'}, countryCode: 'PT'),
        'auchan',
      );

      expect(
        matchOsmSupermarket({'brand': 'REWE City'}, countryCode: 'DE'),
        'rewe',
      );
      expect(
        matchOsmSupermarket({'brand': 'E.Leclerc'}, countryCode: 'FR'),
        'leclerc',
      );
      expect(
        matchOsmSupermarket({'brand': 'Super U'}, countryCode: 'FR'),
        'superu',
      );
    });

    test('ignora comercios independientes y palabras sueltas no de cadena', () {
      expect(matchOsmSupermarket({'name': 'Supermercat El Barri'}), isNull);
      expect(matchOsmSupermarket({'name': 'Alimentación López'}), isNull);
      expect(matchOsmSupermarket({'name': 'Supermarket 24h'}), isNull);
      expect(matchOsmSupermarket({'name': 'Frutería Buen Día'}), isNull);
    });
  });

  group('distancia y parseOverpassSupermarkets', () {
    test('haversineMeters y formatDistance formatean en m y km', () {
      final meters = haversineMeters(41.3874, 2.1686, 41.3904, 2.1686);
      expect(meters, inInclusiveRange(300, 360));
      expect(formatDistance(354), '350 m');
      expect(formatDistance(42), '42 m');
      expect(formatDistance(1420), '1,4 km');
      expect(formatDistance(2000), '2 km');
    });

    test('agrupa por cadena, toma distancia mínima y ordena cerca primero', () {
      final body = jsonEncode({
        'elements': [
          {
            'type': 'node',
            'lat': 41.4000,
            'lon': 2.1686,
            'tags': {'brand': 'Mercadona'},
          },
          {
            'type': 'node',
            'lat': 41.3905,
            'lon': 2.1686,
            'tags': {'brand': 'Condis'},
          },
          {
            'type': 'way',
            'center': {'lat': 41.3950, 'lon': 2.1686},
            'tags': {'brand': 'Condis'},
          },
          {
            'type': 'node',
            'lat': 41.3910,
            'lon': 2.1686,
            'tags': {'name': 'Colmado Paqui'},
          },
        ],
      });
      final parsed = parseOverpassSupermarkets(
        body,
        41.3874,
        2.1686,
        countryCode: 'ES',
      );
      expect(parsed.map((s) => s.key).toList(), ['condis', 'mercadona']);
      expect(parsed.first.branchCount, 2);
      expect(parsed.first.distanceMeters, inInclusiveRange(320, 370));
      expect(parsed.last.branchCount, 1);
    });
  });

  group('spanishRegionalStores', () {
    test('refleja las cadenas reales por comunidad autónoma', () {
      final cat = spanishRegionalStores('Cataluña');
      expect(cat, containsAll(['condis', 'bonarea', 'consum', 'caprabo']));
      expect(cat, isNot(anyOf('bm', 'gadis', 'hiperdino', 'ahorramas')));

      final can = spanishRegionalStores('Las Palmas');
      expect(can, contains('hiperdino'));
      expect(can, isNot(anyOf('bm', 'gadis', 'condis')));

      expect(spanishRegionalStores('Galicia'), contains('gadis'));
      expect(
        spanishRegionalStores('País Vasco'),
        containsAll(['bm', 'eroski']),
      );
      expect(spanishRegionalStores('Madrid'), containsAll(['ahorramas', 'bm']));
    });
  });

  group('NearbyStoresService', () {
    test('findNearCoordinates resuelve Barcelona y Lisboa (PT)', () async {
      final client = MockClient((req) async {
        final url = req.url.toString();
        if (url.contains('nominatim.openstreetmap.org/reverse')) {
          final isLisbon = req.url.queryParameters['lat'] == '38.7223';
          return http.Response(
            jsonEncode(
              isLisbon
                  ? {
                      'address': {
                        'city': 'Lisboa',
                        'country_code': 'pt',
                        'state': 'Lisboa',
                      },
                    }
                  : {
                      'address': {
                        'city': 'Barcelona',
                        'country_code': 'es',
                        'state': 'Catalunya',
                      },
                    },
            ),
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
                'lat': 41.3910,
                'lon': 2.1686,
                'tags': {'brand': 'Mercadona'},
              },
              {
                'type': 'node',
                'lat': 41.3920,
                'lon': 2.1686,
                'tags': {'brand': 'Alcampo'},
              },
            ],
          }),
          200,
        );
      });

      final service = NearbyStoresService(
        client: client,
        fetchPosition: () async => (lat: 41.3874, lon: 2.1686),
        overpassEndpoints: ['https://overpass-1.example/api'],
        localStoresNear: (lat, lon) async => lat > 41
            ? const [
                NearbyStore(key: 'tienda:Fruites Pep', distanceMeters: 300),
              ]
            : const [],
      );
      final bcn = await service.findNearCurrentLocation();
      expect(bcn.placeLabel, 'Barcelona');
      expect(bcn.countryCode, 'ES');
      expect(bcn.source, NearbySource.overpass);
      expect(bcn.storeKeys, [
        'condis',
        'mercadona',
        'alcampo',
        'tienda:Fruites Pep',
      ]);
      expect(bcn.catalogKeys, ['condis', 'mercadona', 'alcampo']);

      final pt = await service.findNearCoordinates(38.7223, -9.1393);
      expect(pt.placeLabel, 'Lisboa');
      expect(pt.countryCode, 'PT');
      expect(pt.catalogKeys, ['pingodoce', 'auchan', 'lidl_pt']);
    });

    test('cambia de mirror si el primero falla con 504', () async {
      final calls = <String>[];
      final client = MockClient((req) async {
        final u = req.url.toString();
        calls.add(u);
        if (u.contains('nominatim')) {
          return http.Response(
            jsonEncode({
              'address': {'city': 'Barcelona', 'country_code': 'es'},
            }),
            200,
          );
        }
        if (u.contains('mirror1')) {
          return http.Response('Gateway Time-out', 504);
        }
        return http.Response(
          jsonEncode({
            'elements': [
              {
                'type': 'node',
                'lat': 41.39,
                'lon': 2.17,
                'tags': {'brand': 'Mercadona'},
              },
              {
                'type': 'node',
                'lat': 41.391,
                'lon': 2.17,
                'tags': {'brand': 'Condis'},
              },
              {
                'type': 'node',
                'lat': 41.392,
                'lon': 2.17,
                'tags': {'brand': 'Lidl'},
              },
            ],
          }),
          200,
        );
      });

      final service = NearbyStoresService(
        client: client,
        overpassEndpoints: [
          'https://mirror1.example/api',
          'https://mirror2.example/api',
        ],
      );
      final res = await service.findNearCoordinates(41.3874, 2.1686);
      expect(calls.any((c) => c.contains('mirror1')), isTrue);
      expect(calls.any((c) => c.contains('mirror2')), isTrue);
      expect(res.source, NearbySource.overpass);
      expect(res.storeKeys, containsAll(['mercadona', 'condis', 'lidl']));
    });

    test(
      'amplía de 5 km a 15 km cuando encuentra menos de 3 cadenas',
      () async {
        final radii = <String>[];
        final client = MockClient((req) async {
          if (req.url.toString().contains('nominatim')) {
            return http.Response(
              jsonEncode({
                'address': {
                  'town': 'Ripoll',
                  'country_code': 'es',
                  'state': 'Catalunya',
                },
              }),
              200,
            );
          }
          final q = req.bodyFields['data'] ?? req.body;
          radii.add(q);
          if (q.contains('around:5000,')) {
            return http.Response(
              jsonEncode({
                'elements': [
                  {
                    'type': 'node',
                    'lat': 42.20,
                    'lon': 2.19,
                    'tags': {'brand': 'BonÀrea'},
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
                  'lat': 42.20,
                  'lon': 2.19,
                  'tags': {'brand': 'BonÀrea'},
                },
                {
                  'type': 'node',
                  'lat': 42.15,
                  'lon': 2.22,
                  'tags': {'brand': 'Esclat'},
                },
                {
                  'type': 'node',
                  'lat': 42.14,
                  'lon': 2.23,
                  'tags': {'brand': 'Mercadona'},
                },
                {
                  'type': 'node',
                  'lat': 42.13,
                  'lon': 2.24,
                  'tags': {'brand': 'Consum'},
                },
              ],
            }),
            200,
          );
        });

        final service = NearbyStoresService(
          client: client,
          overpassEndpoints: ['https://mirror.example/api'],
        );
        final res = await service.findNearCoordinates(42.20, 2.19);
        expect(radii.length, 2);
        expect(radii.first, contains('around:5000,'));
        expect(radii.last, contains('around:15000,'));
        expect(res.storeKeys, ['bonarea', 'bonpreu', 'mercadona', 'consum']);
      },
    );

    test(
      'cae a respaldo regional si todos los mirrors de Overpass fallan',
      () async {
        final client = MockClient((req) async {
          if (req.url.toString().contains('nominatim')) {
            return http.Response(
              jsonEncode({
                'address': {
                  'city': 'Barcelona',
                  'country_code': 'es',
                  'state': 'Cataluña',
                },
              }),
              200,
            );
          }
          return http.Response('Service Unavailable', 503);
        });

        final service = NearbyStoresService(
          client: client,
          overpassEndpoints: ['https://down.example/api'],
        );
        final res = await service.findNearCoordinates(41.3874, 2.1686);
        expect(res.source, NearbySource.regionFallback);
        expect(res.storeKeys, containsAll(['condis', 'bonarea', 'consum']));
        expect(res.storeKeys, isNot(contains('bm')));
      },
    );

    test(
      'findNearQuery busca ciudad y código postal y detecta placeNotFound',
      () async {
        final seenCountries = <String?>[];
        final client = MockClient((req) async {
          if (req.url.path == '/search') {
            seenCountries.add(req.url.queryParameters['countrycodes']);
            final q = req.url.queryParameters['q'];
            if (q == 'NarniaXYZ') return http.Response('[]', 200);
            return http.Response(
              jsonEncode([
                {
                  'lat': '41.3963',
                  'lon': '2.1620',
                  'name': 'Barcelona',
                  'address': {
                    'city': 'Barcelona',
                    'state': 'Cataluña',
                    'country_code': 'es',
                  },
                },
              ]),
              200,
            );
          }
          return http.Response(
            jsonEncode({
              'elements': [
                {
                  'type': 'node',
                  'lat': 41.397,
                  'lon': 2.162,
                  'tags': {'brand': 'Condis'},
                },
                {
                  'type': 'node',
                  'lat': 41.398,
                  'lon': 2.163,
                  'tags': {'brand': 'Lidl'},
                },
                {
                  'type': 'node',
                  'lat': 41.399,
                  'lon': 2.164,
                  'tags': {'brand': 'Consum'},
                },
              ],
            }),
            200,
          );
        });

        final service = NearbyStoresService(
          client: client,
          overpassEndpoints: ['https://mirror.example/api'],
        );
        final city = await service.findNearQuery('Barcelona');
        expect(city.placeLabel, 'Barcelona');
        expect(seenCountries.last, isNull);

        final postal = await service.findNearQuery('08008');
        expect(postal.placeLabel, 'Barcelona');
        expect(seenCountries.last, 'es');

        await expectLater(
          () => service.findNearQuery('NarniaXYZ'),
          throwsA(
            isA<NearbyLocationException>().having(
              (e) => e.kind,
              'kind',
              NearbyLocationErrorKind.placeNotFound,
            ),
          ),
        );
      },
    );

    test(
      'guarda y recupera caché de NearbyStoresResult y CompareScope',
      () async {
        final service = NearbyStoresService();
        await service.saveScope(CompareScope.nearby);
        expect(await service.loadSavedScope(), CompareScope.nearby);

        final sample = NearbyStoresResult(
          placeLabel: 'Barcelona',
          countryCode: 'ES',
          region: 'Cataluña',
          lat: 41.3874,
          lon: 2.1686,
          stores: const [
            NearbyStore(key: 'condis', distanceMeters: 350, branchCount: 4),
            NearbyStore(key: 'mercadona', distanceMeters: 520, branchCount: 2),
          ],
          source: NearbySource.overpass,
          fetchedAt: DateTime(2026, 12, 4, 10, 0),
        );
        await service.saveCachedNearby(sample);
        final loaded = await service.loadCachedNearby();
        expect(loaded, isNotNull);
        expect(loaded!.placeLabel, 'Barcelona');
        expect(loaded.storeKeys, ['condis', 'mercadona']);
        expect(loaded.distancesByStore, {'condis': 350, 'mercadona': 520});
      },
    );
  });
}
