import 'dart:math';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../l10n/l10n.dart';
import '../models/ingredient.dart';
import '../models/kid_school.dart';
import '../models/shopping_list_item.dart';
import '../utils/offline_actions.dart';
import '../utils/pantry_ideas.dart';
import '../utils/practical_quantity.dart';
import '../utils/shopping_display.dart';
import '../utils/shopping_categories.dart';
import '../widgets/food_category_icon.dart';
import 'count_prefs.dart';
import 'food_photo_service.dart';
import 'home_people.dart';
import 'meal_prep_planner.dart';
import 'pantry_usage.dart';
import 'price_memory.dart';
import 'product_photo_resolver.dart';
import 'product_search_service.dart';

/// Lo que hay en casa de un producto (para descontarlo del plan).
class PantryStock {
  const PantryStock({
    required this.name,
    this.quantity,
    this.unit,
    this.isStaple = false,
  });

  final String name;
  final double? quantity;
  final String? unit;

  /// "Siempre en casa": nunca se añade a la compra.
  final bool isStaple;
}

/// Producto que hay que comprar para el plan.
class PlanNeed {
  const PlanNeed({required this.name, this.quantity, this.unit});

  final String name;
  final double? quantity;
  final String? unit;
}

/// Lógica PURA: suma los ingredientes del plan por producto (singular y
/// plural juntos) y medida compatible, quita los básicos "siempre en casa" y
/// descuenta lo que ya hay sumando todas las filas del mismo producto: g y
/// kg, ml y L, piezas de fruta y verdura y su peso, y el ajo en dientes,
/// cabezas o mallas. Ante la duda se compra (mejor de más que quedarse
/// corto).
List<PlanNeed> planShoppingNeeds(
  List<Ingredient> ingredients,
  List<PantryStock> pantry,
) {
  final agg = <String, List<({String name, String? unit, double? qty})>>{};
  for (final ing in ingredients) {
    final name = ing.name.trim();
    if (name.isEmpty) continue;
    final rows = agg.putIfAbsent(productKey(name), () => []);
    var merged = false;
    for (var i = 0; i < rows.length; i++) {
      final prev = rows[i];
      final sameUnit =
          (prev.unit ?? '').trim().toLowerCase() ==
          (ing.unit ?? '').trim().toLowerCase();
      final add = ing.quantity == null
          ? null
          : convertMeasure(ing.quantity!, ing.unit, prev.unit);
      if (!sameUnit && add == null) continue;
      // Si alguna no tiene cantidad no se puede sumar de forma fiable.
      final q = prev.qty == null || ing.quantity == null
          ? null
          : prev.qty! + (add ?? ing.quantity!);
      rows[i] = (name: prev.name, unit: prev.unit, qty: q);
      merged = true;
      break;
    }
    if (!merged) rows.add((name: name, unit: ing.unit, qty: ing.quantity));
  }

  final needs = <PlanNeed>[];
  for (final item in agg.values.expand((r) => r)) {
    if (pantry.any((p) => p.isStaple && sameProduct(p.name, item.name))) {
      continue;
    }
    // Lo que la receta marca "En casa" (mismo criterio que la receta) no se
    // compra si es un condimento o un básico, o si no lleva cantidad: un
    // bote de pimentón o 1 L de aceite de oliva virgen extra cubren la
    // cucharadita o los 30 ml de "aceite de oliva".
    if ((item.qty == null ||
            isCondiment(item.name) ||
            isPantryBasic(item.name)) &&
        pantry.any(
          (p) =>
              (p.quantity == null || p.quantity! > 0) &&
              pantryNameMatches(item.name, p.name),
        )) {
      continue;
    }
    if (item.qty == null) {
      needs.add(PlanNeed(name: item.name, unit: item.unit));
      continue;
    }
    // El ajo se compara en dientes: la malla o las cabezas de casa cubren
    // los dientes de la receta.
    final cloves = garlicCloves(item.name, item.qty, item.unit);
    if (cloves != null) {
      var have = 0.0;
      for (final p in pantry) {
        have += garlicCloves(p.name, p.quantity, p.unit) ?? 0;
      }
      final left = cloves - have;
      if (left > 0) {
        needs.add(
          PlanNeed(name: 'Diente de ajo', quantity: left, unit: 'dientes'),
        );
      }
      continue;
    }
    // Lo de casa en la medida de la receta: 0,4 kg cubren 200 g y 4
    // tomates cubren 300 g de tomate.
    double? inHand;
    for (final p in pantry) {
      if (p.quantity == null || !sameProduct(p.name, item.name)) continue;
      final q =
          convertMeasure(p.quantity!, p.unit, item.unit) ??
          _piecesOrWeight(item.name, p.quantity!, p.unit, item.unit);
      if (q != null) inHand = (inHand ?? 0) + q;
    }
    if (inHand == null) {
      needs.add(PlanNeed(name: item.name, quantity: item.qty, unit: item.unit));
      continue;
    }
    final left = item.qty! - inHand;
    if (left <= 1e-9) continue;
    needs.add(PlanNeed(name: item.name, quantity: left, unit: item.unit));
  }
  return needs;
}

