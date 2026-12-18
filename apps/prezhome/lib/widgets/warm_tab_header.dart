import 'package:flutter/material.dart';

import '../global_search_screen.dart';
import '../l10n/l10n.dart';
import '../theme/app_section.dart';
import '../theme/app_theme.dart';

/// Cabecera de pestaña del estilo «Cocina cálida»: título grande en serif sobre
/// crema cálida y la lupa del buscador global cuando procede, igual que en Hoy.
/// En el estilo clásico solo se pinta [bottom].
class WarmTabHeader extends StatelessWidget {
  const WarmTabHeader({
    super.key,
    required this.title,
    this.bottom,
    this.icon,
    this.showSearch = true,
    this.trailing,
  });

  final String title;

  /// Selector de subpestañas que va dentro de la franja.
  final Widget? bottom;

  /// Conservado por compatibilidad con los callers; la cabecera cálida usa
  /// tipografía limpia sin caja de color para evitar saltos entre pestañas.
  final IconData? icon;

  /// Permite ocultar la lupa global en pantallas que ya tienen su propio
  /// buscador visible (p. ej. Recetas y En casa).
  final bool showSearch;

  /// Acción opcional a la izquierda de la lupa.
  final Widget? trailing;

  static const _bottomPadding = EdgeInsets.fromLTRB(
    AppSpacing.lg,
    AppSpacing.xs,
    AppSpacing.lg,
    AppSpacing.sm,
  );

  @override
  Widget build(BuildContext context) {
    if (!AppColors.warm) {
      if (bottom == null) return const SizedBox.shrink();
      return SafeArea(
        bottom: false,
        child: Padding(padding: _bottomPadding, child: bottom),
      );
    }
    final sec = SectionScope.colorsOf(context);
    return ColoredBox(
      color: AppColors.cream,
      child: SafeArea(
        bottom: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.lg,
                bottom == null ? AppSpacing.sm : AppSpacing.xs,
              ),
              child: Row(
                children: [
                  if (sec != null) ...[
                    // Punto con el color de la sección: dice dónde estás
                    // sin teñir la pantalla.
                    Container(
                      width: 9,
                      height: 9,
                      decoration: BoxDecoration(
                        color: sec.color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 10),
                  ],
                  Expanded(
                    child: Semantics(
                      header: true,
                      child: Text(
                        title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.display.copyWith(
                          height: 1.1,
                          color: AppColors.ink,
                        ),
                      ),
                    ),
                  ),
                  if (trailing != null) ...[
                    trailing!,
                    if (showSearch) const SizedBox(width: AppSpacing.xs),
                  ],
                  if (showSearch)
                    Tooltip(
                      message: context.l.gsTitle,
                      child: Material(
                        color: AppColors.card,
                        shape: CircleBorder(
                          side: BorderSide(color: AppColors.cardEdge),
                        ),
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: () => Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (_) => const GlobalSearchScreen(),
                            ),
                          ),
                          child: SizedBox(
                            width: 44,
                            height: 44,
                            child: Icon(
                              Icons.search_rounded,
                              color: AppColors.ink,
                            ),
                          ),
                        ),
                      ),
                    )
                  else
                    // Mismo alto sin la lupa: la cabecera no salta al cambiar
                    // de Plan a Recetas o de Lista a En casa.
                    const SizedBox(height: 44),
                ],
              ),
            ),
            if (bottom != null) Padding(padding: _bottomPadding, child: bottom),
          ],
        ),
      ),
    );
  }
}
