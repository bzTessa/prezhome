import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/models/meal_plan_entry.dart';
import 'package:prezhome/services/cooked_meals.dart';
import 'package:prezhome/utils/meal_states.dart';

MealPlanEntry _e(String id, DateTime day, String meal, {String r = 'mac'}) =>
    MealPlanEntry(id: id, homeId: 'h', date: day, mealType: meal, recipeId: r);

void main() {
  final today = DateTime(2026, 12, 26);
  final tomorrow = DateTime(2026, 12, 27);

  test('cocinar a mediodía elige la comida de hoy, no la cena de mañana', () {
    final picked = pickCookedEntry(
      [_e('a', today, 'lunch'), _e('b', tomorrow, 'dinner')],
      'mac',
      DateTime(2026, 12, 26, 13, 30),
    );
    expect(picked?.id, 'a');
  });

  test('por la noche, la comida de mañana si hoy no está', () {
    final picked = pickCookedEntry(
      [_e('b', tomorrow, 'lunch')],
      'mac',
      DateTime(2026, 12, 26, 22),
    );
    expect(picked?.id, 'b');
  });

  test('otra receta, saltada o de otro día: no es esta comida', () {
    expect(
      pickCookedEntry(
        [
          _e('a', today, 'lunch', r: 'otra'),
          MealPlanEntry(
            id: 's',
            homeId: 'h',
            date: today,
            mealType: 'dinner',
            recipeId: 'mac',
            skipped: true,
          ),
          _e('c', DateTime(2026, 12, 29), 'lunch'),
        ],
        'mac',
        DateTime(2026, 12, 26, 13),
      ),
      isNull,
    );
  });

  test(
    'lo cocinado está hecho antes de su hora y la siguiente es la que toca',
    () {
      final s = mealSlotStates(
        [
          (type: 'lunch', time: '14:00', filled: true),
          (type: 'dinner', time: '21:00', filled: true),
        ],
        DateTime(2026, 12, 26, 13, 50),
        cooked: {'lunch'},
      );
      expect(s['lunch'], MealSlotState.done);
      expect(s['dinner'], MealSlotState.next);
    },
  );
}