/// Lógica PURA: de los envases que vende el súper ([sizes]), el que mejor
/// cuadra con lo que hace falta ([need]): el más pequeño que llega (12
/// huevos → la docena, no la caja de 24) o, si ninguno llega, el más grande.
/// Sin [need], null (se queda el del producto más probable).
double? fittingPack(List<double> sizes, double? need) {
  final valid = sizes.where((s) => s > 0).toList()..sort();
  if (valid.isEmpty || need == null || need <= 0) return null;
  for (final s in valid) {
    if (s >= need - 1e-9) return s;
  }
  return valid.last;
}

/// Lógica PURA: los ingredientes de una receta para [servings] raciones
/// cuando la receta da [base]. Sin alguno de los dos, tal cual.
List<Ingredient> scaleIngredients(
  List<Ingredient> ingredients,
  double? servings,
  double? base,
) {
  if (servings == null || servings <= 0 || base == null || base <= 0) {
    return ingredients;
  }
  final f = servings / base;
  if ((f - 1).abs() < 1e-9) return ingredients;
  return [
    for (final i in ingredients)
      Ingredient(
        name: i.name,
        unit: i.unit,
        quantity: i.quantity == null ? null : i.quantity! * f,
      ),
  ];
}

/// [qty] piezas de fruta o verdura en gramos o al revés; null si no aplica.
double? _piecesOrWeight(String name, double qty, String? from, String? to) {
  final perPiece = pieceGrams(name);
  if (perPiece == null) return null;
  if (isPieceUnit(from)) {
    final grams = convertMeasure(qty * perPiece, 'g', to);
    if (grams != null) return grams;
  }
  if (isPieceUnit(to)) {
    final grams = convertMeasure(qty, from, 'g');
    if (grams != null) return grams / perPiece;
  }
  return null;
}

/// Dientes de ajo que son [quantity] [unit] de [name]: dientes, cabezas
/// (unos 10 dientes) o mallas del súper ([garlicHeadsPerMesh] cabezas).
/// Null si no es ajo fresco.
double? garlicCloves(String name, double? quantity, String? unit) {
  if (quantity == null) return null;
  final cloves = garlicHeads(name, quantity, unit) == null ? null : quantity;
  if (cloves != null) return cloves;
  final n = CategoryIcons.normalize(name);
  final u = (unit ?? '').trim().toLowerCase();
  final pieceUnit = const {'', 'ud', 'uds', 'unidad', 'unidades'}.contains(u);
  if (RegExp(r'^mallas? de ajos?$').hasMatch(n) && pieceUnit) {
    return quantity * garlicHeadsPerMesh * 10;
  }
  final heads = _garlicHeadUnits(name, quantity, unit);
  return heads == null ? null : heads * 10;
}

