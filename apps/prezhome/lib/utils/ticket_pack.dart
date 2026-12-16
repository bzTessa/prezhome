import '../services/product_search_service.dart';
import '../widgets/food_category_icon.dart';

/// Precio comparable de una línea de ticket normalizado a `/kg` o `/L` cuando
/// conocemos el peso/volumen; si no, precio unitario tal cual.
typedef ComparableTicketPrice = ({
  double price,
  String? unit,
  String? packLabel,
});

/// Tamaño y precio por kg/L deducidos desde el catálogo de la tienda.
typedef CatalogTicketPack = ({
  String packLabel,
  double unitPrice,
  String unit,
  bool fromUnitPrice,
});

/// Clave comparable del tamaño de un envase del ticket: "500 g", "0,5 kg" y
/// "500gr" dan "500g"; "1,5 L" da "1500ml". Null si no es una medida.
String? ticketPackKey(String? size) {
  final p = parsePackageQuantity(size);
  if (p == null || p.quantity <= 0) return null;
  final (q, u) = switch (p.unit) {
    'kg' => (p.quantity * 1000, 'g'),
    'g' => (p.quantity, 'g'),
    'ml' => (p.quantity, 'ml'),
    _ => (p.quantity * 1000, 'ml'),
  };
  return '${q.round()}$u';
}

/// Cantidad normalizada en unidad base comparable (`kg` o `L`) a partir de una
/// etiqueta de tamaño ("500 g" → (0.5, 'kg'), "1,5 L" → (1.5, 'L')).
({double amount, String unit})? ticketPackMeasure(String? size) {
  final p = parsePackageQuantity(size);
  if (p == null || p.quantity <= 0) return null;
  return switch (p.unit.toLowerCase()) {
    'kg' => (amount: p.quantity, unit: 'kg'),
    'g' => (amount: p.quantity / 1000, unit: 'kg'),
    'l' || 'litros' => (amount: p.quantity, unit: 'L'),
    'ml' => (amount: p.quantity / 1000, unit: 'L'),
    _ => null,
  };
}

/// Texto corto para enseñar el tamaño: "500 g", "1,5 L". Null si no se
/// entiende.
String? ticketPackLabel(String? size) {
  final key = ticketPackKey(size);
  if (key == null) return null;
  final m = RegExp(r'^(\d+)(g|ml)$').firstMatch(key)!;
  final q = int.parse(m[1]!);
  String n(double v) => v == v.roundToDouble()
      ? v.toStringAsFixed(0)
      : v.toString().replaceAll('.', ',');
  if (m[2] == 'g') return q >= 1000 ? '${n(q / 1000)} kg' : '$q g';
  return q >= 1000 ? '${n(q / 1000)} L' : '$q ml';
}

/// Tamaño que dice el propio ticket ("LECHE ENTERA 1,5L", "ENSALADILLA
/// 250G"), si lo dice.
String? guessTicketPack(String raw, String name) =>
    ticketPackLabel(raw) ?? ticketPackLabel(name);

final _soldByUnitWords = RegExp(
  r'\b(huevos?|eggs?|ous?|oeufs?|eier|ei|uova)\b',
);

/// Productos de peso variable (carne, pescado, fruta y verdura) donde comparar
/// dos tickets por importe de bandeja sin peso no tiene sentido.
bool isSoldByWeight(String name, String? category) {
  final norm = CategoryIcons.normalize(name);
  if (_soldByUnitWords.hasMatch(norm)) return false;
  final key = CategoryIcons.normalize(category ?? '');
  FoodCategory? cat;
  for (final c in FoodCategory.values) {
    if (c == FoodCategory.otros) continue;
    if (c.name == key || CategoryIcons.normalize(c.label) == key) {
      cat = c;
      break;
    }
  }
  cat ??= CategoryIcons.categoryFor(name);
  return cat == FoodCategory.carne ||
      cat == FoodCategory.pescado ||
      cat == FoodCategory.fruta ||
      cat == FoodCategory.verdura;
}

/// Convierte una línea de ticket en un precio comparable (€/kg o €/L cuando
/// tiene peso o volumen; €/ud cuando solo tiene envases o unidades).
ComparableTicketPrice? comparableTicketPrice({
  required double quantity,
  double? unitPrice,
  double? totalPrice,
  String? packSize,
  String? name,
  String? rawName,
}) {
  final qty = quantity > 0 ? quantity : 1.0;
  final lineUnit = (unitPrice != null && unitPrice > 0)
      ? unitPrice
      : (totalPrice != null && totalPrice > 0 ? totalPrice / qty : null);
  if (lineUnit == null || lineUnit <= 0) return null;

  final pack =
      ticketPackLabel(packSize) ??
      (name != null ? guessTicketPack(rawName ?? '', name) : null);

  // Peso decimal impreso en el ticket (ej. 0,582 kg × 6,95 €/kg = 4,04 €):
  // lineUnit ya está en €/kg y no debe dividirse por el peso.
  if (qty != qty.roundToDouble()) {
    final g = (qty * 1000).round();
    return (
      price: lineUnit,
      unit: 'kg',
      packLabel: pack ?? (g > 0 ? ticketPackLabel('$g g') : null),
    );
  }

  final measure = ticketPackMeasure(pack);
  if (measure != null) {
    final perBase = lineUnit / measure.amount;
    if (perBase < 0.05 || perBase > 400) return null;
    return (price: perBase, unit: measure.unit, packLabel: pack);
  }

  return (price: lineUnit, unit: null, packLabel: null);
}

