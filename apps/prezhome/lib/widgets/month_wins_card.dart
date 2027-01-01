import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../services/month_wins.dart';
import '../theme/app_theme.dart';
import '../utils/sentence_case.dart';
import 'animations/animated_counter.dart';

/// "Tu mes en casa": cuatro cifras de lo que la app ha ayudado este mes.
class MonthWinsCard extends StatelessWidget {
  const MonthWinsCard({super.key, required this.wins});

  final MonthWins wins;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppColors.warm
          ? AppTheme.cardDecoration()
          : AppTheme.tactileDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.winsTitle,
            style: AppColors.warm
                ? AppTextStyles.headline
                : TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 17,
                    color: AppColors.ink,
                  ),
          ),
          const SizedBox(height: 12),
          if (wins.isEmpty)
            Text(l.winsEmpty, style: TextStyle(color: AppColors.inkMuted))
          else ...[
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _tile(
                  wins.rescued,
                  l.winsRescued,
                  Icons.eco_outlined,
                  AppColors.fresh,
                  AppColors.freshBg,
                ),
                const SizedBox(width: 10),
                _tile(
                  wins.thrown,
                  l.winsThrown,
                  Icons.delete_outline_rounded,
                  AppColors.expired,
                  AppColors.expiredBg,
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _tile(
                  wins.mealsAtHome,
                  l.winsMeals,
                  Icons.restaurant_menu_rounded,
                  AppColors.terracotta,
                  AppColors.terracottaBg,
                ),
                const SizedBox(width: 10),
                _tile(
                  wins.tasksDone,
                  l.winsTasks,
                  Icons.check_circle_outline_rounded,
                  AppColors.lilac,
                  AppColors.lilacBg,
                ),
              ],
            ),
            if (wins.thrownLess > 0) ...[
              const SizedBox(height: 10),
              Text(
                l.winsThrownLess(wins.thrownLess),
                style: TextStyle(
                  color: AppColors.fresh,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ],
        ],
      ),
    );
  }

  Widget _tile(
    int value,
    String label,
    IconData icon,
    Color color,
    Color bg,
  ) => Expanded(
    child: Semantics(
      label: '$value $label',
      excludeSemantics: true,
      child: AppColors.warm
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AnimatedCounter(
                  value: value.toDouble(),
                  formatter: (v) => '${v.round()}',
                  style: AppFonts.serif(fontSize: 28, color: AppColors.ink),
                ),
                Text(
                  label.sentenceCase,
                  maxLines: 2,
                  style: AppTextStyles.bodyMuted,
                ),
              ],
            )
          : Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: bg,
                borderRadius: BorderRadius.circular(AppRadius.md),
                border: Border.all(color: color.withValues(alpha: 0.22)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: AnimatedCounter(
                          value: value.toDouble(),
                          formatter: (v) => '${v.round()}',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            color: color,
                            height: 1.1,
                          ),
                        ),
                      ),
                      Icon(
                        icon,
                        size: 18,
                        color: color.withValues(alpha: 0.85),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    label,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: AppColors.inkMuted, fontSize: 13),
                  ),
                ],
              ),
            ),
    ),
  );
}
