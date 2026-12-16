import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/services/home_extras.dart';

void main() {
  final list = [
    (id: 'a', name: 'Salmón', qty: 3.0 as double?, unit: 'filete' as String?),
    (id: 'b', name: 'Sal', qty: null, unit: null),
  ];

  test('lo de los invitados se suma a lo que ya está en la lista', () {
    final r = mergeIntoList([
      (name: 'Salmón', qty: 5, unit: 'filete'),
      (name: 'Limón', qty: 2, unit: 'ud'),
    ], list);
    expect(r.update, [(id: 'a', qty: 8.0)]);
    expect(r.add.map((l) => l.name), ['Limón']);
  });

  test('aceite y especias no se duplican por una comida más', () {
    final r = mergeIntoList(
      [
        (name: 'Aceite de oliva', qty: 1, unit: 'ud'),
        (name: 'Pimentón dulce', qty: 1, unit: 'ud'),
      ],
      [
        (id: 'c', name: 'Aceite de oliva', qty: 1.0, unit: 'ud'),
        (id: 'd', name: 'Pimentón dulce', qty: 1.0, unit: 'ud'),
      ],
    );
    expect(r.update, isEmpty);
    expect(r.add, isEmpty);
  });

  test('si en la lista está sin cantidad, no se toca', () {
    final r = mergeIntoList([(name: 'Sal', qty: 5, unit: 'g')], list);
    expect(r.update, isEmpty);
    expect(r.add, isEmpty);
  });

  test('en otra unidad va como fila nueva', () {
    final r = mergeIntoList([(name: 'Salmón', qty: 750, unit: 'g')], list);
    expect(r.update, isEmpty);
    expect(r.add.single.unit, 'g');
  });

  test('la segunda vez solo añade lo que falta', () {
    final r = mergeIntoList(
      [
        (name: 'Salmón', qty: 5, unit: 'filete'),
        (name: 'Limón', qty: 2, unit: 'ud'),
      ],
      list,
      sumExisting: false,
    );
    expect(r.update, isEmpty);
    expect(r.add.map((l) => l.name), ['Limón']);
  });
}
