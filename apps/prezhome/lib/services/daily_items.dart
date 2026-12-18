import '../utils/calendar_days.dart';
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/daily_item.dart';
import '../models/food_log_entry.dart';
import '../models/ingredient.dart';
import '../models/inventory_item.dart';
import '../models/recipe.dart';
import '../utils/offline_actions.dart';
import '../utils/pantry_ideas.dart';
import 'offline_provider.dart';
import 'offline_repository.dart';
import 'pantry_usage.dart';
import 'plan_prefs.dart';
import 'shelf_life.dart';

/// Cómo está hoy algo de "Lo de cada día".
typedef DailyToday = ({
  DailyItem item,

  /// Toca hacerlo hoy (casero y han pasado sus días desde la última tanda).
  bool due,

  /// Ya se hizo hoy.
  bool madeToday,
  DateTime? lastMade,
});

/// Lo que hizo "Hecho", para poder deshacerlo.
class DailyMadeResult {
  const DailyMadeResult({
    required this.item,
    required this.day,
    this.cook,
    this.addedId,
  });

  final DailyItem item;
  final DateTime day;
  final PostCookExecutionResult? cook;

  /// Lo que se dejó en la Nevera.
  final String? addedId;

  List<PantryUse> get deducted => cook?.deductedUses ?? const [];
}

String _day(DateTime d) =>
    '${d.year.toString().padLeft(4, '0')}-'
    '${d.month.toString().padLeft(2, '0')}-'
    '${d.day.toString().padLeft(2, '0')}';

DateTime _date(DateTime d) => DateTime(d.year, d.month, d.day);

/// Lógica PURA: ¿toca hacer [item] el día [day] si la última tanda fue
/// [lastMade]? Lo comprado nunca "toca".
bool dailyDue(DailyItem item, DateTime? lastMade, DateTime day) {
  final every = item.everyDays;
  if (every == null || !item.active) return false;
  if (lastMade == null) return true;
  return calendarDays(_date(lastMade), _date(day)) >= every;
}

/// Lógica PURA: días ya terminados (como mucho los 7 de antes de hoy) en los
/// que se tomó [item], desde el día en que se creó.
List<DateTime> dailyPastDays(DailyItem item, DateTime now) {
  final today = _date(now);
  var start = today.subtract(const Duration(days: 7));
  final created = item.createdAt;
  if (created != null && _date(created).isAfter(start)) {
    start = _date(created);
  }
  return [
    for (
      var d = start;
      d.isBefore(today);
      d = DateTime(d.year, d.month, d.day + 1)
    )
      d,
  ];
}

/// Lógica PURA: lo que se gasta de En casa en [days] días por [item]: los
/// ingredientes de una tanda repartidos entre sus días si es casero, o la
/// toma de todos si se compra.
List<Ingredient> dailyNeeds(
  DailyItem item,
  List<Ingredient> recipeIngredients, {
  double days = 1,
}) {
  if (item.homemade) {
    final f = days / item.everyDays!;
    return [
      for (final i in recipeIngredients)
        if (i.quantity != null && i.quantity! > 0)
          Ingredient(name: i.name, quantity: i.quantity! * f, unit: i.unit),
    ];
  }
  if (item.dailyUse <= 0) return const [];
  return [
    Ingredient(
      name: item.name,
      quantity: item.dailyUse * days,
      unit: item.unit,
    ),
  ];
}

/// Lógica PURA: de [needs], lo que no llega con [pantry] (no está o se
/// acabaría). No avisa de básicos (sal, agua…) ni de lo marcado "siempre en
/// casa". Nombres tal cual los pide la receta.
List<String> dailyShort(
  List<Ingredient> needs,
  List<InventoryItem> pantry, {
  String? making,
}) {
  final out = <String>[];
  for (final n in needs) {
    if (_ignored(n.name)) continue;
    // Lo que se reutiliza de una tanda a otra (los nódulos del kéfir, la
    // masa madre) o se mide a cucharadas no se compra cada pocos días.
    if (making != null && pantryNameMatches(n.name, making)) continue;
    final unit = (n.unit ?? '').trim();
    if (unit.isNotEmpty && measureBase(unit) == null && !isPackUnit(unit)) {
      continue;
    }
    if (pantry.any((p) => p.isStaple && pantryNameMatches(n.name, p.name))) {
      continue;
    }
    final uses = pantryUsesFor([n], pantry);
    if (uses.isEmpty || uses.first.left <= 0) out.add(n.name);
  }
  return out;
}

