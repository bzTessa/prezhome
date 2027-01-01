import '../models/food_log_entry.dart';

/// Lo que la persona apunta a menudo, de más a menos repetido. [entries] va
/// de lo más nuevo a lo más viejo: se ofrece tal como se apuntó la última vez.
List<FoodLogEntry> usualFoods(List<FoodLogEntry> entries, {int max = 8}) {
  final times = <String, int>{};
  final latest = <String, FoodLogEntry>{};
  for (final e in entries) {
    if ((e.calories ?? 0) <= 0 || e.name.trim().isEmpty) continue;
    final key = e.recipeId ?? e.name.trim().toLowerCase();
    times[key] = (times[key] ?? 0) + 1;
    latest.putIfAbsent(key, () => e);
  }
  final keys = [
    for (final k in latest.keys)
      if (times[k]! >= 2) k,
  ];
  final order = {for (var i = 0; i < keys.length; i++) keys[i]: i};
  keys.sort((a, b) {
    final c = times[b]!.compareTo(times[a]!);
    return c != 0 ? c : order[a]!.compareTo(order[b]!);
  });
  return [for (final k in keys.take(max)) latest[k]!];
}
