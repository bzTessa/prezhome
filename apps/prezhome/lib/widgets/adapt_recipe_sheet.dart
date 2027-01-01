import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
import '../services/recipe_adapter.dart';
import '../theme/app_theme.dart';
import 'plan_theme_sheet.dart' show camelKey;

/// Lo que se pide al adaptar: objetivos, lo que falta en casa y una nota.
typedef AdaptRequest = ({
  List<String> goals,
  List<String> missing,
  String note,
});

enum AdaptChoice { saveNew, replace }

/// Qué cambiar de la receta. Lo que falta en casa sale ya marcado.
Future<AdaptRequest?> showAdaptRequestSheet(
  BuildContext context, {
  required List<String> missing,
}) {
  return showModalBottomSheet<AdaptRequest>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.cream,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
    ),
    builder: (ctx) => _AdaptRequestBody(missing: missing),
  );
}

class _AdaptRequestBody extends StatefulWidget {
  const _AdaptRequestBody({required this.missing});
  final List<String> missing;

  @override
  State<_AdaptRequestBody> createState() => _AdaptRequestBodyState();
}

class _AdaptRequestBodyState extends State<_AdaptRequestBody> {
  late final Set<String> _missing = {...widget.missing};
  final Set<String> _goals = {};
  final _note = TextEditingController();

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  bool get _ready =>
      _missing.isNotEmpty || _goals.isNotEmpty || _note.text.trim().isNotEmpty;

  Widget _chip(String label, bool on, VoidCallback onTap) => FilterChip(
    label: Text(label),
    selected: on,
    showCheckmark: false,
    onSelected: (_) {
      HapticFeedback.selectionClick();
      onTap();
    },
    selectedColor: AppColors.wood,
    backgroundColor: AppColors.card,
    side: BorderSide(color: on ? AppColors.wood : AppColors.cardEdge),
    labelStyle: TextStyle(
      color: AppColors.ink,
      fontWeight: on ? FontWeight.w700 : FontWeight.w500,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l.adTitle, style: AppTextStyles.sheetTitle),
            if (widget.missing.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(l.adMissingTitle, style: AppTextStyles.bodyStrong),
              const SizedBox(height: 2),
              Text(l.adMissingHint, style: AppTextStyles.bodyMuted),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final m in widget.missing)
                    _chip(
                      m,
                      _missing.contains(m),
                      () => setState(
                        () => _missing.contains(m)
                            ? _missing.remove(m)
                            : _missing.add(m),
                      ),
                    ),
                ],
              ),
            ],
            const SizedBox(height: 18),
            Text(l.adGoalsTitle, style: AppTextStyles.bodyStrong),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final g in adaptGoals)
                  _chip(
                    l.adGoal(camelKey(g)),
                    _goals.contains(g),
                    () => setState(
                      () =>
                          _goals.contains(g) ? _goals.remove(g) : _goals.add(g),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _note,
              maxLength: 200,
              textCapitalization: TextCapitalization.sentences,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                labelText: l.adNote,
                counterText: '',
                filled: true,
                fillColor: AppColors.card,
              ),
            ),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: _ready
                  ? () => Navigator.pop(context, (
                      goals: [
                        for (final g in adaptGoals)
                          if (_goals.contains(g)) g,
                      ],
                      missing: [
                        for (final m in widget.missing)
                          if (_missing.contains(m)) m,
                      ],
                      note: _note.text.trim(),
                    ))
                  : null,
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
              ),
              child: Text(l.adGo),
            ),
            const SizedBox(height: 6),
            Text(
              l.adCost,
              textAlign: TextAlign.center,
              style: AppTextStyles.bodyMuted.copyWith(fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}

/// "Así queda": qué cambia y qué hacer con ello.
Future<AdaptChoice?> showAdaptResultSheet(
  BuildContext context,
  RecipeAdaptation a, {
  required String originalTitle,
}) {
  return showModalBottomSheet<AdaptChoice>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.cream,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
    ),
    builder: (ctx) {
      final l = ctx.l;
      final renamed =
          a.title.isNotEmpty &&
          a.title.toLowerCase() != originalTitle.toLowerCase();
      return SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l.adResultTitle, style: AppTextStyles.sheetTitle),
            if (renamed) ...[
              const SizedBox(height: 2),
              Text(a.title, style: AppTextStyles.bodyStrong),
            ],
            const SizedBox(height: 12),
            DecoratedBox(
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: AppRadius.lgRadius,
                border: AppElevation.border,
              ),
              child: Column(
                children: [
                  for (var i = 0; i < a.changes.length; i++) ...[
                    if (i > 0) Divider(height: 1, color: AppColors.line),
                    _ChangeRow(change: a.changes[i]),
                  ],
                ],
              ),
            ),
            if (a.note.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(a.note, style: AppTextStyles.bodyMuted),
            ],
            Theme(
              data: Theme.of(ctx).copyWith(dividerColor: Colors.transparent),
              child: ExpansionTile(
                tilePadding: EdgeInsets.zero,
                title: Text(l.adIngredients, style: AppTextStyles.bodyStrong),
                children: [
                  for (final ing in a.ingredients)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(vertical: 3),
                        child: Text(ing.display, style: AppTextStyles.body),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 6),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, AdaptChoice.saveNew),
              style: FilledButton.styleFrom(
                minimumSize: const Size.fromHeight(50),
              ),
              child: Text(l.adSaveNew),
            ),
            const SizedBox(height: 8),
            OutlinedButton(
              onPressed: () => Navigator.pop(ctx, AdaptChoice.replace),
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(48),
              ),
              child: Text(l.adReplace),
            ),
          ],
        ),
      );
    },
  );
}

class _ChangeRow extends StatelessWidget {
  const _ChangeRow({required this.change});
  final AdaptChange change;

  @override
  Widget build(BuildContext context) {
    final from = change.from;
    final to = change.to;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Icon(
              to.isEmpty
                  ? Icons.remove_circle_outline_rounded
                  : from.isEmpty
                  ? Icons.add_circle_outline_rounded
                  : Icons.swap_horiz_rounded,
              size: 20,
              color: AppColors.sage,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text.rich(
                  TextSpan(
                    children: [
                      if (from.isNotEmpty)
                        TextSpan(
                          text: from,
                          style: TextStyle(
                            color: AppColors.inkMuted,
                            decoration: to.isEmpty
                                ? TextDecoration.lineThrough
                                : null,
                          ),
                        ),
                      if (from.isNotEmpty && to.isNotEmpty)
                        TextSpan(
                          text: '  →  ',
                          style: TextStyle(color: AppColors.inkMuted),
                        ),
                      if (to.isNotEmpty)
                        TextSpan(
                          text: to,
                          style: TextStyle(
                            color: AppColors.ink,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                    ],
                  ),
                  style: AppTextStyles.body,
                ),
                if (change.why.isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    change.why,
                    style: AppTextStyles.bodyMuted.copyWith(fontSize: 13),
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