/// Deduce el tamaño o peso real de una línea del ticket usando el catálogo del
/// supermercado: primero intenta casar envase fijo (si [variableWeight] es
/// false) y, si no, divide el importe por el `€/kg` o `€/L` conocido de la tienda.
CatalogTicketPack? inferTicketPackFromCatalog({
  required String name,
  required double quantity,
  required double totalPrice,
  required List<SupermarketProduct> catalog,
  bool variableWeight = false,
}) {
  if (totalPrice <= 0 || catalog.isEmpty) return null;
  final qty = quantity > 0 ? quantity : 1.0;
  if (qty != qty.roundToDouble()) return null;

  final itemPrice = totalPrice / qty;
  final now = DateTime.now();
  bool hasValidCatalogPrice(SupermarketProduct p) {
    if (p.updatedAt != null &&
        now.difference(p.updatedAt!).inDays > catalogPriceMaxAgeDays) {
      return false;
    }
    if (p.price != null) return plausibleCatalogPrice(p, now: now);
    final up = p.unitPrice;
    return up != null &&
        (p.unit == 'kg' || p.unit == 'l') &&
        up >= 0.05 &&
        up <= 400;
  }

  final ranked = rankProducts(name, catalog);
  var candidates = <SupermarketProduct>[
    for (final p in ranked)
      if (isProductFor(name, p) && hasValidCatalogPrice(p)) p,
  ];
  if (candidates.isEmpty) {
    final words = catalogSearchWords(name);
    candidates = [
      for (final p in ranked)
        if (hasValidCatalogPrice(p) &&
            words.isNotEmpty &&
            words.every((w) => CategoryIcons.normalize(p.name).contains(w)))
          p,
    ];
  }
  if (candidates.isEmpty) return null;

  if (!variableWeight) {
    SupermarketProduct? bestPack;
    var bestDiff = double.infinity;
    for (final p in candidates) {
      final cp = p.price;
      final m = ticketPackMeasure(p.quantity);
      final label = ticketPackLabel(p.quantity);
      if (cp == null || cp <= 0 || m == null || label == null) continue;
      final rel = (cp - itemPrice).abs() / cp;
      if (rel <= 0.18 && rel < bestDiff) {
        bestDiff = rel;
        bestPack = p;
      }
    }
    if (bestPack != null) {
      final m = ticketPackMeasure(bestPack.quantity)!;
      return (
        packLabel: ticketPackLabel(bestPack.quantity)!,
        unitPrice: itemPrice / m.amount,
        unit: m.unit,
        fromUnitPrice: false,
      );
    }
  }

  SupermarketProduct? bestUnit;
  var bestScore = double.infinity;
  for (var i = 0; i < candidates.length; i++) {
    final p = candidates[i];
    final up = p.unitPrice;
    if (up == null || up < 0.05 || up > 400) continue;
    if (p.unit != 'kg' && p.unit != 'l') continue;
    final amount = itemPrice / up;
    final plausible = p.unit == 'kg'
        ? (amount >= 0.04 && amount <= 15.0)
        : (amount >= 0.05 && amount <= 20.0);
    if (!plausible) continue;
    // Prioriza el producto cuyo precio de bandeja/envase más se acerca y, a
    // igualdad de condiciones, el mejor posicionado en rankProducts.
    final priceGap = p.price != null && p.price! > 0
        ? (p.price! - itemPrice).abs() / p.price!
        : 0.5;
    final score = priceGap + i * 0.05;
    if (score < bestScore) {
      bestScore = score;
      bestUnit = p;
    }
  }
  if (bestUnit == null) return null;
  final up = bestUnit.unitPrice!;
  final amount = itemPrice / up;
  final rawMeasure = bestUnit.unit == 'kg'
      ? '${(amount * 1000).round()} g'
      : '${(amount * 1000).round()} ml';
  final label = ticketPackLabel(rawMeasure);
  if (label == null) return null;
  return (
    packLabel: label,
    unitPrice: up,
    unit: bestUnit.unit == 'kg' ? 'kg' : 'L',
    fromUnitPrice: true,
  );
}

/// Cómo entra en casa una línea del ticket que no viene de la lista:
///   * peso con decimales (0,582 de plátanos a €/kg) → 0,582 kg, no
///     "0,582 unidades";
///   * envase con medida ("Ensaladilla 250 g" × 2) → 500 g, que es lo que
///     luego se resta al cocinar.
/// Null si se cuentan unidades (huevos, cajas de coulants, sin tamaño).
({double quantity, String unit})? ticketArrivalMeasure(
  double qty,
  String? pack, {
  int unitsPerPack = 1,
}) {
  if (qty <= 0) return null;
  if (qty != qty.roundToDouble()) return (quantity: qty, unit: 'kg');
  if (unitsPerPack > 1) return null;
  final m = ticketPackMeasure(pack);
  if (m == null) return null;
  final total = qty * m.amount;
  return m.unit == 'kg'
      ? (total >= 1
            ? (quantity: total, unit: 'kg')
            : (quantity: (total * 1000).roundToDouble(), unit: 'g'))
      : (total >= 1
            ? (quantity: total, unit: 'litros')
            : (quantity: (total * 1000).roundToDouble(), unit: 'ml'));
}
