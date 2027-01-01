import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
import '../models/recipe.dart';
import '../theme/app_theme.dart';
import '../utils/recipe_browse.dart';
import 'cat_glow.dart';
import 'recipe_chip.dart';

String recipeCategoryLabel(BuildContext context, String key) => switch (key) {
  'favorites' => context.l.recFavorites,
  'quick' => context.l.recQuick,
  'light' => context.l.recLight,
  'freezer' => context.l.recFreezer,
  _ => context.l.mealType(key),
};

IconData recipeCategoryIcon(String key) => switch (key) {
  'favorites' => Icons.favorite_rounded,
  'quick' => Icons.bolt_rounded,
  'light' => Icons.eco_rounded,
  'freezer' => Icons.ac_unit_rounded,
  _ => mealTypeIcon(key),
};

/// Dibujo de la categoría (estilo Cocina cálida).
String recipeCategoryImage(String key) =>
    'assets/images/cat_${switch (key) {
      'favorites' => 'favoritas',
      'quick' => 'rapidas',
      'light' => 'ligeras',
      'freezer' => 'congelador',
      'breakfast' => 'desayuno',
      'dinner' => 'cena',
      'snack' => 'merienda',
      'dessert' => 'postre',
      'drink' => 'bebida',
      _ => 'comida',
    }}.png';

(Color bg, Color fg) recipeCategoryColors(String key) => switch (key) {
  'favorites' => (AppColors.terracottaBg, AppColors.terracotta),
  'breakfast' || 'quick' => (AppColors.goldBg, AppColors.gold),
  'lunch' || 'light' => (AppColors.sageBg, AppColors.sage),
  'dinner' => (AppColors.lilacBg, AppColors.lilac),
  'dessert' => (AppColors.peachBg, AppColors.peach),
  'snack' => (AppColors.freshBg, AppColors.fresh),
  _ => (AppColors.frostBg, AppColors.frost),
};

/// Orden en pantalla: las 4 primeras con recetas van siempre a la vista;
/// el resto aparece al tocar "Más".
const _displayOrder = [
  'favorites',
  'breakfast',
  'lunch',
  'dinner',
  'quick',
  'light',
  'dessert',
  'snack',
  'drink',
  'freezer',
];

/// Categorías del recetario como círculos de color en cuadrícula fija ([Wrap],
/// sin carrusel). Admite selección única (`selected` + `onSelected`) o
/// combinable (`selectedSet` + `onToggle`).
class RecipeCategoryChips extends StatefulWidget {
  const RecipeCategoryChips({
    super.key,
    required this.recipes,
    this.selected,
    this.onSelected,
    this.selectedSet,
    this.onToggle,
    this.showAll = false,
  });

  /// Todas las categorías a la vista, sin el botón "Más".
  final bool showAll;

  final List<Recipe> recipes;
  final String? selected;
  final ValueChanged<String?>? onSelected;
  final Set<String>? selectedSet;
  final ValueChanged<String>? onToggle;

  @override
  State<RecipeCategoryChips> createState() => _RecipeCategoryChipsState();
}

class _RecipeCategoryChipsState extends State<RecipeCategoryChips> {
  bool _more = false;

  @override
  Widget build(BuildContext context) {
    final counts = recipeCategoryCounts(widget.recipes);
    final keys = _displayOrder.where(counts.containsKey).toList();
    final activeSet =
        widget.selectedSet ?? {if (widget.selected != null) widget.selected!};
    final hasMore = !widget.showAll && keys.length > 5;
    final open = _more || (hasMore && keys.skip(4).any(activeSet.contains));
    final shown = !hasMore || open ? keys : keys.take(4).toList();

    return LayoutBuilder(
      builder: (context, c) {
        const gap = 6.0;
        final width = (c.maxWidth - gap * 4) / 5;
        Widget tile(String key) => SizedBox(
          width: width,
          child: _Tile(
            category: key,
            label: recipeCategoryLabel(context, key),
            count: counts[key] ?? 0,
            selected: activeSet.contains(key),
            onTap: () {
              HapticFeedback.selectionClick();
              if (widget.onToggle != null) {
                widget.onToggle!(key);
              } else {
                widget.onSelected?.call(key == widget.selected ? null : key);
              }
            },
          ),
        );
        return Wrap(
          spacing: gap,
          runSpacing: 10,
          children: [
            for (final k in shown) tile(k),
            if (hasMore)
              SizedBox(
                width: width,
                child: _MoreTile(
                  open: open,
                  onTap: () => setState(() => _more = !open),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.category,
    required this.label,
    required this.count,
    required this.selected,
    required this.onTap,
  });

  final String category;
  final String label;
  final int count;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final (bg, fg) = recipeCategoryColors(category);
    return Semantics(
      button: true,
      selected: selected,
      label: '$label, $count',
      excludeSemantics: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.md),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(
            children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: AppColors.warm ? bg : (selected ? fg : bg),
                  shape: BoxShape.circle,
                  border: AppColors.warm
                      ? Border.all(
                          color: selected ? AppColors.ink : AppColors.cardEdge,
                          width: selected ? 2.5 : 1,
                        )
                      : selected
                      ? null
                      : Border.all(color: fg.withValues(alpha: 0.22), width: 1),
                  boxShadow: selected
                      ? [
                          BoxShadow(
                            color: fg.withValues(alpha: 0.28),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ]
                      : null,
                ),
                child: AppColors.warm
                    ? Padding(
                        padding: const EdgeInsets.all(7),
                        child: CatGlow(
                          child: Image.asset(
                            recipeCategoryImage(category),
                            fit: BoxFit.contain,
                            cacheWidth: 120,
                          ),
                        ),
                      )
                    : Icon(
                        recipeCategoryIcon(category),
                        size: 24,
                        color: selected ? AppColors.onTerracotta : fg,
                      ),
              ),
              const SizedBox(height: 6),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  maxLines: 1,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                    color: AppColors.ink,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MoreTile extends StatelessWidget {
  const _MoreTile({required this.open, required this.onTap});

  final bool open;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final label = open ? context.l.recLess : context.l.recMore;
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.md),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: AppColors.card,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.cardEdge, width: 1),
                ),
                child: Icon(
                  open ? Icons.expand_less_rounded : Icons.more_horiz_rounded,
                  color: AppColors.inkMuted,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
