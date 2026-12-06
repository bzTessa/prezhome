import '../services/product_search_service.dart';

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
