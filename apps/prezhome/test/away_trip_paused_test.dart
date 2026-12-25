import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/models/home_extras.dart';

void main() {
  test('las comidas que el viaje saltó se guardan con el viaje', () {
    final t = AwayTrip(
      from: DateTime(2026, 12, 28),
      until: DateTime(2026, 12, 30),
      paused: const ['a', 'b'],
    );
    final back = AwayTrip.fromHome(t.toHome())!;
    expect(back.paused, ['a', 'b']);
    expect(back.copyWith(done: {'x'}).paused, ['a', 'b']);
  });

  test('un viaje guardado antes, sin pausas, se sigue leyendo', () {
    final back = AwayTrip.fromHome({
      'away_from': '2026-12-28',
      'away_until': '2026-12-30',
      'away_checklist': {'done': [], 'custom': []},
    })!;
    expect(back.paused, isEmpty);
    expect(back.toHome()['away_checklist'], isNot(contains('paused')));
  });
}