/// Lo que pantryUsesFor nunca descuenta (básicos y condimentos).
bool _ignored(String name) => pantryUsesFor(
  [Ingredient(name: name, quantity: 1, unit: 'ud')],
  [
    InventoryItem(
      id: 'x',
      homeId: '',
      name: name,
      category: 'Despensa',
      quantity: 99,
      unit: 'ud',
    ),
  ],
).isEmpty;

/// Lo de cada día: lo que en casa se hace o se toma a diario. Tablas
/// `daily_items` y `daily_item_days` (migración 0117).
class DailyItems {
  DailyItems(this._client, {OfflineRepository? inventoryRepo})
    : _inventoryRepo = inventoryRepo;

  final SupabaseClient _client;
  final OfflineRepository? _inventoryRepo;

  OfflineRepository get _repo =>
      _inventoryRepo ?? OfflineProvider.instance.inventory;

  /// Sube cuando algo cambia, para que Hoy y Compra se refresquen.
  static final changed = ValueNotifier<int>(0);

  Future<String?> homeId() async {
    final user = _client.auth.currentUser;
    if (user == null) return null;
    final p = await _client
        .from('profiles')
        .select('home_id')
        .eq('id', user.id)
        .maybeSingle();
    return p?['home_id'] as String?;
  }

  Future<List<DailyItem>> load(String homeId, {bool onlyActive = false}) async {
    var q = _client.from('daily_items').select().eq('home_id', homeId);
    if (onlyActive) q = q.eq('active', true);
    final rows = await q.order('created_at', ascending: true);
    return [
      for (final r in rows as List)
        DailyItem.fromMap(Map<String, dynamic>.from(r as Map)),
    ];
  }

  Future<void> save(DailyItem item) async {
    final map = item.toMap();
    if (item.id == null) {
      await _client.from('daily_items').insert({
        ...map,
        'created_by': _client.auth.currentUser?.id,
      });
    } else {
      await _client.from('daily_items').update(map).eq('id', item.id!);
    }
    changed.value++;
  }

  Future<void> remove(String id) async {
    await _client.from('daily_items').delete().eq('id', id);
    changed.value++;
  }

  /// Para Hoy: cada cosa activa y si toca hacerla hoy.
  Future<List<DailyToday>> today(String homeId, {DateTime? now}) async {
    final clock = now ?? DateTime.now();
    final items = await load(homeId, onlyActive: true);
    if (items.isEmpty) return const [];
    final rows = await _client
        .from('daily_item_days')
        .select('item_id, day')
        .eq('home_id', homeId)
        .not('made_at', 'is', null)
        .gte('day', _day(clock.subtract(const Duration(days: 60))))
        .order('day', ascending: false);
    final last = <String, DateTime>{};
    for (final r in rows as List) {
      last.putIfAbsent(
        r['item_id'] as String,
        () => DateTime.parse('${r['day']}'),
      );
    }
    final today = _date(clock);
    return [
      for (final i in items)
        (
          item: i,
          due: dailyDue(i, last[i.id], today),
          madeToday: last[i.id] == today,
          lastMade: last[i.id],
        ),
    ];
  }

  Future<List<Ingredient>> ingredients(String? recipeId) async {
    if (recipeId == null) return const [];
    final res = await _client
        .from('recipe_ingredients')
        .select()
        .eq('recipe_id', recipeId)
        .order('position', ascending: true);
    return [
      for (final m in res as List)
        Ingredient.fromMap(Map<String, dynamic>.from(m as Map)),
    ];
  }

