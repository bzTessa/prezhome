import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/models/home_extras.dart';

void main() {
  final trip = AwayTrip(
    from: DateTime(2026, 12, 20),
    until: DateTime(2026, 12, 27),
  );

  Map<String, dynamic> task(String rec, String? next) => {
    'id': 't',
    'recurrence': rec,
    'next_due': next,
    'due_date': next,
  };

  test('una tarea diaria que tocaba fuera pasa al día de vuelta', () {
    final out = pauseTasksForTrip([task('daily', '2026-12-21')], trip);
    expect(out.single['next_due'], '2026-12-28');
  });

  test('las puntuales no se mueven', () {
    final out = pauseTasksForTrip([task('once', '2026-12-21')], trip);
    expect(out.single['next_due'], '2026-12-21');
  });

  test('lo de antes o después del viaje se queda igual', () {
    final out = pauseTasksForTrip([
      task('weekly', '2026-12-19'),
      task('weekly', '2026-12-28'),
    ], trip);
    expect(out.map((m) => m['next_due']), ['2026-12-19', '2026-12-28']);
  });

  test('sin viaje no cambia nada y no toca la fila original', () {
    final row = task('daily', '2026-12-21');
    pauseTasksForTrip([row], trip);
    expect(row['next_due'], '2026-12-21');
    expect(pauseTasksForTrip([row], null).single['next_due'], '2026-12-21');
  });
}