/// Lógica PURA: lo que hace falta para cocinar las [batches] de una tanda.
/// Cada ingrediente de [rows] (filas de recipe_ingredients) se multiplica por
/// las raciones de su tanda entre las que da la receta ([servingsByRecipe]) y
/// se suma con los iguales. Devuelve líneas como "1,5 kg pollo".
List<String> batchIngredientLines(
  List<Map<String, dynamic>> rows,
  List<PrepBatch> batches,
  Map<String, int> servingsByRecipe,
) {
  final factor = {
    for (final b in batches)
      b.recipeId: b.totalServings / max(1, servingsByRecipe[b.recipeId] ?? 1),
  };
  final scaled = <Ingredient>[];
  for (final row in rows) {
    final ing = Ingredient.fromMap(row);
    final f = factor[row['recipe_id']];
    if (f == null) continue;
    final q = ing.quantity == null ? null : ing.quantity! * f;
    scaled.add(
      Ingredient(
        name: ing.name,
        unit: ing.unit,
        quantity: q == null
            ? null
            : q >= 10
            ? q.roundToDouble()
            : (q * 10).round() / 10,
      ),
    );
  }
  return [
    for (final n in planShoppingNeeds(scaled, const []))
      Ingredient(name: n.name, quantity: n.quantity, unit: n.unit).display,
  ];
}

/// Pasa las necesidades a cantidades de súper ("1 ud" de pimienta) y junta
/// en una sola línea lo que coincide en nombre y unidad compatible.
List<({String name, double? qty, String? unit})> shoppingLines(
  List<PlanNeed> needs, {
  Map<String, CountMode> modes = const {},
}) {
  final merged = <String, ({String name, double? qty, String? unit})>{};
  for (final need in needs) {
    // Lo que el hogar cuenta a peso o en envases no se pasa a piezas.
    final mode = modes[CountPrefs.key(need.name)];
    final practical = makePracticalForShopping(
      need.name,
      need.quantity,
      need.unit,
      pieces: mode == null || mode == CountMode.piece,
    );
    // "Diente de ajo" y "Ajo" en dientes son lo mismo: una sola fila.
    final name =
        garlicHeads(need.name, practical.quantity, practical.unit) != null
        ? 'Diente de ajo'
        : need.name;
    final rawUnit = practical.unit.trim().toLowerCase();
    var qty = practical.quantity;
    var displayUnit = practical.unit;
    final String unitKey;
    if (const {
      'unidad',
      'unidades',
      'ud',
      'uds',
      'pieza',
      'piezas',
    }.contains(rawUnit)) {
      unitKey = 'ud';
      displayUnit = 'ud';
    } else if (rawUnit == 'kg') {
      unitKey = 'g';
      displayUnit = 'g';
      if (qty != null) qty = qty * 1000;
    } else if (const {'g', 'gr', 'gramo', 'gramos'}.contains(rawUnit)) {
      unitKey = 'g';
      displayUnit = 'g';
    } else if (const {'l', 'litro', 'litros'}.contains(rawUnit)) {
      unitKey = 'ml';
      displayUnit = 'ml';
      if (qty != null) qty = qty * 1000;
    } else if (const {'ml', 'mililitro', 'mililitros'}.contains(rawUnit)) {
      unitKey = 'ml';
      displayUnit = 'ml';
    } else if (rawUnit.startsWith('diente')) {
      unitKey = 'diente';
    } else {
      unitKey = rawUnit;
    }
    final key = '${productKey(name)}|$unitKey';
    final prev = merged[key];
    if (prev == null) {
      merged[key] = (name: name, qty: qty, unit: displayUnit);
    } else {
      // Un bote de especia (1 ud) no se suma: con uno basta.
      final q = isCondiment(name) || prev.qty == null || qty == null
          ? prev.qty
          : prev.qty! + qty;
      merged[key] = (name: prev.name, qty: q, unit: prev.unit);
    }
  }
  // El ajo no se compra por dientes ni por cabezas sueltas: en el súper va
  // en mallas (unas 3 cabezas). Dientes y cabezas de todas las recetas se
  // juntan en mallas enteras.
  double? heads;
  final out = <({String name, double? qty, String? unit})>[];
  for (final l in merged.values) {
    final h =
        garlicHeads(l.name, l.qty, l.unit) ??
        _garlicHeadUnits(l.name, l.qty, l.unit);
    if (h == null) {
      out.add(l);
    } else {
      heads = (heads ?? 0) + h;
    }
  }
  if (heads != null) {
    final mallas = (heads / garlicHeadsPerMesh).ceilToDouble();
    out.add((name: 'Malla de ajos', qty: mallas < 1 ? 1 : mallas, unit: 'ud'));
  }
  return out;
}

/// Cabezas de ajo que trae una malla del súper.
const double garlicHeadsPerMesh = 3;

