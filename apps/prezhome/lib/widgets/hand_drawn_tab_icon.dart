import 'package:flutter/material.dart';

/// Pestañas de la barra de abajo.
enum HandDrawnTab { inicio, comidas, compra, tareas }

/// Icono de pestaña dibujado a mano, con el mismo trazo de rotulador que las
/// ilustraciones de la app: líneas un poco irregulares y puntas redondas.
/// Activo, lleva un relleno suave del mismo color detrás del trazo.
class HandDrawnTabIcon extends StatelessWidget {
  const HandDrawnTabIcon({
    super.key,
    required this.tab,
    required this.color,
    this.size = 24,
    this.selected = false,
  });

  final HandDrawnTab tab;
  final Color color;
  final double size;
  final bool selected;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: size,
    child: CustomPaint(
      painter: HandDrawnTabPainter(tab: tab, color: color, selected: selected),
    ),
  );
}

class HandDrawnTabPainter extends CustomPainter {
  HandDrawnTabPainter({
    required this.tab,
    required this.color,
    required this.selected,
  });

  final HandDrawnTab tab;
  final Color color;
  final bool selected;

  /// Línea con una leve curva, como hecha a pulso. [bend] desplaza el punto
  /// medio en perpendicular (en unidades de la cuadrícula de 24).
  static void wobble(Path p, Offset a, Offset b, {double bend = 0.35}) {
    final mid = Offset.lerp(a, b, 0.5)!;
    final d = b - a;
    final len = d.distance;
    if (len == 0) return;
    final n = Offset(-d.dy / len, d.dx / len) * bend;
    p.quadraticBezierTo(mid.dx + n.dx, mid.dy + n.dy, b.dx, b.dy);
  }

  static Path poly(List<Offset> pts, {bool close = false, double bend = 0.35}) {
    final p = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (var i = 1; i < pts.length; i++) {
      wobble(p, pts[i - 1], pts[i], bend: i.isEven ? bend : -bend);
    }
    if (close) wobble(p, pts.last, pts.first, bend: bend);
    return p;
  }

  /// Trazos y relleno (solo activo) de cada icono, en 24 × 24.
  static ({List<Path> strokes, Path? fill}) shape(HandDrawnTab tab) {
    switch (tab) {
      case HandDrawnTab.inicio:
        final body = poly(const [
          Offset(5, 11),
          Offset(5.2, 20),
          Offset(18.9, 20.2),
          Offset(19, 11),
        ]);
        final roof = poly(const [
          Offset(3, 12),
          Offset(12, 3.6),
          Offset(21, 12),
        ], bend: 0.5);
        final chimney = poly(const [
          Offset(16, 6.4),
          Offset(16.1, 3.8),
          Offset(18.2, 3.9),
          Offset(18.1, 8.4),
        ]);
        final door = poly(const [
          Offset(10.2, 20),
          Offset(10.1, 15),
          Offset(13.9, 15.1),
          Offset(13.8, 20),
        ]);
        final fill = poly(const [
          Offset(5, 11.5),
          Offset(12, 5),
          Offset(19, 11.5),
          Offset(19, 20),
          Offset(5, 20),
        ], close: true);
        return (strokes: [body, roof, chimney, door], fill: fill);
      case HandDrawnTab.comidas:
        // Tenedor a la izquierda y cuchara a la derecha.
        final fork = Path()
          ..addPath(poly(const [Offset(7, 3), Offset(7.2, 21)]), Offset.zero)
          ..addPath(
            poly(const [Offset(4.4, 3.2), Offset(4.5, 8.5)]),
            Offset.zero,
          )
          ..addPath(
            poly(const [Offset(9.6, 3.2), Offset(9.5, 8.5)]),
            Offset.zero,
          );
        final forkBase = Path()
          ..moveTo(4.5, 8.5)
          ..quadraticBezierTo(4.8, 11.2, 7.1, 11.3)
          ..quadraticBezierTo(9.4, 11.1, 9.5, 8.5);
        final bowl = Path()
          ..addOval(
            Rect.fromCenter(
              center: const Offset(16.6, 7.4),
              width: 5.6,
              height: 8.4,
            ),
          );
        final handle = poly(const [Offset(16.6, 11.6), Offset(16.8, 21)]);
        return (strokes: [fork, forkBase, bowl, handle], fill: bowl);
      case HandDrawnTab.compra:
        final basket = poly(const [
          Offset(3.8, 9.6),
          Offset(20.2, 9.4),
          Offset(18.2, 19.6),
          Offset(6, 19.8),
        ], close: true);
        final handle = Path()
          ..moveTo(7.4, 9.4)
          ..quadraticBezierTo(8.4, 3.4, 12, 3.5)
          ..quadraticBezierTo(15.7, 3.6, 16.6, 9.4);
        final ribs = Path()
          ..addPath(
            poly(const [Offset(9.6, 12.4), Offset(10, 17)]),
            Offset.zero,
          )
          ..addPath(
            poly(const [Offset(14.4, 12.4), Offset(14, 17)]),
            Offset.zero,
          );
        return (strokes: [basket, handle, ribs], fill: basket);
      case HandDrawnTab.tareas:
        // Círculo que no acaba de cerrar, como hecho de un solo trazo.
        final ring = Path()
          ..moveTo(19.6, 8.2)
          ..cubicTo(21.6, 13.2, 18.6, 20.4, 12, 20.6)
          ..cubicTo(5.6, 20.8, 3.2, 15.4, 3.5, 11.6)
          ..cubicTo(3.9, 6.6, 8.2, 3.3, 12.2, 3.4)
          ..cubicTo(14.8, 3.5, 16.6, 4.4, 17.8, 5.6);
        final check = poly(const [
          Offset(8, 12.2),
          Offset(11, 15.4),
          Offset(20.4, 4.8),
        ], bend: 0.3);
        final fill = Path()
          ..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 8.4));
        return (strokes: [ring, check], fill: fill);
    }
  }

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 24, size.height / 24);
    final s = shape(tab);
    if (selected && s.fill != null) {
      canvas.drawPath(s.fill!, Paint()..color = color.withValues(alpha: 0.2));
    }
    final pen = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = selected ? 2.1 : 1.8
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    for (final p in s.strokes) {
      canvas.drawPath(p, pen);
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(HandDrawnTabPainter old) =>
      old.tab != tab || old.color != color || old.selected != selected;
}
