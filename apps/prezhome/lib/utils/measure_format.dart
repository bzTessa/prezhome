/// Utilidades para mostrar cantidades + unidades de ingredientes y compras
/// con una concordancia de singular/plural correcta en español.
///
/// La IA (y a veces la propia usuaria) escribe la unidad en singular aunque la
/// cantidad sea mayor que 1 (p.ej. "2 unidad Cebolla"). Estas funciones
/// normalizan ese texto para que se lea bien ("2 unidades Cebolla") sin tener
/// que fiarnos de lo que devuelva el modelo.
///
/// Reglas:
///   - Si [quantity] es null se devuelve solo la expresión de la unidad
///     ("al gusto", "a ojo", ...), ya que no hay número que mostrar.
///   - La cantidad se formatea sin decimales cuando es entera
///     (`toStringAsFixed(0)`), igual que hacían los getters `display`.
///   - La unidad solo se pluraliza cuando `quantity != 1` y es una unidad
///     contable conocida. Las unidades de peso/volumen ('g', 'kg', 'ml', 'l',
///     'litros') y las expresiones sueltas ('al gusto', 'a ojo') NUNCA se
///     pluralizan.
///   - Si la unidad no se reconoce (o ya viene en plural), se deja tal cual:
///     nunca inventamos un plural.
library;

import '../l10n/l10n.dart';

/// Mapa de unidades contables conocidas (clave normalizada -> plural).
const Map<String, String> _pluralByUnit = {
  'unidad': 'unidades',
  'cucharada': 'cucharadas',
  'cucharadita': 'cucharaditas',
  'pizca': 'pizcas',
  'diente': 'dientes',
  'loncha': 'lonchas',
  'rodaja': 'rodajas',
  'rebanada': 'rebanadas',
  'vaso': 'vasos',
  'taza': 'tazas',
  'lata': 'latas',
  'bote': 'botes',
  'bolsa': 'bolsas',
  'punado': 'puñados',
  'chorro': 'chorros',
  'filete': 'filetes',
  'lomo': 'lomos',
  'rama': 'ramas',
  'hoja': 'hojas',
  'trozo': 'trozos',
  'pieza': 'piezas',
  'muslo': 'muslos',
};

/// Unidades invariables: nunca se pluralizan (ya son abreviaturas de
/// peso/volumen o expresiones que no admiten número plural).
/// Unidades que se muestran en el idioma de la app (unitOne/unitMany del ARB).
/// En la base de datos siguen en español: la compra y la despensa las usan
/// como claves.
const Set<String> _translatedUnits = {
  'unidad',
  'cucharada',
  'cucharadita',
  'pizca',
  'diente',
  'loncha',
  'lata',
  'bote',
  'bolsa',
};

const Set<String> _invariableUnits = {
  'g',
  'kg',
  'ml',
  'l',
  'litros',
  'al gusto',
  'a ojo',
};

/// Normaliza una unidad para compararla: minúsculas, sin espacios sobrantes y
/// sin acentos (para que 'puñado' y 'punado' sean equivalentes).
String _normalizeUnit(String unit) {
  final lower = unit.trim().toLowerCase();
  const withAccents = 'áéíóúüñ';
  const withoutAccents = 'aeiouun';
  final buffer = StringBuffer();
  for (final rune in lower.runes) {
    final char = String.fromCharCode(rune);
    final idx = withAccents.indexOf(char);
    buffer.write(idx >= 0 ? withoutAccents[idx] : char);
  }
  return buffer.toString();
}

/// Devuelve la unidad concordada con [quantity].
///
/// Pluraliza solo las unidades contables conocidas cuando `quantity != 1`.
/// Deja intactas las unidades invariables ('g', 'ml', ...) y cualquier unidad
/// desconocida o ya en plural.
String pluralizeUnit(String unit, num quantity) {
  final trimmed = unit.trim();
  if (trimmed.isEmpty) return trimmed;
  final normalized = _normalizeUnit(trimmed);
  if (normalized == 'al gusto' || normalized == 'a ojo') {
    return appL10n.unitToTaste(normalized == 'a ojo' ? 'a_ojo' : 'al_gusto');
  }
  final key = _translatedUnits.contains(normalized)
      ? normalized
      : _pluralByUnit.entries
            .where(
              (e) => e.value == normalized && _translatedUnits.contains(e.key),
            )
            .firstOrNull
            ?.key;
  if (key != null) {
    return quantity == 1 ? appL10n.unitOne(key) : appL10n.unitMany(key);
  }
  if (_invariableUnits.contains(normalized)) return trimmed;
  if (quantity == 1) return trimmed;
  final plural = _pluralByUnit[normalized];
  if (plural == null) return trimmed; // desconocida o ya en plural: no tocar
  return plural;
}

/// Número de cocina para leer: "2", "½", "1½", "¼", "0,3". Sin puntos
/// decimales ingleses ("0.5 cdta").
String kitchenNumber(num n) {
  if (n % 1 == 0) return n.toStringAsFixed(0);
  final whole = n.floor();
  final frac = n - whole;
  for (final (at, glyph) in const [(0.25, '¼'), (0.5, '½'), (0.75, '¾')]) {
    if ((frac - at).abs() < 0.02) {
      return whole == 0 ? glyph : '$whole$glyph';
    }
  }
  final s = n.toStringAsFixed(1);
  return (s.endsWith('.0') ? s.substring(0, s.length - 2) : s).replaceAll(
    '.',
    ',',
  );
}

/// Formatea una cantidad + unidad para mostrarla al usuario.
///
/// Ejemplos:
///   - `formatQuantityUnit(2, 'unidad')`  -> "2 unidades"
///   - `formatQuantityUnit(1, 'unidad')`  -> "1 unidad"
///   - `formatQuantityUnit(200, 'g')`     -> "200 g"
///   - `formatQuantityUnit(null, 'al gusto')` -> "al gusto"
///   - `formatQuantityUnit(3, 'cucharadita')` -> "3 cucharaditas"
///
/// Devuelve una cadena vacía si no hay ni cantidad ni unidad que mostrar.
String formatQuantityUnit(num? quantity, String? unit) {
  final cleanUnit = unit?.trim() ?? '';

  // Sin cantidad: solo la expresión de la unidad ("al gusto", ...).
  if (quantity == null) {
    final n = _normalizeUnit(cleanUnit);
    return n == 'al gusto' || n == 'a ojo'
        ? pluralizeUnit(cleanUnit, 0)
        : cleanUnit;
  }

  final qty = kitchenNumber(quantity);

  if (cleanUnit.isEmpty) return qty;
  return '$qty ${pluralizeUnit(cleanUnit, quantity)}';
}
