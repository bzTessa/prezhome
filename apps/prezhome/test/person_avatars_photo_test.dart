import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/services/person_avatars.dart';

void main() {
  test('Una URL es foto propia; una clave del catálogo, dibujo', () {
    expect(
      PersonAvatars.isPhoto('https://x.supabase.co/a/avatar_1.jpg'),
      isTrue,
    );
    expect(PersonAvatars.isPhoto(PersonAvatars.catalog.first), isFalse);
    expect(PersonAvatars.isPhoto(null), isFalse);
  });
}