/// Cabezas de ajo si [name] son cabezas ("Cabeza de ajo" 1 ud, "Ajo" 2
/// cabezas, "Ajos" 1 ud), o null. El ajo en polvo, picado o negro no cuenta.
double? _garlicHeadUnits(String name, double? quantity, String? unit) {
  if (quantity == null) return null;
  final n = CategoryIcons.normalize(name);
  final u = (unit ?? '').trim().toLowerCase();
  if (RegExp(
    r'\b(polvo|picado|picada|negro|tierno|tiernos|granulado)\b',
  ).hasMatch(n)) {
    return null;
  }
  final pieceUnit = const {'', 'ud', 'uds', 'unidad', 'unidades'}.contains(u);
  if (RegExp(r'^cabezas? de ajos?$').hasMatch(n) && pieceUnit) return quantity;
  if (RegExp(r'^ajos?$').hasMatch(n) && (pieceUnit || u.startsWith('cabeza'))) {
    return quantity;
  }
  return null;
}

/// Cabezas de ajo para [quantity] dientes (unos 10 por cabeza), o null si
/// [name] no son dientes de ajo.
double? garlicHeads(String name, double? quantity, String? unit) {
  final n = CategoryIcons.normalize(name);
  final u = (unit ?? '').toLowerCase();
  final cloves = u.contains('diente') || n.startsWith('diente');
  if (!cloves || !RegExp(r'\bajos?\b').hasMatch(n) || quantity == null) {
    return null;
  }
  return (quantity / 10).ceilToDouble().clamp(1, 99).toDouble();
}

/// Rellena la lista de la compra con lo que pide el plan de comidas y le
/// pone foto a cada producto (las fotos se guardan por hogar, así que un
/// producto que ya tuvo foto la reutiliza al instante).
class PlanShoppingService {
  PlanShoppingService(this._client);

  final SupabaseClient _client;

