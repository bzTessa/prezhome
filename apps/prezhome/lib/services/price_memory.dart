import 'package:supabase_flutter/supabase_flutter.dart';
import 'home_country.dart';

import '../utils/approx_price.dart';
import '../utils/practical_quantity.dart';
import '../widgets/food_category_icon.dart';

/// Días que manda el precio de un ticket del hogar sobre el del catálogo.
const ticketPriceMaxAgeDays = 120;

/// ¿El precio actual del catálogo sustituye al del último ticket? Solo si el
/// ticket es viejo y los dos se parecen (entre 1/4 y 4 veces): si no, el
/// catálogo seguramente es otro envase u otro producto y se queda el ticket.
bool catalogBeatsTicket({
  required double catalogPrice,
  required double? ticketPrice,
  required DateTime? ticketSeen,
  DateTime? now,
}) {
  if (ticketSeen == null || ticketPrice == null || ticketPrice <= 0) {
    return true;
  }
  final age = (now ?? DateTime.now()).difference(ticketSeen).inDays;
  if (age <= ticketPriceMaxAgeDays) return false;
  final ratio = catalogPrice / ticketPrice;
  return ratio >= 0.25 && ratio <= 4;
}

/// Precio conocido de un producto (aprendido de los tickets del hogar).
class ProductPrice {
  final String nameNormalized;
  final String? displayName;
  final double? lastUnitPrice;
  final double? avgUnitPrice;
  final int samples;

  const ProductPrice({
    required this.nameNormalized,
    this.displayName,
    this.lastUnitPrice,
    this.avgUnitPrice,
    this.samples = 0,
  });

  /// Mejor estimación de precio por unidad: la media si hay varias muestras,
  /// si no el último visto.
  double? get bestPrice =>
      (samples >= 2 ? avgUnitPrice : lastUnitPrice) ??
      lastUnitPrice ??
      avgUnitPrice;

  factory ProductPrice.fromMap(Map<String, dynamic> m) {
    double? d(dynamic v) => (v as num?)?.toDouble();
    return ProductPrice(
      nameNormalized: (m['name_normalized'] ?? '').toString(),
      displayName: m['display_name'] as String?,
      lastUnitPrice: d(m['last_unit_price']),
      avgUnitPrice: d(m['avg_unit_price']),
      samples: (m['samples'] as num?)?.toInt() ?? 0,
    );
  }
}

/// Estimación del coste de una lista (p. ej. la lista de la compra o los
/// ingredientes de una comida).
class CostEstimate {
  /// Coste total estimado (solo de los productos con precio conocido).
  final double total;

  /// Nº de líneas con precio conocido / total de líneas.
  final int priced;
  final int totalItems;

  const CostEstimate({
    required this.total,
    required this.priced,
    required this.totalItems,
  });

  /// true si tenemos precio de una mayoría razonable (para fiarnos del total).
  bool get isReliable => totalItems > 0 && priced >= (totalItems * 0.5);
}

/// Aprende y consulta los precios de los productos del hogar a partir de los
/// tickets. Nunca lanza hacia la UI (best-effort).
class PriceMemory {
  PriceMemory(this._client);
  final SupabaseClient _client;
  static const String _table = 'product_prices';

  static String keyFor(String name) => CategoryIcons.normalize(name);

