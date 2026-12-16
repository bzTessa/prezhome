import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/models/task.dart';

HomeTask _t(String rec, DateTime due, {List<int> days = const []}) => HomeTask(
  id: '1',
  homeId: 'h',
  title: 'Basura',
  recurrence: rec,
  weekdays: days,
  nextDue: due,
);

void main() {
  test('hecha antes de tiempo cuenta desde el día que tocaba', () {
    // Toca el lunes 21; se hace el domingo 20.
    final t = _t('weekly', DateTime(2026, 12, 21));
    expect(
      t.nextDueAfterDone(DateTime(2026, 12, 20, 22)),
      DateTime(2026, 12, 28),
    );
  });
  test('lunes y jueves hecha el miércoles no vuelve el jueves', () {
    final t = _t('custom_weekdays', DateTime(2026, 12, 17), days: [1, 4]);
    expect(
      t.nextDueAfterDone(DateTime(2026, 12, 16, 9)),
      DateTime(2026, 12, 21),
    );
  });
  test('hecha tarde cuenta desde hoy', () {
    final t = _t('weekly', DateTime(2026, 12, 10));
    expect(
      t.nextDueAfterDone(DateTime(2026, 12, 16, 9)),
      DateTime(2026, 12, 23),
    );
  });
}
