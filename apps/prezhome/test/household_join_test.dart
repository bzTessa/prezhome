import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/services/home_people.dart';

void main() {
  test('el que se une es el mismo que estaba apuntado sin cuenta', () {
    expect(sameFirstName('Marc', 'marc'), isTrue);
    expect(sameFirstName('Marc García', 'Marc'), isTrue);
    expect(sameFirstName('Andrés', 'andres'), isTrue);
    expect(sameFirstName('Marc', 'Marta'), isFalse);
    expect(sameFirstName('', ''), isFalse);
  });
}
