/// Redondeo "de cocina" para que las cantidades de las recetas sean PRÁCTICAS
/// en vez de exactas y raras (p. ej. 1060 g, 53 ml, 5,5 dientes de ajo).
///
/// Es lógica PURA (sin Flutter ni red) para poder testearla con datos fijos.
/// Opcionalmente recibe el FORMATO DE VENTA real de Open Food Facts
/// (packageQuantity, p. ej. 400 g de garbanzos de bote) para redondear al
/// múltiplo de ese formato, de modo que la cantidad cuadre con lo que compras
/// aunque siga expresada en gramos (lo que la usuaria pidió explícitamente:
/// seguir en gramos, pero cantidades normales).
///
/// Filosofía (de Tessa): "mejor que sobre un poco a cantidades imposibles de
/// medir". Siempre redondea a algo que una persona usaría de verdad.
library;

/// Resultado del ajuste práctico de una cantidad.
class PracticalQuantity {
  final double? quantity;
  final String unit;

  const PracticalQuantity(this.quantity, this.unit);
}

/// Unidades de peso/volumen que redondeamos a cifras "de cocina".
const Set<String> _weightUnits = {'g', 'gr', 'gramo', 'gramos'};
const Set<String> _volumeUnits = {'ml', 'mililitro', 'mililitros'};

/// Nombres que, en poca cantidad y en ml, es más natural dar en cucharadas
/// (1 cucharada ≈ 15 ml). Sobre todo el aceite y el vinagre.
bool _isSpoonableLiquid(String name) {
  final n = name.toLowerCase();
  return n.contains('aceite') || n.contains('vinagre');
}

/// Palabras clave de condimentos/especias (ya en minúsculas y sin acentos).
/// Lista LOCAL a propósito: así este archivo sigue PURO (sin importar Flutter
/// ni CategoryIcons). Se usa para que, en la lista de la compra AUTOMÁTICA, los
/// condimentos se expresen en unidades enteras ('1 ud') en vez de cucharadas,
/// cucharaditas, pizcas o ml de aceite, que no tiene sentido comprar así.
const Set<String> _condimentKeywords = {
  'sal',
  'azucar',
  'pimienta',
  'pimenton',
  'comino',
  'oregano',
  'curcuma',
  'curry',
  'canela',
  'laurel',
  'perejil',
  'albahaca',
  'tomillo',
  'romero',
  'jengibre',
  'nuez moscada',
  'clavo',
  'cayena',
  'guindilla',
  'ajo en polvo',
  'cebolla en polvo',
  'especia',
  'especias',
  'condimento',
  'aceite',
  'vinagre',
  'levadura',
  'bicarbonato',
  'vainilla',
};

/// Normaliza un nombre a minúsculas y sin acentos (local, para no importar
/// CategoryIcons/Flutter y mantener este archivo PURO).
String _normalizeName(String input) {
  final lower = input.toLowerCase().trim();
  const from = 'áàäâãéèëêíìïîóòöôõúùüûñç';
  const to = 'aaaaaeeeeiiiiooooouuuunc';
  final buffer = StringBuffer();
  for (final rune in lower.runes) {
    final char = String.fromCharCode(rune);
    final idx = from.indexOf(char);
    buffer.write(idx >= 0 ? to[idx] : char);
  }
  return buffer.toString();
}

/// Palabras que pueden ir delante de la especia sin cambiar el producto
/// ("hojas de laurel", "extracto de vainilla", "pizca de sal"). Cualquier
/// otra palabra delante hace que la especia sea solo el sabor de otro
/// alimento ("atún en aceite", "yogur de vainilla", "pollo al curry").
const Set<String> _condimentLead = {
  'hoja',
  'hojas',
  'rama',
  'ramas',
  'ramita',
  'ramitas',
  'extracto',
  'esencia',
  'aroma',
  'pizca',
  'chorro',
  'chorrito',
  'granos',
  'grano',
  'semillas',
  'bote',
  'un',
  'una',
  'de',
};

