import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../l10n/l10n.dart';
import '../models/inventory_item.dart';
import '../models/recipe.dart';
import '../services/freezer_actions.dart';
import '../services/offline_provider.dart';
import '../theme/app_theme.dart';
import '../utils/friendly_error.dart';
import 'shopping/shopping_parts.dart';
import 'tactile_button.dart';

/// En la ficha de una receta de congelador: en una bolsa, los dos tiempos
/// (llenarla hoy, cocinarla otro día); en una pieza, para qué es. Y el botón
/// para meter lo preparado en Mi congelador.
class RecipeFreezerCard extends StatefulWidget {
  const RecipeFreezerCard({super.key, required this.recipe});

  final Recipe recipe;

  @override
  State<RecipeFreezerCard> createState() => _RecipeFreezerCardState();
}

class _RecipeFreezerCardState extends State<RecipeFreezerCard> {
  bool _saving = false;

  Future<void> _prepare() async {
    final r = widget.recipe;
    final l = context.l;
    final kit = r.isFreezerKit;
    var portions = r.servings < 1 ? 1 : r.servings;
    var bag = 2.clamp(1, portions);
    final ok = await showModalBottomSheet<bool>(
      context: context,
      backgroundColor: AppColors.cream,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, set) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(l.frzPrepareTitle, style: AppTextStyles.sheetTitle),
                const SizedBox(height: 4),
                Text(r.title, style: AppTextStyles.bodyMuted),
                const SizedBox(height: 16),
                QuantityStepper(
                  label: l.frzPortions(portions),
                  onMinus: portions <= 1
                      ? null
                      : () => set(() {
                          portions -= 1;
                          bag = bag.clamp(1, portions);
                        }),
                  onPlus: () => set(() => portions += 1),
                ),
                if (kit) ...[
                  const SizedBox(height: 12),
                  QuantityStepper(
                    label: l.frzBagSize(bag),
                    onMinus: bag <= 1 ? null : () => set(() => bag -= 1),
                    onPlus: () => set(() => bag = (bag + 1).clamp(1, portions)),
                  ),
                ],
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: TactileButton(
                    label: l.frzPrepare,
                    icon: Icons.ac_unit_rounded,
                    onPressed: () => Navigator.of(ctx).pop(true),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    if (ok != true || !mounted) return;
    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);
    try {
      final existing = [
        for (final row in await OfflineProvider.instance.inventory.readCached())
          InventoryItem.fromMap(row),
      ];
      await FreezerActions(Supabase.instance.client).addToFreezer([
        FreezerActions.itemFor(
          r,
          homeId: r.homeId,
          portions: portions,
          bagPortions: bag,
        ),
      ], existing: existing);
      HapticFeedback.mediumImpact();
      messenger.showSnackBar(SnackBar(content: Text(l.frzPrepared)));
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(content: Text(friendlyError(e, l.couldNotSave))),
      );
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final r = widget.recipe;
    Widget half(String over, Color color, String title, String sub) => Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            over.toUpperCase(),
            style: AppTextStyles.label.copyWith(
              color: color,
              letterSpacing: 1.1,
              fontSize: 11.5,
            ),
          ),
          const SizedBox(height: 4),
          Text(title, style: AppTextStyles.bodyStrong),
          const SizedBox(height: 2),
          Text(sub, style: AppTextStyles.labelMuted),
        ],
      ),
    );
    return Container(
      decoration: AppTheme.cardDecoration(radius: AppRadius.lg),
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (r.isFreezerKit)
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  half(
                    l.frzToday,
                    AppColors.terracottaText,
                    l.frzFill,
                    l.frzNoCookTime(r.prepTimeMinutes ?? 15),
                  ),
                  VerticalDivider(width: 24, color: AppColors.line),
                  half(
                    l.frzLater,
                    AppColors.frost,
                    l.frzCookMinutes(r.cookTimeMinutes ?? 20),
                    l.frzThawNight,
                  ),
                ],
              ),
            )
          else
            Row(
              children: [
                Icon(Icons.ac_unit_rounded, color: AppColors.frost),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l.frzRole(r.freezerPrep ?? 'base'),
                        style: AppTextStyles.bodyStrong,
                      ),
                      Text(
                        r.isFreezerWrapped ? l.frzWrappedHint : l.frzPieceHint,
                        style: AppTextStyles.labelMuted,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: _saving ? null : _prepare,
            icon: const Icon(Icons.ac_unit_rounded),
            label: Text(l.frzPrepare),
          ),
        ],
      ),
    );
  }
}
