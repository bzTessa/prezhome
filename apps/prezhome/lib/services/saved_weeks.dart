import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/meal_plan_entry.dart';

/// Una comida de una semana guardada, por día de la semana (1 = lunes).
class SavedMeal {
  const SavedMeal({
    required this.weekday,
    required this.mealType,
    this.position = 0,
    this.recipeId,
    this.readyMealId,
    this.servings,
  });

  final int weekday;
  final String mealType;
  final int position;
  final String? recipeId;
  final String? readyMealId;
  final int? servings;

  Map<String, dynamic> toJson() => {
    'weekday': weekday,
    'meal_type': mealType,
    'position': position,
    'recipe_id': ?recipeId,
    'ready_meal_id': ?readyMealId,
    'servings': ?servings,
  };

  static SavedMeal? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final day = (raw['weekday'] as num?)?.toInt();
    final type = raw['meal_type'] as String?;
    if (day == null || day < 1 || day > 7 || type == null) return null;
    final recipe = raw['recipe_id'] as String?;
    final ready = raw['ready_meal_id'] as String?;
    if (recipe == null && ready == null) return null;
    return SavedMeal(
      weekday: day,
      mealType: type,
      position: (raw['position'] as num?)?.toInt() ?? 0,
      recipeId: recipe,
      readyMealId: ready,
      servings: (raw['servings'] as num?)?.toInt(),
    );
  }
}

/// Semana del plan guardada como favorita ("Semana de invierno").
class SavedWeek {
  const SavedWeek({required this.id, required this.name, required this.meals});

  final String id;
  final String name;
  final List<SavedMeal> meals;

  static SavedWeek fromMap(Map<String, dynamic> m) => SavedWeek(
    id: m['id'] as String,
    name: (m['name'] as String?) ?? '',
    meals: [
      for (final raw in (m['meals'] as List?) ?? const [])
        ?SavedMeal.fromJson(raw),
    ],
  );
}

/// Lo que se guarda de una semana: cada comida con receta o preparado, sin
/// las saltadas ni lo que sale del congelador (eso ya no estará).
List<SavedMeal> savedMealsFrom(List<MealPlanEntry> entries) => [
  for (final e in entries)
    if (!e.skipped &&
        !e.fromFreezer &&
        (e.recipeId != null || e.readyMealId != null))
      SavedMeal(
        weekday: e.date.weekday,
        mealType: e.mealType,
        position: e.position,
        recipeId: e.recipeId,
        readyMealId: e.readyMealId,
        servings: e.servings,
      ),
];

/// Filas de `meal_plan_entries` para poner [week] en la semana que empieza en
/// [monday]. Se salta lo que ya ocupa esa comida ([taken], "fecha|tipo") y las
/// recetas que ya no existen ([knownRecipes], null = no se comprueba).
List<Map<String, dynamic>> savedWeekRows({
  required SavedWeek week,
  required DateTime monday,
  required String homeId,
  Set<String> taken = const {},
  Set<String>? knownRecipes,
  int? Function(String mealType, int weekday)? servingsFor,
}) {
  final rows = <Map<String, dynamic>>[];
  final seen = <String>{};
  for (final m in week.meals) {
    if (m.recipeId != null &&
        knownRecipes != null &&
        !knownRecipes.contains(m.recipeId)) {
      continue;
    }
    final date = DateTime(
      monday.year,
      monday.month,
      monday.day + m.weekday - 1,
    );
    final day = date.toIso8601String().split('T').first;
    if (taken.contains('$day|${m.mealType}')) continue;
    if (!seen.add('$day|${m.mealType}|${m.position}')) continue;
    rows.add(
      MealPlanEntry(
        homeId: homeId,
        date: date,
        mealType: m.mealType,
        recipeId: m.recipeId,
        readyMealId: m.readyMealId,
        position: m.position,
        servings: servingsFor?.call(m.mealType, date.weekday) ?? m.servings,
      ).toMap(),
    );
  }
  return rows;
}

/// Guardar, listar, borrar y aplicar semanas favoritas.
class SavedWeeks {
  SavedWeeks(this._client);
  final SupabaseClient _client;

  static const _table = 'plan_saved_weeks';
  static String _day(DateTime d) => d.toIso8601String().split('T').first;

  Future<List<SavedWeek>> list(String homeId) async {
    final rows = await _client
        .from(_table)
        .select('id, name, meals')
        .eq('home_id', homeId)
        .order('created_at', ascending: false);
    return [
      for (final r in rows as List)
        SavedWeek.fromMap(r as Map<String, dynamic>),
    ];
  }

  Future<void> save(
    String homeId,
    String name,
    List<MealPlanEntry> entries,
  ) async {
    await _client.from(_table).insert({
      'home_id': homeId,
      'name': name.trim(),
      'meals': [for (final m in savedMealsFrom(entries)) m.toJson()],
      'created_by': _client.auth.currentUser?.id,
    });
  }

  Future<void> delete(String id) => _client.from(_table).delete().eq('id', id);

  /// Pone [week] en la semana de [monday]. Con [replace] quita antes lo que
  /// había (salvo las comidas que se repiten); si no, solo llena los huecos.
  /// Devuelve cuántas comidas puso.
  Future<int> apply({
    required SavedWeek week,
    required String homeId,
    required DateTime monday,
    required bool replace,
    Set<String>? knownRecipes,
    int? Function(String mealType, int weekday)? servingsFor,
  }) async {
    final from = _day(monday);
    final to = _day(monday.add(const Duration(days: 7)));
    if (replace) {
      await _client
          .from('meal_plan_entries')
          .delete()
          .eq('home_id', homeId)
          .isFilter('repeat_id', null)
          .gte('plan_date', from)
          .lt('plan_date', to);
    }
    final existing = await _client
        .from('meal_plan_entries')
        .select('plan_date, meal_type')
        .eq('home_id', homeId)
        .gte('plan_date', from)
        .lt('plan_date', to);
    final rows = savedWeekRows(
      week: week,
      monday: monday,
      homeId: homeId,
      taken: {
        for (final e in existing as List) '${e['plan_date']}|${e['meal_type']}',
      },
      knownRecipes: knownRecipes,
      servingsFor: servingsFor,
    );
    if (rows.isNotEmpty) {
      await _client.from('meal_plan_entries').insert(rows);
    }
    return rows.length;
  }
}
