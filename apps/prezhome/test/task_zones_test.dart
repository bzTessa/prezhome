import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/models/task.dart';
import 'package:prezhome/utils/task_zones.dart';

HomeTask _t(
  String title, {
  String? zone,
  List<String> steps = const [],
  DateTime? nextDue,
  DateTime? lastCompletedAt,
  String recurrence = 'weekly',
}) => HomeTask(
  id: title,
  homeId: 'h',
  title: title,
  zone: zone,
  steps: steps,
  nextDue: nextDue,
  lastCompletedAt: lastCompletedAt,
  recurrence: recurrence,
);

void main() {
  group('guessZone', () {
    test('reconoce cada habitación por el nombre', () {
      expect(guessZone('Fregar los platos'), 'kitchen');
      expect(guessZone('Limpiar la nevera'), 'kitchen');
      expect(guessZone('Limpiar el baño'), 'bathroom');
      expect(guessZone('Sacar la basura del baño'), 'bathroom');
      expect(guessZone('Poner lavadora'), 'laundry');
      expect(guessZone('Cambiar sábanas'), 'bedroom');
      expect(guessZone('Girar el colchón'), 'bedroom');
      expect(guessZone('Ordenar el salón'), 'living');
      expect(guessZone('Barrer la terraza'), 'outside');
      expect(guessZone('Clean the kitchen'), 'kitchen');
    });

    test('lo de toda la casa no tiene habitación', () {
      expect(guessZone('Aspirar'), isNull);
      expect(guessZone('Pagar el alquiler'), isNull);
    });

    test('la habitación elegida gana a la deducida', () {
      expect(zoneOf(_t('Fregar los platos', zone: 'living')), 'living');
      expect(zoneOf(_t('Aspirar')), 'all');
    });
  });

  test('splitStep separa el detalle tras los dos puntos', () {
    final s = splitStep('Mesilla: vasos a la cocina');
    expect(s.title, 'Mesilla');
    expect(s.detail, 'vasos a la cocina');
    expect(splitStep('Hacer la cama').detail, isNull);
  });

  test('repasoMinutes: unos dos por paso, al menos cinco', () {
    expect(repasoMinutes(1), 5);
    expect(repasoMinutes(6), 12);
  });

  group('roomStatuses', () {
    final now = DateTime(2026, 12, 8, 18);
    test('cuenta lo de hoy, lo atrasado y lo hecho por habitación', () {
      final rooms = roomStatuses([
        _t('Fregar los platos', nextDue: DateTime(2026, 12, 8)),
        _t(
          'Limpiar la vitro',
          lastCompletedAt: DateTime(2026, 12, 8, 9),
          nextDue: DateTime(2026, 12, 9),
        ),
        _t('Limpiar el baño', nextDue: DateTime(2026, 12, 5)),
        _t('Cambiar sábanas', nextDue: DateTime(2026, 12, 13)),
        _t('Aspirar', nextDue: DateTime(2026, 12, 8)),
      ], now);
      expect(rooms.map((r) => r.zone), ['kitchen', 'bathroom', 'bedroom']);
      final kitchen = rooms[0];
      expect(kitchen.dueToday, 1);
      expect(kitchen.doneToday, 1);
      expect(kitchen.progress, 0.5);
      expect(rooms[1].overdue, 1);
      expect(rooms[2].dueToday, 0);
      expect(rooms[2].progress, 1);
    });

    test('el repaso de la habitación y hace cuánto se hizo', () {
      final rooms = roomStatuses([
        _t(
          'Repaso del dormitorio',
          zone: 'bedroom',
          steps: const ['Hacer la cama'],
          lastCompletedAt: DateTime(2026, 11, 29, 10),
          nextDue: DateTime(2026, 12, 13),
        ),
      ], now);
      expect(rooms.single.repaso?.title, 'Repaso del dormitorio');
      expect(rooms.single.repasoDaysAgo(now), 9);
    });
  });

  test('zone y steps viajan en el mapa solo si hay algo', () {
    final plain = _t('Aspirar').toInsertMap(createdBy: 'u');
    expect(plain.containsKey('zone'), isFalse);
    expect(plain.containsKey('steps'), isFalse);
    final repaso = _t(
      'Repaso',
      zone: 'bedroom',
      steps: const ['A', 'B'],
    ).toInsertMap(createdBy: 'u');
    expect(repaso['zone'], 'bedroom');
    expect(repaso['steps'], ['A', 'B']);
    final back = HomeTask.fromMap({
      'id': '1',
      'home_id': 'h',
      'title': 'Repaso',
      'zone': 'bedroom',
      'steps': ['A', 'B'],
    });
    expect(back.isRepaso, isTrue);
    expect(back.zone, 'bedroom');
  });
}
