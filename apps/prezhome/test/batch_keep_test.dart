import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/services/batch_destinations.dart';
import 'package:prezhome/services/batch_keep.dart';
import 'package:prezhome/models/recipe.dart';
import 'package:prezhome/services/meal_prep_planner.dart';
import 'package:prezhome/services/thaw_feedback.dart';

void main() {
  KeepPlan plan(String title, {List<String> ing = const []}) =>
      keepPlanFor(title: title, ingredients: ing);

  group('partir el título', () {
    test('el acompañamiento se separa del plato', () {
      expect(splitTitle('Pollo al curry con arroz'), [
        'Pollo al curry',
        'Arroz',
      ]);
      expect(splitTitle('Albóndigas en salsa con patatas fritas'), [
        'Albóndigas en salsa',
        'Patatas fritas',
      ]);
      expect(splitTitle('Filete con arroz y ensalada'), [
        'Filete',
        'Arroz',
        'Ensalada',
      ]);
    });

    test('lo que no es acompañamiento se queda en el plato', () {
      expect(splitTitle('Lentejas con chorizo'), ['Lentejas con chorizo']);
      expect(splitTitle('Arroz con pollo'), ['Arroz con pollo']);
      expect(splitTitle('Paella de marisco'), ['Paella de marisco']);
      expect(splitTitle('Lentejas con chorizo y arroz'), [
        'Lentejas con chorizo',
        'Arroz',
      ]);
    });

    test('pasta con salsa: salsa por un lado, pasta por otro', () {
      expect(splitTitle('Espaguetis a la boloñesa'), [
        'Salsa a la boloñesa',
        'Espaguetis',
      ]);
      expect(splitTitle('Macarrones con tomate'), [
        'Salsa de tomate',
        'Macarrones',
      ]);
      expect(splitTitle('Lasaña de carne'), ['Lasaña de carne']);
    });
  });

  group('dónde va cada parte', () {
    test('curry al congelador y arroz al momento', () {
      final p = plan('Pollo al curry con arroz');
      expect(p.parts.map((e) => e.keep), [Keep.freezer, Keep.fresh]);
      expect(p.freezes, isTrue);
      expect(p.improves, isTrue);
      expect(p.fresh.single.freshMinutes, 15);
      expect(p.tips, contains(KeepTip.rice));
    });

    test('guisos y legumbres mejoran congelados', () {
      for (final t in [
        'Lentejas estofadas',
        'Garbanzos con espinacas',
        'Albóndigas en salsa',
        'Ragú de ternera',
        'Crema de calabaza',
      ]) {
        expect(plan(t).freezes, isTrue, reason: t);
      }
      expect(plan('Lentejas estofadas').improves, isTrue);
    });

    test('la patata empeora: se congela con consejo', () {
      final p = plan(
        'Lentejas',
        ing: ['Lentejas pardinas', 'Patata', 'Zanahoria'],
      );
      expect(p.freezes, isTrue);
      expect(p.tips, contains(KeepTip.potato));
      expect(p.parts.single.quality, FreezeQuality.good);
      // En puré la patata congela bien.
      expect(plan('Puré de patata').tips, isNot(contains(KeepTip.potato)));
    });

    test('lo que no congela bien va a la nevera', () {
      expect(plan('Tortilla de patatas').parts.single.keep, Keep.fridge);
      expect(plan('Merluza a la plancha').parts.single.keep, Keep.fridge);
      expect(plan('Merluza a la plancha').fridgeDays, 2);
      expect(plan('Paella de marisco').fridgeDays, 1);
      expect(plan('Huevos rellenos').parts.single.keep, Keep.fridge);
    });

    test('lo crudo o crujiente se hace al momento', () {
      expect(plan('Ensalada César').allFresh, isTrue);
      expect(plan('Pescado rebozado').allFresh, isTrue);
      expect(plan('Pollo con tomate frito').allFresh, isFalse);
    });

    test('la mayonesa no deja congelar', () {
      final p = plan('Pollo asado', ing: ['Pollo', 'Mayonesa']);
      expect(p.freezes, isFalse);
      expect(p.tips, contains(KeepTip.mayo));
    });

    test('lo elegido a mano manda', () {
      final p = keepPlanFor(
        title: 'Pollo al curry con arroz',
        stored: [
          (name: 'Pollo al curry', keep: null),
          (name: 'Arroz basmati', keep: Keep.fridge),
        ],
      );
      expect(p.parts.last.keep, Keep.fridge);
      expect(p.parts.last.manual, isTrue);
      expect(p.fridgeDays, 1);
      expect(p.freezes, isFalse);
    });

    test('la marca "se congela" de la receta cuenta', () {
      expect(
        keepPlanFor(title: 'Tarta salada', freezable: true).freezes,
        isTrue,
      );
    });
  });

  test('reconoce la parte en ingredientes y pasos', () {
    final arroz = plan('Pollo al curry con arroz').fresh.single;
    expect(mentionsPart('200 g de arroz basmati', arroz), isTrue);
    expect(mentionsPart('Cuece los arroces 15 minutos', arroz), isTrue);
    expect(mentionsPart('Dora el pollo', arroz), isFalse);
  });

  group('tanda por destino', () {
    final curry = keepPlanFor(title: 'Pollo al curry con arroz');
    final sun = DateTime(2026, 12, 6);
    final batch = PrepBatch(
      recipeId: 'c',
      title: 'Pollo al curry con arroz',
      totalServings: 6,
      fridgeServings: 2,
      freezerServings: 4,
      fridgeByDay: {DateTime(2026, 12, 8): 2},
      freezerByDay: {DateTime(2026, 12, 10): 2, DateTime(2026, 12, 12): 2},
    );

    test('congelador, nevera y lo del mismo día', () {
      final d = batchDestinations([batch], {'c': curry});
      expect(d.freezer.single.name, 'Pollo al curry');
      expect(d.freezer.single.servings, 4);
      expect(d.fridge.single.days, [DateTime(2026, 12, 8)]);
      expect(d.sameDay.single.name, 'Arroz');
      expect(d.sameDay.single.days.length, 3);
      expect(d.sameDay.single.minutes, 15);
      expect(sun.weekday, 7);
    });

    test('los pasos y la compra del arroz no van en la tanda', () {
      const steps =
          '1. Dora el pollo\n2. Añade el curry y la leche de coco\n'
          '3. Cuece el arroz 15 minutos\n4. Sirve el pollo con el arroz';
      final ahead = aheadInstructions(steps, curry)!;
      expect(ahead, isNot(contains('Cuece el arroz')));
      expect(ahead, contains('Sirve el pollo con el arroz'));
      expect(isFreshIngredient('Arroz basmati', curry), isTrue);
      expect(isFreshIngredient('Pechuga de pollo', curry), isFalse);
    });
  });

  test('si descongelado no estaba bien, la próxima vez va a la nevera', () {
    final r = Recipe(
      id: 'c',
      homeId: 'h',
      title: 'Pollo al curry con arroz',
      servings: 4,
    );
    final bad = learnFromThaw(r, good: false);
    expect(bad.map((c) => c.keep), [Keep.fridge, Keep.fresh]);
    final learned = Recipe(
      id: 'c',
      homeId: 'h',
      title: r.title,
      servings: 4,
      components: bad,
    );
    expect(learned.freezesWell, isFalse);
    expect(learned.keepPlan.parts.first.manual, isTrue);
    expect(learnFromThaw(r, good: true).first.keep, Keep.freezer);
  });
}
