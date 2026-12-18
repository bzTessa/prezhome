import 'package:supabase_flutter/supabase_flutter.dart';

import '../widgets/food_category_icon.dart';
import 'home_supermarkets.dart';

/// Cómo cuenta el hogar un producto en la compra.
enum CountMode { pack, piece, weight }

/// Peso o volumen de un envase: 570 g, 1000 ml.
typedef PackMeasure = ({double size, String unit});

/// Lo que cada hogar eligió en una fila ("Contar en…"), por nombre
/// normalizado. La app lo respeta desde entonces.
class CountPrefs {
  CountPrefs(this._client);

  final SupabaseClient _client;

  static String key(String name) => CategoryIcons.normalize(name.trim());

  /// Lo que trae cada envase según el hogar ("Garbanzos: 570 g"), por nombre
  /// normalizado. Se rellena con [load] y manda sobre el catálogo del súper.
  static Map<String, PackMeasure> customPacks = const {};

  /// Lo que trae cada envase en un súper concreto (clave del súper → nombre
  /// normalizado → envase). Manda sobre [customPacks] en las listas de ese
  /// súper.
  static Map<String, Map<String, PackMeasure>> storePacks = const {};

  static PackMeasure? _packOf(String name, String? store) {
    final k = key(name);
    if (store != null) {
      final own = storePacks[store]?[k];
      if (own != null) return own;
    }
    final general = customPacks[k];
    if (general != null || store != null) return general;
    // Sin súper (la despensa): el de los súper de casa, por orden.
    for (final s in [...HomeSupermarkets.lastKeys, ...storePacks.keys]) {
      final own = storePacks[s]?[k];
      if (own != null) return own;
    }
    return null;
  }

  /// Envase propio de [name] a peso o volumen (g o ml), o null. Con [store],
  /// el que el hogar puso para ese súper, si lo hay.
  static PackMeasure? customPackOf(String name, {String? store}) {
    final pack = _packOf(name, store);
    return pack == null || pack.unit == unitPack ? null : pack;
  }

  /// Unidad de los envases que se cuentan por unidades (caja de 2 coulants).
  static const String unitPack = 'ud';

  /// Unidades que trae cada envase propio de [name] (caja de 2 coulants), o
  /// null si el hogar no lo puso o lo puso a peso. Con [store], el de ese
  /// súper si lo hay.
  static double? customUnitPackOf(String name, {String? store}) {
    final pack = _packOf(name, store);
    return pack != null && pack.unit == unitPack ? pack.size : null;
  }

  Future<Map<String, CountMode>> load(String homeId) async {
    try {
      final rows = await _client
          .from('product_count_prefs')
          .select('name_normalized, mode, pack_size, pack_unit')
          .eq('home_id', homeId);
      final packs = <String, PackMeasure>{};
      final modes = <String, CountMode>{};
      for (final r in rows as List) {
        final k = r['name_normalized'] as String;
        modes[k] = CountMode.values.byName(r['mode'] as String);
        final size = (r['pack_size'] as num?)?.toDouble();
        final unit = r['pack_unit'] as String?;
        if (size != null && size > 0 && unit != null) {
          packs[k] = (size: size, unit: unit);
        }
      }
      customPacks = packs;
      await _loadStorePacks(homeId);
      return modes;
    } catch (_) {
      // Sin preferencias se usa la regla automática.
      return const {};
    }
  }

  Future<void> _loadStorePacks(String homeId) async {
    try {
      final rows = await _client
          .from('store_pack_prefs')
          .select('store, name_normalized, pack_size, pack_unit')
          .eq('home_id', homeId);
      final out = <String, Map<String, PackMeasure>>{};
      for (final r in rows as List) {
        out.putIfAbsent(r['store'] as String, () => {})[r['name_normalized']
            as String] = (
          size: (r['pack_size'] as num).toDouble(),
          unit: r['pack_unit'] as String,
        );
      }
      storePacks = out;
    } catch (_) {
      // Sin envases por súper se usa el general.
    }
  }

  /// Guarda lo que trae cada envase de [name] y lo cuenta en envases desde
  /// ahora. Con [store] queda también apuntado para ese súper (en otros
  /// súper se usa como general hasta que se ponga el suyo).
  Future<void> savePack(
    String homeId,
    String name,
    PackMeasure pack, {
    String? store,
  }) async {
    if (store != null) {
      await _client.from('store_pack_prefs').upsert({
        'home_id': homeId,
        'store': store,
        'name_normalized': key(name),
        'pack_size': pack.size,
        'pack_unit': pack.unit,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      });
      storePacks = {
        ...storePacks,
        store: {...?storePacks[store], key(name): pack},
      };
      // Se cuenta en envases; el envase general (si lo hay) no se toca, para
      // que los demás súper sigan con el suyo.
      await _client.from('product_count_prefs').upsert({
        'home_id': homeId,
        'name_normalized': key(name),
        'mode': CountMode.pack.name,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      });
      return;
    }
    await _client.from('product_count_prefs').upsert({
      'home_id': homeId,
      'name_normalized': key(name),
      'mode': CountMode.pack.name,
      'pack_size': pack.size,
      'pack_unit': pack.unit,
      'updated_at': DateTime.now().toUtc().toIso8601String(),
    });
    customPacks = {...customPacks, key(name): pack};
  }

