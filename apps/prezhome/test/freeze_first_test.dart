import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/models/inventory_item.dart';
import 'package:prezhome/utils/freeze_first.dart';

InventoryItem _item(String name, DateTime? exp, {String zone = 'Nevera'}) =>
    InventoryItem(
      id: name,
      homeId: 'h',
      name: name,
      category: zone,
      quantity: 1,
      unit: 'ud',
      expirationDate: exp,
    );

void main() {
  final today = DateTime(2026, 12, 21);
  DateTime d(int day) => DateTime(2026, 12, day);

  test('avisa si el plan lo usa después de caducar', () {
    final out = freezeBeforePlan(
      [_item('Merluza', d(23)), _item('Salmón', d(22))],
      {
        d(24): ['merluza', 'patata'],
        d(25): ['salmon'],
      },
      today: today,
    );
    expect(out, ['Salmón', 'Merluza']);
  });

  test('no avisa si se usa a tiempo, ya está congelado o no tiene fecha', () {
    final out = freezeBeforePlan(
      [
        _item('Merluza', d(23)),
        _item('Pollo', d(22), zone: 'Congelador'),
        _item('Arroz', null),
      ],
      {
        d(22): ['merluza'],
        d(26): ['merluza', 'pollo', 'arroz'],
      },
      today: today,
    );
    expect(out, isEmpty);
  });

  test('lo ya caducado no entra', () {
    expect(
      freezeBeforePlan(
        [_item('Merluza', d(20))],
        {
          d(24): ['merluza'],
        },
        today: today,
      ),
      isEmpty,
    );
  });
}
