import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/services/house_week.dart';

void main() {
  // Miércoles 21/10/2026; la semana va del lunes 19 al domingo 25.
  final now = DateTime(2026, 10, 21, 18);
  DateTime d(int day, [int month = 10]) => DateTime(2026, month, day, 10);

  test('marca los días de esta semana de lunes a domingo', () {
    final w = HouseWeek.count({d(19), d(21), d(18)}, now);
    expect(w.days, [true, false, true, false, false, false, false]);
    expect(w.todayIndex, 2);
    expect(w.doneToday, isTrue);
    expect(w.doneDays, 2);
    expect(w.complete, isFalse);
  });

  test('una semana con 6 de 7 días cuenta como completa', () {
    // Semana del 12 al 18 con un día libre (el 14).
    final w = HouseWeek.count({
      d(12), d(13), d(15), d(16), d(17), d(18), //
      d(5), d(6), // semana anterior incompleta
    }, now);
    expect(w.completedWeeks, 1);
  });

  test('varias actividades el mismo día cuentan una vez', () {
    final w = HouseWeek.count({
      DateTime(2026, 10, 19, 8),
      DateTime(2026, 10, 19, 22),
    }, now);
    expect(w.doneDays, 1);
  });

  test('semana completa en curso', () {
    final w = HouseWeek.count({
      for (var i = 19; i <= 24; i++) d(i),
    }, DateTime(2026, 10, 24, 20));
    expect(w.complete, isTrue);
    expect(w.completedWeeks, 1);
  });
}