  /// Recuerda lo que trae el envase del producto elegido en el súper (la
  /// malla de 1 kg de tomates) para repartir su precio por peso, sin cambiar
  /// cómo se cuenta: si el hogar no eligió nada, la fruta suelta sigue en
  /// piezas y lo demás en envases.
  Future<void> rememberPack(
    String homeId,
    String name,
    PackMeasure pack, {
    required bool loose,
  }) async {
    try {
      final row = await _client
          .from('product_count_prefs')
          .select('mode')
          .eq('home_id', homeId)
          .eq('name_normalized', key(name))
          .maybeSingle();
      final mode =
          row?['mode'] as String? ??
          (loose ? CountMode.piece.name : CountMode.pack.name);
      await _client.from('product_count_prefs').upsert({
        'home_id': homeId,
        'name_normalized': key(name),
        'mode': mode,
        'pack_size': pack.size,
        'pack_unit': pack.unit,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      });
      customPacks = {...customPacks, key(name): pack};
    } catch (_) {
      // best-effort: sin envase, el precio se cuenta como antes.
    }
  }

  /// Envases guardados del hogar, por nombre normalizado y en orden.
  Future<List<({String key, PackMeasure pack})>> packs(String homeId) async {
    final rows = await _client
        .from('product_count_prefs')
        .select('name_normalized, pack_size, pack_unit')
        .eq('home_id', homeId)
        .not('pack_size', 'is', null)
        .order('name_normalized', ascending: true);
    return [
      for (final r in rows as List)
        if ((r['pack_size'] as num?) != null && r['pack_unit'] != null)
          (
            key: r['name_normalized'] as String,
            pack: (
              size: (r['pack_size'] as num).toDouble(),
              unit: r['pack_unit'] as String,
            ),
          ),
    ];
  }

  /// Cómo cuenta el hogar lo que no tiene envase guardado ("Tomates: en
  /// piezas"), por nombre y en orden.
  Future<List<({String key, CountMode mode})>> modeList(String homeId) async {
    final rows = await _client
        .from('product_count_prefs')
        .select('name_normalized, mode')
        .eq('home_id', homeId)
        .isFilter('pack_size', null)
        .order('name_normalized', ascending: true);
    return [
      for (final r in rows as List)
        (
          key: r['name_normalized'] as String,
          mode: CountMode.values.byName(r['mode'] as String),
        ),
    ];
  }

  /// Envases guardados para cada súper, por súper y nombre, en orden.
  Future<List<({String store, String key, PackMeasure pack})>> storePackList(
    String homeId,
  ) async {
    final rows = await _client
        .from('store_pack_prefs')
        .select('store, name_normalized, pack_size, pack_unit')
        .eq('home_id', homeId)
        .order('store', ascending: true)
        .order('name_normalized', ascending: true);
    return [
      for (final r in rows as List)
        (
          store: r['store'] as String,
          key: r['name_normalized'] as String,
          pack: (
            size: (r['pack_size'] as num).toDouble(),
            unit: r['pack_unit'] as String,
          ),
        ),
    ];
  }

  /// Olvida el envase de [key] en [store]: ese súper vuelve al general o al
  /// de su catálogo.
  Future<void> removeStorePack(String homeId, String store, String key) async {
    await _client
        .from('store_pack_prefs')
        .delete()
        .eq('home_id', homeId)
        .eq('store', store)
        .eq('name_normalized', key);
    storePacks = {
      for (final e in storePacks.entries)
        e.key: {
          for (final p in e.value.entries)
            if (e.key != store || p.key != key) p.key: p.value,
        },
    };
  }

  /// Olvida el envase de [key] (nombre normalizado): el producto vuelve a la
  /// regla automática.
  Future<void> removePack(String homeId, String key) async {
    await _client
        .from('product_count_prefs')
        .delete()
        .eq('home_id', homeId)
        .eq('name_normalized', key);
    customPacks = {
      for (final e in customPacks.entries)
        if (e.key != key) e.key: e.value,
    };
  }

  Future<void> save(String homeId, String name, CountMode mode) =>
      _client.from('product_count_prefs').upsert({
        'home_id': homeId,
        'name_normalized': key(name),
        'mode': mode.name,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      });
}
