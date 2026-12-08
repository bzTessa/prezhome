import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/models/food_log_entry.dart';
import 'package:prezhome/widgets/quick_meal_log_sheet.dart';

void main() {
  test('tipo de comida según la hora', () {
    expect(mealTypeForHour(8), 'breakfast');
    expect(mealTypeForHour(14), 'lunch');
    expect(mealTypeForHour(17), 'snack');
    expect(mealTypeForHour(21), 'dinner');
    expect(mealTypeForHour(23), 'snack');
  });

  test(
    'frecuentes: más repetidos primero y con los datos de la última vez',
    () {
      FoodLogEntry e(String n, int day, double kcal) => FoodLogEntry(
        userId: 'u',
        logDate: DateTime(2026, 12, day),
        name: n,
        calories: kcal,
      );
      final r = frequentFoods([
        e('Mantecado', 1, 100),
        e('Café', 2, 5),
        e('mantecado', 5, 140),
        e('Café', 3, 5),
        e('Café', 4, 5),
      ]);
      expect(r.map((x) => x.name), ['Café', 'mantecado']);
      expect(r.last.calories, 140);
    },
  );
}
