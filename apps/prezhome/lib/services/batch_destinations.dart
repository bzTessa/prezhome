import 'batch_keep.dart';
import 'meal_prep_planner.dart';

/// Una fila de la tanda en su montón: qué, cuántas raciones y para qué días.
class DestRow {
  final String recipeId;
  final String name;
  final int servings;
  final List<DateTime> days;

  /// Minutos el día que se come (solo en "lo haces el mismo día").
  final int minutes;
  final List<KeepTip> tips;

  const DestRow({
    required this.recipeId,
    required this.name,
    required this.servings,
    required this.days,
    this.minutes = 0,
    this.tips = const [],
  });
}

/// La tanda repartida en tres montones: congelador, nevera y lo que se hace
/// el día que se come.
class BatchDestinations {
  final List<DestRow> freezer;
  final List<DestRow> fridge;
  final List<DestRow> sameDay;

  const BatchDestinations({
    this.freezer = const [],
    this.fridge = const [],
    this.sameDay = const [],
  });
}

/// Reparte [batches] según lo que se adelanta de cada receta ([keep]). Lo que
/// se come el mismo día de cocinar cuenta como nevera.
BatchDestinations batchDestinations(
  List<PrepBatch> batches,
  Map<String, KeepPlan> keep,
) {
  final freezer = <DestRow>[];
  final fridge = <DestRow>[];
  final sameDay = <DestRow>[];
  List<DateTime> days(Map<DateTime, int> m) => m.keys.toList()..sort();
  for (final b in batches) {
    final k = keep[b.recipeId];
    // Con partes al momento, el táper lleva solo lo adelantado.
    final name = k == null || k.fresh.isEmpty
        ? b.title
        : k.ahead.map((p) => p.name).join(' y ');
    final tips = [
      for (final t in k?.tips ?? const <KeepTip>[])
        if (t != KeepTip.rice &&
            t != KeepTip.pasta &&
            t != KeepTip.crispy &&
            t != KeepTip.rawVeg)
          t,
    ];
    if (b.freezerByDay.isNotEmpty) {
      freezer.add(
        DestRow(
          recipeId: b.recipeId,
          name: name,
          servings: b.freezerServings,
          days: days(b.freezerByDay),
          tips: tips,
        ),
      );
    }
    if (b.fridgeByDay.isNotEmpty) {
      fridge.add(
        DestRow(
          recipeId: b.recipeId,
          name: name,
          servings: b.fridgeServings,
          days: days(b.fridgeByDay),
          tips: b.freezerByDay.isEmpty ? tips : const [],
        ),
      );
    }
    for (final p in k?.fresh ?? const <KeepPart>[]) {
      sameDay.add(
        DestRow(
          recipeId: b.recipeId,
          name: p.name,
          servings: b.totalServings,
          days: ({...b.fridgeByDay.keys, ...b.freezerByDay.keys}.toList()
            ..sort()),
          minutes: p.freshMinutes,
        ),
      );
    }
  }
  return BatchDestinations(freezer: freezer, fridge: fridge, sameDay: sameDay);
}

/// Pasos de la receta que van en la tanda: sin los que solo hablan de lo que
/// se hace al momento ("Cuece el arroz 15 minutos").
String? aheadInstructions(String? instructions, KeepPlan k) {
  if (instructions == null || k.fresh.isEmpty || k.ahead.isEmpty) {
    return instructions;
  }
  final lines = instructions.split('\n');
  final kept = [
    for (final l in lines)
      if (!k.fresh.any((p) => mentionsPart(l, p)) ||
          k.ahead.any((p) => mentionsPart(l, p)))
        l,
  ];
  return kept.join('\n');
}

/// ¿Este ingrediente es solo de lo que se hace al momento?
bool isFreshIngredient(String name, KeepPlan k) =>
    k.ahead.isNotEmpty &&
    k.fresh.any((p) => mentionsPart(name, p)) &&
    !k.ahead.any((p) => mentionsPart(name, p));
