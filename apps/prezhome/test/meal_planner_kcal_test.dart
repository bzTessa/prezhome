import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/models/recipe.dart';
import 'package:prezhome/services/meal_planner.dart';

Recipe _r(String id, int? kcal) => Recipe(
  id: id,
  homeId: 'h',
  title: 'Plato $id',
  servings: 2,
  calories: kcal,
  mealTypes: const ['dinner'],
);

void main() {
  test('Una ración que encaja con su parte del objetivo pesa 1', () {
    // Cena = 30 % de 2000 = 600 kcal.
    expect(MealPlanner.kcalFactor(600, 'dinner', 2000), 1);
    expect(MealPlanner.kcalFactor(700, 'dinner', 2000), 1);
    expect(MealPlanner.kcalFactor(1200, 'dinner', 2000), lessThan(0.4));
    expect(MealPlanner.kcalFactor(3000, 'dinner', 2000), 0.2);
  });

  test('Sin objetivo o sin calorías, no cambia nada', () {
    expect(MealPlanner.kcalFactor(1500, 'dinner', null), 1);
    expect(MealPlanner.kcalFactor(null, 'dinner', 1500), 1);
    expect(MealPlanner.kcalFactor(800, 'otra', 1500), 1);
  });

  test('Con objetivo bajo, las cenas ligeras salen mucho más', () {
    final recipes = [
      for (var i = 0; i < 4; i++) _r('ligera$i', 420),
      for (var i = 0; i < 4; i++) _r('pesada$i', 1100),
    ];
    int light(int? target) {
      var n = 0;
      for (var seed = 0; seed < 30; seed++) {
        final plan = MealPlanner(seed: seed).generate(
          startDate: DateTime(2026, 12, 14),
          days: 7,
          mealTypes: const ['dinner'],
          recipes: recipes,
          targetKcal: target,
        );
        n += plan.values.where((d) => d['dinner']!.startsWith('ligera')).length;
      }
      return n;
    }

    final sin = light(null);
    final con = light(1400);
    expect(con, greaterThan(sin * 1.2));
    expect(con / (30 * 7), greaterThan(0.6));
  });
}
