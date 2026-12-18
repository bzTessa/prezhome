import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/models/task.dart';
import 'package:prezhome/utils/task_split.dart';

HomeTask t(String id, String rec, {int effort = 2, String? who}) => HomeTask(
  id: id,
  homeId: 'h',
  title: id,
  recurrence: rec,
  effortPoints: effort,
  assignedTo: who,
);

void main() {
  test('reparte la carga de la semana a partes iguales', () {
    final tasks = [
      t('platos', 'daily'), // 14
      t('basura', 'daily', effort: 1), // 7
      t('banio', 'weekly', effort: 4), // 4
      t('aspirar', 'weekly', effort: 3), // 3
    ];
    final out = splitTasks(tasks, ['laura', 'jordi']);
    expect(out['platos'], 'laura');
    expect(out['basura'], 'jordi');
    expect(out['banio'], 'jordi');
    expect(out['aspirar'], 'jordi');
  });

  test('cuenta lo que cada uno ya tiene y no toca lo asignado', () {
    final tasks = [
      t('platos', 'daily', who: 'laura'),
      t('basura', 'daily', effort: 1),
    ];
    final out = splitTasks(tasks, ['laura', 'jordi']);
    expect(out, {'basura': 'jordi'});
  });

  test('con una sola persona no reparte', () {
    expect(splitTasks([t('a', 'daily')], ['laura']), isEmpty);
  });
}
