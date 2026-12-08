import 'dart:async';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/meal_plan_entry.dart';
import '../models/recipe.dart';
import 'home_country.dart';
import 'recipe_photo_service.dart';

/// Una comida de la semana que propone la IA: día (1 = lunes), comida y
/// receta (por su clave en la respuesta).
typedef BalancedSlot = ({int day, String mealType, String key});

/// Respuesta de `plan-week` ya revisada.
class BalancedWeek {
  const BalancedWeek({
    required this.recipes,
    required this.slots,
    this.summary = '',
  });

  /// Recetas por clave ("r1"), tal cual las da la IA.
  final Map<String, Map<String, dynamic>> recipes;
  final List<BalancedSlot> slots;
  final String summary;
}

/// Revisa la respuesta: solo huecos de [meals] con receta conocida, uno por
/// día y comida. Null si no hay nada que poner.
BalancedWeek? parseBalancedWeek(Object? data, List<String> meals) {
  if (data is! Map) return null;
  final recipes = <String, Map<String, dynamic>>{};
  for (final r in (data['recipes'] as List?) ?? const []) {
    if (r is! Map) continue;
    final key = r['key']?.toString();
    final title = r['title']?.toString().trim() ?? '';
    if (key == null || title.isEmpty) continue;
    recipes[key] = Map<String, dynamic>.from(r);
  }
  final slots = <BalancedSlot>[];
  final seen = <String>{};
  for (final p in (data['plan'] as List?) ?? const []) {
    if (p is! Map) continue;
    final day = (p['day'] as num?)?.toInt();
    final type = p['meal_type']?.toString();
    final key = p['recipe']?.toString();
    if (day == null || day < 1 || day > 7) continue;
    if (type == null || !meals.contains(type)) continue;
    if (key == null || !recipes.containsKey(key)) continue;
    if (!seen.add('$day|$type')) continue;
    slots.add((day: day, mealType: type, key: key));
  }
  if (slots.isEmpty) return null;
  // Solo las recetas que se usan.
  final used = {for (final s in slots) s.key};
  recipes.removeWhere((k, _) => !used.contains(k));
  return BalancedWeek(
    recipes: recipes,
    slots: slots,
    summary: data['summary']?.toString().trim() ?? '',
  );
}

/// La receta de la IA como [Recipe] nueva "de prueba" del hogar.
Recipe balancedRecipe(Map<String, dynamic> r, String homeId) {
  double? d(dynamic v) =>
      v == null ? null : double.tryParse(v.toString().replaceAll(',', '.'));
  int? i(dynamic v) => d(v)?.round();
  final types = [
    for (final t in (r['meal_types'] as List?) ?? const [])
      if (Recipe.mealTypeLabels.containsKey(t.toString())) t.toString(),
  ];
  return Recipe(
    id: '',
    homeId: homeId,
    title: r['title'].toString().trim(),
    description: r['description']?.toString(),
    instructions: r['instructions']?.toString(),
    servings: (i(r['servings']) ?? 1).clamp(1, 20),
    prepTimeMinutes: i(r['prep_minutes']),
    cookTimeMinutes: i(r['cook_minutes']),
    calories: i(r['calories_per_serving']),
    protein: d(r['protein_grams']),
    carbs: d(r['carbs_grams']),
    fat: d(r['fat_grams']),
    mealTypes: types.isEmpty ? const ['lunch'] : types,
    freezable: r['freezable'] == true,
    trial: true,
  );
}

/// "Hazme una semana equilibrada": pide a la IA una semana con recetas
/// nuevas para quien vive en casa y la pone en el plan.
class BalancedWeekService {
  BalancedWeekService(this._client);
  final SupabaseClient _client;

  static String _day(DateTime d) => d.toIso8601String().split('T').first;

