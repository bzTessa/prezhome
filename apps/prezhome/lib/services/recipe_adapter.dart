import 'dart:async';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/ingredient.dart';
import '../models/recipe.dart';
import 'home_country.dart';

/// Lo que se puede pedir al adaptar una receta (claves que entiende
/// `generate-recipe` en modo `adapt`).
const adaptGoals = [
  'vegetarian',
  'vegan',
  'gluten_free',
  'lactose_free',
  'lighter',
  'more_protein',
  'less_spicy',
  'quicker',
  'kids',
  'cheaper',
];

/// Un cambio de la receta adaptada: [from] lo que había ('' si se añade),
/// [to] lo que se pone ('' si se quita) y [why] el motivo.
typedef AdaptChange = ({String from, String to, String why});

/// Receta adaptada tal cual la devuelve la IA, ya revisada.
class RecipeAdaptation {
  const RecipeAdaptation({
    required this.title,
    required this.sameLook,
    required this.servings,
    required this.ingredients,
    required this.instructions,
    required this.changes,
    this.prepMinutes,
    this.cookMinutes,
    this.calories,
    this.protein,
    this.carbs,
    this.fat,
    this.note = '',
  });

  final String title;

  /// El plato acabado se ve casi igual: se puede quedar con su foto.
  final bool sameLook;
  final int servings;
  final List<Ingredient> ingredients;
  final String instructions;
  final List<AdaptChange> changes;
  final int? prepMinutes;
  final int? cookMinutes;
  final int? calories;
  final double? protein;
  final double? carbs;
  final double? fat;

  /// Lo que no se pudo cumplir, si algo.
  final String note;

  /// La receta original con lo adaptado encima.
  Recipe applyTo(Recipe r) => Recipe(
    id: r.id,
    homeId: r.homeId,
    title: title.isEmpty ? r.title : title,
    description: r.description,
    instructions: instructions.isEmpty ? r.instructions : instructions,
    servings: servings,
    prepTimeMinutes: prepMinutes ?? r.prepTimeMinutes,
    cookTimeMinutes: cookMinutes ?? r.cookTimeMinutes,
    calories: calories ?? r.calories,
    protein: protein ?? r.protein,
    carbs: carbs ?? r.carbs,
    fat: fat ?? r.fat,
    appliance: r.appliance,
    mealTypes: r.mealTypes,
    freezable: r.freezable,
    gramsPerServing: r.gramsPerServing,
    externalImageUrl: sameLook ? r.externalImageUrl : null,
    imagePath: sameLook ? r.imagePath : null,
    videoUrl: sameLook ? r.videoUrl : null,
    components: sameLook ? r.components : const [],
    freezerDays: r.freezerDays,
    noCook: r.noCook,
  );
}

/// Revisa la respuesta de la IA. Null si no trae ingredientes o no cambia
/// nada.
RecipeAdaptation? parseAdaptation(
  Object? data, {
  required int fallbackServings,
}) {
  if (data is! Map) return null;
  final r = data['recipe'] is Map ? data['recipe'] as Map : data;
  double? d(dynamic v) =>
      v == null ? null : double.tryParse(v.toString().replaceAll(',', '.'));
  int? i(dynamic v) => d(v)?.round();
  String s(dynamic v) => (v ?? '').toString().trim();

  final ings = <Ingredient>[];
  for (final raw in (r['ingredients'] as List?) ?? const []) {
    if (raw is! Map) continue;
    final name = s(raw['name']);
    if (name.isEmpty) continue;
    ings.add(
      Ingredient(
        name: name,
        quantity: d(raw['quantity']),
        unit: s(raw['unit']),
        position: ings.length,
      ),
    );
  }
  final changes = <AdaptChange>[
    for (final c in (r['changes'] as List?) ?? const [])
      if (c is Map && (s(c['from']).isNotEmpty || s(c['to']).isNotEmpty))
        (from: s(c['from']), to: s(c['to']), why: s(c['why'])),
  ];
  if (ings.isEmpty || changes.isEmpty) return null;
  return RecipeAdaptation(
    title: s(r['title']),
    sameLook: r['same_look'] == true,
    servings: (i(r['servings']) ?? fallbackServings).clamp(1, 20),
    ingredients: ings,
    instructions: s(r['instructions']),
    changes: changes,
    prepMinutes: i(r['prep_minutes']),
    cookMinutes: i(r['cook_minutes']),
    calories: i(r['calories_per_serving']),
    protein: d(r['protein_grams']),
    carbs: d(r['carbs_grams']),
    fat: d(r['fat_grams']),
    note: s(r['note']),
  );
}

/// "Adaptar receta": pide el cambio y lo guarda como receta nueva o encima
/// de la que había.
class RecipeAdapter {
  RecipeAdapter(this._client);
  final SupabaseClient _client;

  Future<RecipeAdaptation> request({
    required Recipe recipe,
    required List<Ingredient> ingredients,
    List<String> goals = const [],
    List<String> missing = const [],
    String note = '',
    List<String> pantry = const [],
    List<String> allergies = const [],
  }) async {
    final res = await _client.functions
        .invoke(
          'generate-recipe',
          body: {
            ...HomeCountry.aiLocale,
            'mode': 'adapt',
            'recipe': {
              'title': recipe.title,
              'servings': recipe.servings,
              'instructions': recipe.instructions ?? '',
              'ingredients': [
                for (final i in ingredients)
                  {'name': i.name, 'quantity': i.quantity, 'unit': i.unit},
              ],
            },
            'goals': goals,
            'missing': missing,
            'note': note,
            'pantry': pantry.take(150).toList(),
            'allergies': allergies,
          },
        )
        .timeout(const Duration(seconds: 90));
    final out = parseAdaptation(res.data, fallbackServings: recipe.servings);
    if (out == null) {
      final err = res.data is Map ? (res.data as Map)['error'] : null;
      throw err ?? 'No se pudo adaptar';
    }
    return out;
  }

  Future<void> _insertIngredients(
    String recipeId,
    String homeId,
    List<Ingredient> ings,
  ) async {
    if (ings.isEmpty) return;
    await _client.from('recipe_ingredients').insert([
      for (final i in ings) i.toInsertMap(recipeId: recipeId, homeId: homeId),
    ]);
  }

  /// Guarda la adaptación como receta nueva del hogar y la devuelve.
  Future<Recipe> saveAsNew(Recipe original, RecipeAdaptation a) async {
    final map = a.applyTo(original).toMap();
    // La foto subida a mano (image_path) no la escribe toMap: se copia aparte.
    if (a.sameLook && original.imagePath != null) {
      map['image_path'] = original.imagePath;
    }
    final row = await _client.from('recipes').insert(map).select().single();
    final saved = Recipe.fromMap(row);
    await _insertIngredients(saved.id, saved.homeId, a.ingredients);
    return saved;
  }

  /// Cambia la receta que había por la adaptada. Foto, vídeo y favorita se
  /// quedan: es la misma receta, cambiada.
  Future<Recipe> replace(Recipe original, RecipeAdaptation a) async {
    final map = a.applyTo(original).toMap()
      ..remove('home_id')
      ..remove('is_favorite')
      ..remove('image_url')
      ..remove('video_url')
      ..remove('components');
    final row = await _client
        .from('recipes')
        .update(map)
        .eq('id', original.id)
        .select()
        .single();
    await _client
        .from('recipe_ingredients')
        .delete()
        .eq('recipe_id', original.id);
    await _insertIngredients(original.id, original.homeId, a.ingredients);
    return Recipe.fromMap(row);
  }
}
