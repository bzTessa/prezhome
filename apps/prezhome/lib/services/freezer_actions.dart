import 'dart:async';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../data/freezer_prep_recipes.dart';
import '../models/ingredient.dart';
import '../models/inventory_item.dart';
import '../models/meal_plan_entry.dart';
import '../models/recipe.dart';
import '../models/shopping_list_item.dart';
import '../utils/offline_actions.dart';
import '../utils/pantry_ideas.dart';
import '../utils/shopping_categories.dart';
import 'file_local_store.dart';
import 'freezer_stock.dart';
import 'home_people.dart';
import 'offline_provider.dart';

/// Lo que enseña "Mi congelador".
class FreezerData {
  const FreezerData({
    required this.homeId,
    required this.items,
    required this.recipes,
    required this.week,
    required this.eaters,
  });

  final String homeId;

  /// Todo Mi cocina (para saber qué falta en la compra) y el congelador.
  final List<InventoryItem> items;
  final List<Recipe> recipes;

  /// Comidas de los próximos 7 días que salen del congelador.
  final List<MealPlanEntry> week;

  /// Cuántos comen en casa: raciones por bolsa.
  final int eaters;

  List<InventoryItem> get freezer => [
    for (final i in items)
      if (i.category == 'Congelador' && i.quantity > 0) i,
  ];

  Map<String, Recipe> get recipesById => {for (final r in recipes) r.id: r};

  InventoryItem? itemById(String? id) {
    if (id == null) return null;
    for (final i in items) {
      if (i.id == id) return i;
    }
    return null;
  }
}

/// Lecturas y escrituras de Mi congelador. Lo de Mi cocina va por la cola
/// sin conexión, como el resto de la despensa.
class FreezerActions {
  FreezerActions(this.client);

  final SupabaseClient client;
  static final _settings = FileLocalStore(folderName: 'settings');

  static String _day(DateTime d) => d.toIso8601String().split('T').first;

  Future<String?> homeId() async {
    final local = OfflineProvider.instance.inventory.homeId;
    try {
      final user = client.auth.currentUser;
      if (user == null) {
        return local == kDefaultLocalHome ? null : local;
      }
      final row = await client
          .from('profiles')
          .select('home_id')
          .eq('id', user.id)
          .maybeSingle()
          .timeout(const Duration(seconds: 6));
      final id = row?['home_id'] as String?;
      if (id != null && id.isNotEmpty) return id;
    } catch (_) {
      // Sin red o servidor lento: usamos el hogar cacheado localmente.
    }
    return local == kDefaultLocalHome ? null : local;
  }

  Future<FreezerData?> load() async {
    final repo = OfflineProvider.instance.inventory;
    final rowsFuture = repo.readCached();
    final home = await homeId();
    if (home == null) return null;
    var rows = await rowsFuture;
    try {
      rows = await repo.refreshFromRemote().timeout(const Duration(seconds: 6));
    } catch (_) {
      // Sin conexión, lo guardado en caché.
    }
    final items = [
      for (final r in rows)
        if ((r['name'] ?? '').toString().trim().isNotEmpty)
          InventoryItem.fromMap(r),
    ];
    final today = DateTime.now();
    var recipes = const <Recipe>[];
    var week = const <MealPlanEntry>[];
    var eaters = 1;
    try {
      final (recRes, planRes, profRes) = await (
        client
            .from('recipes')
            .select('*, recipe_ingredients(name)')
            .eq('home_id', home),
        client
            .from('meal_plan_entries')
            .select()
            .eq('home_id', home)
            .eq('from_freezer', true)
            .gte('plan_date', _day(today))
            .lt('plan_date', _day(today.add(const Duration(days: 7))))
            .order('plan_date', ascending: true),
        client.from('profiles').select('id').eq('home_id', home),
      ).wait.timeout(const Duration(seconds: 6));
      recipes = [
        for (final r in recRes as List)
          Recipe.fromMap(Map<String, dynamic>.from(r)),
      ];
      week = [
        for (final r in planRes as List)
          MealPlanEntry.fromMap(Map<String, dynamic>.from(r)),
      ];
      eaters = (profRes as List).length;
      try {
        eaters += (await HomePeople(client).loadPeople(home)).length;
      } catch (_) {}
    } catch (_) {
      // Offline: mostramos el stock local del congelador y el catálogo base.
    }
    return FreezerData(
      homeId: home,
      items: items,
      recipes: recipes,
      week: week,
      eaters: eaters.clamp(1, 8),
    );
  }

