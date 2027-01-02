import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/utils/calendar_days.dart';

void main() {
  test('cuenta días de calendario, sin horas', () {
    // Cambio de hora en España: 29 de marzo de 2026.
    expect(calendarDays(DateTime(2026, 3, 28), DateTime(2026, 3, 30)), 2);
    expect(
      calendarDays(DateTime(2026, 3, 28, 23, 59), DateTime(2026, 3, 29)),
      1,
    );
    expect(calendarDays(DateTime(2026, 12, 20), DateTime(2026, 12, 16)), -4);
  });
}
