import 'package:flutter/widgets.dart';

/// Escala de radios de borde de PrezHome.
///
/// Única fuente de verdad para los `borderRadius`: 8 piezas pequeñas, 12
/// botones y campos, y 20 paneles y hojas, más "pill" para lo redondo.
///
/// Usa `BorderRadius.circular(AppRadius.lg)` o directamente los helpers
/// `AppRadius.lgRadius`.
class AppRadius {
  const AppRadius._();

  /// 8 — fotos pequeñas, etiquetas y la opción elegida de un selector.
  static const double sm = 8;

  /// 12 — botones, chips y campos de texto.
  static const double md = 12;

  /// 20 — paneles, fotos grandes y hojas.
  static const double lg = 20;

  /// 999 — pastilla totalmente redondeada (chips tipo "pill", avatares).
  static const double pill = 999;

  // --- Helpers de conveniencia ----------------------------------------------

  static const BorderRadius smRadius = BorderRadius.all(Radius.circular(sm));
  static const BorderRadius mdRadius = BorderRadius.all(Radius.circular(md));
  static const BorderRadius lgRadius = BorderRadius.all(Radius.circular(lg));
  static const BorderRadius pillRadius = BorderRadius.all(
    Radius.circular(pill),
  );
}
