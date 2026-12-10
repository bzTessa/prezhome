/// Helpers de presentación para la lista de la compra: limpian el nombre del
/// producto (quitan marcas de distribuidor y redundancias de unidad) y dan una
/// etiqueta CORTA de cantidad (p. ej. "300 g", "4 ud", "2 dientes"), para que
/// la fila se vea limpia: nombre a un lado, cantidad en una pastilla al otro.
///
/// Lógica PURA (sin Flutter) para poder testearla.
library;

import '../l10n/l10n.dart';

/// Marcas de distribuidor y palabras de marca que a veces se cuelan en el
/// nombre (de recetas antiguas de IA) y que NO queremos mostrar.
const Set<String> _brandWords = {
  'hacendado',
  'mercadona',
  'carrefour',
  'lidl',
  'dia',
  'alcampo',
  'eroski',
  'aldi',
  'consum',
  'auchan',
  'hipercor',
  'ahorramas',
  'deluxe',
  'eliges',
};

/// Normaliza una unidad (en cualquiera de sus variantes de entrada) a una
/// CLAVE canónica interna. Así la lógica de concordancia singular/plural y de
/// abreviaturas vive en un único sitio y la comparten la etiqueta corta de la
/// compra (`_shortUnit`) y la larga del inventario (`inventoryQtyLabel`).
/// Devuelve null si la unidad no es conocida (p. ej. una medida libre).
String? _unitKey(String unit) {
  switch (unit.trim().toLowerCase()) {
    case 'unidad':
    case 'unidades':
    case 'ud':
      return 'unidad';
    case 'g':
    case 'gr':
    case 'gramo':
    case 'gramos':
      return 'g';
    case 'kg':
      return 'kg';
    case 'ml':
      return 'ml';
    case 'l':
    case 'litro':
    case 'litros':
      return 'l';
    case 'diente':
    case 'dientes':
      return 'diente';
    case 'loncha':
    case 'lonchas':
      return 'loncha';
    case 'lata':
    case 'latas':
      return 'lata';
    case 'bote':
    case 'botes':
      return 'bote';
    case 'bolsa':
    case 'bolsas':
      return 'bolsa';
    case 'comida':
    case 'comidas':
      return 'comida';
    case 'cucharada':
    case 'cucharadas':
      return 'cucharada';
    case 'cucharadita':
    case 'cucharaditas':
      return 'cucharadita';
    case 'al gusto':
    case 'a ojo':
      return '';
    default:
      return null;
  }
}

/// Formas (singular, plural) de cada unidad canónica para la etiqueta LARGA
/// del inventario. Las unidades métricas no varían con el número.
const Map<String, (String, String)> _unitForms = {
  'unidad': ('unidad', 'unidades'),
  'g': ('g', 'g'),
  'kg': ('kg', 'kg'),
  'ml': ('ml', 'ml'),
  'l': ('L', 'L'),
  'diente': ('diente', 'dientes'),
  'loncha': ('loncha', 'lonchas'),
  'lata': ('lata', 'latas'),
  'bote': ('bote', 'botes'),
  'bolsa': ('bolsa', 'bolsas'),
  'comida': ('comida', 'comidas'),
  'cucharada': ('cucharada', 'cucharadas'),
  'cucharadita': ('cucharadita', 'cucharaditas'),
};

/// Palabra de la unidad en el idioma de la app: g, kg, ml y L son iguales en
/// todos; el resto sale de l10n (unitOne/unitMany).
String _unitWord(String key, bool plural) {
  final forms = _unitForms[key]!;
  if (forms.$1 == forms.$2) return forms.$1;
  return plural ? appL10n.unitMany(key) : appL10n.unitOne(key);
}

/// Nombre de una unidad para un selector ("unidades", "botes", "L").
String unitName(String unit) {
  final key = _unitKey(unit);
  if (key == null || key.isEmpty || !_unitForms.containsKey(key)) return unit;
  return _unitWord(key, true);
}

