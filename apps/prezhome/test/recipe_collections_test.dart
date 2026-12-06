import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/l10n/l10n.dart';
import 'package:prezhome/models/recipe.dart';
import 'package:prezhome/recipes_screen.dart';
import 'package:prezhome/utils/recipe_sections.dart';

Recipe _r(
  String title, {
  List<String> types = const ['lunch'],
  List<String> ingredients = const [],
  String appliance = 'none',
}) => Recipe(
  id: title,
  homeId: 'h',
  title: title,
  servings: 2,
  mealTypes: types,
  ingredientNames: ingredients,
  appliance: appliance,
);

List<String> _titles(List<Recipe> l) => [for (final r in l) r.title];

final _book = [
  _r('Lentejas de la abuela', ingredients: ['lentejas', 'chorizo']),
  _r('Cocido madrileño', ingredients: ['garbanzos', 'ternera', 'tocino']),
  _r('Ternera guisada con patatas'),
  _r('Filete de ternera con pimientos'),
  _r('Crema de calabaza', ingredients: ['calabaza', 'caldo de pollo']),
  _r('Pollo al curry'),
  _r('Bowl de pollo con arroz'),
  _r('Salmón al horno', appliance: 'oven'),
  _r('Gazpacho', types: ['dinner']),
  _r('Ensalada de pasta', types: ['dinner']),
  _r('Fabada'),
  _r('Café con leche', types: ['breakfast', 'drink']),
  _r('Tortilla de patatas', types: ['dinner']),
];

Map<String, List<String>> _auto(List<Recipe> rs) => {
  for (final e in autoGroupRecipes(rs).entries) e.key: _titles(e.value),
};

void main() {
  test('agrupa por ingrediente principal, sin contar el caldo', () {
    final auto = _auto(_book);
    expect(auto['beef'], [
      'Cocido madrileño',
      'Ternera guisada con patatas',
      'Filete de ternera con pimientos',
    ]);
    // "caldo de pollo" no hace la crema "con pollo": son 2, no llega a 3.
    expect(auto['chicken'], isNull);
    expect(auto['spoon'], [
      'Lentejas de la abuela',
      'Cocido madrileño',
      'Ternera guisada con patatas',
      'Crema de calabaza',
      'Fabada',
    ]);
    expect(auto['legumes'], [
      'Lentejas de la abuela',
      'Cocido madrileño',
      'Fabada',
    ]);
  });

  test('palabras enteras: "polo" no es "pollo"', () {
    final summer = autoGroupByKey('summer')!;
    expect(recipeInAutoGroup(_r('Pollo asado'), summer), isFalse);
    expect(recipeInAutoGroup(_r('Polo de fresa'), summer), isTrue);
    expect(
      recipeInAutoGroup(_r('Uvas con grapefruit'), autoGroupByKey('fish')!),
      isFalse,
    );
  });

  test('el aparato cuenta: al horno', () {
    expect(
      recipeInAutoGroup(
        _r('Salmón', appliance: 'oven'),
        autoGroupByKey('oven')!,
      ),
      isTrue,
    );
  });

  group('secciones del recetario', () {
    final winter = DateTime(2026, 12, 6);
    final summer = DateTime(2026, 7, 6);
    final meals = groupRecipesBySection(_book);
    const abuela = RecipeCollection(
      id: 'a',
      name: 'Recetas de la abuela',
      recipeIds: ['Lentejas de la abuela', 'Fabada', 'no-existe'],
    );

    test('por defecto: tuyas, temporada, momentos y resto de automáticas', () {
      final s = buildRecipeSections(
        recipes: _book,
        mealSections: meals,
        collections: [abuela],
        now: winter,
      );
      final visible = [
        for (final x in s)
          if (!x.hidden) x.key,
      ];
      expect(visible.first, 'col:a');
      expect(visible[1], 'auto:winter');
      expect(visible, contains('meal:lunch'));
      expect(visible, contains('auto:spoon'));
      // Una receta borrada no sale.
      expect(_titles(s.first.recipes), ['Lentejas de la abuela', 'Fabada']);
    });

    test('fuera de temporada, la de invierno sale oculta', () {
      final s = buildRecipeSections(
        recipes: _book,
        mealSections: meals,
        now: summer,
      );
      expect(s.firstWhere((x) => x.key == 'auto:winter').hidden, isTrue);
    });

    test('con pocas recetas, las de ingrediente salen ocultas', () {
      final few = _book.take(8).toList();
      final s = buildRecipeSections(
        recipes: few,
        mealSections: groupRecipesBySection(few),
        now: winter,
      );
      expect(s.firstWhere((x) => x.key == 'auto:spoon').hidden, isTrue);
      expect(s.firstWhere((x) => x.key == 'auto:winter').hidden, isFalse);
    });

    test('respeta el orden guardado; una colección nueva va arriba', () {
      const nueva = RecipeCollection(id: 'n', name: 'Cocidos');
      final s = buildRecipeSections(
        recipes: _book,
        mealSections: meals,
        collections: [abuela, nueva],
        now: winter,
        prefs: const {
          'meal:lunch': RecipeSectionPref(position: 0),
          'col:a': RecipeSectionPref(position: 1),
          'auto:winter': RecipeSectionPref(position: 2, hidden: true),
        },
      );
      expect(
        [for (final x in s.take(4)) x.key],
        ['col:n', 'meal:lunch', 'col:a', 'auto:winter'],
      );
      expect(s[3].hidden, isTrue);
    });

    test('las sugerencias descartadas no cambian el orden', () {
      final a = buildRecipeSections(
        recipes: _book,
        mealSections: meals,
        now: winter,
      );
      final b = buildRecipeSections(
        recipes: _book,
        mealSections: meals,
        now: winter,
        prefs: const {
          'suggest:spoon': RecipeSectionPref(position: 0, hidden: true),
        },
      );
      expect([for (final x in b) x.key], [for (final x in a) x.key]);
    });
  });

  test('sugiere la agrupación más grande que aún no es tuya', () {
    final es = lookupAppLocalizations(const Locale('es'));
    String names(String k) => es.recAutoName(k);
    expect(
      collectionSuggestion(
        recipes: _book,
        collections: const [],
        prefs: const {},
        names: names,
      ),
      'spoon',
    );
    // Ya hay una colección con ese nombre: nada que sugerir.
    expect(
      collectionSuggestion(
        recipes: _book,
        collections: const [RecipeCollection(id: 'x', name: 'De cuchara')],
        prefs: const {},
        names: names,
      ),
      isNull,
    );
    // Descartada con "Ahora no".
    expect(
      collectionSuggestion(
        recipes: _book,
        collections: const [],
        prefs: const {
          'suggest:spoon': RecipeSectionPref(position: 0, hidden: true),
        },
        names: names,
      ),
      isNull,
    );
  });
}
