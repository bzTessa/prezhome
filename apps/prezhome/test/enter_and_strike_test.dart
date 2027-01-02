import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/widgets/animations/staggered_entrance.dart';
import 'package:prezhome/widgets/panel.dart';

Widget _app(Widget child, {bool still = false}) => MaterialApp(
  home: MediaQuery(
    data: MediaQueryData(disableAnimations: still),
    child: Scaffold(body: child),
  ),
);

double _opacity(WidgetTester t, String text) {
  final f = find.ancestor(of: find.text(text), matching: find.byType(Opacity));
  return f.evaluate().isEmpty ? 1 : t.widget<Opacity>(f.first).opacity;
}

bool _struck(WidgetTester t, String text) => t
    .widgetList<CustomPaint>(
      find.descendant(
        of: find.byType(Strike),
        matching: find.byType(CustomPaint),
      ),
    )
    .any((p) => p.foregroundPainter != null);

void main() {
  Widget list(int n) => EnterScope(
    child: Panel(children: [for (var i = 0; i < n; i++) Text('fila $i')]),
  );

  testWidgets('las filas entran una tras otra al llegar los datos', (t) async {
    await t.pumpWidget(_app(list(4)));
    await t.pump(const Duration(milliseconds: 60));
    expect(_opacity(t, 'fila 0'), greaterThan(_opacity(t, 'fila 3')));
    await t.pumpAndSettle();
    expect(_opacity(t, 'fila 3'), 1);
  });

  testWidgets('una fila añadida después sale ya en su sitio', (t) async {
    await t.pumpWidget(_app(list(2)));
    await t.pumpAndSettle();
    await t.pumpWidget(_app(list(3)));
    expect(_opacity(t, 'fila 2'), 1);
  });

  testWidgets('con reducir movimiento las filas no se animan', (t) async {
    await t.pumpWidget(_app(list(4), still: true));
    expect(_opacity(t, 'fila 3'), 1);
  });

  testWidgets('la raya se dibuja al marcar y se recoge al desmarcar', (
    t,
  ) async {
    Widget row(bool done, {bool still = false}) =>
        _app(StruckText('Limones', done: done), still: still);
    await t.pumpWidget(row(false));
    expect(_struck(t, 'Limones'), isFalse);
    await t.pumpWidget(row(true));
    expect(_struck(t, 'Limones'), isFalse);
    await t.pump(const Duration(milliseconds: 100));
    expect(_struck(t, 'Limones'), isTrue);
    expect(t.hasRunningAnimations, isTrue);
    await t.pumpAndSettle();
    await t.pumpWidget(row(false));
    await t.pumpAndSettle();
    expect(_struck(t, 'Limones'), isFalse);
  });

  testWidgets('lo que ya estaba hecho sale tachado desde el principio', (
    t,
  ) async {
    await t.pumpWidget(_app(const StruckText('Pan', done: true)));
    expect(_struck(t, 'Pan'), isTrue);
  });
}
