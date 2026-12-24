import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/utils/recipe_steps.dart';

void main() {
  group('splitRecipeSteps', () {
    test('separa por líneas y quita la numeración', () {
      expect(splitRecipeSteps('1. Corta la cebolla.\n2) Sofríe 5 minutos.'), [
        'Corta la cebolla.',
        'Sofríe 5 minutos.',
      ]);
    });

    test('separa la numeración cuando viene todo junto', () {
      expect(splitRecipeSteps('1. Lava el arroz. 2. Hiérvelo. 3. Escurre.'), [
        'Lava el arroz.',
        'Hiérvelo.',
        'Escurre.',
      ]);
    });

    test('como último recurso separa por frases', () {
      expect(splitRecipeSteps('Mezcla todo. Hornea a 180 grados.'), [
        'Mezcla todo.',
        'Hornea a 180 grados.',
      ]);
    });

    test('texto vacío no da pasos', () {
      expect(splitRecipeSteps('  \n '), isEmpty);
    });
  });

  group('stepTimerMinutes', () {
    test('detecta minutos', () {
      expect(stepTimerMinutes('Hornea 25 minutos a 180 grados'), 25);
      expect(stepTimerMinutes('Cuece 8 min'), 8);
    });

    test('con un rango toma el mayor', () {
      expect(stepTimerMinutes('Cocina de 10 a 12 minutos'), 12);
      expect(stepTimerMinutes('Cocina 10-12 min'), 12);
    });

    test('detecta horas y horas con minutos', () {
      expect(stepTimerMinutes('Deja reposar 1 hora'), 60);
      expect(stepTimerMinutes('Guisa 1,5 horas'), 90);
      expect(stepTimerMinutes('Hornea 1 hora y 15 minutos'), 75);
    });

    test('sin tiempo devuelve null', () {
      expect(stepTimerMinutes('Añade 2 hojas de laurel'), isNull);
      expect(stepTimerMinutes('Sirve caliente'), isNull);
    });
  });

  test('stepTimers saca todos los tiempos del paso', () {
    expect(stepTimers('Sofríe 5 minutos y cuece 18 minutos.'), [5, 18]);
    expect(stepTimers('Hornea 1 hora y sofríe 10 minutos.'), [60, 10]);
    expect(stepTimers('Hornea 1 h 20 min.'), [80]);
    expect(stepTimers('Deja reposar media hora.'), [30]);
    expect(stepTimers('Guisa hora y media.'), [90]);
    expect(stepTimers('Guisa una hora y media.'), [90]);
    expect(stepTimers('Cuece cinco minutos.'), [5]);
    expect(stepTimers('Cuece de 8 a 10 minutos.'), [10]);
    expect(stepTimers('Un cuarto de hora tapado.'), [15]);
    expect(stepTimers('Bake for 25 minutes.'), [25]);
    expect(stepTimers('Remueve cada 5 minutos.'), isEmpty);
    expect(stepTimers('Usa el horno a 180 grados'), isEmpty);
  });

  test('scaleStepAmounts sigue a las raciones', () {
    expect(
      scaleStepAmounts('Añade 200 g de arroz y 1 cucharada de sal.', 2),
      'Añade 400 g de arroz y 2 cucharadas de sal.',
    );
    expect(scaleStepAmounts('Vierte 500 ml de agua.', 0.5), contains('250 ml'));
    expect(scaleStepAmounts('Filetes de 150 g.', 2), 'Filetes de 150 g.');
    expect(
      scaleStepAmounts('Una lata de 400 g de tomate a 180 °C.', 2),
      'Una lata de 400 g de tomate a 180 °C.',
    );
    expect(
      scaleStepAmounts('Añade 200 g de arroz.', 1),
      'Añade 200 g de arroz.',
    );
  });
}
