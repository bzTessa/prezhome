import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/utils/shopping_display.dart';

void main() {
  group('shoppingQtyLabel', () {
    test('gramos', () => expect(shoppingQtyLabel(300, 'g'), '300 g'));
    test('unidades -> ud', () => expect(shoppingQtyLabel(4, 'unidad'), '4 ud'));
    test('1 comida en singular', () {
      expect(shoppingQtyLabel(1, 'comidas'), '1 comida');
      expect(shoppingQtyLabel(3, 'comidas'), '3 comidas');
    });
    test('un diente (singular)', () {
      expect(shoppingQtyLabel(1, 'diente'), '1 diente');
    });
    test('dos dientes (plural)', () {
      expect(shoppingQtyLabel(2, 'diente'), '2 dientes');
    });
    test(
      'decimal con coma',
      () => expect(shoppingQtyLabel(1.5, 'kg'), '1,5 kg'),
    );
    test('al gusto sin cantidad', () {
      expect(shoppingQtyLabel(null, 'al gusto'), 'al gusto');
    });
    test('sin cantidad ni expresión -> vacío', () {
      expect(shoppingQtyLabel(null, 'g'), '');
    });
  });

  group('inventoryQtyLabel', () {
    test('una unidad (singular)', () {
      expect(inventoryQtyLabel(1, 'unidad'), '1 unidad');
    });
    test('dos unidades (plural)', () {
      expect(inventoryQtyLabel(2, 'unidades'), '2 unidades');
    });
    test('ud se expande a unidad en singular', () {
      expect(inventoryQtyLabel(1, 'ud'), '1 unidad');
    });
    test('gramos', () => expect(inventoryQtyLabel(300, 'g'), '300 g'));
    test('kg con decimal y coma', () {
      expect(inventoryQtyLabel(1.5, 'kg'), '1,5 kg');
    });
    test('un bote (singular)', () {
      expect(inventoryQtyLabel(1, 'bote'), '1 bote');
    });
    test('dos botes (plural)', () {
      expect(inventoryQtyLabel(2, 'bote'), '2 botes');
    });
    test('sin cantidad ni expresión -> vacío', () {
      expect(inventoryQtyLabel(null, 'g'), '');
    });
    test('al gusto sin cantidad', () {
      expect(inventoryQtyLabel(null, 'al gusto'), 'al gusto');
    });
    test('nunca muestra 1.0', () {
      expect(inventoryQtyLabel(1, 'unidad').contains('1.0'), isFalse);
    });
  });

  group('shoppingCleanName', () {
    test('quita la marca Hacendado', () {
      expect(shoppingCleanName('Huevos camperos Hacendado'), 'Huevos camperos');
    });
    test('quita Mercadona y capitaliza', () {
      expect(shoppingCleanName('leche mercadona'), 'Leche');
    });
    test('nombre normal se mantiene (capitalizado)', () {
      expect(shoppingCleanName('espinacas frescas'), 'Espinacas frescas');
    });
    test('si todo era marca, no vacía: devuelve original', () {
      expect(shoppingCleanName('Hacendado'), 'Hacendado');
    });
  });

  group('shoppingQtyNext', () {
    test('sube y baja de uno en uno sin unidad o en unidades', () {
      expect(shoppingQtyNext(2, 'ud', up: true), 3);
      expect(shoppingQtyNext(2, null, up: false), 1);
      expect(shoppingQtyNext(null, null, up: true), 1);
    });

    test('g y ml de 100 en 100; kg y L de medio en medio', () {
      expect(shoppingQtyNext(250, 'g', up: false), 150);
      expect(shoppingQtyNext(1, 'kg', up: true), 1.5);
      expect(shoppingQtyNext(0.3, 'kg', up: true), 0.8);
    });

    test('no baja de un paso', () {
      expect(shoppingQtyNext(1, 'ud', up: false), isNull);
      expect(shoppingQtyNext(50, 'g', up: false), isNull);
      expect(shoppingQtyNext(null, null, up: false), isNull);
    });
  });

  group('envases del súper', () {
    test('cuenta en envases redondeando hacia arriba', () {
      expect(shoppingQtyLabel(350, 'ml', packSize: 200), '2 × 200 ml');
      expect(shoppingQtyLabel(400, 'ml', packSize: 200), '2 × 200 ml');
      expect(shoppingQtyLabel(1500, 'g', packSize: 1000), '2 × 1 kg');
    });
    test('+ y − van de envase en envase', () {
      expect(shoppingQtyNext(350, 'ml', up: true, packSize: 200), 600);
      expect(shoppingQtyNext(350, 'ml', up: false, packSize: 200), 200);
      expect(shoppingQtyNext(200, 'ml', up: false, packSize: 200), isNull);
    });
    test('mucho peso se lee en kg o L', () {
      expect(shoppingQtyLabel(2700, 'g'), '2,7 kg');
      expect(inventoryQtyLabel(1200, 'ml'), '1,2 L');
    });
    test('tamaño del catálogo en la unidad de la línea', () {
      expect(packSizeIn((quantity: 0.2, unit: 'litros'), 'ml'), 200);
      expect(packSizeIn((quantity: 0.5, unit: 'kg'), 'g'), 500);
      expect(packSizeIn((quantity: 500, unit: 'g'), 'ml'), isNull);
      expect(packSizeIn((quantity: 200, unit: 'ml'), 'unidad'), isNull);
    });
  });

  group('despensa: el mismo − / + para todo', () {
    test('lo que se cuenta va de uno en uno y bajar del último lo gasta', () {
      expect(pantryQtyNext(2, 'ud', up: false), 1);
      expect(pantryQtyNext(1, 'ud', up: false), isNull);
      expect(pantryQtyNext(1, 'ud', up: true), 2);
    });
    test('a peso: de envase en envase si se sabe lo que trae', () {
      expect(pantryQtyNext(800, 'g', up: false, packSize: 400), 400);
      expect(pantryQtyNext(370, 'g', up: false, packSize: 570), isNull);
      expect(pantryQtyNext(370, 'g', up: true, packSize: 570), 940);
      expect(pantryQtyLabel(800, 'g', packSize: 400), '2 × 400 g');
      expect(pantryQtyLabel(370, 'g', packSize: 570), '370 g');
    });
    test('a peso sin envase: de 100 en 100 g', () {
      expect(pantryQtyNext(300, 'g', up: false), 200);
      expect(pantryQtyNext(100, 'g', up: false), isNull);
    });
    test('por nivel: lleno, a medias, se acaba y gastado', () {
      expect(pantryQtyNext(1, 'ud', up: false, byLevel: true), 0.5);
      expect(pantryQtyNext(0.5, 'ud', up: false, byLevel: true), 0.25);
      expect(pantryQtyNext(0.25, 'ud', up: false, byLevel: true), isNull);
      expect(pantryQtyNext(0.25, 'ud', up: true, byLevel: true), 0.5);
      expect(pantryQtyNext(0.5, 'ud', up: true, byLevel: true), 1);
      expect(pantryQtyLabel(0.5, 'ud', byLevel: true), 'A medias');
      expect(pantryQtyLabel(0.25, 'ud', byLevel: true), 'Se acaba');
      expect(pantryQtyLabel(2, 'ud', byLevel: true), '2 ud');
    });
  });

  test('filetes en plural', () {
    expect(shoppingQtyLabel(2, 'filete'), '2 filetes');
    expect(shoppingQtyLabel(1, 'filete'), '1 filete');
  });
}