/// ¿Es [name] un condimento o especia? La especia tiene que ser el propio
/// producto: al principio del nombre o tras [_condimentLead]. Compara por
/// PALABRAS (igualdad o prefijo claro para keywords de más de 3 letras;
/// igualdad exacta para las muy cortas como "sal", para no casar "salmon").
/// Lógica PURA.
bool isCondiment(String name) {
  final tokens = _normalizeName(
    name,
  ).split(RegExp(r'[^a-z0-9]+')).where((t) => t.isNotEmpty).toList();
  if (tokens.isEmpty) return false;
  var start = 0;
  while (start < tokens.length - 1 && _condimentLead.contains(tokens[start])) {
    start++;
  }
  bool hit(String token, String k) =>
      token == k || (k.length > 3 && token.startsWith(k));
  for (final kw in _condimentKeywords) {
    final parts = kw.split(' ').where((p) => p.isNotEmpty).toList();
    if (start + parts.length > tokens.length) continue;
    var all = true;
    for (var j = 0; j < parts.length; j++) {
      if (!hit(tokens[start + j], parts[j])) {
        all = false;
        break;
      }
    }
    if (all) return true;
  }
  return false;
}

/// Ajuste práctico para la lista de la compra AUTOMÁTICA del plan: si [name] es
/// un condimento/especia, devuelve SIEMPRE 1 unidad entera ('1 ud'), porque
/// esas cosas se compran por envase y no tiene sentido pedirlas en cucharadas,
/// cucharaditas, pizcas ni ml de aceite (lo que pidió la usuaria). La cantidad
/// exacta de la receta es irrelevante al comprar: con un bote/paquete sobra.
/// El resto de alimentos se delega en [makePractical] sin cambios. Lógica PURA.
PracticalQuantity makePracticalForShopping(
  String name,
  double? quantity,
  String? unit, {
  double? packageGrams,
  bool pieces = true,
}) {
  if (isCondiment(name)) {
    return const PracticalQuantity(1, 'ud');
  }
  // La fruta y verdura suelta se compra por piezas: 100 g de pimiento es
  // 1 pimiento, y así se junta con el "1 ud" de otra receta. Con [pieces] a
  // false (el hogar la cuenta a peso o en envases) se deja en gramos.
  final grams = _weightInGrams(quantity, unit);
  final perPiece = looseProduceGrams(name);
  if (!pieces && perPiece != null && _isPieceUnit(unit) && quantity != null) {
    return PracticalQuantity(quantity * perPiece, 'g');
  }
  if (pieces && grams != null && perPiece != null) {
    final pieces = (grams / perPiece).round();
    return PracticalQuantity((pieces < 1 ? 1 : pieces).toDouble(), 'ud');
  }
  return makePractical(name, quantity, unit, packageGrams: packageGrams);
}

bool _isPieceUnit(String? unit) => const {
  'ud',
  'unidad',
  'unidades',
}.contains((unit ?? '').trim().toLowerCase());

double? _weightInGrams(double? quantity, String? unit) {
  if (quantity == null) return null;
  final u = (unit ?? '').trim().toLowerCase();
  if (_weightUnits.contains(u)) return quantity;
  if (u == 'kg') return quantity * 1000;
  return null;
}

/// Peso medio de una pieza de la fruta y verdura que se compra suelta y se
/// cuenta por piezas. La patata, el ajo o las hojas no están: se compran a
/// peso, por dientes o en bolsa.
const Map<String, double> _pieceGrams = {
  'pimiento': 150,
  'zanahoria': 80,
  'cebolla': 150,
  'cebolleta': 100,
  'tomate': 120,
  'limon': 120,
  'lima': 70,
  'calabacin': 250,
  'berenjena': 300,
  'pepino': 250,
  'puerro': 150,
  'manzana': 180,
  'pera': 180,
  'platano': 120,
  'naranja': 200,
  'mandarina': 80,
  'aguacate': 200,
  'mango': 300,
  'boniato': 300,
};

/// Palabras que indican que ya no es la pieza fresca ("tomate frito",
/// "zumo de naranja", "pimiento asado en tarro").
const Set<String> _processedWords = {
  'frito',
  'triturado',
  'tamizado',
  'concentrado',
  'seco',
  'secos',
  'deshidratado',
  'polvo',
  'zumo',
  'mermelada',
  'salsa',
  'asado',
  'asados',
  'tarro',
  'lata',
  'conserva',
  'congelado',
  'congelada',
  'rallado',
  'rallada',
  'piquillo',
  'choricero',
  'cherry',
  'picado',
  'picada',
  'negro',
};

