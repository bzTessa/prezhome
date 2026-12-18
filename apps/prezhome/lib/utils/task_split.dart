import '../models/task.dart';

/// Veces por semana que toca una tarea (para pesar el reparto).
double timesPerWeek(HomeTask t) {
  final n = (t.intervalCount ?? 1) < 1 ? 1 : (t.intervalCount ?? 1);
  return switch (t.recurrence) {
    'daily' => 7,
    'weekly' => 1,
    'custom_weekdays' => t.weekdays.isEmpty ? 1 : t.weekdays.length.toDouble(),
    'custom_interval' => switch (t.intervalUnit) {
      'day' => 7 / n,
      'week' => 1 / n,
      'month' => 0.25 / n,
      'year' => 0.02 / n,
      _ => 1 / n,
    },
    _ => 1, // una vez
  };
}

/// Carga semanal de una tarea: cuánto cuesta × cuántas veces.
double weeklyLoad(HomeTask t) {
  final effort = t.effortPoints > 0
      ? t.effortPoints
      : (t.points > 0 ? t.points : 1);
  return effort * timesPerWeek(t);
}

/// Reparte las tareas sin dueño entre [people] para que la carga de la
/// semana quede lo más pareja posible, contando lo que cada uno ya tiene.
/// Las más pesadas primero, cada una a quien menos lleva. Devuelve
/// id de tarea → id de persona. Lógica pura.
Map<String, String> splitTasks(List<HomeTask> tasks, List<String> people) {
  if (people.length < 2) return const {};
  final load = {for (final p in people) p: 0.0};
  for (final t in tasks) {
    final who = t.assignedTo;
    if (!t.isDone && who != null && load.containsKey(who)) {
      load[who] = load[who]! + weeklyLoad(t);
    }
  }
  final free = [
    for (final t in tasks)
      if (!t.isDone && t.assignedTo == null) t,
  ]..sort((a, b) => weeklyLoad(b).compareTo(weeklyLoad(a)));
  final out = <String, String>{};
  for (final t in free) {
    // En empate, el primero de la lista (orden estable).
    var best = people.first;
    for (final p in people) {
      if (load[p]! < load[best]!) best = p;
    }
    out[t.id] = best;
    load[best] = load[best]! + weeklyLoad(t);
  }
  return out;
}
