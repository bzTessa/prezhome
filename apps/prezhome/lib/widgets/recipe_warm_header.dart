import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Tiempo, kcal y coste por ración en una sola tarjeta de papel, en
/// columnas iguales separadas por una línea fina.
class RecipeStatsBar extends StatelessWidget {
  const RecipeStatsBar({super.key, required this.stats});

  final List<({String value, String label})> stats;

  @override
  Widget build(BuildContext context) {
    if (stats.isEmpty) return const SizedBox.shrink();
    final edge = AppColors.cardEdge.withValues(alpha: 0.6);
    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: edge),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            for (var i = 0; i < stats.length; i++) ...[
              if (i > 0) VerticalDivider(width: 1, thickness: 1, color: edge),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 12,
                    horizontal: 8,
                  ),
                  child: Column(
                    children: [
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          stats[i].value,
                          maxLines: 1,
                          style: AppFonts.serif(
                            fontSize: 22,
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
        ),
      ),
    );
  }
}

/// Pestañas de la ficha (Ingredientes · Pasos · Nutrición): texto con una
/// raya terracota debajo de la elegida, sobre una línea fina.
class RecipeSectionTabs extends StatelessWidget {
  const RecipeSectionTabs({
    super.key,
    required this.labels,
    required this.selected,
    required this.onChanged,
  });

  final List<String> labels;
  final int selected;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.line)),
      ),
      child: Row(
        children: [
          for (var i = 0; i < labels.length; i++)
            Padding(
              padding: EdgeInsets.only(right: i == labels.length - 1 ? 0 : 22),
              child: Semantics(
                selected: i == selected,
                button: true,
                child: InkWell(
                  onTap: () => onChanged(i),
                  child: Container(
                    padding: const EdgeInsets.only(top: 6, bottom: 10),
                    decoration: BoxDecoration(
                      border: Border(
                        bottom: BorderSide(
                          width: 3,
                          color: i == selected
                              ? AppColors.terracotta
                              : Colors.transparent,
                        ),
                      ),
                    ),
                    child: Text(
                      labels[i],
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: i == selected
                            ? AppColors.ink
                            : AppColors.inkMuted,
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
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