  Future<BalancedWeek> request({
    required List<String> meals,
    List<String> avoid = const [],
    List<String> pantry = const [],
    List<String> appliances = const [],
    String? theme,
  }) async {
    final res = await _client.functions
        .invoke(
          'plan-week',
          body: {
            ...HomeCountry.aiLocale,
            'meals': meals,
            'avoid': avoid,
            'pantry': pantry,
            if (appliances.isNotEmpty) 'appliances': appliances,
            if (theme != null && theme != 'balanced') 'theme': theme,
          },
        )
        .timeout(const Duration(seconds: 150));
    final week = parseBalancedWeek(res.data, meals);
    if (week == null) {
      final err = res.data is Map ? (res.data as Map)['error'] : null;
      throw err ?? 'Sin plan';
    }
    return week;
  }

  /// Guarda las recetas (de prueba) y pone la semana desde [monday],
  /// quitando lo que había salvo las comidas que se repiten. Devuelve
  /// cuántas comidas puso.
  Future<int> apply({
    required BalancedWeek week,
    required String homeId,
    required DateTime monday,
    int? Function(String mealType, int weekday)? servingsFor,
  }) async {
    // 1. Recetas e ingredientes.
    final ids = <String, String>{};
    for (final e in week.recipes.entries) {
      final recipe = balancedRecipe(e.value, homeId);
      final row = await _client
          .from('recipes')
          .insert(recipe.toMap())
          .select('id')
          .single();
      final id = row['id'] as String;
      ids[e.key] = id;
      var pos = 0;
      final ings = [
        for (final ing in (e.value['ingredients'] as List?) ?? const [])
          if (ing is Map && (ing['name']?.toString().trim() ?? '').isNotEmpty)
            {
              'recipe_id': id,
              'home_id': homeId,
              'name': ing['name'].toString().trim(),
              'quantity': (ing['quantity'] as num?)?.toDouble(),
              'unit': ing['unit']?.toString() ?? '',
              'position': pos++,
            },
      ];
      if (ings.isNotEmpty) {
        await _client.from('recipe_ingredients').insert(ings);
      }
    }

    // 2. La semana: fuera lo de antes (menos lo que se repite).
    final from = _day(monday);
    final to = _day(monday.add(const Duration(days: 7)));
    await _client
        .from('meal_plan_entries')
        .delete()
        .eq('home_id', homeId)
        .isFilter('repeat_id', null)
        .gte('plan_date', from)
        .lt('plan_date', to);
    final kept = await _client
        .from('meal_plan_entries')
        .select('plan_date, meal_type')
        .eq('home_id', homeId)
        .gte('plan_date', from)
        .lt('plan_date', to);
    final taken = {
      for (final k in kept as List) '${k['plan_date']}|${k['meal_type']}',
    };
    final rows = <Map<String, dynamic>>[];
    for (final s in week.slots) {
      final date = DateTime(monday.year, monday.month, monday.day + s.day - 1);
      if (taken.contains('${_day(date)}|${s.mealType}')) continue;
      rows.add(
        MealPlanEntry(
          homeId: homeId,
          date: date,
          mealType: s.mealType,
          recipeId: ids[s.key],
          servings: servingsFor?.call(s.mealType, date.weekday),
        ).toMap(),
      );
    }
    if (rows.isNotEmpty) {
      await _client.from('meal_plan_entries').insert(rows);
    }

    // 3. Fotos después, sin hacer esperar.
    unawaited(_photos(week, ids));
    return rows.length;
  }

  Future<void> _photos(BalancedWeek week, Map<String, String> ids) async {
    final photos = RecipePhotoService(_client);
    for (final e in week.recipes.entries) {
      final id = ids[e.key];
      if (id == null) continue;
      try {
        final url = await photos.find(
          title: e.value['title'].toString(),
          titleEn: e.value['photo_query_en']?.toString(),
          description: e.value['description']?.toString(),
          ingredients: [
            for (final ing in (e.value['ingredients'] as List?) ?? const [])
              if (ing is Map) (ing['name'] ?? '').toString(),
          ],
        );
        if (url != null) {
          await _client.from('recipes').update({'image_url': url}).eq('id', id);
        }
      } catch (_) {
        // Sin foto se ve el dibujo de siempre.
      }
    }
  }
}
