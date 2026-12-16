import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../l10n/l10n.dart';
import '../../theme/app_theme.dart';

/// Días del plan que puede cubrir la lista: hoy y mañana, 3 días o la semana.
const planRangeOptions = [2, 3, 7];

const _prefKey = 'shop_plan_days';

/// Pregunta para cuántos días se hace la lista desde el plan y recuerda la
/// respuesta (sale marcada la próxima vez). Devuelve los días o null.
Future<int?> showPlanRangeSheet(BuildContext context) async {
  final prefs = await SharedPreferences.getInstance();
  final last = prefs.getInt(_prefKey) ?? 7;
  if (!context.mounted) return null;
  final days = await showModalBottomSheet<int>(
    context: context,
    useSafeArea: true,
    showDragHandle: true,
    builder: (ctx) {
      final l = ctx.l;
      String label(int d) => switch (d) {
        2 => l.shopRangeTwo,
        3 => l.shopRangeThree,
        _ => l.shopRangeWeek,
      };
      return Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.shopRangeTitle, style: AppTextStyles.headline),
            const SizedBox(height: 4),
            Text(l.shopRangeHint, style: AppTextStyles.labelMuted),
            const SizedBox(height: 12),
            for (final d in planRangeOptions)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: d == last
                    ? FilledButton(
                        onPressed: () => Navigator.of(ctx).pop(d),
                        style: FilledButton.styleFrom(
                          minimumSize: const Size.fromHeight(52),
                        ),
                        child: Text(label(d)),
                      )
                    : OutlinedButton(
                        onPressed: () => Navigator.of(ctx).pop(d),
                        style: OutlinedButton.styleFrom(
                          minimumSize: const Size.fromHeight(52),
                        ),
                        child: Text(label(d)),
                      ),
              ),
          ],
        ),
      );
    },
  );
  if (days != null) await prefs.setInt(_prefKey, days);
  return days;
}
