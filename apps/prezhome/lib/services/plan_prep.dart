import '../models/meal_plan_entry.dart';
import '../models/recipe.dart';
import 'meal_prep_planner.dart';

/// Plan de cocina en lote de la semana que empieza en [weekStart], desde el
/// día en que se hizo el plan. No cambia al pasar los días: así los tápers
/// que ya se guardaron cuadran con lo que se ve. Lo comparten el plan semanal,
/// el calendario del mes y los tápers automáticos para que digan lo mismo.
///
/// Si [entries] trae semanas siguientes, sus comidas "del congelador" que aún
/// no tienen plato congelado (las de un plan de varias semanas) se cocinan en
/// esta semana cuando es la última en la que se cocina esa receta antes.
MealPrepPlan prepPlanForWeek({
  required List<MealPlanEntry> entries,
  required Map<String, Recipe> recipesById,
  required DateTime weekStart,
  int energyLevel = 1,
  Map<String, int> dayLoads = const {},
}) {
  final end = weekStart.add(const Duration(days: 7));
  // Rehacer el plan borra la semana y la vuelve a crear: la fila más antigua
  // dice cuándo se hizo.
  DateTime? made;
  for (final e in entries) {
    final c = e.createdAt;
    if (c == null || e.date.isBefore(weekStart) || !e.date.isBefore(end)) {
      continue;
    }
    final d = DateTime(c.year, c.month, c.day);
    if (made == null || d.isBefore(made)) made = d;
  }
  final from = made != null && made.isAfter(weekStart) ? made : weekStart;
  // El café o el yogur del desayuno no se cocinan en lote, ni lo que se hace
  // entero al momento (una ensalada, algo frito).
  final keep = {for (final r in recipesById.values) r.id: r.keepPlan};
  bool cooks(MealPlanEntry e) {
    final r = recipesById[e.recipeId];
    if (r == null) return true;
    return r.needsCooking && !keep[r.id]!.allFresh;
  }

  final meals = <PrepMeal>[
    for (final e in entries)
      // Sin raciones (nadie come en casa o plan antiguo) no se cocina; lo que
      // sale del congelador ya está hecho.
      if (!e.skipped &&
          !e.fromFreezer &&
          e.recipeId != null &&
          cooks(e) &&
          (e.servings ?? 0) > 0 &&
          !e.date.isBefore(from) &&
          e.date.isBefore(end))
        PrepMeal(
          recipeId: e.recipeId!,
          date: e.date,
          mealType: e.mealType,
          servings: e.servings!,
        ),
  ];
  bool cooked(MealPlanEntry e) =>
      !e.skipped && !e.fromFreezer && e.recipeId != null;
  final later = <PrepMeal>[
    for (final e in entries)
      if (!e.skipped &&
          e.fromFreezer &&
          e.inventoryItemId == null &&
          e.recipeId != null &&
          cooks(e) &&
          (e.servings ?? 0) > 0 &&
          !e.date.isBefore(end) &&
          // Nadie más la cocina entre esta semana y ese día.
          !entries.any(
            (o) =>
                cooked(o) &&
                o.recipeId == e.recipeId &&
                !o.date.isBefore(end) &&
                o.date.isBefore(e.date),
          ))
        PrepMeal(
          recipeId: e.recipeId!,
          date: e.date,
          mealType: e.mealType,
          servings: e.servings!,
        ),
  ];
  return const MealPrepPlanner().buildPlan(
    meals: meals,
    laterMeals: later,
    recipesById: {
      for (final r in recipesById.values)
        r.id: PrepRecipe(
          id: r.id,
          // El táper lleva solo lo que se adelanta ("Pollo al curry").
          title: keep[r.id]!.fresh.isEmpty || keep[r.id]!.ahead.isEmpty
              ? r.title
              : keep[r.id]!.ahead.map((p) => p.name).join(' y '),
          freezable: keep[r.id]!.freezes,
          freezerDays: keep[r.id]!.freezes ? keep[r.id]!.freezerDays : null,
          fridgeDays: keep[r.id]!.allFresh ? 0 : keep[r.id]!.fridgeDays,
          prepTimeMinutes: r.prepTimeMinutes,
          cookTimeMinutes: r.cookTimeMinutes,
        ),
    },
    weekStart: from,
    energyLevel: energyLevel,
    dayLoads: dayLoads,
  );
}