  /// Regenera los productos automáticos de la lista [listId] (null = lista
  /// principal) con el plan entre [from] (incluido) y [to] (excluido). Los
  /// productos añadidos a mano y los ya comprados no se tocan. Devuelve los
  /// productos añadidos. Necesita conexión.
  Future<List<ShoppingListItem>> syncFromPlan({
    required String homeId,
    required DateTime from,
    required DateTime to,
    String? listId,
  }) async {
    String day(DateTime d) => d.toIso8601String().split('T').first;
    final planRes = await _client
        .from('meal_plan_entries')
        .select(
          'recipe_id, ready_meal_id, servings, skipped, inventory_item_id',
        )
        .eq('home_id', homeId)
        .gte('plan_date', day(from))
        .lt('plan_date', day(to));
    final recipeIds = <String>[];
    // Raciones que pide cada comida (null = las de la receta).
    final entryServings = <double?>[];
    // Preparados del súper: se compran tal cual, una unidad por ración.
    final readyServings = <String, double>{};
    for (final row in planRes as List) {
      final ready = row['ready_meal_id'] as String?;
      if (ready != null && row['skipped'] != true) {
        readyServings[ready] =
            (readyServings[ready] ?? 0) +
            ((row['servings'] as num?)?.toDouble() ?? 1);
      }
      final id = row['recipe_id'] as String?;
      // Un plato que ya está en el congelador no se compra otra vez.
      if (id != null &&
          row['skipped'] != true &&
          row['inventory_item_id'] == null) {
        recipeIds.add(id);
        entryServings.add((row['servings'] as num?)?.toDouble());
      }
    }
    // Almuerzos del cole de los peques en esos días.
    final schools = (await HomePeople(
      _client,
    ).schools(homeId)).values.where((k) => k.snack.isNotEmpty).toList();
    if (recipeIds.isEmpty && readyServings.isEmpty && schools.isEmpty) {
      return const [];
    }

    // Una receta que se repite en el plan se compra tantas veces como salga.
    final ingRes = recipeIds.isEmpty
        ? const []
        : await _client
              .from('recipe_ingredients')
              .select()
              .inFilter('recipe_id', recipeIds.toSet().toList());
    final byRecipe = <String, List<Ingredient>>{};
    for (final m in ingRes) {
      final map = Map<String, dynamic>.from(m as Map);
      byRecipe
          .putIfAbsent(map['recipe_id'] as String, () => [])
          .add(Ingredient.fromMap(map));
    }
    // Las cantidades de la receta son para sus raciones: una comida para 2
    // de una receta de 4 compra la mitad (igual que se descuenta al cocinar).
    final baseServings = <String, double>{};
    if (recipeIds.isNotEmpty) {
      final recRes = await _client
          .from('recipes')
          .select('id, servings')
          .inFilter('id', recipeIds.toSet().toList());
      for (final r in recRes as List) {
        final s = (r['servings'] as num?)?.toDouble();
        if (s != null && s > 0) baseServings[r['id'] as String] = s;
      }
    }
    final ingredients = <Ingredient>[];
    for (var i = 0; i < recipeIds.length; i++) {
      ingredients.addAll(
        scaleIngredients(
          byRecipe[recipeIds[i]] ?? const [],
          entryServings[i],
          baseServings[recipeIds[i]],
        ),
      );
    }
    if (readyServings.isNotEmpty) {
      final readyRes = await _client
          .from('ready_meals')
          .select('id, name')
          .inFilter('id', readyServings.keys.toList());
      for (final m in readyRes as List) {
        ingredients.add(
          Ingredient(
            name: m['name'] as String,
            quantity: readyServings[m['id']],
          ),
        );
      }
    }

    final invRes = await _client
        .from('inventory_items')
        .select('name, quantity, unit, is_staple, category')
        .eq('home_id', homeId);
    if (schools.isNotEmpty) {
      // Los bocadillos que ya están en el congelador cubren esos días.
      var frozen = 0;
      for (final m in invRes as List) {
        if (m['category'] == 'Congelador' &&
            isSandwichName((m['name'] ?? '').toString())) {
          frozen += ((m['quantity'] as num?) ?? 0).floor();
        }
      }
      // El almuerzo de hoy ya va en la mochila: se compra desde mañana.
      final now = DateTime.now();
      final tomorrow = DateTime(now.year, now.month, now.day + 1);
      final start = from.isAfter(tomorrow) ? from : tomorrow;
      for (final n in schoolSnackNeeds(schools, start, to, frozen: frozen)) {
        ingredients.add(
          Ingredient(
            name: isCustomSnack(n.key) ? n.key : appL10n.kidSnackProduct(n.key),
            quantity: n.qty,
            unit: n.unit,
          ),
        );
      }
    }
    final pantry = [
      for (final m in invRes as List)
        PantryStock(
          name: (m['name'] ?? '').toString(),
          quantity: (m['quantity'] as num?)?.toDouble(),
          unit: m['unit'] as String?,
          isStaple: m['is_staple'] == true,
        ),
    ];

    final catRes = await _client
        .from('shopping_categories')
        .select('id, name')
        .eq('home_id', homeId);
    final catIds = {
      for (final c in catRes as List)
        normalizeCategoryText(c['name'].toString()): c['id'] as String,
    };

    // Las fotos que ya se usaron se reutilizan sin esperar.
    final photoRes = await _client
        .from('food_photo_cache')
        .select('name_normalized, url')
        .eq('home_id', homeId);
    final photos = {
      for (final p in photoRes as List)
        if (p['url'] != null && !isStockPhoto(p['url'] as String))
          p['name_normalized'] as String: p['url'] as String,
    };

    final merged = shoppingLines(
      planShoppingNeeds(ingredients, pantry),
      modes: await CountPrefs(_client).load(homeId),
    );

    // Lo apuntado a mano y lo que ya va en el carro (marcado, aún sin
    // guardar en casa) no se vuelve a añadir: rehacer la lista desde el plan
    // a mitad de compra lo duplicaba.
    var manualQuery = _client
        .from('shopping_list_items')
        .select('name')
        .eq('home_id', homeId)
        .or('source.eq.manual,checked.eq.true');
    if (listId == null) {
      manualQuery = manualQuery.filter('list_id', 'is', null);
    } else {
      manualQuery = manualQuery.eq('list_id', listId);
    }
    final manualRows = await manualQuery;
    final manualNames = {
      for (final r in manualRows as List)
        CategoryIcons.normalize((r['name'] ?? '').toString()),
    };

    final items = <ShoppingListItem>[];
    for (final m in merged) {
      if (manualNames.contains(CategoryIcons.normalize(m.name))) continue;
      final cat = defaultCategoryFor(m.name);
      items.add(
        ShoppingListItem(
          homeId: homeId,
          name: m.name,
          quantity: m.qty,
          unit: m.unit,
          source: 'auto',
          category: cat,
          categoryId: catIds[normalizeCategoryText(cat)],
          listId: listId,
          imageUrl: photos[FoodPhotoService.cacheKey(m.name)],
        ),
      );
    }

    final delete = _client
        .from('shopping_list_items')
        .delete()
        .eq('home_id', homeId)
        .eq('source', 'auto')
        .eq('checked', false);
    if (listId == null) {
      await delete.filter('list_id', 'is', null);
    } else {
      await delete.eq('list_id', listId);
    }
    if (items.isEmpty) return const [];
    final inserted = await _client.from('shopping_list_items').insert([
      for (final i in items) i.toInsertMap(),
    ]).select();
    return [
      for (final m in inserted as List)
        ShoppingListItem.fromMap(Map<String, dynamic>.from(m as Map)),
    ];
  }