/// Gramos de una pieza de [name] si es fruta o verdura que se compra suelta,
/// o null. Mira la primera palabra (singular) y descarta lo procesado.
double? looseProduceGrams(String name) {
  final tokens = _normalizeName(
    name,
  ).split(RegExp(r'[^a-z0-9]+')).where((t) => t.isNotEmpty).toList();
  if (tokens.isEmpty || tokens.any(_processedWords.contains)) return null;
  final first = tokens.first;
  return _pieceGrams[first] ??
      (first.endsWith('es')
          ? _pieceGrams[first.substring(0, first.length - 2)]
          : null) ??
      (first.endsWith('s')
          ? _pieceGrams[first.substring(0, first.length - 1)]
          : null);
}

/// Peso aproximado de una pieza de lo que por defecto se compra a peso o en
/// bolsa pero que también se puede contar a mano (una patata, una cabeza de
/// ajo, una lechuga). No cambia cómo sale de la receta: solo deja elegir
/// "Contar en" piezas o peso en la compra.
const Map<String, double> _weighedPieceGrams = {
  'malla de ajos': 250,
  'cabeza de ajo': 50,
  'cabezas de ajo': 50,
  'ajo': 50,
  'ajos': 50,
  'patata': 200,
  'patatas': 200,
  'lechuga': 400,
  'apio': 400,
  'brocoli': 400,
  'coliflor': 800,
  'repollo': 1000,
  'col': 1000,
  'kiwi': 80,
  'kiwis': 80,
  'melocoton': 150,
  'nectarina': 150,
  'ciruela': 60,
  'melon': 1500,
  'sandia': 4000,
  'pina': 1500,
  'pomelo': 300,
  'remolacha': 150,
  'nabo': 150,
  'chirivia': 150,
  'alcachofa': 200,
  'calabaza': 1500,
  'granada': 300,
  'papaya': 800,
};

/// Gramos de una pieza de [name] para pasar de piezas a peso y al revés:
/// la fruta y verdura suelta y lo de [_weighedPieceGrams]. Null si no se sabe.
double? pieceGrams(String name) {
  final loose = looseProduceGrams(name);
  if (loose != null) return loose;
  final n = _normalizeName(name);
  if (n.split(RegExp(r'[^a-z0-9]+')).any(_processedWords.contains)) {
    return null;
  }
  for (final e in _weighedPieceGrams.entries) {
    if (n == e.key || n.startsWith('${e.key} ')) return e.value;
  }
  return null;
}

/// Redondea [value] al múltiplo de [step] más cercano (hacia arriba a partir de
/// la mitad), con un mínimo de un paso.
double _roundToStep(double value, double step) {
  if (step <= 0) return value;
  final r = (value / step).round() * step;
  return r < step ? step : r;
}