/// Abreviatura CORTA de una unidad para la pastilla de cantidad de la compra.
/// Deriva de la clave canónica (`_unitKey`) para no duplicar el mapeo de
/// variantes; solo cambia la forma mostrada (p. ej. 'unidad' -> 'ud').
String _shortUnit(String unit, num quantity) {
  final key = _unitKey(unit);
  final plural = quantity != 1;
  if (key == null) {
    final u = unit.trim();
    return plural ? (_otherPlurals[u.toLowerCase()] ?? u) : u;
  }
  switch (key) {
    case 'unidad' || 'cucharada' || 'cucharadita':
      return appL10n.unitShort(key);
    case '':
      return '';
    default:
      if (!_unitForms.containsKey(key)) return key;
      return _unitWord(key, plural);
  }
}

/// Plural de otras unidades que llegan de las recetas ("2 filetes").
const Map<String, String> _otherPlurals = {
  'filete': 'filetes',
  'lomo': 'lomos',
  'rodaja': 'rodajas',
  'rama': 'ramas',
  'hoja': 'hojas',
  'trozo': 'trozos',
  'pieza': 'piezas',
  'sobre': 'sobres',
  'paquete': 'paquetes',
  'tarrina': 'tarrinas',
  'bandeja': 'bandejas',
  'manojo': 'manojos',
  'malla': 'mallas',
  'rebanada': 'rebanadas',
};

/// Formatea un número sin decimales si es entero (3.0 -> "3", 1.5 -> "1,5").
String _fmtNum(num n) {
  if (n % 1 == 0) return n.toInt().toString();
  return n.toStringAsFixed(1).replaceAll('.', ',');
}

/// Etiqueta CORTA de cantidad para la pastilla, o cadena vacía si no procede.
/// Ej: (300,'g') -> "300 g"; (4,'unidad') -> "4 ud"; (2,'diente') -> "2 dientes";
/// (null,'al gusto') -> "al gusto".
String shoppingQtyLabel(double? quantity, String? unit, {double? packSize}) {
  final u = (unit ?? '').trim();
  if (quantity == null) {
    // Solo expresión suelta (al gusto / a ojo).
    final lu = u.toLowerCase();
    if (lu == 'al gusto' || lu == 'a ojo') {
      return appL10n.unitToTaste(lu == 'a ojo' ? 'a_ojo' : 'al_gusto');
    }
    return '';
  }
  final packs = shoppingPacks(quantity, unit, packSize);
  if (isMeasureUnit(u)) {
    final key = _unitKey(u)!;
    if (packs != null) return '$packs × ${_measure(packSize!, key)}';
    return _measure(quantity, key);
  }
  // Cajas de varias unidades: "1 × 12 ud" (una docena de huevos).
  if (packs != null) {
    return '$packs × ${_fmtNum(packSize!)} ${_shortUnit(u, packSize)}';
  }
  final short = _shortUnit(u, quantity);
  final num q = quantity;
  if (short.isEmpty) return _fmtNum(q);
  return '${_fmtNum(q)} $short';
}

/// Peso o volumen legible: 200 ml, 2,7 kg, 1,5 L (a partir de 1000 g/ml se
/// pasa a kg/L).
String _measure(double q, String key) {
  String n(double v) {
    final s = (v * 100).round() / 100;
    return s % 1 == 0
        ? s.toInt().toString()
        : s.toString().replaceAll('.', ',');
  }

  return switch (key) {
    // Menos de 1 kg o 1 L se lee mejor en g o ml: "330 g", no "0,33 kg".
    'kg' when q < 1 => '${n((q * 1000).roundToDouble())} g',
    'l' when q < 1 => '${n((q * 1000).roundToDouble())} ml',
    'g' when q >= 1000 => '${n(q / 1000)} kg',
    'ml' when q >= 1000 => '${n(q / 1000)} L',
    'l' => '${n(q)} L',
    _ => '${n(q)} $key',
  };
}

/// ¿Va [unit] a peso o volumen (g, kg, ml, L)?
bool isMeasureUnit(String? unit) =>
    const {'g', 'kg', 'ml', 'l'}.contains(_unitKey(unit ?? ''));

/// ¿Se cuenta [unit] en unidades sueltas (ud, unidad, unidades)?
bool isCountUnit(String? unit) => _unitKey(unit ?? '') == 'unidad';

