import 'dart:async';

import '../models/inventory_item.dart';
import '../models/kid_school.dart';
import '../utils/offline_actions.dart';
import 'file_local_store.dart';
import 'offline_provider.dart';

/// Bocadillos del almuerzo hechos y congelados: se guardan en Mi cocina >
/// Congelador como envueltos (uno a uno) y se sacan por la mañana.
class SchoolSandwiches {
  /// Aguantan bien un mes (el pan se reseca antes que el relleno).
  static const days = 30;

  static final _store = FileLocalStore(folderName: 'settings');
  static const _key = 'kids_sandwich_taken';

  /// Día para el que ya se sacaron los bocadillos (en este móvil), para que
  /// "Tu día" no lo vuelva a pedir. Null si no consta.
  static Future<DateTime?> takenFor() async {
    try {
      return DateTime.tryParse(await _store.read(_key) ?? '');
    } catch (_) {
      return null;
    }
  }

  static Future<void> setTakenFor(DateTime? day) async {
    try {
      if (day == null) {
        await _store.remove(_key);
      } else {
        await _store.write(
          _key,
          DateTime(day.year, day.month, day.day).toIso8601String(),
        );
      }
    } catch (_) {}
  }

  /// Los que hay en el congelador, el que caduca antes primero.
  static List<InventoryItem> inFreezer(Iterable<InventoryItem> items) =>
      [
        for (final i in items)
          if (i.category == 'Congelador' &&
              i.quantity > 0 &&
              isSandwichName(i.name))
            i,
      ]..sort(
        (a, b) => (a.bestBefore ?? DateTime(2100)).compareTo(
          b.bestBefore ?? DateTime(2100),
        ),
      );

  static int count(Iterable<InventoryItem> items) =>
      inFreezer(items).fold(0, (t, i) => t + i.quantity.floor());

  /// Mete [n] bocadillos llamados [name]. Si ya hay con ese nombre, suma.
  static Future<void> add({
    required String homeId,
    required String name,
    required int n,
    List<InventoryItem> existing = const [],
    DateTime? now,
  }) async {
    final repo = OfflineProvider.instance.inventory;
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final today = now ?? DateTime.now();
    for (final e in inFreezer(existing)) {
      if (e.name.toLowerCase() == name.toLowerCase()) {
        await repo.applyLocalWrite(
          buildUpdateOp(
            table: kInventoryTable,
            id: e.id,
            changes: {'quantity': e.quantity + n, 'servings': e.quantity + n},
            nowMillis: nowMs,
            seq: 0,
          ),
        );
        unawaited(repo.tryDrain());
        return;
      }
    }
    final id = newLocalId(nowMillis: nowMs, seq: 0);
    final item = InventoryItem(
      id: id,
      homeId: homeId,
      name: name,
      category: 'Congelador',
      quantity: n.toDouble(),
      unit: 'unidades',
      kind: 'prep',
      freezerRole: 'wrapped',
      servings: n.toDouble(),
      frozenOn: today,
      bestBefore: DateTime(today.year, today.month, today.day + days),
    );
    await repo.applyLocalWrite(
      buildInsertOp(
        table: kInventoryTable,
        id: id,
        payload: {...item.toCacheMap(), 'id': id},
        nowMillis: nowMs,
        seq: 1,
      ),
    );
    unawaited(repo.tryDrain());
  }

  /// Saca [n] bocadillos (los que caducan antes). Devuelve cómo estaban,
  /// para deshacer con [restore].
  static Future<List<({InventoryItem item, bool gone})>> take(
    Iterable<InventoryItem> items,
    int n,
  ) async {
    final repo = OfflineProvider.instance.inventory;
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    var seq = 0;
    var left = n;
    final touched = <({InventoryItem item, bool gone})>[];
    for (final i in inFreezer(items)) {
      if (left <= 0) break;
      final have = i.quantity.floor();
      final use = have < left ? have : left;
      left -= use;
      final rest = i.quantity - use;
      touched.add((item: i, gone: rest <= 0));
      await repo.applyLocalWrite(
        rest <= 0
            ? buildDeleteOp(
                table: kInventoryTable,
                id: i.id,
                nowMillis: nowMs,
                seq: seq++,
              )
            : buildUpdateOp(
                table: kInventoryTable,
                id: i.id,
                changes: {'quantity': rest, 'servings': rest},
                nowMillis: nowMs,
                seq: seq++,
              ),
      );
    }
    unawaited(repo.tryDrain());
    return touched;
  }

  /// Deshace [take] (lo que se acabó vuelve como producto nuevo).
  static Future<void> restore(
    List<({InventoryItem item, bool gone})> before,
  ) async {
    final repo = OfflineProvider.instance.inventory;
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    var seq = 0;
    for (final (:item, :gone) in before) {
      final i = item;
      if (!gone) {
        await repo.applyLocalWrite(
          buildUpdateOp(
            table: kInventoryTable,
            id: i.id,
            changes: {'quantity': i.quantity, 'servings': i.quantity},
            nowMillis: nowMs,
            seq: seq++,
          ),
        );
      } else {
        final id = newLocalId(nowMillis: nowMs, seq: seq++);
        await repo.applyLocalWrite(
          buildInsertOp(
            table: kInventoryTable,
            id: id,
            payload: {...i.toCacheMap(), 'id': id},
            nowMillis: nowMs,
            seq: seq++,
          ),
        );
      }
    }
    unawaited(repo.tryDrain());
  }
}
