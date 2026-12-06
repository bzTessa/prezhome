import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/photo_meal_screen.dart';

void main() {
  test('la foto del plato propone la comida que toca por la hora', () {
    expect(mealTypeForHour(8), 'breakfast');
    expect(mealTypeForHour(14), 'lunch');
    expect(mealTypeForHour(18), 'snack');
    expect(mealTypeForHour(21), 'dinner');
  });
}
