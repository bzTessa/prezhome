import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/inventory_item.dart';
import '../utils/offline_actions.dart';
import '../utils/pantry_ideas.dart';
import '../widgets/food_category_icon.dart';
import 'pantry_usage.dart';

/// Lo que el hogar corrigió al cocinar una receta para un producto de la
/// despensa: cuánto gasta por receta ([perServing] en [unit], para la
/// receta tal cual) o que no se toca ([skip]).
@immutable
class CookPantryPref {
  const CookPantryPref({
    required this.perServing,
    required this.unit,
    this.skip = false,
  });

  /// Cantidad para la receta tal cual (factor 1); se multiplica por las
  /// veces que se cocina.
  final double perServing;
  final String unit;
  final bool skip;

  @override
  bool operator ==(Object other) =>
      other is CookPantryPref &&
      (other.perServing - perServing).abs() < 1e-6 &&
      other.unit == unit &&
      other.skip == skip;

  @override
  int get hashCode => Object.hash(perServing.toStringAsFixed(4), unit, skip);
}

/// Una fila de "Lo que sale de la despensa" al terminar de cocinar.
@immutable
class CookPantryRow {
  const CookPantryRow(this.use, {this.on = true, this.added = false});

  final PantryUse use;

  /// Se descuenta (la casilla está marcada).
  final bool on;

  /// La añadió el hogar: la receta no la encontró sola.
  final bool added;

  CookPantryRow copyWith({double? used, bool? on}) => CookPantryRow(
    used == null
        ? use
        : PantryUse(use.item, used, total: use.total, unit: use.unit),
    on: on ?? this.on,
    added: added,
  );
}

/// Clave de un producto de la despensa (nombre normalizado).
String cookPantryKey(String name) => CategoryIcons.normalize(name.trim());

/// Máximo que se puede gastar de [u]: lo que hay.
double cookPantryAvailable(PantryUse u) => u.total ?? u.item.quantity;

/// Lógica PURA: aplica lo aprendido ([prefs]) a lo que la receta calcula
/// sola ([auto]) para [factor] veces la receta. Lo que se quitó otras veces
/// sale desmarcado; lo corregido, con la cantidad de siempre; y lo que se
/// añadió a mano, si está en [pantry], se añade.
List<CookPantryRow> applyCookPrefs(
  List<PantryUse> auto,
  Map<String, CookPantryPref> prefs,
  List<InventoryItem> pantry, {
  double factor = 1,
}) {
  final rows = <CookPantryRow>[];
  final seen = <String>{};
  for (final u in auto) {
    final key = cookPantryKey(u.item.name);
    seen.add(key);
    final pref = prefs[key];
    if (pref == null) {
      rows.add(CookPantryRow(u));
    } else if (pref.skip) {
      rows.add(CookPantryRow(u, on: false));
    } else if (pref.unit == u.unitOut) {
      final used = (pref.perServing * factor).clamp(
        0.0,
        cookPantryAvailable(u),
      );
      rows.add(CookPantryRow(u).copyWith(used: used.toDouble()));
    } else {
      rows.add(CookPantryRow(u));
    }
  }
  for (final e in prefs.entries) {
    if (seen.contains(e.key) || e.value.skip) continue;
    final item = _findInPantry(e.key, pantry, e.value.unit);
    if (item == null || item.quantity <= 0) continue;
    if (!seen.add(cookPantryKey(item.name))) continue;
    final used = (e.value.perServing * factor).clamp(0.0, item.quantity);
    if (used <= 0) continue;
    rows.add(CookPantryRow(PantryUse(item, used.toDouble()), added: true));
  }
  return rows;
}

InventoryItem? _findInPantry(
  String key,
  List<InventoryItem> pantry,
  String unit,
) {
  bool usable(InventoryItem p) =>
      p.itemType != 'hogar' && p.kind == 'ingredient' && p.unit == unit;
  for (final p in pantry) {
    if (usable(p) && cookPantryKey(p.name) == key) return p;
  }
  for (final p in pantry) {
    if (usable(p) && pantryNameMatches(key, p.name)) return p;
  }
  return null;
}

/// Lógica PURA: qué hay que recordar tras cocinar. Compara lo que la receta
/// calculó sola ([auto]) con lo que quedó en la hoja ([edited]). Por clave
/// de producto: una preferencia nueva, o null para olvidarla (quedó igual
/// que el cálculo automático).
Map<String, CookPantryPref?> cookPrefChanges(
  List<PantryUse> auto,
  List<CookPantryRow> edited, {
  double factor = 1,
}) {
  final f = factor > 0 ? factor : 1.0;
  final autoBy = {for (final u in auto) cookPantryKey(u.item.name): u};
  final out = <String, CookPantryPref?>{};
  for (final r in edited) {
    final key = cookPantryKey(r.use.item.name);
    final a = autoBy[key];
    if (!r.on) {
      // Quitar algo añadido a mano solo lo olvida.
      out[key] = a == null
          ? null
          : CookPantryPref(perServing: 0, unit: a.unitOut, skip: true);
      continue;
    }
    final same =
        a != null &&
        a.unitOut == r.use.unitOut &&
        (a.used - r.use.used).abs() < 1e-6;
    out[key] = same
        ? null
        : CookPantryPref(perServing: r.use.used / f, unit: r.use.unitOut);
  }
  return out;
}

/// Lo que el hogar va enseñando a la app sobre lo que gasta cada receta de
/// la despensa (tabla recipe_pantry_prefs, por hogar).
class CookPantryMemory {
  CookPantryMemory(this._client);

