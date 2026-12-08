import 'package:flutter/material.dart';

import 'app_theme.dart';

/// Las cuatro pestañas de la app. Cada una tiene su color, y ese color
/// significa siempre lo mismo: una fila azul de Hoy lleva a Compra, una
/// verde a Comida (propuesta A, elegida por Tessa el 2026-12-08).
enum AppSection { hoy, comida, compra, casa }

/// Colores de una sección, con contraste AA en claro y en oscuro:
/// [color] para rellenos e iconos, [text] para letra sobre la tarjeta o el
/// [tint], [onColor] para letra encima de [color], y [navFill] para la
/// pastilla de la barra de abajo (que en claro es oscura).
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

  static const _ink = Color(0xFF1F1812);
  static const _darkBg = Color(0xFF181512);

  static SectionColors of(AppSection s) {
    final d = AppColors.dark;
    return switch (s) {
      AppSection.hoy =>
        d
            ? const SectionColors._(
                Color(0xFFF08A63),
                Color(0xFF3D2620),
                Color(0xFFF08A63),
                _darkBg,
                Color(0xFFF08A63),
                _darkBg,
              )
            : const SectionColors._(
                Color(0xFFB8431F),
                Color(0xFFFBE3D6),
                Color(0xFFA23C1A),
                Color(0xFFFFFFFF),
                Color(0xFFF2A07F),
                _ink,
              ),
      AppSection.comida =>
        d
            ? const SectionColors._(
                Color(0xFF7FC08E),
                Color(0xFF26352A),
                Color(0xFF7FC08E),
                _darkBg,
                Color(0xFF7FC08E),
                _darkBg,
              )
            : const SectionColors._(
                Color(0xFF2F6B3F),
                Color(0xFFDDEEDD),
                Color(0xFF2F6B3F),
                Color(0xFFFFFFFF),
                Color(0xFF8FD19E),
                _ink,
              ),
      AppSection.compra =>
        d
            ? const SectionColors._(
                Color(0xFF7DB6DE),
                Color(0xFF1F3140),
                Color(0xFF7DB6DE),
                _darkBg,
                Color(0xFF7DB6DE),
                _darkBg,
              )
            : const SectionColors._(
                Color(0xFF24618A),
                Color(0xFFDCEAF4),
                Color(0xFF24618A),
                Color(0xFFFFFFFF),
                Color(0xFF8CC3EA),
                _ink,
              ),
      AppSection.casa =>
        d
            ? const SectionColors._(
                Color(0xFFC4A0DE),
                Color(0xFF33283D),
                Color(0xFFC4A0DE),
                _darkBg,
                Color(0xFFC4A0DE),
                _darkBg,
              )
            : const SectionColors._(
                Color(0xFF6B3F86),
                Color(0xFFECE2F3),
                Color(0xFF6B3F86),
                Color(0xFFFFFFFF),
                Color(0xFFCFAEEA),
                _ink,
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
