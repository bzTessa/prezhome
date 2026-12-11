import 'package:flutter/material.dart';

import 'app_theme.dart';

/// Las cuatro pestañas de la app. Todas comparten la paleta cálida editorial
/// para evitar saltos de color entre secciones manteniendo la misma API.
enum AppSection { hoy, comida, compra, casa }

/// Colores de una sección, unificados en la paleta cálida editorial (contraste
/// AA en claro y en oscuro):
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
    return d
        ? SectionColors._(
            AppColors.terracotta,
            AppColors.iconTile,
            AppColors.ink,
            AppColors.onTerracotta,
            AppColors.ink,
            AppColors.cream,
          )
        : SectionColors._(
            AppColors.ink,
            AppColors.iconTile,
            AppColors.ink,
            AppColors.cream,
            AppColors.cream,
            AppColors.ink,
          );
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

  /// Pestaña con su sección y los botones principales en su color.
  static Widget wrap(
    BuildContext context, {
    required AppSection section,
    required Widget child,
  }) {
    final c = SectionColors.of(section);
    final theme = Theme.of(context);
    final buttonStyle = ButtonStyle(
      backgroundColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.disabled) ? null : c.color,
      ),
      foregroundColor: WidgetStateProperty.resolveWith(
        (s) => s.contains(WidgetState.disabled) ? null : c.onColor,
      ),
    );
    return SectionScope(
      section: section,
      child: Theme(
        data: theme.copyWith(
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: buttonStyle.merge(theme.elevatedButtonTheme.style),
          ),
          filledButtonTheme: FilledButtonThemeData(
            style: buttonStyle.merge(theme.filledButtonTheme.style),
          ),
          progressIndicatorTheme: theme.progressIndicatorTheme.copyWith(
            color: AppColors.terracotta,
          ),
        ),
        child: child,
      ),
    );
  }

  @override
  bool updateShouldNotify(SectionScope old) => old.section != section;
}