/// Ajusta una cantidad+unidad a una forma práctica.
///
/// - [name]: nombre del ingrediente (para reglas por tipo).
/// - [quantity], [unit]: cantidad y unidad originales (ya escaladas).
/// - [packageGrams]: formato de venta en g/ml de OFF, si se conoce (p. ej. 400
///   para un bote de garbanzos). Si se da y la unidad es de peso/volumen,
///   redondeamos a múltiplos de ese formato.
PracticalQuantity makePractical(
  String name,
  double? quantity,
  String? unit, {
  double? packageGrams,
}) {
  final u = (unit ?? '').trim();
  final uNorm = u.toLowerCase();

  // Sin cantidad (p. ej. "al gusto"): se deja igual.
  if (quantity == null) return PracticalQuantity(null, u);

  // Dientes de ajo y unidades contables: a entero (nunca "5,5 dientes").
  if (uNorm.contains('diente') ||
      uNorm == 'unidad' ||
      uNorm == 'unidades' ||
      uNorm == 'ud' ||
      uNorm == 'uds' ||
      uNorm.contains('loncha') ||
      uNorm.contains('rodaja') ||
      uNorm.contains('lata') ||
      uNorm.contains('bote') ||
      uNorm.contains('huevo')) {
    final rounded = quantity.round();
    return PracticalQuantity((rounded < 1 ? 1 : rounded).toDouble(), u);
  }

  // Líquidos "cucharables" (aceite, vinagre) en poca cantidad: a cucharadas.
  if (_volumeUnits.contains(uNorm) && _isSpoonableLiquid(name)) {
    if (quantity <= 60) {
      final tbsp = (quantity / 15).round();
      final n = tbsp < 1 ? 1 : tbsp;
      return PracticalQuantity(n.toDouble(), 'cucharada');
    }
    // Mucho líquido: redondear a 10 ml.
    return PracticalQuantity(_roundToStep(quantity, 10), u);
  }

  // Peso: si conocemos el formato de venta, redondeamos a múltiplos de él
  // (cuadra con los botes/paquetes). Si no, a cifras redondas por tramos.
  if (_weightUnits.contains(uNorm)) {
    if (packageGrams != null && packageGrams > 0) {
      return PracticalQuantity(_roundToStep(quantity, packageGrams), 'g');
    }
    final step = quantity >= 300
        ? 50.0
        : quantity >= 100
        ? 25.0
        : 10.0;
    return PracticalQuantity(_roundToStep(quantity, step), 'g');
  }

  // Volumen genérico (caldo, leche...): redondear a 10 ml / 50 ml por tramo.
  if (_volumeUnits.contains(uNorm)) {
    final step = quantity >= 300 ? 50.0 : 10.0;
    return PracticalQuantity(_roundToStep(quantity, step), u);
  }

  // Cucharadas/cucharaditas/pizcas: a medio o entero, sin pasarnos de decimales.
  if (uNorm.contains('cucharad') || uNorm.contains('pizca')) {
    final half = (quantity * 2).round() / 2;
    return PracticalQuantity(half < 0.5 ? 0.5 : half, u);
  }

  // Resto: dejamos la cantidad tal cual (ya era razonable).
  return PracticalQuantity(quantity, u);
}

/// Pasa una línea de la compra a piezas ([toPieces]) o a peso, cuando el
/// hogar elige cómo contar un producto. Null si no tiene sentido (piezas de
/// algo cuyo peso por pieza no se conoce).
({double quantity, String unit})? recountLine(
  String name,
  double? quantity,
  String? unit, {
  required bool toPieces,
}) {
  if (quantity == null) return null;
  final perPiece = pieceGrams(name);
  final grams = _weightInGrams(quantity, unit);
  if (toPieces) {
    if (_isPieceUnit(unit)) return (quantity: quantity, unit: unit!);
    if (perPiece == null || grams == null) return null;
    final n = (grams / perPiece).round();
    return (quantity: (n < 1 ? 1 : n).toDouble(), unit: 'ud');
  }
  if (_isPieceUnit(unit)) {
    return perPiece == null ? null : (quantity: quantity * perPiece, unit: 'g');
  }
  return (unit ?? '').trim().isEmpty ? null : (quantity: quantity, unit: unit!);
}

/// ¿Es [unit] una unidad de piezas (ud, unidad, unidades)?
bool isPieceUnit(String? unit) => _isPieceUnit(unit);

/// [quantity] [unit] de [name] pasado a la unidad de un envase ('g' o 'ml'):
/// kg → g, L → ml y, en fruta y verdura suelta, piezas → g. Null si no se
/// puede comparar con el envase.
double? measureInPackUnit(
  String name,
  double? quantity,
  String? unit,
  String packUnit,
) {
  if (quantity == null || quantity <= 0) return null;
  final u = (unit ?? '').trim().toLowerCase();
  if (packUnit == 'g') {
    final grams = _weightInGrams(quantity, unit);
    if (grams != null) return grams;
    if (_isPieceUnit(unit)) {
      final perPiece = pieceGrams(name);
      return perPiece == null ? null : quantity * perPiece;
    }
    return null;
  }
  if (packUnit == 'ml') {
    if (_volumeUnits.contains(u)) return quantity;
    if (const {'l', 'litro', 'litros'}.contains(u)) return quantity * 1000;
  }
  return null;
}