  final SupabaseClient _client;

  /// Preferencias de [recipeIds], por receta y producto. No lanza.
  Future<Map<String, Map<String, CookPantryPref>>> load(
    String homeId,
    Iterable<String> recipeIds,
  ) async {
    final ids = [
      for (final id in recipeIds.toSet())
        if (!isLocalId(id)) id,
    ];
    if (ids.isEmpty) return const {};
    try {
      final rows = await _client
          .from('recipe_pantry_prefs')
          .select('recipe_id, name_normalized, per_serving, unit, skip')
          .eq('home_id', homeId)
          .inFilter('recipe_id', ids);
      final out = <String, Map<String, CookPantryPref>>{};
      for (final r in rows as List) {
        out.putIfAbsent(r['recipe_id'] as String, () => {})[r['name_normalized']
            as String] = CookPantryPref(
          perServing: (r['per_serving'] as num?)?.toDouble() ?? 0,
          unit: (r['unit'] ?? '').toString(),
          skip: r['skip'] == true,
        );
      }
      return out;
    } catch (e) {
      debugPrint('CookPantryMemory.load error: $e');
      return const {};
    }
  }

  /// Todo lo aprendido al cocinar, con el título de cada receta, para
  /// revisarlo en Mi hogar. Ordenado por receta y producto.
  Future<
    List<
      ({String recipeId, String recipeTitle, String key, CookPantryPref pref})
    >
  >
  listAll(String homeId) async {
    final rows = await _client
        .from('recipe_pantry_prefs')
        .select('recipe_id, name_normalized, per_serving, unit, skip')
        .eq('home_id', homeId);
    final list = rows as List;
    if (list.isEmpty) return const [];
    final ids = {for (final r in list) r['recipe_id'] as String}.toList();
    final recs = await _client
        .from('recipes')
        .select('id, title')
        .inFilter('id', ids);
    final titles = {
      for (final r in recs as List) r['id'] as String: '${r['title'] ?? ''}',
    };
    final out = [
      for (final r in list)
        if (titles.containsKey(r['recipe_id']))
          (
            recipeId: r['recipe_id'] as String,
            recipeTitle: titles[r['recipe_id']]!,
            key: r['name_normalized'] as String,
            pref: CookPantryPref(
              perServing: (r['per_serving'] as num?)?.toDouble() ?? 0,
              unit: (r['unit'] ?? '').toString(),
              skip: r['skip'] == true,
            ),
          ),
    ];
    out.sort((a, b) {
      final t = a.recipeTitle.toLowerCase().compareTo(
        b.recipeTitle.toLowerCase(),
      );
      return t != 0 ? t : a.key.compareTo(b.key);
    });
    return out;
  }

  /// Olvida lo aprendido de [key] en [recipeId]: vuelve el cálculo de la
  /// receta.
  Future<void> forget(String homeId, String recipeId, String key) => _client
      .from('recipe_pantry_prefs')
      .delete()
      .eq('home_id', homeId)
      .eq('recipe_id', recipeId)
      .eq('name_normalized', key);

  /// Vuelve a guardar [pref] (deshacer un borrado).
  Future<void> put(
    String homeId,
    String recipeId,
    String key,
    CookPantryPref pref,
  ) => save(homeId, recipeId, {key: pref});

  /// Guarda [changes] (de [cookPrefChanges]) de [recipeId]. No lanza.
  Future<void> save(
    String homeId,
    String recipeId,
    Map<String, CookPantryPref?> changes,
  ) async {
    if (changes.isEmpty || isLocalId(recipeId)) return;
    try {
      final now = DateTime.now().toUtc().toIso8601String();
      final upserts = [
        for (final e in changes.entries)
          if (e.value case final p?)
            {
              'home_id': homeId,
              'recipe_id': recipeId,
              'name_normalized': e.key,
              'per_serving': p.perServing,
              'unit': p.unit,
              'skip': p.skip,
              'updated_at': now,
            },
      ];
      if (upserts.isNotEmpty) {
        await _client.from('recipe_pantry_prefs').upsert(upserts);
      }
      final forget = [
        for (final e in changes.entries)
          if (e.value == null) e.key,
      ];
      if (forget.isNotEmpty) {
        await _client
            .from('recipe_pantry_prefs')
            .delete()
            .eq('home_id', homeId)
            .eq('recipe_id', recipeId)
            .inFilter('name_normalized', forget);
      }
    } catch (e) {
      debugPrint('CookPantryMemory.save error: $e');
    }
  }
}

/// Lógica PURA: cantidad siguiente al tocar + ([up]) o − en una fila de lo
/// que sale de la despensa. g y ml van de 50 en 50 (de 100 en 100 desde
/// 500), kg y L de 0,1 en 0,1 y lo demás de uno en uno; siempre a un valor
/// redondo. Nunca baja de 0.
double cookUsedNext(double used, String unit, {required bool up}) {
  final u = unit.trim().toLowerCase();
  final step = switch (u) {
    'g' || 'gr' || 'ml' => (up ? used >= 500 : used > 500) ? 100.0 : 50.0,
    'kg' || 'l' => 0.1,
    _ => 1.0,
  };
  final k = used / step;
  final snapped = up ? (k + 1e-6).floor() + 1 : (k - 1e-6).ceil() - 1;
  final next = snapped * step;
  return next <= 0 ? 0 : (next * 1000).round() / 1000;
}