/// Envases que hay que comprar (redondeando hacia arriba) si se conoce el
/// tamaño del envase y la cantidad va a peso, volumen o unidades (huevos en
/// cajas de 12); si no, null.
int? shoppingPacks(double? quantity, String? unit, double? packSize) {
  if (quantity == null || packSize == null || packSize <= 0) return null;
  if (!isMeasureUnit(unit) && !isCountUnit(unit)) return null;
  // Tolerancia para no comprar un envase de más por decimales (399,999 ml).
  final packs = (quantity / packSize - 1e-6).ceil();
  return packs < 1 ? 1 : packs;
}

/// Unidades que trae un envase según su formato o nombre del catálogo
/// ("12 ud", "Huevos L 6 unidades", "2 x 90 g", "pack de 4", "1/2 docena").
/// Null si no lo dice. Lógica pura.
int? packUnitCount(String? text) {
  final s = (text ?? '').toLowerCase();
  if (s.isEmpty) return null;
  if (RegExp(r'(media|1/2)\s*doc').hasMatch(s)) return 6;
  if (RegExp(r'\bdecena').hasMatch(s)) return 10;
  final dozens = RegExp(r'(\d+)\s*docenas?').firstMatch(s);
  if (dozens != null) return int.parse(dozens.group(1)!) * 12;
  if (RegExp(r'\bdocena').hasMatch(s)) return 12;
  final m =
      RegExp(
        r'(\d+)\s*(?:uds?\b|u\.|u\b|unidades|unidad\b|unid\b|huevos|piezas|x(?![a-z])|×)',
      ).firstMatch(s) ??
      RegExp(r'\bpack\s*(?:de\s*)?(\d+)').firstMatch(s);
  final n = m == null ? null : int.tryParse(m.group(1)!);
  return n != null && n > 0 ? n : null;
}

/// Tamaño del envase [raw] del catálogo ("0.2 l", "500 g") expresado en
/// [unit], la unidad de la línea de la compra. Null si no se entiende o no
/// es la misma magnitud (un envase en litros para algo que va en gramos).
double? packSizeIn(({double quantity, String unit})? pack, String? unit) {
  if (pack == null) return null;
  final key = _unitKey(unit ?? '');
  final inBase = switch (pack.unit) {
    'kg' => (pack.quantity * 1000, 'g'),
    'g' => (pack.quantity, 'g'),
    'ml' => (pack.quantity, 'ml'),
    _ => (pack.quantity * 1000, 'ml'),
  };
  final size = switch (key) {
    'g' when inBase.$2 == 'g' => inBase.$1,
    'kg' when inBase.$2 == 'g' => inBase.$1 / 1000,
    'ml' when inBase.$2 == 'ml' => inBase.$1,
    'l' when inBase.$2 == 'ml' => inBase.$1 / 1000,
    _ => null,
  };
  return size == null || size <= 0 ? null : size;
}

/// Etiqueta LARGA de cantidad para la fila del inventario de la despensa.
/// A diferencia de `shoppingQtyLabel` (pastilla compacta de la compra: '4 ud'),
/// aquí mostramos la unidad completa con concordancia singular/plural para que
/// la fila se lea natural: '1 unidad', '2 unidades', '300 g', '1,5 kg',
/// '1 bote', '2 botes'. Nunca devuelve '1.0' ni '1 unidades'.
/// Ej: (1,'unidad') -> "1 unidad"; (2,'ud') -> "2 unidades"; (null,'al gusto')
/// -> "al gusto"; (null,'g') -> "".
String inventoryQtyLabel(double? quantity, String? unit) {
  final u = (unit ?? '').trim();
  if (quantity == null) {
    // Sin cantidad solo tiene sentido una expresión suelta (al gusto / a ojo).
    final lu = u.toLowerCase();
    if (lu == 'al gusto' || lu == 'a ojo') {
      return appL10n.unitToTaste(lu == 'a ojo' ? 'a_ojo' : 'al_gusto');
    }
    return '';
  }
  final num q = quantity;
  final key = _unitKey(u);
  // Unidad desconocida: mostramos el texto tal cual (p. ej. una medida libre).
  if (key == null) {
    final raw = u;
    if (raw.isEmpty) return _fmtNum(q);
    return '${_fmtNum(q)} $raw';
  }
  // Expresión suelta sin unidad real (al gusto / a ojo): solo el número.
  if (key.isEmpty) return _fmtNum(q);
  if (isMeasureUnit(u)) return _measure(quantity, key);
  final forms = _unitForms[key];
  if (forms == null) return _fmtNum(q);
  return '${_fmtNum(q)} ${_unitWord(key, q != 1)}';
}

