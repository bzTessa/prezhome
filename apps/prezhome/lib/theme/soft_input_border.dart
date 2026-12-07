import 'package:flutter/material.dart';

/// Borde de campo relleno con esquinas redondas en el que la etiqueta flota
/// DENTRO de la caja (encima del texto) y no montada sobre el borde, como
/// pasa con [OutlineInputBorder]. Sin lado no dibuja nada; con lado (foco,
/// error) dibuja el contorno entero.
class SoftInputBorder extends InputBorder {
  const SoftInputBorder({
    super.borderSide = BorderSide.none,
    this.borderRadius = const BorderRadius.all(Radius.circular(12)),
  });

  final BorderRadius borderRadius;

  @override
  bool get isOutline => false;

  @override
  SoftInputBorder copyWith({
    BorderSide? borderSide,
    BorderRadius? borderRadius,
  }) => SoftInputBorder(
    borderSide: borderSide ?? this.borderSide,
    borderRadius: borderRadius ?? this.borderRadius,
  );

  @override
  EdgeInsetsGeometry get dimensions => EdgeInsets.all(borderSide.width);

  @override
  SoftInputBorder scale(double t) => SoftInputBorder(
    borderSide: borderSide.scale(t),
    borderRadius: borderRadius * t,
  );

  @override
  Path getInnerPath(Rect rect, {TextDirection? textDirection}) => Path()
    ..addRRect(
      borderRadius.toRRect(rect).deflate(borderSide.strokeInset.abs()),
    );

  @override
  Path getOuterPath(Rect rect, {TextDirection? textDirection}) =>
      Path()..addRRect(borderRadius.toRRect(rect));

  @override
  void paint(
    Canvas canvas,
    Rect rect, {
    double? gapStart,
    double gapExtent = 0.0,
    double gapPercentage = 0.0,
    TextDirection? textDirection,
  }) {
    if (borderSide.style == BorderStyle.none || borderSide.width == 0) return;
    canvas.drawRRect(
      borderRadius.toRRect(rect).deflate(borderSide.width / 2),
      borderSide.toPaint(),
    );
  }

  @override
  bool operator ==(Object other) =>
      other is SoftInputBorder &&
      other.borderSide == borderSide &&
      other.borderRadius == borderRadius;

  @override
  int get hashCode => Object.hash(borderSide, borderRadius);
}
