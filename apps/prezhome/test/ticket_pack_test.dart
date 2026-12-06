import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/services/fun_stats.dart';
import 'package:prezhome/utils/ticket_pack.dart';

void main() {
  test('tamaño del envase: misma clave para la misma medida', () {
    expect(ticketPackKey('500 g'), '500g');
    expect(ticketPackKey('0,5 kg'), '500g');
    expect(ticketPackKey('1,5 L'), '1500ml');
    expect(ticketPackKey('pack de 6'), isNull);
    expect(ticketPackLabel('1500 ml'), '1,5 L');
    expect(ticketPackLabel('250gr'), '250 g');
    expect(guessTicketPack('LECHE ENTERA 1,5L', 'Leche entera'), '1,5 L');
    expect(guessTicketPack('ENSALADILLA RUSA', 'Ensaladilla rusa'), isNull);
  });

  Map<String, dynamic> line(String date, double price, [String? pack]) => {
    'ticket_id': 't',
    'name': 'Ensaladilla rusa',
    'quantity': 1,
    'unit_price': price,
    'pack_size': pack,
    'tickets': {'purchased_at': date, 'merchant': 'Mercadona'},
  };

  FunStats stats(List<Map<String, Object?>> items) => FunStats.fromRows(
    now: DateTime(2026, 12, 6),
    tickets: const [
      {'id': 't', 'merchant': 'Mercadona', 'purchased_at': '2026-11-01'},
    ],
    ticketItems: items,
  );

  test('pequeña y grande sin tamaño no cuentan como subida', () {
    final s = stats([line('2026-09-01', 1.6), line('2026-11-20', 3.0)]);
    expect(s.priceUps, isEmpty);
  });

  test('con el tamaño apuntado cada formato va por su lado', () {
    final s = stats([
      line('2026-09-01', 1.6, '250 g'),
      line('2026-11-20', 3.0, '500 g'),
      line('2026-11-25', 1.7, '250 g'),
    ]);
    expect(s.priceUps.single.name, 'Ensaladilla rusa (250 g)');
    expect(s.priceUps.single.pct, closeTo(6.25, 0.01));
  });
}
