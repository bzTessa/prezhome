import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_theme.dart';

/// Escala tipográfica SEMÁNTICA de PrezHome: una sola escala
/// (13, 15, 17, 22, 28 y 44 para las cifras grandes).
///
/// Títulos apretados (tracking negativo, alto de línea 1.15) y cuerpo con aire
/// (1.45).
///
/// Estos estilos sustituyen los `TextStyle` inline repartidos por las
/// pantallas (tamaños sueltos 10.5 / 11 / 13 / 14 / 15 / 22 / 24 y
/// `Colors.grey[...]` crudos). Usan siempre colores de marca:
/// [AppColors.ink] para texto principal y [AppColors.inkMuted] para texto
/// secundario / de apoyo.
///
/// La jerarquía de pesos es REAL (no todo en negrita): los títulos pesan
/// más, el cuerpo es regular y las etiquetas apoyan con peso medio.
///
/// Uso: `Text('Hola', style: AppTextStyles.title)`.
/// Las dos familias de letra según el estilo ([AppColors.warm]): Bricolage
/// Grotesque + Figtree en "Cocina cálida"; Fraunces + Plus Jakarta Sans en el
/// clásico.
class AppFonts {
  const AppFonts._();

  /// Familias declaradas en pubspec.yaml con todos sus grosores, para que un
  /// `TextStyle(fontWeight: ...)` suelto use la negrita de verdad y no una
  /// engordada por el motor.
  static const figtree = 'Figtree';
  static const bricolage = 'Bricolage';

  static TextStyle _own(
    String family, {
    TextStyle? textStyle,
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? letterSpacing,
    double? height,
  }) => (textStyle ?? const TextStyle()).copyWith(
    fontFamily: family,
    color: color,
    fontSize: fontSize,
    fontWeight: fontWeight,
    letterSpacing: letterSpacing,
    height: height,
  );

  /// Títulos. Bricolage Grotesque en negrita; en el clásico, Fraunces w600.
  static TextStyle serif({
    TextStyle? textStyle,
    Color? color,
    double? fontSize,
    double? letterSpacing,
    double? height,
  }) => AppColors.warm
      ? _own(
          bricolage,
          textStyle: textStyle,
          color: color,
          fontSize: fontSize,
          fontWeight: FontWeight.w700,
          letterSpacing: letterSpacing,
          height: height,
        )
      : GoogleFonts.fraunces(
          textStyle: textStyle,
          color: color,
          fontSize: fontSize,
          fontWeight: FontWeight.w600,
          letterSpacing: letterSpacing,
          height: height,
        );

  /// Texto corrido, botones y etiquetas.
  static TextStyle sans({
    TextStyle? textStyle,
    Color? color,
    double? fontSize,
    FontWeight? fontWeight,
    double? letterSpacing,
    double? height,
  }) => AppColors.warm
      ? _own(
          figtree,
          textStyle: textStyle,
          color: color,
          fontSize: fontSize,
          fontWeight: fontWeight,
          letterSpacing: letterSpacing,
          height: height,
        )
      : GoogleFonts.plusJakartaSans(
          textStyle: textStyle,
          color: color,
          fontSize: fontSize,
          fontWeight: fontWeight,
          letterSpacing: letterSpacing,
          height: height,
        );
}

class AppTextStyles {
  const AppTextStyles._();

  /// ~28 / bold — números y titulares grandes (cabeceras de pantalla).
  static TextStyle get display => AppFonts.serif(
    fontSize: 28,
    color: AppColors.ink,
    letterSpacing: -0.3,
    height: 1.15,
  );

  /// ~22 / bold — cabeceras de sección / AppBar.
  static TextStyle get headline => AppFonts.serif(
    fontSize: 22,
    color: AppColors.ink,
    letterSpacing: -0.3,
    height: 1.15,
  );

  /// ~22 — título de hojas inferiores y diálogos: la misma serif que las
  /// cabeceras, para que una hoja se lea como parte de la pantalla.
  static TextStyle get sheetTitle => AppFonts.serif(
    fontSize: 22,
    color: AppColors.ink,
    letterSpacing: -0.2,
    height: 1.2,
  );

  /// ~17 / semibold — títulos de tarjeta.
  static TextStyle get title => AppFonts.sans(
    fontSize: 17,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
    letterSpacing: 0,
    height: 1.25,
  );

  /// ~15 / semibold — variante pequeña de título (subtítulos de tarjeta).
  static TextStyle get titleSmall => AppFonts.sans(
    fontSize: 15,
    fontWeight: FontWeight.w500,
    color: AppColors.ink,
    letterSpacing: 0,
    height: 1.25,
  );

  /// ~15 / regular — cuerpo de texto estándar.
  static TextStyle get body => AppFonts.sans(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: AppColors.ink,
    letterSpacing: 0,
    height: 1.45,
  );

  /// ~15 / semibold — cuerpo con énfasis (datos destacados en línea).
  static TextStyle get bodyStrong => AppFonts.sans(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: AppColors.ink,
    letterSpacing: 0,
    height: 1.45,
  );

  /// ~13 / medium — etiquetas, chips y textos pequeños.
  static TextStyle get label => AppFonts.sans(
    fontSize: 13,
    fontWeight: FontWeight.w500,
    color: AppColors.ink,
    letterSpacing: 0,
    height: 1.3,
  );

  /// ~13 / medium — etiqueta secundaria (texto de apoyo en gris de marca).
  static TextStyle get labelMuted => AppFonts.sans(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.inkMuted,
    letterSpacing: 0,
    height: 1.3,
  );

  /// ~15 / regular — cuerpo secundario en gris de marca (descripciones).
  static TextStyle get bodyMuted => AppFonts.sans(
    fontSize: 15,
    fontWeight: FontWeight.w400,
    color: AppColors.inkMuted,
    letterSpacing: 0,
    height: 1.45,
  );

  /// Cifras de ancho fijo (cantidades, precios, contadores): no bailan al
  /// cambiar de valor y se alinean en columna.
  static TextStyle numeric(TextStyle base) =>
      base.copyWith(fontFeatures: const [FontFeature.tabularFigures()]);
}
