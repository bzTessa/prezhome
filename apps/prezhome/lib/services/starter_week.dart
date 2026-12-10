import 'dart:async';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../data/starter_recipes.dart';
import '../models/ingredient.dart';
import '../models/meal_plan_entry.dart';
import '../models/recipe.dart';
import 'home_food_restrictions.dart';
import '../utils/meal_states.dart';
import 'meal_planner.dart';
import 'plan_prefs.dart';
import 'plan_shopping.dart';

/// Al terminar el cuestionario, un hogar sin recetas recibe unas caseras y
/// su semana planificada (comida y cena) con la lista de la compra hecha.
class StarterWeek {
  StarterWeek._();

  /// Devuelve true si ha montado la semana.
  static Future<bool> buildIfEmpty(
    SupabaseClient client,
    String homeId,
    int people,
  ) async {
    final existing = await client
        .from('recipes')
        .select('id')
        .eq('home_id', homeId)
        .limit(1);
    if ((existing as List).isNotEmpty) return false;

    final inserted = await client.from('recipes').insert([
      for (final s in starterRecipes)
        {
          'home_id': homeId,
          'title': s.title,
          'instructions': s.steps.join('\n'),
          'servings': 2,
          'prep_minutes': s.prepMinutes,
          'cook_minutes': s.cookMinutes,
          'appliance': s.appliance,
          'meal_types': s.mealTypes,
          'meal_type': s.mealTypes.first,
          'freezable': s.freezable,
          if (starterNutrition[s.title] case (
            final k,
            final p,
            final c,
            final f,
          )) ...{
            'calories_per_serving': k,
            'protein_grams': p,
            'carbs_grams': c,
            'fat_grams': f,
          },
        },
    ]).select();
    final recipes = [for (final m in inserted) Recipe.fromMap(m)];
    final byTitle = {for (final s in starterRecipes) s.title: s};

    await client.from('recipe_ingredients').insert([
      for (final r in recipes)
        for (final (i, (name, qty, unit))
            in byTitle[r.title]!.ingredients.indexed)
          Ingredient(
            name: name,
            quantity: qty,
            unit: unit,
            position: i,
          ).toInsertMap(recipeId: r.id, homeId: homeId),
    ]);

    final now = DateTime.now();
    final start = DateTime(now.year, now.month, now.day);
    // Sin lo que alguien de casa no puede o no quiere comer.
    final limits = await HomeFoodRestrictions.load(client);
    final plan = MealPlanner().generate(
      startDate: start,
      days: 7,
      mealTypes: const ['lunch', 'dinner'],
      recipes: limits.pick(
        recipes,
        (r) => [
          r.title,
          for (final (name, _, _) in byTitle[r.title]!.ingredients) name,
        ],
        minLiked: 8,
      ),
    );
    // Las comidas de hoy que ya pasaron no se planean: saldrían como hechas
    // en "Tu día" sin haberlas cocinado.
    final prefs = PlanPrefs.current.value;
    final todayStates = mealSlotStates([
      for (final type in const ['lunch', 'dinner'])
        (type: type, time: prefs.timeOf(type), filled: true),
    ], now);
    bool past(DateTime day, String type) =>
        day == start && todayStates[type] == MealSlotState.done;
    final rows = [
      for (final day in plan.entries)
        for (final meal in day.value.entries)
          if (!past(day.key, meal.key))
            MealPlanEntry(
              homeId: homeId,
              date: day.key,
              mealType: meal.key,
              recipeId: meal.value,
              servings: people,
            ).toMap(),
    ];
    if (rows.isEmpty) return false;
    await client.from('meal_plan_entries').insert(rows);

    final service = PlanShoppingService(client);
    final added = await service.syncFromPlan(
      homeId: homeId,
      from: start,
      to: start.add(const Duration(days: 7)),
    );
    if (added.isNotEmpty) unawaited(service.fillMissingPhotos(homeId, added));
    return true;
  }
}