  /// Apunta el envase del súper ([ShoppingListItem.packSize]) de lo que va a
  /// peso o volumen, buscando el producto en el catálogo de [supermarketKey]
  /// (nunca en Open Food Facts). Lo suelto (fruta, verdura) y las especias
  /// no llevan envase. Devuelve cuántos se apuntaron.
  Future<int> fillPackSizes(
    List<ShoppingListItem> items, {
    required String? supermarketKey,
    Map<String, CountMode> modes = const {},
    void Function()? onFound,
  }) async {
    final hasCatalog = catalogSearchOrder(supermarketKey).isNotEmpty;
    if (!hasCatalog &&
        CountPrefs.customPacks.isEmpty &&
        CountPrefs.storePacks.isEmpty) {
      return 0;
    }
    var found = 0;
    for (final item in items.take(40)) {
      final id = item.id;
      if (id == null || isLocalId(id) || item.checked) continue;
      if (item.packSize != null || item.quantity == null) continue;
      final mode = modes[CountPrefs.key(item.name)];
      if (mode == CountMode.weight || mode == CountMode.piece) continue;
      final counted = isCountUnit(item.unit);
      if (!(isMeasureUnit(item.unit) || counted) ||
          isCondiment(item.name) ||
          (mode == null && looseProduceGrams(item.name) != null) ||
          // Lo que se pesa por piezas (patatas, ajos) no va en cajas.
          (counted && mode == null && pieceGrams(item.name) != null)) {
        continue;
      }
      final own = counted
          ? CountPrefs.customUnitPackOf(item.name, store: supermarketKey)
          : CountPrefs.customPackOf(item.name, store: supermarketKey);
      if (!hasCatalog && own == null) continue;
      try {
        final pack = await packSizeFor(
          item.name,
          item.unit,
          supermarketKey: supermarketKey,
          need: item.quantity,
        );
        if (pack == null) continue;
        await _client
            .from('shopping_list_items')
            .update({'pack_size': pack})
            .eq('id', id);
        found++;
        onFound?.call();
      } catch (_) {
        // Sin envase se sigue contando en g o ml.
      }
    }
    return found;
  }

  /// Tamaño del envase de [name] en [unit]: el que puso el hogar o, si no,
  /// el del catálogo del súper. Null si no se sabe.
  Future<double?> packSizeFor(
    String name,
    String? unit, {
    required String? supermarketKey,
    double? need,
  }) async {
    if (isCountUnit(unit)) {
      final own = CountPrefs.customUnitPackOf(name, store: supermarketKey);
      if (own != null) return own;
    } else {
      final own = CountPrefs.customPackOf(name, store: supermarketKey);
      if (own != null) return convertMeasure(own.size, own.unit, unit);
    }
    final store =
        catalogKeyFor(supermarketKey) ??
        catalogSearchOrder(supermarketKey).firstOrNull;
    if (store == null) return null;
    final found = await searchCatalog(name, store);
    final best = bestCatalogMatch(name, found);
    if (best == null) return null;
    double? sizeOf(SupermarketProduct p) => isCountUnit(unit)
        ? unitsPerCatalogPack(p)?.toDouble()
        : packSizeIn(parsePackageQuantity(p.quantity), unit);
    return fittingPack([
          for (final p in rankProducts(name, found))
            if (isProductFor(name, p) &&
                productMatchScore(name, p) == productMatchScore(name, best))
              ?sizeOf(p),
        ], need) ??
        sizeOf(best);
  }

