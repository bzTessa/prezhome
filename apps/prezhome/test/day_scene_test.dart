import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/widgets/home/warm_today.dart';

void main() {
  String at(int month, int day, int hour) => daySceneAsset(
    DateTime(2026, month, day, hour),
  ).replaceAll('assets/images/hoy_', '').replaceAll('.png', '');

  test('escena según la hora', () {
    expect(at(6, 1, 7), 'manana');
    expect(at(6, 1, 13), 'mediodia');
    expect(at(6, 1, 15), 'tarde');
    expect(at(6, 1, 18), 'tarde');
    expect(at(6, 1, 22), 'noche');
    expect(at(6, 1, 3), 'noche');
  });

  test('Navidad de día del 18 de diciembre al 6 de enero', () {
    expect(at(12, 17, 10), 'manana');
    expect(at(12, 18, 10), 'navidad');
    expect(at(1, 6, 18), 'navidad');
    expect(at(1, 7, 18), 'tarde');
    expect(at(12, 24, 23), 'noche');
  });
}
