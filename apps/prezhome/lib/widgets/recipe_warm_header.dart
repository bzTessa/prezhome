import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Ficha de receta en el estilo «Cocina cálida»: banda terracota con el
/// título en serif a la izquierda y el plato (la foto) en un círculo de loza
/// que asoma por la derecha.
class WarmRecipeHeader extends StatelessWidget {
  const WarmRecipeHeader({
    super.key,
    required this.title,
    required this.plate,
    this.overline,
    this.busy = false,
    this.footer,
  });

  /// Datos de un vistazo que montan sobre el borde inferior de la banda.
  final Widget? footer;

  /// Parte de crema bajo la banda donde se apoya [footer].
  static const double footerOverlap = 40;

  final String title;

  /// «CENA · PARA HOY»; null si no hay nada que decir.
  final String? overline;

  /// La foto o ilustración del plato, cuadrada; se recorta en círculo.
  final Widget plate;

  /// Cambiando la foto: velo con un indicador encima del plato.
  final bool busy;

  /// Alto del plato. La cabecera lo deja asomar recortado por la derecha.
  static const double plateSize = 220;

  /// Parte del plato que queda fuera de la pantalla, por la derecha.
  static const double _hidden = 0.14;

  @override
  Widget build(BuildContext context) {
    final onBand = AppColors.onTerracotta;
    final below = footer == null ? 0.0 : footerOverlap;
    return Stack(
      clipBehavior: Clip.hardEdge,
      children: [
        Positioned.fill(child: ColoredBox(color: AppColors.cream)),
        Positioned.fill(
          bottom: below,
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  AppColors.terracotta,
                  Color.lerp(AppColors.terracotta, AppColors.gold, 0.18)!,
                ],
              ),
            ),
          ),
        ),
        // El plato asoma por la derecha y baja un poco por debajo de la
        // banda, detrás de las tarjetas.
        Positioned(
          right: -plateSize * _hidden,
          bottom: below - 24,
          width: plateSize,
          height: plateSize,
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.card,
            ),
            child: ClipOval(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  plate,
                  if (busy)
                    const ColoredBox(
                      color: Colors.black26,
                      child: Center(child: CircularProgressIndicator()),
                    ),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          left: 20,
          bottom: below + 58,
          // El título no se mete debajo del plato.
          right: plateSize * (1 - _hidden) + 4,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              if (overline != null) ...[
                Text(
                  overline!.toUpperCase(),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.4,
                    color: onBand.withValues(alpha: 0.78),
                  ),
                ),
                const SizedBox(height: 8),
              ],
              Text(
                title,
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
                style: AppFonts.serif(
                  fontSize: title.length > 28 ? 27 : 32,
                  height: 1.08,
                  color: onBand,
                ),
              ),
            ],
          ),
        ),
        if (footer != null)
          Positioned(left: 20, right: 20, bottom: 0, child: footer!),
      ],
    );
  }
}

/// Tres datos de un vistazo («25 min / tiempo») en tarjetas de papel.
class WarmRecipeStats extends StatelessWidget {
  const WarmRecipeStats({super.key, required this.stats});

  final List<({String value, String label})> stats;

  @override
  Widget build(BuildContext context) {
    if (stats.isEmpty) return const SizedBox.shrink();
    // Siempre a un tercio del ancho: con uno o dos datos no tapan el plato.
    return Row(
      children: [
        for (var i = 0; i < 3; i++) ...[
          if (i > 0) const SizedBox(width: 10),
          Expanded(
            child: i >= stats.length
                ? const SizedBox.shrink()
                : Container(
                    padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(
                        color: AppColors.cardEdge.withValues(alpha: 0.6),
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Text(
                            stats[i].value,
                            maxLines: 1,
                            style: AppFonts.serif(
                              fontSize: 23,
                              color: AppColors.ink,
                            ),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          stats[i].label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.inkMuted,
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
        ],
      ],
    );
  }
}

/// «− 3 raciones +» en una pastilla: menos en crema, más en tinta.
class WarmServingsStepper extends StatelessWidget {
  const WarmServingsStepper({
    super.key,
    required this.label,
    required this.onLess,
    required this.onMore,
    required this.lessTooltip,
    required this.moreTooltip,
  });

  final String label;
  final VoidCallback? onLess;
  final VoidCallback? onMore;
  final String lessTooltip;
  final String moreTooltip;

  @override
  Widget build(BuildContext context) {
    Widget button(
      IconData icon,
      VoidCallback? onTap,
      String tip, {
      required bool strong,
    }) => Tooltip(
      message: tip,
      child: Material(
        color: strong ? AppColors.ink : AppColors.cream,
        shape: const CircleBorder(),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(
            width: 36,
            height: 36,
            child: Icon(
              icon,
              size: 18,
              color: onTap == null
                  ? AppColors.inkMuted.withValues(alpha: 0.4)
                  : strong
                  ? AppColors.card
                  : AppColors.ink,
            ),
          ),
        ),
      ),
    );

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.pill),
        border: Border.all(color: AppColors.cardEdge.withValues(alpha: 0.6)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          button(Icons.remove_rounded, onLess, lessTooltip, strong: false),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
              ),
            ),
          ),
          button(Icons.add_rounded, onMore, moreTooltip, strong: true),
        ],
      ),
    );
  }
}
