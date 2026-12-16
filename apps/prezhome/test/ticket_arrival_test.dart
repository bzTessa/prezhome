import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/utils/ticket_pack.dart';

void main() {
  test('lo pesado entra en kg, no en unidades', () {
    expect(ticketArrivalMeasure(0.582, null), (quantity: 0.582, unit: 'kg'));
  });
  test('el envase con medida entra en g o litros', () {
    expect(ticketArrivalMeasure(2, '250 g'), (quantity: 500.0, unit: 'g'));
    expect(ticketArrivalMeasure(6, '1,5 L'), (quantity: 9.0, unit: 'litros'));
    expect(ticketArrivalMeasure(1, '1 kg'), (quantity: 1.0, unit: 'kg'));
  });
  test('sin tamaño o con cajas de unidades se cuentan unidades', () {
    expect(ticketArrivalMeasure(2, ''), isNull);
    expect(ticketArrivalMeasure(2, '2 x 90 g', unitsPerPack: 2), isNull);
  });
}
