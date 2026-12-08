import 'package:flutter/material.dart';

import '../global_search_screen.dart';
import '../l10n/l10n.dart';
import '../theme/app_section.dart';
import '../theme/app_theme.dart';

/// Cabecera de pestaña del estilo «Cocina cálida»: título grande en serif y
/// la lupa del buscador global, como en Hoy. Dentro de una sección
/// ([SectionScope]) va sobre una franja del color de la sección, con su
/// icono, y recoge el selector de debajo ([bottom]) en la misma franja.
/// En el estilo clásico solo se pinta [bottom].
class WarmTabHeader extends StatelessWidget {
  const WarmTabHeader({super.key, required this.title, this.bottom, this.icon});

  final String title;

  /// Selector de subpestañas que va dentro de la franja.
  final Widget? bottom;

  /// Icono de la sección junto al título.
  final IconData? icon;

  static const _bottomPadding = EdgeInsets.fromLTRB(
    AppSpacing.lg,
    AppSpacing.sm,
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
      color: sec?.tint ?? AppColors.cream,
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
                bottom == null ? AppSpacing.md : AppSpacing.xs,
              ),
              child: Row(
                children: [
                  if (sec != null && icon != null) ...[
                    ExcludeSemantics(
                      child: Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: sec.color,
                          borderRadius: BorderRadius.circular(11),
                        ),
                        child: Icon(icon, size: 21, color: sec.onColor),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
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
                          color: sec?.text,
                        ),
                      ),
                    ),
                  ),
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
                          width: 46,
                          height: 46,
                          child: Icon(
                            Icons.search_rounded,
                            color: AppColors.ink,
                          ),
                        ),
                      ),
                    ),
                  ),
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