  /// Actualiza la memoria de precios con las líneas de un ticket. Cada línea:
  /// {name, quantity, totalPrice}. Calcula el precio UNITARIO (total/cantidad)
  /// y actualiza last/avg/samples por producto. Best-effort.
  Future<void> learnFromTicket(
    String homeId,
    List<({String name, double quantity, double totalPrice})> lines,
  ) async {
    if (homeId.isEmpty) return;
    try {
      // Precio unitario por producto normalizado (una muestra por producto y
      // ticket; si se repite en el mismo ticket, sumamos cantidades y precio).
      final byKey = <String, ({String name, double qty, double total})>{};
      for (final l in lines) {
        if (l.totalPrice <= 0) continue;
        final key = keyFor(l.name);
        if (key.isEmpty) continue;
        final double qty = l.quantity > 0 ? l.quantity : 1.0;
        final prev = byKey[key];
        if (prev == null) {
          byKey[key] = (name: l.name, qty: qty, total: l.totalPrice);
        } else {
          byKey[key] = (
            name: prev.name,
            qty: prev.qty + qty,
            total: prev.total + l.totalPrice,
          );
        }
      }
      if (byKey.isEmpty) return;

      // Precios actuales de esos productos (para actualizar media y samples).
      final keys = byKey.keys.toList();
      final existing = await _client
          .from(_table)
          .select('name_normalized, avg_unit_price, samples')
          .eq('home_id', homeId)
          .inFilter('name_normalized', keys);
      final prevByKey = <String, ({double? avg, int samples})>{};
      for (final row in (existing as List)) {
        final m = row as Map<String, dynamic>;
        prevByKey[(m['name_normalized'] ?? '').toString()] = (
          avg: (m['avg_unit_price'] as num?)?.toDouble(),
          samples: (m['samples'] as num?)?.toInt() ?? 0,
        );
      }

      final now = DateTime.now().toUtc().toIso8601String();
      final rows = <Map<String, dynamic>>[];
      byKey.forEach((key, v) {
        final unit = v.total / v.qty;
        final prev = prevByKey[key];
        final prevSamples = prev?.samples ?? 0;
        final prevAvg = prev?.avg;
        final newSamples = prevSamples + 1;
        // Media incremental.
        final newAvg = prevAvg == null
            ? unit
            : (prevAvg * prevSamples + unit) / newSamples;
        rows.add({
          'home_id': homeId,
          'name_normalized': key,
          'display_name': v.name,
          'last_unit_price': unit,
          'avg_unit_price': newAvg,
          'samples': newSamples,
          'last_seen': now,
        });
      });

      await _client
          .from(_table)
          .upsert(rows, onConflict: 'home_id,name_normalized');
    } catch (_) {
      // best-effort: si falla el aprendizaje de precios, no rompe el ticket.
    }
  }

  /// Recuerda el precio real del catálogo del súper para [name] (el que
  /// enseña el buscador como "… € aprox."). Se guarda en product_prices como
  /// una muestra, así que estimateCost lo usa luego como precio real con el
  /// mismo "≈". No pisa un precio aprendido de tickets que tenga más muestras:
  /// solo rellena cuando aún no hay nada (o solo este mismo catálogo).
  /// Best-effort: nunca lanza hacia la UI.
  Future<void> rememberCatalogPrice(
    String homeId,
    String name,
    double price,
  ) async {
    if (homeId.isEmpty || price <= 0) return;
    final key = keyFor(name);
    if (key.isEmpty) return;
    try {
      final existing = await _client
          .from(_table)
          .select('samples, last_seen, last_unit_price')
          .eq('home_id', homeId)
          .eq('name_normalized', key)
          .maybeSingle();
      // Si ya hay precio del hogar (tickets), manda mientras sea reciente.
      if (existing != null &&
          ((existing['samples'] as num?)?.toInt() ?? 0) > 0 &&
          !catalogBeatsTicket(
            catalogPrice: price,
            ticketPrice: (existing['last_unit_price'] as num?)?.toDouble(),
            ticketSeen: DateTime.tryParse('${existing['last_seen']}'),
          )) {
        return;
      }
      await _client.from(_table).upsert({
        'home_id': homeId,
        'name_normalized': key,
        'display_name': name,
        'last_unit_price': price,
        'avg_unit_price': price,
        'samples': 0,
        'last_seen': DateTime.now().toUtc().toIso8601String(),
      }, onConflict: 'home_id,name_normalized');
    } catch (_) {
      // best-effort: si falla, el precio aproximado por categoría sigue.
    }
  }

