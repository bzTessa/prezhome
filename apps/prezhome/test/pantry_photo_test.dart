import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/utils/pantry_photo.dart';

void main() {
  test('la zona sale de dónde está hecha la foto', () {
    expect(pantryPhotoPlace('nevera'), 'Nevera');
    expect(pantryPhotoPlace('Congelador'), 'Congelador');
    expect(pantryPhotoPlace('despensa'), 'Despensa');
    expect(pantryPhotoPlace('otro'), isNull);
    expect(pantryPhotoPlace(null), isNull);
  });

  test('junta repetidos, quita vacíos y cuenta al menos 1', () {
    final items = pantryPhotoItems([
      {'name': 'Yogur natural', 'quantity': 2},
      {'name': 'yogur Natural', 'quantity': 1},
      {'name': '  ', 'quantity': 3},
      {'name': 'Huevos', 'quantity': 0},
      'basura',
    ]);
    expect(items.map((e) => e.name), ['Yogur natural', 'Huevos']);
    expect(items.map((e) => e.quantity), [3, 1]);
  });

  test('lo que ya hay en casa se reconoce', () {
    expect(alreadyInPantry('Huevos', ['Huevos camperos', 'Leche']), isTrue);
    expect(alreadyInPantry('Tomate frito', ['Tomate']), isFalse);
  });
}
