import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/meal_plan_entry.dart';
import 'file_local_store.dart';
import 'plan_prefs.dart';

/// Hora de [e] según las horas del plan.
DateTime planMealTime(MealPlanEntry e, PlanPrefs prefs) => DateTime(
  e.date.year,
  e.date.month,
  e.date.day,
  0,
  prefs.minutesOf(e.mealType),
);

/// Lógica PURA: la comida del plan que se acaba de cocinar con [recipeId]:
/// la de hoy o mañana más cercana a [now]. Null si no está en el plan.
MealPlanEntry? pickCookedEntry(
  List<MealPlanEntry> entries,
  String recipeId,
  DateTime now, {
  PlanPrefs prefs = const PlanPrefs(),
}) {
  final today = DateTime(now.year, now.month, now.day);
  final tomorrow = today.add(const Duration(days: 1));
  bool sameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
  final candidates = [
    for (final e in entries)
      if (e.id != null &&
          e.recipeId == recipeId &&
          !e.skipped &&
          !e.fromFreezer &&
          (sameDay(e.date, today) || sameDay(e.date, tomorrow)))
        e,
  ];
  if (candidates.isEmpty) return null;
  Duration gap(MealPlanEntry e) => planMealTime(e, prefs).difference(now).abs();
  return candidates.reduce((a, b) => gap(b) < gap(a) ? b : a);
}

/// Comidas del plan que se cocinaron con la receta. Se descuentan de En casa
/// en ese momento, y no otra vez al pasar su hora; Hoy las da por hechas.
class CookedMeals {
  CookedMeals._();

  static final _store = FileLocalStore(folderName: 'settings');
  static const _key = 'cooked_plan_entries';

  /// Ids de las comidas cocinadas en este móvil hace menos de dos días.
  static Future<Set<String>> load({DateTime? now}) async {
    try {
      final raw = await _store.read(_key);
      if (raw == null) return {};
      final limit = (now ?? DateTime.now()).subtract(const Duration(days: 2));
      final m = Map<String, dynamic>.from(jsonDecode(raw) as Map);
      return {
        for (final e in m.entries)
          if (DateTime.fromMillisecondsSinceEpoch(
            (e.value as num).toInt(),
          ).isAfter(limit))
            e.key,
      };
    } catch (_) {
      return {};
    }
  }

  static Future<void> _remember(String id) async {
    try {
      final raw = await _store.read(_key);
      final limit = DateTime.now().subtract(const Duration(days: 2));
      final m = raw == null
          ? <String, dynamic>{}
          : Map<String, dynamic>.from(jsonDecode(raw) as Map);
      m.removeWhere(
        (_, v) => DateTime.fromMillisecondsSinceEpoch(
          (v as num).toInt(),
        ).isBefore(limit),
      );
      m[id] = DateTime.now().millisecondsSinceEpoch;
      await _store.write(_key, jsonEncode(m));
    } catch (_) {
      // Sin disco Hoy no lo marca; el descuento ya quedó hecho.
    }
  }

  /// La comida del plan de [recipeId] que se está cocinando. No lanza.
  static Future<MealPlanEntry?> find(
    SupabaseClient client, {
    required String homeId,
    required String recipeId,
  }) async {
    try {
      final now = DateTime.now();
      String day(DateTime d) => d.toIso8601String().split('T').first;
      final rows = await client
          .from('meal_plan_entries')
          .select()
          .eq('home_id', homeId)
          .eq('recipe_id', recipeId)
          .gte('plan_date', day(now))
          .lte('plan_date', day(now.add(const Duration(days: 1))));
      return pickCookedEntry(
        [for (final m in rows as List) MealPlanEntry.fromMap(m)],
        recipeId,
        now,
        prefs: PlanPrefs.current.value,
      );
    } catch (e) {
      debugPrint('CookedMeals.find error: $e');
      return null;
    }
  }

  /// La da por cocinada: el plan ya no la descuenta al pasar su hora. No
  /// lanza.
  static Future<void> mark(SupabaseClient client, MealPlanEntry e) async {
    final id = e.id;
    if (id == null) return;
    await _remember(id);
    if (e.pantryUsedAt != null) return;
    try {
      await client
          .from('meal_plan_entries')
          .update({'pantry_used_at': DateTime.now().toUtc().toIso8601String()})
          .eq('id', id)
          .isFilter('pantry_used_at', null);
    } catch (e) {
      debugPrint('CookedMeals.mark error: $e');
    }
  }
}
