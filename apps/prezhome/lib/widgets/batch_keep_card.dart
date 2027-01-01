import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
import '../models/recipe.dart';
import '../services/batch_keep.dart';
import '../theme/app_theme.dart';
import 'segmented_pill.dart';
import 'tactile_button.dart';

/// Texto de un consejo de conservación.
String keepTipText(BuildContext context, KeepTip t) => switch (t) {
  KeepTip.potato => context.l.keepTipPotato,
  KeepTip.boiledEgg => context.l.keepTipBoiledEgg,
  KeepTip.creamSauce => context.l.keepTipCreamSauce,
  KeepTip.mayo => context.l.keepTipMayo,
  KeepTip.crispy => context.l.keepTipCrispy,
  KeepTip.rawVeg => context.l.keepTipRawVeg,
  KeepTip.pasta => context.l.keepTipPasta,
  KeepTip.rice => context.l.keepTipRice,
};

/// Una línea por parte: "Congelador: Pollo al curry (mejora)", "Al
/// momento: Arroz (15 min)". El sitio va en su color.
List<InlineSpan> keepSummary(BuildContext context, KeepPlan k) {
  final spans = <InlineSpan>[];
  for (final p in k.parts) {
    if (spans.isNotEmpty) spans.add(const TextSpan(text: '\n'));
    final (label, color, text) = switch (p.keep) {
      Keep.freezer => (
        context.l.keepFreezer,
        AppColors.frost,
        p.quality == FreezeQuality.better
            ? context.l.keepFreezesBetter(p.name)
            : p.name,
      ),
      Keep.fridge => (
        context.l.keepFridge,
        AppColors.sage,
        context.l.keepFridgeOnly(p.name, p.fridgeDays),
      ),
      Keep.fresh => (
        context.l.keepFresh,
        AppColors.peach,
        context.l.keepFreshPart(p.name, p.freshMinutes),
      ),
    };
    spans
      ..add(
        TextSpan(
          text: '$label: ',
          style: TextStyle(color: color, fontWeight: FontWeight.w700),
        ),
      )
      ..add(TextSpan(text: text));
  }
  return spans;
}

/// Tarjeta "Para cocinar en lote" de la receta: una frase con dónde va cada
/// parte, el consejo que toque y "Cambiar".
class BatchKeepCard extends StatelessWidget {
  const BatchKeepCard({
    super.key,
    required this.recipe,
    required this.ingredients,
    required this.onSave,
  });

  final Recipe recipe;
  final List<String> ingredients;

  /// Guarda las partes con su sitio elegido.
  final Future<void> Function(List<RecipeComponent>) onSave;

  @override
  Widget build(BuildContext context) {
    final k = recipe.keepPlanWith(ingredients);
    final tips = k.tips;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 12, 8, 14),
      decoration: AppTheme.surfaceDecoration(radius: AppRadius.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  context.l.keepCardTitle,
                  style: AppTextStyles.headline.copyWith(fontSize: 17),
                ),
              ),
              TextButton(
                onPressed: () => _change(context, k),
                child: Text(context.l.keepChange),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: Text.rich(
              TextSpan(children: keepSummary(context, k)),
              style: AppTextStyles.body.copyWith(height: 1.45),
            ),
          ),
          if (tips.isNotEmpty) ...[
            const SizedBox(height: 10),
            Container(
              margin: const EdgeInsets.only(right: 8),
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
              decoration: BoxDecoration(
                color: AppColors.peachBg,
                borderRadius: AppRadius.mdRadius,
              ),
              child: Text(
                tips.map((t) => keepTipText(context, t)).join(' '),
                style: AppTextStyles.body.copyWith(fontSize: 15, height: 1.4),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _change(BuildContext context, KeepPlan k) async {
    final chosen = await showModalBottomSheet<List<Keep>>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.cream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
      ),
      builder: (_) => _KeepSheet(plan: k),
    );
    if (chosen == null) return;
    final old = recipe.components;
    double proportionOf(int i, String name) {
      if (old.length == k.parts.length) return old[i].proportion;
      for (final c in old) {
        if (c.name == name) return c.proportion;
      }
      return 0;
    }

    await onSave([
      for (var i = 0; i < k.parts.length; i++)
        RecipeComponent(
          name: k.parts[i].name,
          proportion: proportionOf(i, k.parts[i].name),
          keep: chosen[i],
        ),
    ]);
  }
}

class _KeepSheet extends StatefulWidget {
  const _KeepSheet({required this.plan});
  final KeepPlan plan;

  @override
  State<_KeepSheet> createState() => _KeepSheetState();
}

class _KeepSheetState extends State<_KeepSheet> {
  late final List<Keep> _keep = [for (final p in widget.plan.parts) p.keep];

  @override
  Widget build(BuildContext context) {
    final labels = [
      context.l.keepFreezer,
      context.l.keepFridge,
      context.l.keepFresh,
    ];
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.l.keepSheetTitle, style: AppTextStyles.sheetTitle),
            const SizedBox(height: 4),
            Text(context.l.keepSheetHint, style: AppTextStyles.bodyMuted),
            for (var i = 0; i < widget.plan.parts.length; i++) ...[
              const SizedBox(height: 18),
              Text(widget.plan.parts[i].name, style: AppTextStyles.bodyStrong),
              const SizedBox(height: 8),
              SegmentedPill(
                labels: labels,
                selected: _keep[i].index,
                onChanged: (v) {
                  HapticFeedback.selectionClick();
                  setState(() => _keep[i] = Keep.values[v]);
                },
              ),
            ],
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              child: TactileButton(
                label: context.l.save,
                onPressed: () => Navigator.of(context).pop(_keep),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
