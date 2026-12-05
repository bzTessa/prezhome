/// Lógica PURA de "¿qué cocino con lo que tengo?" y del súper principal del
/// hogar. Sin Flutter ni red, para poder testearla.
library;

import '../models/inventory_item.dart';
import '../widgets/food_category_icon.dart';
import 'money.dart';

/// Nombres de la despensa que se mandan a la IA para proponer recetas.
///
/// - Solo comida (no productos de hogar/limpieza) y con cantidad > 0.
/// - Primero lo que caduca antes (para aprovecharlo); lo que no tiene fecha
///   va después, en el orden en que llegó.
/// - Sin duplicados (ignorando mayúsculas y acentos) y como mucho [max].
List<String> pantryNamesForIdeas(List<InventoryItem> items, {int max = 40}) {
  final food = items
      .where((i) => i.itemType != 'hogar' && i.quantity > 0)
      .toList();
  final indexed = food.asMap().entries.toList()
    ..sort((a, b) {
      final ea = a.value.expirationDate;
      final eb = b.value.expirationDate;
      if (ea != null && eb != null) {
        final c = ea.compareTo(eb);
        if (c != 0) return c;
      } else if (ea != null) {
        return -1;
      } else if (eb != null) {
        return 1;
      }
      return a.key.compareTo(b.key);
    });

  final seen = <String>{};
  final names = <String>[];
  for (final e in indexed) {
    final name = e.value.name.trim();
    final key = CategoryIcons.normalize(name);
    if (name.isEmpty || !seen.add(key)) continue;
    names.add(name);
    if (names.length >= max) break;
  }
  return names;
}

/// Básicos que se suponen en cualquier cocina: no cuentan como "te falta".
const Set<String> _pantryBasics = {
  'sal',
  'agua',
  'aceite',
  'aceite de oliva',
  'pimienta',
  'pimienta negra',
  'azucar',
  'vinagre',
};

/// Separa los ingredientes de una idea en los que ya hay en casa y los que
/// faltan (ver [pantryNameMatches]). Los básicos (sal, aceite, agua…) cuentan
/// como que se tienen si están en la despensa y, si no, no salen en ninguna
/// de las dos listas: se dan por supuestos.
({List<String> have, List<String> missing}) splitByPantry(
  List<String> ingredients,
  List<String> pantry,
) {
  final have = <String>[];
  final missing = <String>[];
  for (final raw in ingredients) {
    final name = raw.trim();
    if (name.isEmpty) continue;
    if (pantry.any((p) => pantryNameMatches(name, p))) {
      have.add(name);
    } else if (!isPantryBasic(name)) {
      missing.add(name);
    }
  }
  return (have: have, missing: missing);
}

/// Sal, aceite, agua…: se suponen en cualquier cocina.
bool isPantryBasic(String name) => _pantryBasics.contains(
  CategoryIcons.normalize(name.replaceAll(RegExp(r'\(.*?\)'), '').trim()),
);

/// ¿El ingrediente [ingredient] es el producto [pantryName]? Todas las
/// palabras del nombre más corto tienen que estar en el otro ("pollo" ↔
/// "pechuga de pollo", "ajo" ↔ "diente de ajo"), así "aceite de oliva" no
/// casa con "aceitunas de oliva".
bool pantryNameMatches(String ingredient, String pantryName) {
  final a = _significantWords(ingredient);
  final b = _significantWords(pantryName);
  if (a.isEmpty || b.isEmpty) return false;
  return a.length <= b.length ? b.containsAll(a) : a.containsAll(b);
}

/// Palabras que describen el producto sin cambiarlo: "Huevos camperos" son
/// huevos y "Leche semidesnatada" es leche para la compra de una receta.
const Set<String> _sameProductDescriptors = {
  'entera',
  'entero',
  'semidesnatada',
  'semidesnatado',
  'desnatada',
  'desnatado',
  'grande',
  'mediano',
  'mediana',
  'pequeno',
  'pequena',
  'campero',
  'campera',
  'ecologico',
  'ecologica',
  'eco',
  'bio',
  'maduro',
  'madura',
};

/// Clave de producto: sus palabras en singular, sin conectores ni
/// descripciones ("Huevos camperos" y "huevo" dan "huevo"). Sirve para
/// juntar y comparar productos sin confundir "Tomate" con "Tomate frito".
String productKey(String name) {
  final words = _significantWords(name)..removeAll(_sameProductDescriptors);
  if (words.isEmpty) return CategoryIcons.normalize(name.trim());
  return (words.toList()..sort()).join(' ');
}

/// ¿[a] y [b] son el mismo producto ("Huevo" y "Huevos camperos" sí;
/// "Tomate" y "Tomate frito" no)? Más estricto que [pantryNameMatches].
bool sameProduct(String a, String b) => productKey(a) == productKey(b);

/// ¿[a] y [b] tienen las mismas palabras salvo singular/plural ("Huevo" y
/// "huevos" sí; "Leche entera" y "Leche" no)?
bool sameWords(String a, String b) {
  final wa = _significantWords(a), wb = _significantWords(b);
  if (wa.isEmpty || wb.isEmpty) {
    return CategoryIcons.normalize(a.trim()) ==
        CategoryIcons.normalize(b.trim());
  }
  return wa.length == wb.length && wa.containsAll(wb);
}

/// Palabras que identifican el alimento, en singular aproximado
/// ("tomates" → "tomate"), sin conectores ni medidas.
Set<String> _significantWords(String name) {
  const stop = {
    'de',
    'del',
    'la',
    'el',
    'los',
    'las',
    'y',
    'con',
    'en',
    'al',
    'a',
    'fresco',
    'fresca',
    'frescos',
    'frescas',
    'natural',
    'cocido',
    'cocidos',
    'cocida',
    'cocidas',
    'picado',
    'picada',
    'entero',
    'entera',
    'gusto',
  };
  return CategoryIcons.normalize(name)
      .split(RegExp(r'[^a-z0-9]+'))
      .where((w) => w.length > 2 && !stop.contains(w))
      .map(_singular)
      .toSet();
}

String _singular(String w) {
  if (w.endsWith('es') && w.length > 4) {
    final base = w.substring(0, w.length - 2);
    // "tomates" -> "tomate" (vocal antes de -s), "melones" -> "melon".
    if (base.endsWith('t') || base.endsWith('d')) return '${base}e';
    return base;
  }
  if (w.endsWith('s') && w.length > 3) return w.substring(0, w.length - 1);
  return w;
}

/// Lista de súper del hogar con [key] como principal (primero), sin
/// duplicados. Los demás conservan su orden. [key] vacío no cambia nada.
List<String> withPrimarySupermarket(List<String> current, String key) {
  final k = key.trim();
  if (k.isEmpty) return List.of(current);
  return [k, ...current.where((s) => s != k)];
}

/// Importe en la moneda del hogar ("1,80 €" en España).
String formatEuros(double value) => money(value);