  /// Carga todos los precios conocidos del hogar, indexados por clave, y
  /// rellena los que faltan con la mediana anónima de otros hogares (0064).
  Future<Map<String, ProductPrice>> loadAll(String homeId) async {
    final out = <String, ProductPrice>{};
    if (homeId.isEmpty) return out;
    try {
      final res = await _client.from(_table).select().eq('home_id', homeId);
      for (final row in (res as List)) {
        final p = ProductPrice.fromMap(row as Map<String, dynamic>);
        out[p.nameNormalized] = p;
      }
    } catch (_) {}
    try {
      // shortcut: trae todos los agregados; filtrar por nombres si crece mucho.
      final shared = await _client.rpc('shared_product_prices');
      mergeShared(out, (shared as List).cast<Map<String, dynamic>>());
    } catch (_) {}
    try {
      final market = await _client
          .from('market_prices')
          .select('keyword, unit, median_price')
          .eq('country_code', HomeCountry.current.value.code);
      ApproxPrice.market = marketFrom(
        (market as List).cast<Map<String, dynamic>>(),
      );
    } catch (_) {}
    return out;
  }

  /// Agrupa filas de market_prices por unidad base (kg, l, ud).
  static MarketPrices marketFrom(List<Map<String, dynamic>> rows) {
    final kg = <String, double>{}, l = <String, double>{};
    final ud = <String, double>{};
    for (final m in rows) {
      final key = (m['keyword'] ?? '').toString();
      final price = (m['median_price'] as num?)?.toDouble();
      if (key.isEmpty || price == null) continue;
      final target = switch (m['unit']) {
        'kg' => kg,
        'l' => l,
        'ud' => ud,
        _ => null,
      };
      target?[key] = price;
    }
    return (kg: kg, l: l, ud: ud);
  }

  /// Añade a [own] los precios compartidos de productos que el hogar no tiene.
  /// El precio propio del hogar siempre gana.
  static void mergeShared(
    Map<String, ProductPrice> own,
    List<Map<String, dynamic>> shared,
  ) {
    for (final m in shared) {
      final key = (m['name_normalized'] ?? '').toString();
      final price = (m['median_unit_price'] as num?)?.toDouble();
      if (key.isEmpty || price == null || own.containsKey(key)) continue;
      own[key] = ProductPrice(
        nameNormalized: key,
        lastUnitPrice: price,
        avgUnitPrice: price,
        samples: (m['homes'] as num?)?.toInt() ?? 0,
      );
    }
  }

  /// Estima el coste de una lista de productos {name, quantity, unit}. El
  /// precio del ticket es por paquete: se multiplica por la cantidad solo en
  /// unidades contables; en g/ml/kg cuenta un paquete. Sin precio de ticket usa
  /// [ApproxPrice]. Las líneas sin precio, o con uno absurdo, no suman.
  ///
  /// Con [packOf] (lo que trae el envase cuyo precio se guardó: la malla de
  /// 1 kg de tomates a 1,99 €) el precio se reparte por peso, así que 2
  /// tomates, 240 g o "1 × 1 kg" dan precios coherentes entre sí. Con
  /// [boxesOf] (cajas de unidades que se compran: 2 docenas de huevos) el
  /// precio de la caja se multiplica por las cajas.
  static CostEstimate estimateCost(
    List<({String name, double? quantity, String? unit})> items,
    Map<String, ProductPrice> prices, {
    ({double size, String unit})? Function(String name)? packOf,
    int? Function(String name)? boxesOf,
  }) {
    double total = 0;
    var priced = 0;
    for (final it in items) {
      final real = prices[keyFor(it.name)]?.bestPrice;
      // Cajas de unidades (2 docenas de huevos): el precio es el de la caja.
      final boxes = boxesOf?.call(it.name);
      if (real != null && boxes != null && boxes > 0) {
        final cost = real * boxes;
        if (cost > 0 && cost <= _maxLineCost) {
          total += cost;
          priced++;
        }
        continue;
      }
      final pack = packOf?.call(it.name);
      if (real != null && pack != null && pack.size > 0) {
        final base = measureInPackUnit(
          it.name,
          it.quantity,
          it.unit,
          pack.unit,
        );
        if (base != null) {
          final cost = real * base / pack.size;
          if (cost > 0 && cost <= _maxLineCost) {
            total += cost;
            priced++;
          }
          continue;
        }
      }
      final countable = _countableUnits.contains(
        (it.unit ?? '').trim().toLowerCase(),
      );
      final approx = ApproxPrice.estimate(it.name, it.quantity, it.unit);
      var cost = real != null
          ? real * (countable ? (it.quantity ?? 1) : 1)
          : approx;
      // El ticket guarda el precio del paquete (la docena de huevos): "12 ud"
      // no son 12 paquetes. Si multiplicar sale muy por encima de lo normal,
      // ese precio ya era el del total.
      // Igual con bandejas y packs (4 muslos, 3 latas): el doble de lo normal
      // ya delata el precio de la bandeja entera.
      if (real != null && countable && approx != null && cost! > approx * 2) {
        cost = real;
      }
      // En peso o filetes el precio guardado es de un envase: si es muchísimo
      // más que lo normal (una merluza entera para 2 filetes), mejor la
      // estimación.
      if (real != null && !countable && approx != null && cost! > approx * 4) {
        cost = approx;
      }
      // shortcut: tope fijo por línea contra precios mal aprendidos; afinar si
      // aparecen compras legítimas más caras.
      if (cost == null || cost <= 0 || cost > _maxLineCost) continue;
      total += cost;
      priced++;
    }
    return CostEstimate(total: total, priced: priced, totalItems: items.length);
  }

