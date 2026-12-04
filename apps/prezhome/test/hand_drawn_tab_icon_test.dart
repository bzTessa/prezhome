import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/widgets/hand_drawn_tab_icon.dart';

void main() {
  test('cada pestaña tiene trazos y relleno dentro de la cuadrícula de 24', () {
    for (final t in HandDrawnTab.values) {
      final s = HandDrawnTabPainter.shape(t);
      expect(s.strokes, isNotEmpty, reason: t.name);
      expect(s.fill, isNotNull, reason: t.name);
      for (final p in [...s.strokes, s.fill!]) {
        final b = p.getBounds();
        expect(b.left >= 0 && b.top >= 0, isTrue, reason: t.name);
        expect(b.right <= 24 && b.bottom <= 24, isTrue, reason: t.name);
      }
    }
  });

  testWidgets('se pinta activo e inactivo sin errores', (tester) async {
    await tester.pumpWidget(
      Directionality(
        textDirection: TextDirection.ltr,
        child: Row(
          children: [
            for (final t in HandDrawnTab.values) ...[
              HandDrawnTabIcon(tab: t, color: Colors.black),
              HandDrawnTabIcon(tab: t, color: Colors.black, selected: true),
            ],
          ],
        ),
      ),
    );
    expect(find.byType(HandDrawnTabIcon), findsNWidgets(8));
    expect(tester.takeException(), isNull);
  });
}