  /// "Hecho": descuenta de En casa una tanda de la receta (con lo que el
  /// hogar ya enseñó a la app para esa receta), deja lo hecho en la Nevera y
  /// lo apunta como hecho hoy.
  Future<DailyMadeResult> markMade(DailyItem item, {DateTime? now}) async {
    final clock = now ?? DateTime.now();
    final day = _date(clock);
    PostCookExecutionResult? cook;
    if (item.recipeId != null) {
      final rec = await _client
          .from('recipes')
          .select()
          .eq('id', item.recipeId!)
          .maybeSingle();
      if (rec != null) {
        final recipe = Recipe.fromMap(Map<String, dynamic>.from(rec));
        final preview = await PantryUsage.previewCook(
          ingredients: await ingredients(item.recipeId),
          recipeId: item.recipeId,
          client: _client,
          homeId: item.homeId,
          inventoryRepo: _inventoryRepo,
        );
        cook = await PantryUsage.completeCook(
          recipe: recipe,
          usesToDeduct: [
            for (final r in preview.rows)
              // Nunca se gasta lo mismo que se está haciendo (los nódulos
              // "de kéfir" no salen del kéfir de la nevera).
              if (r.on &&
                  r.use.used > 0 &&
                  !pantryNameMatches(item.name, r.use.item.name))
                r.use,
          ],
          client: _client,
          homeId: item.homeId,
          inventoryRepo: _inventoryRepo,
          now: clock,
        );
      }
    }
    String? addedId;
    final qty = item.batchQty;
    if (qty != null && qty > 0) {
      final days = ShelfLife.estimateDays(item.name, 'Nevera') ?? 7;
      final expiry = DateTime(day.year, day.month, day.day + days);
      final ms = clock.millisecondsSinceEpoch;
      addedId = newLocalId(nowMillis: ms, seq: 900);
      final made = InventoryItem(
        id: addedId,
        homeId: item.homeId,
        name: item.name,
        category: 'Nevera',
        quantity: qty,
        unit: item.unit,
        expirationDate: expiry,
        addedAt: clock,
      );
      await _repo.applyLocalWrite(
        buildInsertOp(
          table: kInventoryTable,
          id: addedId,
          payload: made.toCacheMap(),
          nowMillis: ms,
          seq: 901,
        ),
      );
    }
    await _client.from('daily_item_days').upsert({
      'item_id': item.id,
      'home_id': item.homeId,
      'day': _day(day),
      'made_at': clock.toUtc().toIso8601String(),
      'made_by': _client.auth.currentUser?.id,
    }, onConflict: 'item_id,day');
    changed.value++;
    return DailyMadeResult(item: item, day: day, cook: cook, addedId: addedId);
  }

  Future<void> undoMade(DailyMadeResult r) async {
    if (r.cook != null) {
      await PantryUsage.undoCompleteCook(
        r.cook!,
        client: _client,
        inventoryRepo: _inventoryRepo,
      );
    }
    if (r.addedId != null) {
      await _repo.applyLocalWrite(
        buildDeleteOp(
          table: kInventoryTable,
          id: r.addedId!,
          nowMillis: DateTime.now().millisecondsSinceEpoch,
          seq: 0,
        ),
      );
    }
    await _client
        .from('daily_item_days')
        .update({'made_at': null, 'made_by': null})
        .eq('item_id', r.item.id!)
        .eq('day', _day(r.day));
    changed.value++;
  }

  static Future<int>? _running;

  /// Resta de En casa lo que se tomó los días ya terminados, una sola vez
  /// por hogar y día. Devuelve cuántos días se restaron. No lanza.
  Future<int> syncConsumption({DateTime? now}) => _running ??= _syncConsumption(
    now ?? DateTime.now(),
  ).whenComplete(() => _running = null);

  Future<int> _syncConsumption(DateTime now) async {
    try {
      final home = await homeId();
      if (home == null) return 0;
      final items = [
        for (final i in await load(home, onlyActive: true))
          if (i.dailyUse > 0) i,
      ];
      var done = 0;
      for (final item in items) {
        final days = dailyPastDays(item, now);
        if (days.isEmpty) continue;
        // Las filas que faltan, sin pisar las que ya existen.
        await _client
            .from('daily_item_days')
            .upsert(
              [
                for (final d in days)
                  {'item_id': item.id, 'home_id': home, 'day': _day(d)},
              ],
              onConflict: 'item_id,day',
              ignoreDuplicates: true,
            );
        // Se queda con los días que nadie ha restado aún (otro móvil).
        final claimed = await _client
            .from('daily_item_days')
            .update({'consumed_at': now.toUtc().toIso8601String()})
            .eq('item_id', item.id!)
            .isFilter('consumed_at', null)
            .inFilter('day', [for (final d in days) _day(d)])
            .select('day');
        final n = (claimed as List).length;
        if (n == 0) continue;
        await _deduct(item, n.toDouble());
        done += n;
      }
      if (done > 0) changed.value++;
      return done;
    } catch (e) {
      debugPrint('DailyItems.syncConsumption error: $e');
      return 0;
    }
  }

