import '../models/inventory_item.dart';
import 'pantry_ideas.dart';

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

/// Lo de la nevera o la despensa que el plan usa DESPUÉS de que caduque
/// (merluza que dura dos días y se cocina el jueves): hay que congelarlo ya.
/// [planned] = día del plan -> nombres de los ingredientes de ese día.
/// Devuelve los nombres, el que caduca antes primero. Solo cuenta si no hay
/// ninguna comida del plan que lo use a tiempo (antes o el día que caduca).
List<String> freezeBeforePlan(
  Iterable<InventoryItem> pantry,
  Map<DateTime, List<String>> planned, {
  required DateTime today,
}) {
  final t0 = _day(today);
  final hits = <(DateTime, String)>[];
  for (final it in pantry) {
    if (it.category == 'Congelador' || it.itemType != 'comida') continue;
    final exp = it.expirationDate;
    if (exp == null) continue;
    final expDay = _day(exp);
    if (expDay.isBefore(t0)) continue; // ya caducado: eso es otro aviso
    var onTime = false;
    var late = false;
    for (final e in planned.entries) {
      final d = _day(e.key);
      if (d.isBefore(t0)) continue;
      if (!e.value.any((n) => sameProduct(n, it.name))) continue;
      if (d.isAfter(expDay)) {
        late = true;
      } else {
        onTime = true;
      }
    }
    if (late && !onTime) hits.add((expDay, it.name));
  }
  hits.sort((a, b) => a.$1.compareTo(b.$1));
  final seen = <String>{};
  return [
    for (final h in hits)
      if (seen.add(productKey(h.$2))) h.$2,
  ];
}
