import 'package:supabase_flutter/supabase_flutter.dart';

import '../widgets/food_category_icon.dart';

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

  /// Envase propio de [name] a peso o volumen (g o ml), o null.
  static PackMeasure? customPackOf(String name) {
    final pack = customPacks[key(name)];
    return pack == null || pack.unit == unitPack ? null : pack;
  }

  /// Unidad de los envases que se cuentan por unidades (caja de 2 coulants).
  static const String unitPack = 'ud';

  /// Unidades que trae cada envase propio de [name] (caja de 2 coulants), o
  /// null si el hogar no lo puso o lo puso a peso.
  static double? customUnitPackOf(String name) {
    final pack = customPacks[key(name)];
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
      return modes;
    } catch (_) {
      // Sin preferencias se usa la regla automática.
      return const {};
    }
  }

  /// Guarda lo que trae cada envase de [name] y lo cuenta en envases desde
  /// ahora.
  Future<void> savePack(String homeId, String name, PackMeasure pack) async {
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
        .order('name_normalized');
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
