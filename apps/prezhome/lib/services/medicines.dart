import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/medicine.dart';
import '../models/shopping_list_item.dart';
import '../utils/offline_actions.dart';
import '../utils/shopping_categories.dart';
import 'offline_provider.dart';

/// Lee y guarda el Botiquín: medicamentos del hogar y avisos de toma
/// (estos solo los de quien está dentro: RLS).
class Medicines {
  Medicines(this._client);

  final SupabaseClient _client;

  /// Resumen para En casa; se refresca cada vez que se lee el botiquín.
  static final summary = ValueNotifier<CabinetSummary?>(null);

  Future<List<Medicine>> list(String homeId) async {
    final rows = await _client
        .from('medicines')
        .select()
        .eq('home_id', homeId)
        .order('name', ascending: true);
    final meds = [for (final r in rows as List) Medicine.fromMap(r)];
    summary.value = summarizeCabinet(meds, DateTime.now());
    return meds;
  }

  Future<Medicine> save(Medicine m) async {
    final row = m.id == null
        ? await _client.from('medicines').insert(m.toMap()).select().single()
        : await _client
              .from('medicines')
              .update(m.toMap())
              .eq('id', m.id!)
              .select()
              .single();
    return Medicine.fromMap(row);
  }

  Future<void> setUnits(Medicine m, double? units) =>
      _client.from('medicines').update({'units_left': units}).eq('id', m.id!);

  Future<void> delete(String id) =>
      _client.from('medicines').delete().eq('id', id);

  /// Los avisos de toma de quien está dentro (los de los demás no llegan).
  Future<List<MedReminder>> reminders(String homeId) async {
    final rows = await _client
        .from('medicine_reminders')
        .select()
        .eq('home_id', homeId);
    return [for (final r in rows as List) MedReminder.fromMap(r)];
  }

  Future<void> saveReminder(MedReminder r) => r.id == null
      ? _client.from('medicine_reminders').insert(r.toMap())
      : _client.from('medicine_reminders').update(r.toMap()).eq('id', r.id!);

  Future<void> deleteReminder(String id) =>
      _client.from('medicine_reminders').delete().eq('id', id);

  /// Id del pasillo Farmacia del hogar; lo crea si no está.
  Future<String?> ensurePharmacyAisle(String homeId) async {
    final rows = await _client
        .from('shopping_categories')
        .select('id, name, position')
        .eq('home_id', homeId);
    var maxPos = -1;
    for (final r in rows as List) {
      if (normalizeCategoryText('${r['name']}') ==
          normalizeCategoryText(kPharmacyAisle)) {
        return r['id'] as String?;
      }
      final p = (r['position'] as num?)?.toInt() ?? 0;
      if (p > maxPos) maxPos = p;
    }
    final row = await _client
        .from('shopping_categories')
        .insert({
          'home_id': homeId,
          'name': kPharmacyAisle,
          'position': maxPos + 1,
        })
        .select('id')
        .single();
    return row['id'] as String?;
  }

  /// Lo apunta en la lista de la compra, en el pasillo Farmacia.
  Future<void> toShopping(Medicine m) async {
    String? aisleId;
    try {
      aisleId = await ensurePharmacyAisle(m.homeId);
    } catch (_) {}
    final repo = OfflineProvider.instance.shopping;
    final nowMillis = DateTime.now().millisecondsSinceEpoch;
    final localId = newLocalId(nowMillis: nowMillis, seq: 0);
    final entry = ShoppingListItem(
      id: localId,
      homeId: m.homeId,
      name: m.name,
      category: kPharmacyAisle,
      categoryId: aisleId,
      itemType: 'hogar',
    );
    await repo.applyLocalWrite(
      buildInsertOp(
        table: kShoppingTable,
        id: localId,
        payload: entry.toCacheMap(),
        nowMillis: nowMillis,
        seq: 0,
      ),
    );
    unawaited(repo.tryDrain());
  }

  /// Lo comprado en el pasillo Farmacia va al botiquín: suma las cajas a su
  /// medicamento (por nombre) o lo apunta nuevo, sin fecha. Devuelve cómo
  /// estaba cada uno para poder deshacerlo.
  Future<List<MedicineRestock>> restock(
    String homeId,
    List<ShoppingListItem> bought,
  ) async {
    if (bought.isEmpty) return const [];
    final meds = await list(homeId);
    final byName = {for (final m in meds) normalizeCategoryText(m.name): m};
    final out = <MedicineRestock>[];
    for (final item in bought) {
      final key = normalizeCategoryText(item.name);
      final boxes = item.boughtQuantity ?? item.quantity ?? 1;
      final before = byName[key];
      if (before != null) {
        final after = before.restocked(boxes <= 0 ? 1 : boxes);
        if (after.unitsLeft != before.unitsLeft) {
          await setUnits(before, after.unitsLeft);
          byName[key] = after;
        }
        out.add((
          id: before.id!,
          previousUnits: before.unitsLeft,
          created: false,
        ));
      } else {
        final saved = await save(
          Medicine(
            homeId: homeId,
            name: item.name.trim(),
            form: guessForm(item.name),
          ),
        );
        byName[key] = saved;
        out.add((id: saved.id!, previousUnits: null, created: true));
      }
    }
    unawaited(list(homeId).then((_) {}, onError: (_) {}));
    return out;
  }

  Future<void> undoRestock(List<MedicineRestock> changes) async {
    for (final c in changes.reversed) {
      if (c.created) {
        await delete(c.id);
      } else {
        await _client
            .from('medicines')
            .update({'units_left': c.previousUnits})
            .eq('id', c.id);
      }
    }
  }
}

typedef MedicineRestock = ({String id, double? previousUnits, bool created});

/// Forma probable por el nombre (para lo que llega de la compra).
String guessForm(String name) {
  final n = normalizeCategoryText(name);
  bool has(String w) => n.contains(w);
  if (has('jarabe') || has('suspension')) return 'syrup';
  if (has('sobre')) return 'sachets';
  if (has('gotas') || has('colirio')) return 'drops';
  if (has('crema') || has('pomada') || has('gel')) return 'cream';
  if (has('spray') || has('nasal')) return 'spray';
  if (has('inhalador')) return 'inhaler';
  if (has('tirita') ||
      has('aposito') ||
      has('gasa') ||
      has('venda') ||
      has('esparadrapo') ||
      has('termometro') ||
      has('suero fisiologico') ||
      has('betadine') ||
      has('cristalmina') ||
      has('agua oxigenada') ||
      has('alcohol')) {
    return 'firstaid';
  }
  return 'pills';
}
