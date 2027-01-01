import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/theme/theme_preference.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late List<Map<String, dynamic>> pushed;
  setUp(() {
    pushed = [];
    ThemePreference.saveToAccount = (d) async => pushed.add(d);
    ThemePreference.drawings.value = false;
    ThemePreference.look.value = AppLook.calida;
  });

  test('en otro móvil se aplica el estilo guardado en la cuenta', () async {
    await ThemePreference.fromAccount({
      'daily_drawings_2': true,
      'app_look': 'clasica',
    });
    expect(ThemePreference.drawings.value, isTrue);
    expect(ThemePreference.look.value, AppLook.clasica);
    expect(pushed, isEmpty);
  });

  test('si la cuenta no tiene estilo, se sube el de este móvil', () async {
    ThemePreference.drawings.value = true;
    await ThemePreference.fromAccount({});
    expect(pushed.single, {'daily_drawings_2': true, 'app_look': 'calida'});
  });

  test('cambiarlo en Ajustes lo guarda en la cuenta', () async {
    await ThemePreference.setDrawings(true);
    expect(pushed.last['daily_drawings_2'], isTrue);
  });
}
