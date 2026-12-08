import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/data/freezer_prep_recipes.dart';
import 'package:prezhome/models/inventory_item.dart';
import 'package:prezhome/models/recipe.dart';
import 'package:prezhome/services/freezer_actions.dart';
import 'package:prezhome/services/freezer_stock.dart';

InventoryItem item(
  String name, {
  String category = 'Congelador',
  String kind = 'prep',
  String? role,
  double quantity = 1,
  String unit = 'raciones',
  double? servings,
  DateTime? frozenOn,
  DateTime? bestBefore,
  String? id,
}) => InventoryItem(
  id: id ?? name,
  homeId: 'h',
  name: name,
  category: category,
  quantity: quantity,
  unit: unit,
  kind: kind,
  freezerRole: role,
  servings: servings,
  frozenOn: frozenOn,
  bestBefore: bestBefore,
);

void main() {
  group('guessRole', () {
    test('reconoce cada tipo por el nombre', () {
      expect(FreezerStock.guessRole('Arroz blanco en raciones'), 'base');
      expect(FreezerStock.guessRole('Pollo desmigado'), 'protein');
      expect(FreezerStock.guessRole('Salsa boloñesa'), 'protein');
      expect(FreezerStock.guessRole('Salsa de tomate casera'), 'sauce');
      expect(FreezerStock.guessRole('Brócoli congelado'), 'veg');
      expect(FreezerStock.guessRole('Sofrito triturado'), 'chopped');
      expect(FreezerStock.guessRole('Burritos de pollo y alubias'), 'wrapped');
      expect(FreezerStock.guessRole('Helado de vainilla'), isNull);
    });
  });

  group('roleOf', () {
    test('el tipo guardado manda; fuera del congelador no cuenta', () {
      expect(FreezerStock.roleOf(item('Butter chicken', role: 'kit')), 'kit');
      expect(FreezerStock.roleOf(item('Lentejas', kind: 'dish')), 'dish');
      expect(FreezerStock.roleOf(item('Arroz', category: 'Nevera')), isNull);
    });

    test('lo comprado solo cuenta si es verdura', () {
      expect(
        FreezerStock.roleOf(
          item('Guisantes', kind: 'ingredient', unit: 'g', quantity: 400),
        ),
        'veg',
      );
      expect(
        FreezerStock.roleOf(item('Pechuga de pollo', kind: 'ingredient')),
        isNull,
      );
    });
  });

  test('combos cruza bases y proteínas y cuenta los tápers', () {
    final items = [
      item('Arroz blanco', role: 'base', quantity: 4, servings: 4),
      item('Pollo desmigado', role: 'protein', quantity: 3, servings: 3),
      item('Carne boloñesa', role: 'protein', quantity: 6, servings: 6),
      item('Salsa de tomate', role: 'sauce', quantity: 2, servings: 2),
    ];
    final combos = FreezerStock.combos(items);
    expect(combos, hasLength(2));
    expect(combos.first.protein.name, 'Carne boloñesa');
    expect(combos.first.portions, 4);
    expect(combos.first.sauce?.name, 'Salsa de tomate');
    expect(FreezerStock.comboPortions(items), 4);
  });

  test('summarize suma platos, bolsas y tápers montables', () {
    final s = FreezerStock.summarize([
      item('Lentejas', kind: 'dish', unit: 'comidas', servings: 4),
      item(
        'Butter chicken',
        role: 'kit',
        unit: 'bolsas',
        quantity: 2,
        servings: 4,
      ),
      item('Arroz', role: 'base', servings: 2, quantity: 2),
      item('Pollo', role: 'protein', servings: 3, quantity: 3),
      item('Helado', kind: 'ingredient'),
    ]);
    expect(s.dishPortions, 4);
    expect(s.kitPortions, 4);
    expect(s.comboPortions, 2);
    expect(s.total, 10);
    expect(s.others, 1);
  });

  group('afterMeal', () {
    test('una bolsa por comida', () {
      final r = FreezerStock.afterMeal(
        item('Kit', role: 'kit', unit: 'bolsas', quantity: 3, servings: 6),
      );
      expect(r?.quantity, 2);
      expect(r?.servings, 4);
      expect(
        FreezerStock.afterMeal(
          item('Kit', role: 'kit', unit: 'bolsas', quantity: 1, servings: 2),
        ),
        isNull,
      );
    });

    test('lo envuelto, uno por persona', () {
      final b = item(
        'Burritos',
        role: 'wrapped',
        unit: 'unidades',
        quantity: 6,
        servings: 6,
      );
      expect(FreezerStock.afterMeal(b, mealServings: 2)?.quantity, 4);
      expect(FreezerStock.afterMeal(b, mealServings: 6), isNull);
    });

    test('un táper se descuenta por raciones', () {
      final dish = item('Lentejas', kind: 'dish', unit: 'comidas', servings: 4);
      expect(FreezerStock.afterMeal(dish, mealServings: 2)?.servings, 2);
      expect(FreezerStock.afterMeal(dish, mealServings: 4), isNull);
    });
  });

  test('useSoon: más de 2 meses o a 14 días de su fecha', () {
    final now = DateTime(2026, 12, 8);
    final soon = FreezerStock.useSoon([
      item('Viejo', role: 'base', frozenOn: DateTime(2026, 10, 1)),
      item('Nuevo', role: 'base', frozenOn: DateTime(2026, 12, 1)),
      item(
        'Al límite',
        role: 'sauce',
        frozenOn: DateTime(2026, 11, 1),
        bestBefore: DateTime(2026, 12, 15),
      ),
    ], now: now);
    expect(soon.map((i) => i.name), ['Al límite', 'Viejo']);
  });

  group('sesión de preparar', () {
    final catalog = [
      for (final c in freezerPrepRecipes)
        PrepCandidate(
          title: c.title,
          role: c.role,
          prepMinutes: c.prepMinutes,
          cookMinutes: c.cookMinutes,
          portions: c.servings,
          ingredients: [for (final (n, _, _) in c.ingredients) n],
        ),
    ];

    test('cabe en el tiempo y no repite tipo antes de probarlos', () {
      final s = FreezerStock.planSession(
        candidates: catalog,
        minutes: 60,
        processor: false,
      );
      expect(s.picks, isNotEmpty);
      expect(s.minutes, lessThanOrEqualTo(60));
      final roles = s.picks.map((p) => p.role).toList();
      expect(roles.toSet().length, roles.length);
    });

    test('empieza por lo que falta en el congelador', () {
      final s = FreezerStock.planSession(
        candidates: catalog,
        minutes: 30,
        processor: false,
        stock: const {'kit': 8, 'protein': 6},
      );
      expect(s.picks.first.role, isNot('kit'));
      expect(s.picks.first.role, isNot('protein'));
    });

    test('con más tiempo, más cosas; con procesadora, menos minutos', () {
      final short = FreezerStock.planSession(
        candidates: catalog,
        minutes: 30,
        processor: false,
      );
      final long = FreezerStock.planSession(
        candidates: catalog,
        minutes: 120,
        processor: false,
      );
      expect(long.picks.length, greaterThan(short.picks.length));
      final chopped = catalog.firstWhere((c) => c.role == 'chopped');
      expect(
        FreezerStock.handsOn(chopped, processor: true),
        lessThan(FreezerStock.handsOn(chopped, processor: false)),
      );
    });

    test('pasos: el fuego primero, luego picar todo junto y etiquetar', () {
      final picks = [
        catalog.firstWhere((c) => c.title == 'Butter chicken en bolsa'),
        catalog.firstWhere((c) => c.title == 'Arroz blanco en raciones'),
        catalog.firstWhere((c) => c.title == 'Salsa de tomate casera'),
      ];
      final steps = FreezerStock.steps(picks);
      expect(steps.first.kind, PrepStepKind.cookFirst);
      expect(steps.first.title, 'Salsa de tomate casera');
      final chop = steps.firstWhere((s) => s.kind == PrepStepKind.chopAll);
      expect(chop.list, contains('cebolla'));
      expect(chop.list, isNot(contains('tomate')));
      expect(steps.last.kind, PrepStepKind.label);
      expect(
        steps.where((s) => s.kind == PrepStepKind.fillBags).single.number,
        4,
      );
      final wrapped = FreezerStock.steps([
        catalog.firstWhere((c) => c.role == 'wrapped'),
      ]);
      expect(wrapped.map((s) => s.kind), contains(PrepStepKind.wrapEach));
      expect(
        wrapped.indexWhere((s) => s.kind == PrepStepKind.wrapEach),
        greaterThan(
          wrapped.indexWhere((s) => s.kind == PrepStepKind.coolAndPortion),
        ),
      );
    });
  });

  test('itemFor: un kit va en bolsas y una pieza en raciones', () {
    final now = DateTime(2026, 12, 8);
    Recipe recipe(String prep) => Recipe(
      id: 'r',
      homeId: 'h',
      title: 'X',
      servings: 8,
      freezerPrep: prep,
    );
    final kit = FreezerActions.itemFor(
      recipe('kit'),
      homeId: 'h',
      portions: 8,
      bagPortions: 2,
      now: now,
    );
    expect(kit.unit, 'bolsas');
    expect(kit.quantity, 4);
    expect(kit.servings, 8);
    expect(kit.freezerRole, 'kit');
    expect(kit.bestBefore, DateTime(2027, 3, 8));
    final base = FreezerActions.itemFor(
      recipe('base'),
      homeId: 'h',
      portions: 6,
      now: now,
    );
    expect(base.unit, 'raciones');
    expect(base.quantity, 6);
    expect(base.bestBefore, DateTime(2027, 1, 7));
  });

  test('las piezas no son comidas para el plan', () {
    expect(
      Recipe(
        id: 'a',
        homeId: 'h',
        title: 'Arroz',
        servings: 6,
        freezerPrep: 'base',
      ).isFreezerPiece,
      isTrue,
    );
    expect(
      Recipe(
        id: 'b',
        homeId: 'h',
        title: 'Kit',
        servings: 8,
        freezerPrep: 'kit',
      ).isFreezerPiece,
      isFalse,
    );
  });
}
