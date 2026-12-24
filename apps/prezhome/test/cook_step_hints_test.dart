import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/utils/cook_step_hints.dart';

void main() {
  test('quita la cantidad del ingrediente', () {
    expect(ingredientName('200 g de arroz'), 'arroz');
    expect(ingredientName('2 dientes de ajo'), 'ajo');
    expect(ingredientName('1 cebolla'), 'cebolla');
    expect(ingredientName('Sal'), 'Sal');
    expect(ingredientName('2 × 200 ml nata'), 'nata');
  });

  test('encuentra los ingredientes que nombra el paso', () {
    const ings = [
      '200 g arroz',
      '1 cebolla',
      '3 tomates maduros',
      '2 cucharadas de aceite de oliva',
      '1 limón',
    ];
    expect(ingredientsInStep('Pica la cebolla y el tomate.', ings), [1, 2]);
    expect(ingredientsInStep('Añade un chorro de aceite.', ings), [3]);
    expect(ingredientsInStep('Exprime los limones.', ings), [4]);
    expect(ingredientsInStep('Cuece 18 minutos.', ings), isEmpty);
  });

  test('reconoce qué se hace en el paso', () {
    expect(stepAction('Pica la cebolla y sofríela.'), StepAction.cut);
    expect(stepAction('Hornea a 200 °C durante 25 min.'), StepAction.oven);
    expect(stepAction('Añade el arroz y cuece 18 min.'), StepAction.boil);
    expect(stepAction('En una sartén, dora el pollo.'), StepAction.fry);
    expect(stepAction('Tritura hasta que quede fino.'), StepAction.blend);
    expect(stepAction('Añade el resto y mezcla.'), StepAction.mix);
    expect(stepAction('Sirve caliente.'), StepAction.serve);
    expect(stepAction('Lorem ipsum.'), StepAction.other);
  });

  test('marca ingredientes y cantidades del texto', () {
    const step = 'Hornea la cebolla a 200 °C durante 25 min.';
    final marks = stepMarks(step, const ['1 cebolla']);
    String text(StepMark m) => step.substring(m.start, m.end);
    expect(marks.map(text).toList(), ['cebolla', '200 °C', '25 min']);
    expect(marks.first.kind, StepMarkKind.ingredient);
    expect(marks.last.kind, StepMarkKind.amount);
  });

  test('el huevo frito solo cuando el paso fríe huevos', () {
    const veg = 'Sofríe la verdura en la olla';
    expect(stepAction(veg), StepAction.fry);
    expect(
      stepActionImage(stepAction(veg), veg),
      'assets/images/coc_sofreir.png',
    );
    const egg = 'Fríe los huevos en abundante aceite';
    expect(
      stepActionImage(stepAction(egg), egg),
      'assets/images/coc_freir.png',
    );
  });

  test('reconoce la sal y el ajo, y no confunde el caldo de pollo', () {
    const ings = [
      '1 pizca de sal',
      '2 dientes de ajo',
      '1 l de caldo de pollo',
      '4 muslos de pollo',
    ];
    expect(ingredientsInStep('Añade sal y los ajos.', ings), [0, 1]);
    expect(ingredientsInStep('Dora el pollo.', ings), [3]);
    expect(ingredientsInStep('Vierte el caldo.', ings), [2]);
    expect(ingredientsInStep('Hornea con calor por arriba.', ings), isEmpty);
  });

  test('«picado» dice cómo viene el ingrediente, no qué hacer', () {
    expect(stepAction('Mezcla el perejil picado con aceite.'), StepAction.mix);
    expect(stepAction('Pica el perejil.'), StepAction.cut);
  });
}