  /// Crea un producto para el congelador desde la pantalla rápida (+), en
  /// uno de los 3 grupos claros (preparada, semi-preparada o ingrediente).
  static InventoryItem manualItem({
    required String homeId,
    required String name,
    required FreezerGroup group,
    required int quantity,
    int bagPortions = 1,
    DateTime? now,
  }) {
    final today = now ?? DateTime.now();
    final role = FreezerStock.defaultRoleForGroup(group, name: name);
    final days = FreezerStock.defaultDays(role);
    final qty = quantity < 1 ? 1 : quantity;
    final perBag = bagPortions < 1 ? 1 : bagPortions;
    final unit = switch (group) {
      FreezerGroup.semi => 'bolsas',
      FreezerGroup.ready => role == 'wrapped' ? 'unidades' : 'raciones',
      FreezerGroup.ingredients => role == 'chopped' ? 'bolsas' : 'raciones',
    };
    final servings = group == FreezerGroup.semi
        ? (qty * perBag).toDouble()
        : qty.toDouble();
    return InventoryItem(
      id: '',
      homeId: homeId,
      name: name.trim(),
      category: 'Congelador',
      quantity: qty.toDouble(),
      unit: unit,
      kind: group == FreezerGroup.ready ? 'dish' : 'prep',
      freezerRole: role,
      servings: servings,
      frozenOn: today,
      bestBefore: DateTime(today.year, today.month, today.day + days),
    );
  }

  /// Cambia el tipo de un producto del congelador entre los 3 grupos visibles.
  Future<void> setGroup(InventoryItem item, FreezerGroup group) async {
    final repo = OfflineProvider.instance.inventory;
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final role = FreezerStock.defaultRoleForGroup(group, name: item.name);
    await repo.applyLocalWrite(
      buildUpdateOp(
        table: kInventoryTable,
        id: item.id,
        changes: {
          'freezer_role': role,
          'kind': group == FreezerGroup.ready ? 'dish' : 'prep',
        },
        nowMillis: nowMs,
        seq: 0,
      ),
    );
    unawaited(repo.tryDrain());
  }

  /// Suma [delta] unidades/bolsas/raciones a un producto ya guardado.
  Future<void> addMore(InventoryItem item, int delta) async {
    if (delta <= 0) return;
    final repo = OfflineProvider.instance.inventory;
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final nextQty = item.quantity + delta;
    final double? nextServings = item.servings != null && item.servings! > 0
        ? (item.quantity > 0
              ? item.servings! * (nextQty / item.quantity)
              : item.servings! + delta)
        : null;
    await repo.applyLocalWrite(
      buildUpdateOp(
        table: kInventoryTable,
        id: item.id,
        changes: {
          'quantity': nextQty,
          if (nextServings != null) 'servings': nextServings.roundToDouble(),
        },
        nowMillis: nowMs,
        seq: 0,
      ),
    );
    unawaited(repo.tryDrain());
  }

  /// Quita por completo un producto del congelador.
  Future<void> removeItem(InventoryItem item) async {
    final repo = OfflineProvider.instance.inventory;
    await repo.applyLocalWrite(
      buildDeleteOp(
        table: kInventoryTable,
        id: item.id,
        nowMillis: DateTime.now().millisecondsSinceEpoch,
        seq: 0,
      ),
    );
    unawaited(repo.tryDrain());
  }

