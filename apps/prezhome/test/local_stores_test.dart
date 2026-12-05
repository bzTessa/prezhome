import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/models/supermarket.dart';
import 'package:prezhome/services/local_stores.dart';

void main() {
  test('una cadena de un ticket solo por palabras enteras', () {
    expect(Supermarket.fromMerchant('MERCADONA, S.A.')?.key, 'mercadona');
    expect(Supermarket.fromMerchant('BON AREA GUISSONA')?.key, 'bonarea');
    expect(Supermarket.fromMerchant('E.LECLERC')?.key, 'leclerc');
    expect(Supermarket.fromMerchant('HIPERCOR SA')?.key, 'elcorteingles');
    expect(Supermarket.fromMerchant('Frutas Valdivia'), isNull);
    expect(Supermarket.fromMerchant('CARNICERIA PACO S.L.'), isNull);
  });

  test('nombre y clave de una tienda propia desde el ticket', () {
    expect(
      Supermarket.cleanMerchantName('CARNICERIA PACO S.L. B12345678'),
      'Carniceria Paco',
    );
    expect(
      Supermarket.cleanMerchantName('FRUTAS DE LA HUERTA, S.C.P.'),
      'Frutas de la Huerta',
    );
    expect(Supermarket.cleanMerchantName('Verdulería Mari'), 'Verdulería Mari');
    expect(Supermarket.ownSlug('CARNICERÍA PACO, S.L.'), 'carniceria-paco');
    expect(Supermarket.ownSlug('Carnicería Paco'), 'carniceria-paco');
  });

  test('las claves de tienda propia casan entre ticket y hogar', () {
    final home = ['lidl', Supermarket.ownKey('Carnicería Paco')];
    expect(
      Supermarket.matchOwnKey('tienda:carniceria-paco', home),
      'tienda:Carnicería Paco',
    );
    expect(
      Supermarket.matchOwnKey('CARNICERIA PACO SL', home),
      'tienda:Carnicería Paco',
    );
    expect(Supermarket.matchOwnKey('tienda:fruteria-mari', home), isNull);
    expect(Supermarket.labelFor('tienda:Carnicería Paco'), 'Carnicería Paco');
    expect(Supermarket.labelFor('tienda:fruteria-mari'), 'Fruteria Mari');
    expect(
      Supermarket.byKey('tienda:Carnicería Paco')?.label,
      'Carnicería Paco',
    );
  });

  test('enlace a Maps de la ficha', () {
    const withPlace = LocalStore(name: 'Paco', lat: 40.4, lon: -3.7);
    expect(withPlace.mapsUri.queryParameters['query'], '40.4,-3.7');
    const noPlace = LocalStore(name: 'Paco', address: 'Calle Mayor 3');
    expect(noPlace.mapsUri.queryParameters['query'], 'Paco, Calle Mayor 3');
  });
}