  static const double _maxLineCost = 60;
}

/// Coste estimado de una receta por ración.
class RecipeCost {
  /// Coste total de la receta (todas las raciones).
  final double total;

  /// Coste por ración.
  final double perServing;

  /// true si ALGÚN ingrediente usó precio aproximado (no de ticket real).
  final bool approx;

  const RecipeCost({
    required this.total,
    required this.perServing,
    required this.approx,
  });
}

/// Un ingrediente para calcular el coste de la receta.
typedef CostIngredient = ({String name, double? quantity, String? unit});

/// Unidades en las que la cantidad de la receta se puede multiplicar por el
/// precio del ticket (que es por unidad/paquete comprado). En g, ml,
/// cucharadas… multiplicar daría 400 g × 0,40 € = 160 €.
const Set<String> _countableUnits = {
  '',
  'unidad',
  'unidades',
  'ud',
  'uds',
  'pieza',
  'piezas',
  'huevo',
  'huevos',
  'lata',
  'latas',
  'bote',
  'botes',
  'paquete',
  'paquetes',
};

/// Calcula el coste de una receta sumando sus ingredientes. Para cada uno:
///   1. si hay PRECIO REAL del ticket (prices) y la cantidad va en unidades
///      contables -> precio por unidad × cantidad;
///   2. si no (sin precio, o cantidad en g/ml/cucharadas…), PRECIO APROXIMADO por tipo de alimento ([ApproxPrice]).
/// Devuelve el total y por ración, y marca approx=true si se usó alguna
/// estimación. Lógica PURA (recibe la función de aproximado inyectada para no
/// acoplar con utils en el test).
RecipeCost computeRecipeCost({
  required List<CostIngredient> ingredients,
  required Map<String, ProductPrice> prices,
  required int servings,
  required double? Function(String name, double? quantity, String? unit)
  approxOf,
}) {
  double total = 0;
  var usedApprox = false;
  for (final ing in ingredients) {
    final p = prices[PriceMemory.keyFor(ing.name)];
    final countable = _countableUnits.contains(
      (ing.unit ?? '').trim().toLowerCase(),
    );
    final real = countable ? p?.bestPrice : null;
    if (real != null) {
      // Precio real por unidad del ticket × cantidad (o 1 si no hay cantidad).
      var cost = real * (ing.quantity ?? 1);
      // Si sale muy por encima de lo normal, ese precio era el de un paquete
      // (una bandeja de 1 kg por 1 calabacín): para lo que cuesta un plato
      // vale más lo que se gasta. Así el plan no decía «133 € en 3 días».
      final approx = approxOf(ing.name, ing.quantity, ing.unit);
      if (approx != null && cost > approx * 2) {
        cost = approx;
        usedApprox = true;
      }
      total += cost;
    } else {
      final approx = approxOf(ing.name, ing.quantity, ing.unit);
      if (approx != null) {
        total += approx;
        usedApprox = true;
      }
    }
  }
  final s = servings < 1 ? 1 : servings;
  return RecipeCost(total: total, perServing: total / s, approx: usedApprox);
}