  /// Pone la foto del envase (Open Food Facts) a los productos sin foto, con
  /// foto de banco de imágenes o con una de OFF que no es ese producto. Se puede lanzar sin esperar: cada foto se
  /// guarda en cuanto se encuentra.
  Future<int> fillMissingPhotos(
    String homeId,
    List<ShoppingListItem> items, {
    String? supermarketKey,
    bool preferStore = false,
    void Function()? onFound,
  }) async {
    var found = 0;
    final resolver = ProductPhotoResolver(_client);
    // Sin súper indicado se usa el principal del hogar.
    var store = supermarketKey;
    if (store == null) {
      try {
        final home = await _client
            .from('homes')
            .select('supermarkets')
            .eq('id', homeId)
            .maybeSingle();
        final raw = home?['supermarkets'];
        if (raw is List && raw.isNotEmpty) store = raw.first.toString();
      } catch (_) {}
    }
    for (final item in items) {
      final current = item.imageUrl ?? '';
      if (item.id == null) continue;
      // Una foto ya puesta se deja si es de verdad ese producto.
      final wrong =
          isBrokenPhoto(current) ||
          current.isNotEmpty &&
              !isStockPhoto(current) &&
              await resolver.photoMatches(item.name, current) == false;
      final replaceable =
          current.isEmpty ||
          isStockPhoto(current) ||
          wrong ||
          isSharablePhoto(current) ||
          isCommunityPhoto(current);
      if (!replaceable) {
        // Tiene foto de un súper: si es de otro, la del súper de esta lista.
        if (!preferStore) continue;
        try {
          final own = await resolver.storePhotoFor(
            homeId: homeId,
            name: item.name,
            supermarketKey: store,
          );
          if (own == null || own.url == current) continue;
          if (own.price != null) {
            await PriceMemory(
              _client,
            ).rememberCatalogPrice(homeId, item.name, own.price!);
          }
          await _client
              .from('shopping_list_items')
              .update({'image_url': own.url})
              .eq('id', item.id!);
          found++;
          onFound?.call();
        } catch (_) {}
        continue;
      }
      try {
        final resolved = await resolver.resolveWithPrice(
          homeId: homeId,
          name: item.name,
          supermarketKey: store,
        );
        // El precio "≈" sale del mismo producto que la foto.
        if (resolved.price != null) {
          await PriceMemory(
            _client,
          ).rememberCatalogPrice(homeId, item.name, resolved.price!);
        }
        final url = resolved.url;
        // Nunca se borra una foto buena con null: aunque la actual parezca de
        // otro producto (wrong), si la búsqueda no encuentra nada se deja la
        // que había (una foto real aproximada es mejor que un hueco blanco; la
        // persona puede cambiarla a mano). Solo se escribe una foto nueva.
        final next = photoUpdateOrNull(current, url);
        if (next == null) continue;
        await _client
            .from('shopping_list_items')
            .update({'image_url': next})
            .eq('id', item.id!);
        found++;
        // Cada foto se enseña según llega, sin esperar al resto.
        onFound?.call();
      } catch (_) {
        // Sin foto se ve la ilustración del producto.
      }
    }
    return found;
  }
}

/// Unidades que trae el envase de [product] del catálogo (huevos de 12,
/// coulants de 2), si su formato o su nombre lo dicen. Una sola unidad o
/// cifras raras (más de 60) no cuentan como caja. Lógica pura.
double? unitsPerCatalogPack(SupermarketProduct? product) {
  if (product == null) return null;
  // El formato a veces solo trae el peso ("160 g") y las unidades van en el
  // nombre ("Coulant de chocolate 2 u. 160 g").
  final n = packUnitCount(product.quantity) ?? packUnitCount(product.name);
  if (n == null || n < 2 || n > 60) return null;
  return n.toDouble();
}
