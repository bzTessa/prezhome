import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/services/cook_session.dart';

void main() {
  final end = DateTime(2026, 12, 24, 13, 30);
  CookSession session() => CookSession(
    page: 3,
    ready: {0, 2},
    used: {'1:0'},
    timers: [
      CookTimer(
        step: 2,
        slot: 0,
        id: 900001,
        end: end,
        total: const Duration(minutes: 40),
      ),
    ],
    startedAt: DateTime(2026, 12, 24, 12),
  );

  test('guarda y recupera por dónde se iba', () {
    final s = CookSession.parse(jsonEncode(session().toJson()))!;
    expect(s.page, 3);
    expect(s.ready, {0, 2});
    expect(s.used, {'1:0'});
    expect(s.timers.single.end, end);
    expect(s.timers.single.total, const Duration(minutes: 40));
  });

  test('lo de otro día o estropeado no cuenta', () {
    final raw = jsonEncode(session().toJson());
    final later = DateTime.now().add(const Duration(hours: 13));
    expect(CookSession.parse(raw, now: later), isNull);
    expect(CookSession.parse('{'), isNull);
  });

  test('cambiar las raciones no pierde la sesión', () {
    expect(
      CookSession.keyOf('Arroz', ['Añade 200 g de arroz']),
      CookSession.keyOf('Arroz', ['Añade 400 g de arroz']),
    );
    expect(
      CookSession.keyOf('Arroz', ['Añade el arroz']),
      isNot(CookSession.keyOf('Pasta', ['Añade el arroz'])),
    );
  });
}