/// Limpia el NOMBRE del producto para mostrarlo: quita palabras de marca
/// (Hacendado...) y recorta espacios. No toca el dato guardado, solo la
/// presentación. Si tras limpiar queda vacío, devuelve el original.
String shoppingCleanName(String name) {
  final words = name.trim().split(RegExp(r'\s+'));
  final kept = words.where((w) {
    final normalized = w.toLowerCase().replaceAll(RegExp(r'[^a-záéíóúñ]'), '');
    return !_brandWords.contains(normalized);
  }).toList();
  final cleaned = kept.join(' ').trim();
  if (cleaned.isEmpty) return name.trim();
  // Primera letra en mayúscula para que quede cuidado.
  return cleaned[0].toUpperCase() + cleaned.substring(1);
}

/// Cantidad siguiente al pulsar + ([up]) o − en la pastilla de la compra: de
/// envase en envase si se conoce [packSize]; si no, de 100 en 100 en g y ml, de medio en medio en kg y L, y de uno en uno en lo
/// demás. Devuelve null si bajaría de un paso (quitar es otra acción).
double? shoppingQtyNext(
  double? quantity,
  String? unit, {
  required bool up,
  double? packSize,
}) {
  // Con envase conocido, el paso es un envase entero.
  final packs = shoppingPacks(quantity, unit, packSize);
  if (packs != null) {
    final next = packs + (up ? 1 : -1);
    if (next < 1) return null;
    return (next * packSize! * 1000).round() / 1000;
  }
  final step = switch (_unitKey(unit ?? '')) {
    'g' || 'ml' => 100.0,
    'kg' || 'l' => 0.5,
    _ => 1.0,
  };
  final next = (quantity ?? (up ? 0 : step)) + (up ? step : -step);
  if (next < step) return null;
  return (next * 100).round() / 100;
}

/// Niveles de lo que no se cuenta (aceite, sal, especias): por debajo de un
/// envase, la cantidad guarda cuánto queda del abierto.
const double pantryLevelHalf = 0.5;
const double pantryLevelLow = 0.25;

/// Cantidad siguiente al pulsar + ([up]) o − en una fila de la despensa, o
/// null si baja de lo mínimo (se ha gastado). Todo cambia con el mismo − / +:
/// lo que se cuenta, de uno en uno; lo que va a peso, de envase en envase si
/// se sabe lo que trae ([packSize], en [unit]) o de 100 en 100 g; y lo que se
/// cuenta por nivel ([byLevel]), al bajar de un envase pasa a "A medias" y
/// luego a "Se acaba".
double? pantryQtyNext(
  double quantity,
  String? unit, {
  required bool up,
  double? packSize,
  bool byLevel = false,
}) {
  if (isMeasureUnit(unit)) {
    if (packSize != null && packSize > 0) {
      final next = quantity + (up ? packSize : -packSize);
      return next <= 0 ? null : (next * 1000).round() / 1000;
    }
    return shoppingQtyNext(quantity, unit, up: up);
  }
  if (byLevel && quantity < 1) {
    if (up) return quantity < pantryLevelHalf ? pantryLevelHalf : 1;
    return quantity > pantryLevelLow ? pantryLevelLow : null;
  }
  if (up) return quantity + 1;
  if (byLevel && quantity <= 1) return pantryLevelHalf;
  final next = quantity - 1;
  return next <= 0 ? null : next;
}

/// Lo que dice el − / + de una fila de la despensa: "2 ud", "370 g",
/// "2 × 400 g" (envases enteros), "A medias" o "Se acaba".
String pantryQtyLabel(
  double quantity,
  String? unit, {
  double? packSize,
  bool byLevel = false,
}) {
  if (byLevel && !isMeasureUnit(unit) && quantity < 1) {
    return quantity <= pantryLevelLow
        ? appL10n.panLevelLow
        : appL10n.panLevelHalf;
  }
  if (packSize != null && packSize > 0 && isMeasureUnit(unit)) {
    final packs = quantity / packSize;
    if ((packs - packs.round()).abs() < 1e-3 && packs.round() > 1) {
      return shoppingQtyLabel(quantity, unit, packSize: packSize);
    }
  }
  return shoppingQtyLabel(quantity, unit);
}
