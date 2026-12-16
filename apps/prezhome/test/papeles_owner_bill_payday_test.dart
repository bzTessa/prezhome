import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/home_info_screen.dart';
import 'package:prezhome/models/home_extras.dart';

void main() {
  test('un papel guarda de quién es', () {
    const doc = HomeInfoItem(
      homeId: 'h',
      kind: 'document',
      title: 'DNI',
      owner: ' Ana ',
    );
    expect(doc.toMap()['owner'], 'Ana');
    expect(HomeInfoItem.fromMap({...doc.toMap(), 'id': '1'}).owner, 'Ana');
  });

  test('una nota no escribe la columna de papeles', () {
    const note = HomeInfoItem(homeId: 'h', kind: 'note', title: 'x');
    expect(note.toMap().containsKey('owner'), isFalse);
  });

  test('una factura guarda el día de cobro', () {
    const b = HomeBill(homeId: 'h', kind: 'mortgage', payDay: 5);
    expect(b.toMap()['pay_day'], 5);
    expect(HomeBill.fromMap(b.toMap()).payDay, 5);
    expect(HomeBill.fromMap({'home_id': 'h'}).payDay, isNull);
  });
}
