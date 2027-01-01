import 'package:flutter/material.dart';
import '../l10n/l10n.dart';

import '../models/inventory_item.dart';
import '../models/recipe.dart';
import '../services/meal_prep_planner.dart';
import '../theme/app_theme.dart';
import '../utils/shopping_categories.dart';
import 'recipe_image.dart';
import 'shopping/shopping_parts.dart';
import 'tactile_button.dart';

/// Selector con buscador para elegir qué receta vas a congelar.
Future<Recipe?> pickDishToFreeze(BuildContext context, List<Recipe> recipes) {
  return showModalBottomSheet<Recipe>(
    context: context,
    backgroundColor: AppColors.cream,
    showDragHandle: true,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (ctx) => _PickDishToFreezeSheet(recipes: recipes),
  );
}

class _PickDishToFreezeSheet extends StatefulWidget {
  const _PickDishToFreezeSheet({required this.recipes});

  final List<Recipe> recipes;

  @override
  State<_PickDishToFreezeSheet> createState() => _PickDishToFreezeSheetState();
}

class _PickDishToFreezeSheetState extends State<_PickDishToFreezeSheet> {
  final _search = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  List<Recipe> get _filtered {
    final q = normalizeCategoryText(_query);
    if (q.isEmpty) return widget.recipes;
    return [
      for (final r in widget.recipes)
        if (normalizeCategoryText(r.title).contains(q)) r,
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final items = _filtered;
    final bottom =
        MediaQuery.viewInsetsOf(context).bottom +
        MediaQuery.paddingOf(context).bottom +
        20;
    return ConstrainedBox(
      constraints: BoxConstraints(
        maxHeight: MediaQuery.sizeOf(context).height * 0.78,
      ),
      child: Padding(
        padding: EdgeInsets.fromLTRB(16, 0, 16, bottom),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(4, 0, 4, 10),
              child: Text(l.panWhichDish, style: AppTextStyles.sheetTitle),
            ),
            TextField(
              controller: _search,
              onChanged: (v) => setState(() => _query = v),
              decoration: InputDecoration(
                hintText: l.search,
                prefixIcon: const Icon(Icons.search_rounded, size: 20),
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.close_rounded, size: 18),
                        onPressed: () {
                          _search.clear();
                          setState(() => _query = '');
                        },
                      ),
                filled: true,
                fillColor: AppColors.card,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  borderSide: BorderSide(color: AppColors.cardEdge),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  borderSide: BorderSide(color: AppColors.cardEdge),
                ),
              ),
            ),
            const SizedBox(height: 12),
            if (items.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 28),
                child: Text(
                  l.panSearchEmpty,
                  textAlign: TextAlign.center,
                  style: AppTextStyles.bodyMuted,
                ),
              )
            else
              Flexible(
                child: Container(
                  decoration: AppTheme.cardDecoration(radius: AppRadius.lg),
                  clipBehavior: Clip.antiAlias,
                  child: ListView.separated(
                    shrinkWrap: true,
                    itemCount: items.length,
                    separatorBuilder: (_, _) =>
                        Divider(height: 1, indent: 68, color: AppColors.line),
                    itemBuilder: (_, index) {
                      final r = items[index];
                      final mins = r.totalTimeMinutes ?? 0;
                      final sub = [
                        l.frzPortions(r.servings < 1 ? 1 : r.servings),
                        if (mins > 0) '$mins min',
                      ].join(' · ');
                      return InkWell(
                        onTap: () => Navigator.of(context).pop(r),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 10,
                          ),
                          child: Row(
                            children: [
                              RecipeImage(
                                recipe: r,
                                width: 42,
                                height: 42,
                                radius: 10,
                                cacheWidth: RecipeImage.thumbCacheWidth,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      r.title,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: AppTextStyles.bodyStrong,
                                    ),
                                    const SizedBox(height: 2),
                                    Text(sub, style: AppTextStyles.labelMuted),
                                  ],
                                ),
                              ),
                              if (r.freezesWell) ...[
                                const SizedBox(width: 8),
                                Container(
                                  width: 28,
                                  height: 28,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    color: AppColors.sageBg,
                                    shape: BoxShape.circle,
                                  ),
                                  child: Icon(
                                    Icons.ac_unit_rounded,
                                    size: 15,
                                    color: AppColors.sage,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Pregunta cuántas raciones de [recipe] van al congelador. Devuelve las
/// raciones, o null si se cierra con "Ahora no".
Future<int?> askFreezeServings(
  BuildContext context, {
  required Recipe recipe,
  required int initial,
  String? title,
}) {
  var servings = initial < 1 ? 1 : initial;
  return showModalBottomSheet<int>(
    context: context,
    backgroundColor: AppColors.cream,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
    ),
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setSheet) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title ?? context.l.fzTitle, style: AppTextStyles.sheetTitle),
              const SizedBox(height: 4),
              Text(recipe.title, style: TextStyle(color: AppColors.inkMuted)),
              const SizedBox(height: 16),
              QuantityStepper(
                label: servings == 1 ? '1 ración' : '$servings raciones',
                onMinus: servings <= 1
                    ? null
                    : () => setSheet(() => servings -= 1),
                onPlus: () => setSheet(() => servings += 1),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: TactileButton(
                  label: context.l.fzSave,
                  icon: Icons.ac_unit,
                  onPressed: () => Navigator.of(ctx).pop(servings),
                ),
              ),
              const SizedBox(height: 4),
              Center(
                child: TextButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  child: Text(context.l.notNow),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

/// Plato listo en el congelador con la foto y el nombre de la receta, para que
/// el plan de comidas pueda tirar de él.
InventoryItem frozenDishItem(Recipe recipe, int servings, {String? homeId}) {
  final now = DateTime.now();
  final days = recipe.freezerDays ?? kDiasCongeladorPorDefecto;
  return InventoryItem(
    id: '',
    homeId: homeId ?? recipe.homeId,
    name: recipe.title,
    category: 'Congelador',
    quantity: 1,
    unit: 'comidas',
    kind: 'dish',
    recipeId: recipe.id,
    servings: servings.toDouble(),
    frozenOn: now,
    bestBefore: days > 0 ? DateTime(now.year, now.month, now.day + days) : null,
    imageUrl: recipe.imageUrl,
  );
}

/// Plato listo recién cocinado para guardar en la nevera (táper).
/// Caducidad segura por defecto: 3 días.
InventoryItem fridgeDishItem(
  Recipe recipe,
  int servings, {
  String? homeId,
  int days = 3,
  DateTime? now,
}) {
  final today = now ?? DateTime.now();
  final expiry = DateTime(today.year, today.month, today.day + days);
  return InventoryItem(
    id: '',
    homeId: homeId ?? recipe.homeId,
    name: recipe.title,
    category: 'Nevera',
    quantity: 1,
    unit: 'comidas',
    kind: 'dish',
    recipeId: recipe.id,
    servings: servings.toDouble(),
    expirationDate: expiry,
    bestBefore: expiry,
    imageUrl: recipe.imageUrl,
  );
}
