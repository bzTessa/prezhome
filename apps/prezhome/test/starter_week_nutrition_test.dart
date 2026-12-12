import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/data/starter_recipes.dart';

void main() {
  test('cada receta de inicio tiene su nutrición', () {
    for (final r in starterRecipes) {
      expect(starterNutrition[r.title], isNotNull, reason: r.title);
    }
  });
}