  /// Lo que sale de preparar [recipe]: en un kit, bolsas de [bagPortions]
  /// raciones; en una pieza, raciones sueltas.
  static InventoryItem itemFor(
    Recipe recipe, {
    required String homeId,
    required int portions,
    int bagPortions = 2,
    DateTime? now,
  }) {
    final role = recipe.freezerPrep ?? 'base';
    final today = now ?? DateTime.now();
    final days = recipe.freezerDays ?? FreezerStock.defaultDays(role);
    final kit = role == 'kit';
    final bags = kit
        ? (portions / bagPortions).round().clamp(1, 99).toDouble()
        : portions.toDouble();
    final unit = switch (role) {
      'kit' => 'bolsas',
      'wrapped' => 'unidades',
      _ => 'raciones',
    };
    return InventoryItem(
      id: '',
      homeId: homeId,
      name: recipe.title,
      category: 'Congelador',
      quantity: bags,
      unit: unit,
      kind: 'prep',
      freezerRole: role,
      recipeId: recipe.id,
      servings: portions.toDouble(),
      frozenOn: today,
      bestBefore: DateTime(today.year, today.month, today.day + days),
      imageUrl: recipe.imageUrl,
    );
  }

  /// Mete [items] en Mi cocina. Si ya hay del mismo (misma receta, sin
  /// abrir), se suma en vez de duplicar.
  Future<void> addToFreezer(
    List<InventoryItem> items, {
    List<InventoryItem> existing = const [],
  }) async {
    final repo = OfflineProvider.instance.inventory;
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    var seq = 0;
    for (final item in items) {
      InventoryItem? same;
      for (final e in existing) {
        if (e.category == 'Congelador' &&
            e.recipeId != null &&
            e.recipeId == item.recipeId &&
            e.unit == item.unit &&
            e.kind == item.kind) {
          same = e;
          break;
        }
      }
      if (same != null) {
        await repo.applyLocalWrite(
          buildUpdateOp(
            table: kInventoryTable,
            id: same.id,
            changes: {
              'quantity': same.quantity + item.quantity,
              'servings': (same.servings ?? 0) + (item.servings ?? 0),
              // La fecha de lo más antiguo manda: es lo que hay que gastar.
              'freezer_role': item.freezerRole,
            },
            nowMillis: nowMs,
            seq: seq++,
          ),
        );
        continue;
      }
      final id = newLocalId(nowMillis: nowMs, seq: seq++);
      await repo.applyLocalWrite(
        buildInsertOp(
          table: kInventoryTable,
          id: id,
          payload: {...item.toCacheMap(), 'id': id},
          nowMillis: nowMs,
          seq: seq++,
        ),
      );
    }
    unawaited(repo.tryDrain());
  }

  /// Saca [take] raciones de cada pieza (montar un táper).
  Future<void> take(Map<InventoryItem, int> take) async {
    final repo = OfflineProvider.instance.inventory;
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    var seq = 0;
    for (final MapEntry(key: item, value: n) in take.entries) {
      final after = FreezerStock.afterTaking(item, n);
      await repo.applyLocalWrite(
        after == null
            ? buildDeleteOp(
                table: kInventoryTable,
                id: item.id,
                nowMillis: nowMs,
                seq: seq++,
              )
            : buildUpdateOp(
                table: kInventoryTable,
                id: item.id,
                changes: {
                  'quantity': after.quantity,
                  if (after.servings != null) 'servings': after.servings,
                },
                nowMillis: nowMs,
                seq: seq++,
              ),
      );
    }
    unawaited(repo.tryDrain());
  }

  /// Táper montado que va a la nevera para mañana.
  Future<void> taperToFridge({
    required String homeId,
    required String name,
    int portions = 1,
  }) async {
    final now = DateTime.now();
    final until = DateTime(now.year, now.month, now.day + 2);
    await addToFreezer([
      InventoryItem(
        id: '',
        homeId: homeId,
        name: name,
        category: 'Nevera',
        quantity: 1,
        unit: 'comidas',
        kind: 'dish',
        servings: portions.toDouble(),
        expirationDate: until,
        bestBefore: until,
      ),
    ]);
  }

