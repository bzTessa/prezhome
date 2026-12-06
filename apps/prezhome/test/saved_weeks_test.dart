import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/models/meal_plan_entry.dart';
import 'package:prezhome/services/saved_weeks.dart';

void main() {
  MealPlanEntry e(
    int day,
    String type, {
    String? recipe,
    String? ready,
    bool skipped = false,
    bool freezer = false,
    int position = 0,
  }) => MealPlanEntry(
    homeId: 'h',
    date: DateTime(2026, 11, 30 + day - 1), // lunes 30 nov
    mealType: type,
    recipeId: recipe,
    readyMealId: ready,
    skipped: skipped,
    fromFreezer: freezer,
    position: position,
    servings: 2,
  );

  test('guarda por día de la semana sin saltadas ni congelador', () {
    final meals = savedMealsFrom([
      e(1, 'lunch', recipe: 'lentejas'),
      e(1, 'dinner', recipe: 'tortilla', skipped: true),
      e(3, 'dinner', recipe: 'lasana', freezer: true),
      e(5, 'dinner', ready: 'pizza'),
      e(5, 'dinner', recipe: 'flan', position: 1),
    ]);
    expect(meals.map((m) => '${m.weekday}|${m.mealType}|${m.position}'), [
      '1|lunch|0',
      '5|dinner|0',
      '5|dinner|1',
    ]);
    final round = SavedMeal.fromJson(meals[1].toJson())!;
    expect(round.readyMealId, 'pizza');
    expect(round.recipeId, isNull);
  });

  test('pone la semana en otro lunes y respeta huecos ocupados', () {
    final week = SavedWeek(
      id: 'w',
      name: 'Invierno',
      meals: savedMealsFrom([
        e(1, 'lunch', recipe: 'lentejas'),
        e(2, 'lunch', recipe: 'borrada'),
        e(7, 'dinner', recipe: 'tortilla'),
      ]),
    );
    final rows = savedWeekRows(
      week: week,
      monday: DateTime(2026, 12, 7),
      homeId: 'h',
      taken: {'2026-12-13|dinner'},
      knownRecipes: {'lentejas', 'tortilla'},
      servingsFor: (_, _) => 3,
    );
    expect(rows.length, 1);
    expect(rows.single['plan_date'], '2026-12-07');
    expect(rows.single['recipe_id'], 'lentejas');
    expect(rows.single['servings'], 3);
  });
}
