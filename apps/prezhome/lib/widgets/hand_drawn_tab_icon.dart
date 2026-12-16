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
        // Hoy: un sol a pulso con sus rayos.
        final disc = Path()
          ..moveTo(12.1, 7.4)
          ..cubicTo(14.8, 7.3, 16.7, 9.4, 16.6, 12.1)
          ..cubicTo(16.5, 14.8, 14.6, 16.7, 11.9, 16.6)
          ..cubicTo(9.3, 16.5, 7.4, 14.6, 7.4, 12.0)
          ..cubicTo(7.4, 9.4, 9.4, 7.5, 11.8, 7.4);
        final rays = Path();
        const pairs = [
          (Offset(12, 2.6), Offset(12.1, 4.9)),
          (Offset(12, 19.1), Offset(11.9, 21.4)),
          (Offset(2.6, 12), Offset(4.9, 11.9)),
          (Offset(19.1, 12.1), Offset(21.4, 12)),
          (Offset(5.3, 5.3), Offset(6.9, 6.9)),
          (Offset(17.1, 17.1), Offset(18.7, 18.7)),
          (Offset(18.7, 5.3), Offset(17.1, 6.9)),
          (Offset(6.9, 17.1), Offset(5.3, 18.7)),
        ];
        for (final (a, b) in pairs) {
          rays.addPath(poly([a, b], bend: 0.15), Offset.zero);
        }
        final fill = Path()
          ..addOval(Rect.fromCircle(center: const Offset(12, 12), radius: 4.6));
        return (strokes: [disc, rays], fill: fill);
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
        // Casa: la casita con chimenea.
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