  /// Copia al hogar las recetas del recetario de congelador que aún no
  /// tiene (por título) y devuelve todas las pedidas ya como recetas suyas.
  Future<List<Recipe>> ensureRecipes(
    String homeId,
    List<FreezerPrepRecipe> wanted,
    List<Recipe> have,
  ) async {
    String key(String s) => normalizeCategoryText(s);
    final byTitle = {for (final r in have) key(r.title): r};
    final missing = [
      for (final w in wanted)
        if (!byTitle.containsKey(key(w.title))) w,
    ];
    if (missing.isNotEmpty) {
      final inserted = await client.from('recipes').insert([
        for (final s in missing)
          {
            'home_id': homeId,
            'title': s.title,
            'instructions': s.steps.join('\n'),
            'servings': s.servings,
            'prep_minutes': s.prepMinutes,
            'cook_minutes': s.cookMinutes,
            'appliance': s.appliance,
            'meal_types': s.mealTypes,
            'meal_type': s.mealTypes.isEmpty ? 'lunch' : s.mealTypes.first,
            'freezable': true,
            'freezer_prep': s.role,
            'freezer_days': ?s.freezerDays,
            'calories_per_serving': ?s.kcal,
            'protein_grams': ?s.protein,
          },
      ]).select();
      final made = [
        for (final m in inserted as List)
          Recipe.fromMap(Map<String, dynamic>.from(m)),
      ];
      final src = {for (final s in missing) key(s.title): s};
      await client.from('recipe_ingredients').insert([
        for (final r in made)
          for (final (i, (name, qty, unit))
              in src[key(r.title)]!.ingredients.indexed)
            Ingredient(
              name: name,
              quantity: qty,
              unit: unit,
              position: i,
            ).toInsertMap(recipeId: r.id, homeId: homeId),
      ]);
      for (final r in made) {
        byTitle[key(r.title)] = r;
      }
    }
    return [
      for (final w in wanted)
        if (byTitle[key(w.title)] != null) byTitle[key(w.title)]!,
    ];
  }

  /// Ingredientes (nombre, cantidad, unidad) de [recipeIds].
  Future<Map<String, List<Ingredient>>> ingredients(
    List<String> recipeIds,
  ) async {
    if (recipeIds.isEmpty) return const {};
    final rows = await client
        .from('recipe_ingredients')
        .select()
        .inFilter('recipe_id', recipeIds)
        .order('position', ascending: true);
    final out = <String, List<Ingredient>>{};
    for (final m in rows as List) {
      final map = Map<String, dynamic>.from(m as Map);
      out
          .putIfAbsent(map['recipe_id'] as String, () => [])
          .add(Ingredient.fromMap(map));
    }
    return out;
  }

  /// De [names], lo que no hay en casa ni está ya en la lista.
  Future<List<String>> missing(
    String homeId,
    List<String> names,
    List<InventoryItem> pantry,
  ) async {
    var listed = <String>[];
    try {
      final rows = await client
          .from('shopping_list_items')
          .select('name')
          .eq('home_id', homeId)
          .eq('checked', false);
      listed = [for (final r in rows as List) '${r['name'] ?? ''}'];
    } catch (_) {}
    final out = <String>[];
    for (final n in names) {
      final name = n.trim();
      if (name.isEmpty || out.any((o) => pantryNameMatches(name, o))) continue;
      final atHome = pantry.any(
        (p) => p.quantity > 0 && pantryNameMatches(name, p.name),
      );
      final inList = listed.any((s) => pantryNameMatches(name, s));
      if (!atHome && !inList) out.add(name);
    }
    return out;
  }

  Future<void> toShopping(String homeId, List<String> names) async {
    if (names.isEmpty) return;
    await client.from('shopping_list_items').insert([
      for (final name in names)
        ShoppingListItem(
          homeId: homeId,
          name: name,
          category: defaultCategoryFor(name),
        ).toInsertMap(),
    ]);
  }

  /// "Tengo procesadora": lo recuerda el móvil.
  static Future<bool?> processor() async {
    final v = await _settings.read('freezer_processor');
    return v == null ? null : v == '1';
  }

  static Future<void> setProcessor(bool on) =>
      _settings.write('freezer_processor', on ? '1' : '0');
}
