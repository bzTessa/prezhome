import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/models/recipe.dart';
import 'package:prezhome/services/recipe_adapter.dart';
import 'package:prezhome/widgets/plan_theme_sheet.dart';

void main() {
  final original = Recipe(
    id: 'r1',
    homeId: 'h1',
    title: 'Pasta con nata',
    servings: 2,
    calories: 700,
    externalImageUrl: 'https://example.com/pasta.jpg',
  );

  Map<String, dynamic> answer({bool sameLook = true}) => {
    'recipe': {
      'title': 'Pasta con leche evaporada',
      'same_look': sameLook,
      'servings': '2',
      'calories_per_serving': 540,
      'ingredients': [
        {'name': 'Pasta', 'quantity': 200, 'unit': 'g'},
        {'name': ' ', 'quantity': 1, 'unit': 'g'},
        {'name': 'Leche evaporada', 'quantity': '150', 'unit': 'ml'},
      ],
      'instructions': '1. Cocer.\n2. Mezclar.',
      'changes': [
        {'from': 'Nata', 'to': 'Leche evaporada', 'why': 'la tienes en casa'},
        {'from': '', 'to': ''},
      ],
      'note': '',
    },
  };

  test('lee la receta adaptada y descarta lo vacío', () {
    final a = parseAdaptation(answer(), fallbackServings: 4)!;
    expect(a.ingredients.map((i) => i.name), ['Pasta', 'Leche evaporada']);
    expect(a.ingredients.last.quantity, 150);
    expect(a.ingredients.last.position, 1);
    expect(a.changes, hasLength(1));
    expect(a.changes.single.to, 'Leche evaporada');
    expect(a.servings, 2);
  });

  test('sin cambios o sin ingredientes no hay adaptación', () {
    expect(parseAdaptation({'error': 'x'}, fallbackServings: 2), isNull);
    final noChanges = answer()..['recipe']['changes'] = [];
    expect(parseAdaptation(noChanges, fallbackServings: 2), isNull);
  });

  test('si el plato cambia de aspecto no se queda con la foto', () {
    final same = parseAdaptation(answer(), fallbackServings: 2)!;
    expect(same.applyTo(original).externalImageUrl, isNotNull);
    final other = parseAdaptation(
      answer(sameLook: false),
      fallbackServings: 2,
    )!;
    final r = other.applyTo(original);
    expect(r.externalImageUrl, isNull);
    expect(r.title, 'Pasta con leche evaporada');
    expect(r.calories, 540);
  });

  test('claves de tema para los textos', () {
    expect(camelKey('no_oven'), 'noOven');
    expect(camelKey('gluten_free'), 'glutenFree');
    expect(camelKey('cheap'), 'cheap');
  });
}
