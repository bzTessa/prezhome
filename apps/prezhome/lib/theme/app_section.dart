import 'package:flutter/material.dart';

import 'app_theme.dart';

/// Las cuatro pestañas de la app. Todas comparten la paleta cálida editorial
/// para evitar saltos de color entre secciones manteniendo la misma API.
enum AppSection { hoy, comida, compra, casa }

/// Colores de una sección, en paleta mediterránea curada sobre crema cálida
/// (contraste AA en claro y en oscuro):
/// [color] para rellenos de controles activos e iconos, [tint] para fondos
/// suaves de pastillas, [text] para letra sobre la tarjeta o [tint],
/// [onColor] para letra encima de [color], y [navFill]/[onNavFill] para la
/// pastilla activa de la barra inferior.
class SectionColors {
  const SectionColors._(
    this.color,
    this.tint,
    this.text,
    this.onColor,
    this.navFill,
    this.onNavFill,
  );

  final Color color;
  final Color tint;
  final Color text;
  final Color onColor;
  final Color navFill;
  final Color onNavFill;

  static SectionColors of(AppSection s) {
    final d = AppColors.dark;
    // Estilo cálido: un solo color de acción en toda la app. Las pestañas se
    // distinguen por su título, no por el tono.
    if (AppColors.warm) {
      return d
          ? const SectionColors._(
              Color(0xFFE07A52),
              Color(0xFF33211B),
              Color(0xFFF2A180),
              Color(0xFF1C1410),
              Color(0xFF33211B),
              Color(0xFFF2A180),
            )
          : const SectionColors._(
              Color(0xFFBF4A26),
              Color(0xFFF8EADF),
              Color(0xFFA8401F),
              Color(0xFFFFFFFF),
              Color(0xFFF8EADF),
              Color(0xFFBF4A26),
            );
    }
    return switch (s) {
      AppSection.hoy =>
        d
            ? const SectionColors._(
                Color(0xFFE07A52),
                Color(0xFF33211B),
                Color(0xFFF2A180),
                Color(0xFF1C1410),
                Color(0xFF33211B),
                Color(0xFFF2A180),
              )
            : const SectionColors._(
                Color(0xFFC4552D),
                Color(0xFFFAEDE6),
                Color(0xFF9E3D1B),
                Color(0xFFFFFDF9),
                Color(0xFFFAEDE6),
                Color(0xFF9E3D1B),
              ),
      AppSection.comida =>
        d
            ? const SectionColors._(
                Color(0xFF63A882),
                Color(0xFF1B2D23),
                Color(0xFF8AD0AA),
                Color(0xFF121D17),
                Color(0xFF1B2D23),
                Color(0xFF8AD0AA),
              )
            : const SectionColors._(
                Color(0xFF2F6E4E),
                Color(0xFFE8F3EC),
                Color(0xFF22543B),
                Color(0xFFFFFDF9),
                Color(0xFFE8F3EC),
                Color(0xFF22543B),
              ),
      AppSection.compra =>
        d
            ? const SectionColors._(
                Color(0xFF65A7C7),
                Color(0xFF192A33),
                Color(0xFF8CC6E2),
                Color(0xFF101B21),
                Color(0xFF192A33),
                Color(0xFF8CC6E2),
              )
            : const SectionColors._(
                Color(0xFF266482),
                Color(0xFFE6F1F6),
                Color(0xFF1C4D66),
                Color(0xFFFFFDF9),
                Color(0xFFE6F1F6),
                Color(0xFF1C4D66),
              ),
      AppSection.casa =>
        d
            ? const SectionColors._(
                Color(0xFFA589C2),
                Color(0xFF282030),
                Color(0xFFC3ACE0),
                Color(0xFF18131D),
                Color(0xFF282030),
                Color(0xFFC3ACE0),
              )
            : const SectionColors._(
                Color(0xFF6B4E84),
                Color(0xFFF1ECF6),
                Color(0xFF523A68),
                Color(0xFFFFFDF9),
                Color(0xFFF1ECF6),
                Color(0xFF523A68),
              ),
    };
  }
}

/// Dice a lo que cuelga de una pestaña en qué sección está, para que la
/// cabecera, el selector y los botones tomen su color.
class SectionScope extends InheritedWidget {
  const SectionScope({super.key, required this.section, required super.child});

  final AppSection section;

  static AppSection? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<SectionScope>()?.section;

  static SectionColors? colorsOf(BuildContext context) {
    final s = maybeOf(context);
    return s == null ? null : SectionColors.of(s);
  }

  /// Pestaña con su sección. El color de la sección solo marca dónde estás
  /// (cabecera, pestaña elegida, barra de abajo); los botones para actuar van
  /// siempre en tinta, igual en toda la app.
  static Widget wrap(
    BuildContext context, {
    required AppSection section,
    required Widget child,
  }) {
    final c = SectionColors.of(section);
    final theme = Theme.of(context);
    return SectionScope(
      section: section,
      child: Theme(
        data: theme.copyWith(
          progressIndicatorTheme: theme.progressIndicatorTheme.copyWith(
            color: c.color,
          ),
        ),
        child: child,
      ),
    );
  }

  @override
  bool updateShouldNotify(SectionScope old) => old.section != section;
}
