import '../utils/calendar_days.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/inventory_item.dart';
import 'shelf_life.dart';

/// Recuerda las caducidades que el hogar corrige a mano: si la app propuso 5
/// días para la nata y ella puso 4 meses, la próxima nata sale con 4 meses.
/// Se guarda en días de vida por producto y zona (`product_shelf_life`) y
/// [ShelfLife.estimateDays] lo usa antes que sus tablas.
class ShelfLifeMemory {
  ShelfLifeMemory(this._client);

  final SupabaseClient _client;

  static Future<void>? _loading;

  /// Carga lo aprendido del hogar una vez por sesión. No lanza.
  static Future<void> ensureLoaded(SupabaseClient client) =>
      _loading ??= ShelfLifeMemory(client)._load().catchError((_) {
        _loading = null;
      });

  Future<void> _load() async {
    final homeId = await _homeId();
    if (homeId == null) return;
    final rows = await _client
        .from('product_shelf_life')
        .select('name_normalized, zone, days')
        .eq('home_id', homeId);
    try {
      final zones = await _client
          .from('product_zone_prefs')
          .select('name_normalized, zone')
          .eq('home_id', homeId);
      ShelfLife.learnedZones = {
        for (final r in zones as List)
          r['name_normalized'] as String: r['zone'] as String,
      };
    } catch (_) {
      // Sin zonas aprendidas se usan las reglas.
    }
    ShelfLife.learned = {
      for (final r in rows as List)
        ShelfLife.learnedKey(
          r['name_normalized'] as String,
          r['zone'] as String,
        ): (r['days'] as num)
            .toInt(),
    };
  }

  Future<String?> _homeId() async {
    final user = _client.auth.currentUser;
    if (user == null) return null;
    final profile = await _client
        .from('profiles')
        .select('home_id')
        .eq('id', user.id)
        .maybeSingle();
    return profile?['home_id'] as String?;
  }

  /// Guarda que [name] en [zone] dura [days] días. Best-effort: si falla, solo
  /// se recuerda en esta sesión.
  Future<void> remember({
    required String homeId,
    required String name,
    required String zone,
    required int days,
  }) async {
    if (days < 1 || days > 3650) return;
    final key = ShelfLife.normalizedName(name);
    if (key.isEmpty) return;
    ShelfLife.learned = {
      ...ShelfLife.learned,
      ShelfLife.learnedKey(key, zone): days,
    };
    try {
      await _client.from('product_shelf_life').upsert({
        'home_id': homeId,
        'name_normalized': key,
        'zone': zone,
        'days': days,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      });
    } catch (_) {}
  }

  /// Recuerda que [name] se guarda en [zone] (se movió a mano). No lanza.
  Future<void> rememberZone({
    required String homeId,
    required String name,
    required String zone,
  }) async {
    final key = ShelfLife.normalizedName(name);
    if (key.isEmpty || !ShelfLife.pantryZones.contains(zone)) return;
    ShelfLife.learnedZones = {...ShelfLife.learnedZones, key: zone};
    try {
      await _client.from('product_zone_prefs').upsert({
        'home_id': homeId,
        'name_normalized': key,
        'zone': zone,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      });
    } catch (_) {}
  }

  /// Caducidades aprendidas del hogar, por producto y zona, en orden.
  Future<List<({String key, String zone, int days})>> shelfList(
    String homeId,
  ) async {
    final rows = await _client
        .from('product_shelf_life')
        .select('name_normalized, zone, days')
        .eq('home_id', homeId)
        .order('name_normalized', ascending: true);
    return [
      for (final r in rows as List)
        (
          key: r['name_normalized'] as String,
          zone: r['zone'] as String,
          days: (r['days'] as num).toInt(),
        ),
    ];
  }

  /// Zonas aprendidas del hogar, por producto, en orden.
  Future<List<({String key, String zone})>> zoneList(String homeId) async {
    final rows = await _client
        .from('product_zone_prefs')
        .select('name_normalized, zone')
        .eq('home_id', homeId)
        .order('name_normalized', ascending: true);
    return [
      for (final r in rows as List)
        (key: r['name_normalized'] as String, zone: r['zone'] as String),
    ];
  }

  /// Olvida la caducidad aprendida de [key] en [zone].
  Future<void> forgetShelf(String homeId, String key, String zone) async {
    await _client
        .from('product_shelf_life')
        .delete()
        .eq('home_id', homeId)
        .eq('name_normalized', key)
        .eq('zone', zone);
    ShelfLife.learned = {
      for (final e in ShelfLife.learned.entries)
        if (e.key != ShelfLife.learnedKey(key, zone)) e.key: e.value,
    };
  }

  /// Olvida dónde se guarda [key]: vuelve la regla de la app.
  Future<void> forgetZone(String homeId, String key) async {
    await _client
        .from('product_zone_prefs')
        .delete()
        .eq('home_id', homeId)
        .eq('name_normalized', key);
    ShelfLife.learnedZones = {
      for (final e in ShelfLife.learnedZones.entries)
        if (e.key != key) e.key: e.value,
    };
  }
}

/// Lógica PURA: días de vida que la persona quiso decir al corregir la fecha.
/// En un alta, de hoy a [picked]. Al editar, desde el día en que entró en
/// casa ([added]) si se sabe; si no, lo que proponía la app más lo que movió
/// la fecha ([previous] → [picked]), porque el producto puede llevar días en
/// casa. Null si no se puede saber.
int? learnedShelfDays({
  required DateTime picked,
  DateTime? previous,
  int? estimatedDays,
  DateTime? added,
  required DateTime today,
}) {
  DateTime d(DateTime x) => DateTime.utc(x.year, x.month, x.day);
  // Si se sabe cuándo entró en casa, los días de vida van desde ese día.
  if (added != null && previous != null) {
    final days = calendarDays(d(added), d(picked));
    if (days >= 1) return days;
  }
  if (previous == null || estimatedDays == null) {
    final days = calendarDays(d(today), d(picked));
    return days >= 1 ? days : null;
  }
  final days = estimatedDays + calendarDays(d(previous), d(picked));
  return days >= 1 ? days : null;
}

/// Lógica PURA: fechas de un producto (no un táper ni un plato) que se mueve
/// de [item.category] a [target], como cambios de la fila. Al congelador se
/// congela hoy y dura lo del congelador; al sacarlo, cuenta desde hoy; de la
/// despensa a la nevera (se suele abrir) se queda con la fecha más cercana; a
/// la despensa se mantiene la fecha que tenía.
Map<String, dynamic> zoneMoveDates(
  InventoryItem item,
  String target, {
  required DateTime today,
}) {
  if (item.kind != 'ingredient' || item.category == target) return const {};
  String day(DateTime? d) => d!.toIso8601String().split('T').first;
  final from = item.category;
  if (target == 'Congelador') {
    final best = ShelfLife.estimateDate(item.name, target, from: today);
    return {
      'frozen_on': day(today),
      'best_before': best == null ? null : day(best),
      'expiration_date': null,
    };
  }
  if (target != 'Nevera' && target != 'Despensa') return const {};
  final estimate = ShelfLife.estimateDate(item.name, target, from: today);
  if (from == 'Congelador') {
    return {
      'expiration_date': estimate == null ? null : day(estimate),
      'frozen_on': null,
      'best_before': null,
    };
  }
  final old = item.expirationDate;
  if (target == 'Nevera') {
    if (estimate == null) return const {};
    if (old != null && !old.isAfter(estimate)) return const {};
    return {'expiration_date': day(estimate)};
  }
  if (old == null && estimate != null) {
    return {'expiration_date': day(estimate)};
  }
  return const {};
}
