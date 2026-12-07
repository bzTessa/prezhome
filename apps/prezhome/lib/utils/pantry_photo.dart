/// Lo que ve la IA en una foto de la nevera, el congelador o la despensa,
/// convertido en filas para revisar antes de guardar. Lógica PURA.
library;

import 'pantry_ideas.dart';

/// Producto visto en la foto: nombre genérico y cuántos se ven.
typedef PantryPhotoItem = ({String name, double quantity});

/// Zona de la despensa donde está hecha la foto ('Nevera', 'Congelador',
/// 'Despensa'), o null si la IA no lo sabe y cada producto va a la suya.
String? pantryPhotoPlace(Object? place) {
  final p = (place ?? '').toString().toLowerCase().trim();
  if (p.contains('congel')) return 'Congelador';
  if (p.contains('nevera') || p.contains('frigo') || p.contains('fridge')) {
    return 'Nevera';
  }
  if (p.contains('despensa') || p.contains('pantry')) return 'Despensa';
  return null;
}

/// Productos de la respuesta, sin nombres vacíos y juntando los repetidos
/// ("Yogur natural" dos veces = 2 yogures). Cantidad mínima 1.
List<PantryPhotoItem> pantryPhotoItems(Object? raw) {
  final out = <PantryPhotoItem>[];
  if (raw is! List) return out;
  for (final r in raw) {
    if (r is! Map) continue;
    final name = (r['name'] ?? '').toString().trim();
    if (name.isEmpty) continue;
    final q = r['quantity'];
    final n = q is num ? q.toDouble() : double.tryParse('$q') ?? 1;
    final qty = n >= 1 ? n.roundToDouble() : 1.0;
    final i = out.indexWhere((e) => sameWords(e.name, name));
    if (i >= 0) {
      out[i] = (name: out[i].name, quantity: out[i].quantity + qty);
    } else {
      out.add((name: name, quantity: qty));
    }
  }
  return out;
}

/// ¿Hay ya algo con este nombre en casa? Entonces la fila sale desmarcada:
/// la foto enseña lo que hay, no lo que se acaba de comprar.
bool alreadyInPantry(String name, Iterable<String> pantryNames) =>
    pantryNames.any((n) => sameProduct(n, name));
