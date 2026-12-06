import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/services/balanced_week.dart';

void main() {
  final data = {
    'recipes': [
      {
        'key': 'r1',
        'title': 'Lentejas con verduras',
        'meal_types': ['lunch', 'raro'],
        'servings': '4',
        'calories_per_serving': 480.4,
        'protein_grams': '22,5',
      },
      {
        'key': 'r2',
        'title': 'Merluza al horno',
        'meal_types': ['dinner'],
      },
      {'key': 'r3', 'title': 'Sin usar'},
      {'key': 'r4', 'title': '  '},
    ],
    'plan': [
      {'day': 1, 'meal_type': 'lunch', 'recipe': 'r1'},
      {'day': 1, 'meal_type': 'lunch', 'recipe': 'r2'},
      {'day': 1, 'meal_type': 'dinner', 'recipe': 'r2'},
      {'day': 8, 'meal_type': 'lunch', 'recipe': 'r1'},
      {'day': 2, 'meal_type': 'breakfast', 'recipe': 'r1'},
      {'day': 3, 'meal_type': 'lunch', 'recipe': 'r4'},
    ],
    'summary': ' Legumbre 3 veces ',
  };

  test('solo huecos pedidos, uno por comida, recetas usadas', () {
    final w = parseBalancedWeek(data, ['lunch', 'dinner'])!;
    expect(w.slots.length, 2);
    expect(w.slots.first.key, 'r1');
    expect(w.recipes.keys.toSet(), {'r1', 'r2'});
    expect(w.summary, 'Legumbre 3 veces');
  });

  test('sin plan válido devuelve null', () {
    expect(parseBalancedWeek({'error': 'x'}, ['lunch']), isNull);
    expect(parseBalancedWeek(data, ['snack']), isNull);
    expect(parseBalancedWeek('nada', ['lunch']), isNull);
  });

  test('receta de prueba con números tolerantes', () {
    final w = parseBalancedWeek(data, ['lunch', 'dinner'])!;
    final r = balancedRecipe(w.recipes['r1']!, 'h1');
    expect(r.trial, isTrue);
    expect(r.servings, 4);
    expect(r.calories, 480);
    expect(r.protein, 22.5);
    expect(r.mealTypes, ['lunch']);
    expect(balancedRecipe(w.recipes['r2']!, 'h1').mealTypes, ['dinner']);
  });
}