  /// Resta [days] días de tomas de lo hecho o comprado, de lo que antes
  /// caduca a lo que más dura.
  Future<void> _deduct(DailyItem item, double days) async {
    var left = item.dailyUse * days;
    final pantry = [
      for (final r in await _repo.readCached())
        if ((r['name'] ?? '').toString().trim().isNotEmpty)
          InventoryItem.fromMap(r),
    ];
    final ms = DateTime.now().millisecondsSinceEpoch;
    var seq = 0;
    // pantryUsesFor saca de un solo lote: se repite mientras quede por restar.
    for (var guard = 0; left > 1e-6 && guard < 10; guard++) {
      final uses = pantryUsesFor([
        Ingredient(name: item.name, quantity: left, unit: item.unit),
      ], pantry);
      if (uses.isEmpty) break;
      final u = uses.first;
      if (u.left > 0) {
        await _repo.applyLocalWrite(
          buildUpdateOp(
            table: kInventoryTable,
            id: u.item.id,
            changes: {'quantity': u.left, if (u.unit != null) 'unit': u.unit},
            nowMillis: ms,
            seq: seq++,
          ),
        );
        break;
      }
      await _repo.applyLocalWrite(
        buildDeleteOp(
          table: kInventoryTable,
          id: u.item.id,
          nowMillis: ms,
          seq: seq++,
        ),
      );
      pantry.removeWhere((p) => p.id == u.item.id);
      final used = convertMeasure(u.used, u.unitOut, item.unit);
      if (used == null) break;
      left -= used;
    }
  }

  /// Para Compra: lo que se acabará en [days] días por lo de cada día, con
  /// lo que lo gasta ("Leche" para el "Kéfir").
  Future<List<({String name, String forItem})>> runningLow({
    double days = 2,
  }) async {
    try {
      final home = await homeId();
      if (home == null) return const [];
      final items = await load(home, onlyActive: true);
      if (items.isEmpty) return const [];
      final pantry = [
        for (final r in await _repo.readCached())
          if ((r['name'] ?? '').toString().trim().isNotEmpty)
            InventoryItem.fromMap(r),
      ];
      final out = <({String name, String forItem})>[];
      final seen = <String>{};
      for (final i in items) {
        final needs = dailyNeeds(i, await ingredients(i.recipeId), days: days);
        final making = i.homemade ? i.name : null;
        for (final n in dailyShort(needs, pantry, making: making)) {
          if (seen.add(n.toLowerCase())) out.add((name: n, forItem: i.name));
        }
      }
      return out;
    } catch (e) {
      debugPrint('DailyItems.runningLow error: $e');
      return const [];
    }
  }

  /// Lógica PURA, para el diario de [userId]: una toma por día de lo que
  /// toma (desde [since] o desde que se creó), cuando ya pasó la hora de esa
  /// comida.
  static List<FoodLogEntry> diaryDue(
    List<DailyItem> items,
    String userId,
    DateTime since,
    DateTime now, {
    PlanPrefs prefs = const PlanPrefs(),
  }) {
    final out = <FoodLogEntry>[];
    for (final i in items) {
      final kcal = i.portionKcal;
      if (!i.active || !i.logToDiary || kcal == null) continue;
      if (!i.takers.contains(userId)) continue;
      var d = _date(since);
      final created = i.createdAt;
      if (created != null && _date(created).isAfter(d)) d = _date(created);
      for (; !d.isAfter(now); d = DateTime(d.year, d.month, d.day + 1)) {
        final at = DateTime(
          d.year,
          d.month,
          d.day,
          0,
          prefs.minutesOf(i.mealType) + 30,
        );
        // Pasó después de la última vez (o se creó después): lo que la
        // persona borró del diario no vuelve.
        final fresh =
            at.isAfter(since) || (created != null && created.isAfter(since));
        if (at.isAfter(now) || !fresh) continue;
        out.add(
          FoodLogEntry(
            userId: userId,
            logDate: d,
            mealType: i.mealType,
            name: i.name,
            calories: kcal,
            source: i.recipeId != null ? 'receta' : 'manual',
            recipeId: i.recipeId,
          ),
        );
      }
    }
    return out;
  }
}
