import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../l10n/l10n.dart';
import '../../theme/app_motion.dart';
import '../../theme/app_theme.dart';
import '../../utils/meal_states.dart';
import '../cat_glow.dart';
import '../recipe_category_chips.dart';
import 'plan_parts.dart';

/// Plan de la semana en el estilo «Cocina cálida»: tira de días con números
/// en serif y el elegido en una pastilla terracota, y comidas en tarjetas de
/// papel con el plato en un círculo.

/// Tira de días cálida. Mismos datos que [WeekDayStrip].
class WarmWeekDayStrip extends StatelessWidget {
  const WarmWeekDayStrip({super.key, required this.strip});

  final WeekDayStrip strip;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < strip.days.length; i++)
          Expanded(child: _day(context, i)),
      ],
    );
  }

  Widget _day(BuildContext context, int i) {
    final d = strip.days[i];
    final locale = Localizations.localeOf(context).toString();
    final letter = DateFormat.EEEEE(locale).format(d).toUpperCase();
    final selected = i == strip.selected;
    final t = strip.today;
    final isToday = d.year == t.year && d.month == t.month && d.day == t.day;
    final meals = strip.mealsPerDay[i];
    final abbr = DateFormat.E(locale).format(d).replaceAll('.', '');
    return Semantics(
      button: true,
      selected: selected,
      label: context.l.ppDayMeals('$abbr ${d.day}', meals),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 2),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () => strip.onSelect(i),
            borderRadius: BorderRadius.circular(24),
            child: AnimatedContainer(
              duration: AppMotion.fast,
              padding: const EdgeInsets.symmetric(vertical: 10),
              decoration: BoxDecoration(
                color: selected ? AppColors.terracotta : Colors.transparent,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    letter,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: selected
                          ? AppColors.onTerracotta.withValues(alpha: 0.85)
                          : AppColors.inkMuted,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${d.day}',
                    style: AppFonts.serif(
                      fontSize: 22,
                      color: selected
                          ? AppColors.onTerracotta
                          : isToday
                          ? AppColors.terracottaText
                          : AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 4),
                  // Un punto si el día tiene comidas; hoy, en dorado.
                  Container(
                    width: 5,
                    height: 5,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: meals == 0
                          ? Colors.transparent
                          : selected
                          ? AppColors.onTerracotta
                          : isToday
                          ? AppColors.gold
                          : AppColors.inkMuted.withValues(alpha: 0.45),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Hueco de comida cálido. Mismos datos que [MealSlotCard].
class WarmMealSlotCard extends StatelessWidget {
  const WarmMealSlotCard({super.key, required this.card});

  final MealSlotCard card;

  @override
  Widget build(BuildContext context) {
    final c = card;
    final s = mealStyle(c.mealType);
    final empty = c.title == null;
    final next = c.state == MealSlotState.next && !empty && !c.skipped;
    final done = c.state == MealSlotState.done && !empty && !c.skipped;
    final overline = [
      context.l.mealType(c.mealType).toUpperCase(),
      if (c.time != null) c.inFast ? context.l.ppFastTime(c.time!) : c.time!,
      if (c.skipped) context.l.ppEatOut.toUpperCase(),
    ].join(' · ');

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: empty ? Colors.transparent : AppColors.card,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(26),
          side: BorderSide(
            color: next
                ? AppColors.terracotta
                : empty
                ? AppColors.line
                : AppColors.cardEdge.withValues(alpha: 0.6),
            width: next ? 1.6 : 1,
          ),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: c.onTap,
          child: Padding(
            padding: EdgeInsets.fromLTRB(12, empty ? 10 : 12, 14, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    _plate(s, empty: empty),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            overline,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.1,
                              color: next
                                  ? AppColors.terracottaText
                                  : AppColors.inkMuted,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            empty ? context.l.mealAdd(c.mealType) : c.title!,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: empty ? 15 : 17,
                              height: 1.2,
                              fontWeight: empty
                                  ? FontWeight.w600
                                  : FontWeight.w700,
                              color: empty || c.skipped
                                  ? AppColors.inkMuted
                                  : AppColors.ink,
                              decoration: c.skipped
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                          if (!empty && c.detail != null) c.detail!,
                          if (c.leftover)
                            _note(
                              Icons.replay_rounded,
                              context.l.planLeftover,
                              AppColors.inkMuted,
                            ),
                          if (c.fromFreezer)
                            _note(
                              Icons.ac_unit_rounded,
                              context.l.ppFromFreezer,
                              AppColors.frost,
                            ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    _trailing(context, empty: empty, next: next, done: done),
                  ],
                ),
                for (final x in c.extras) _extra(x),
                if (c.onAddDish != null)
                  Padding(
                    padding: const EdgeInsets.only(left: 70),
                    child: TextButton.icon(
                      onPressed: c.onAddDish,
                      icon: const Icon(Icons.add_rounded, size: 16),
                      label: Text(context.l.planAddDish),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.inkMuted,
                        visualDensity: VisualDensity.compact,
                        textStyle: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// El plato en un círculo con borde de loza; sin plato, un aro con «+».
  Widget _plate(
    ({String label, IconData icon, Color fg, Color bg}) s, {
    required bool empty,
  }) {
    const size = 64.0;
    if (empty) {
      // El dibujo de la comida (desayuno, cena…) con un «+» pequeño.
      return SizedBox.square(
        dimension: size,
        child: Stack(
          children: [
            Positioned.fill(
              child: Container(
                padding: const EdgeInsets.all(11),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.line, width: 1.5),
                ),
                child: Opacity(
                  opacity: 0.85,
                  child: CatGlow(
                    child: Image.asset(
                      recipeCategoryImage(card.mealType),
                      fit: BoxFit.contain,
                      cacheWidth: 150,
                    ),
                  ),
                ),
              ),
            ),
            Positioned(
              right: 0,
              bottom: 0,
              child: Container(
                width: 22,
                height: 22,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColors.ink,
                  border: Border.all(color: AppColors.card, width: 2),
                ),
                child: Icon(Icons.add_rounded, color: AppColors.card, size: 14),
              ),
            ),
          ],
        ),
      );
    }
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.cream,
        border: Border.all(color: AppColors.line),
      ),
      child: ClipOval(
        child: Opacity(
          opacity: card.skipped ? 0.4 : 1,
          child:
              card.image ??
              ColoredBox(
                color: s.bg,
                child: Center(child: Icon(s.icon, color: s.fg, size: 24)),
              ),
        ),
      ),
    );
  }

  Widget _trailing(
    BuildContext context, {
    required bool empty,
    required bool next,
    required bool done,
  }) {
    if (next) {
      return Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: AppColors.terracotta,
          shape: BoxShape.circle,
        ),
        child: Icon(
          Icons.arrow_forward_rounded,
          color: AppColors.onTerracotta,
          size: 22,
        ),
      );
    }
    if (done) {
      return Tooltip(
        message: context.l.planEaten,
        child: Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            color: AppColors.sage,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.check_rounded,
            color: AppColors.onTerracotta,
            size: 20,
          ),
        ),
      );
    }
    if (empty) return const SizedBox.shrink();
    return Icon(Icons.more_horiz_rounded, color: AppColors.inkMuted, size: 22);
  }

  Widget _note(IconData icon, String text, Color color) => Padding(
    padding: const EdgeInsets.only(top: 3),
    child: Row(
      children: [
        Icon(icon, size: 13, color: color),
        const SizedBox(width: 4),
        Flexible(
          child: Text(
            text,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    ),
  );

  Widget _extra(
    ({String id, String title, VoidCallback onTap, VoidCallback onRemove}) x,
  ) {
    return Dismissible(
      key: ValueKey(x.id),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => x.onRemove(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 12),
        child: Icon(Icons.delete_outline, color: AppColors.expired),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.sm),
        onTap: x.onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(78, 8, 0, 2),
          child: Row(
            children: [
              Icon(Icons.add_rounded, size: 14, color: AppColors.inkMuted),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  x.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w600,
                    color: card.skipped ? AppColors.inkMuted : AppColors.ink,
                    decoration: card.skipped
                        ? TextDecoration.lineThrough
                        : null,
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

/// Aviso suave de la semana («Cocina en lote»): panel tostado con título,
/// una línea de apoyo y un botón blanco a la derecha.
class WarmPlanPanel extends StatelessWidget {
  const WarmPlanPanel({
    super.key,
    required this.title,
    required this.subtitle,
    required this.action,
    required this.onTap,
    this.image,
  });

  final String title;
  final String subtitle;
  final String action;
  final VoidCallback onTap;

  /// Dibujo a la izquierda (no con el estilo sobrio).
  final String? image;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.dark
          ? AppColors.card
          : AppColors.wood.withValues(alpha: 0.22),
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 16, 14, 16),
          child: Row(
            children: [
              if (image != null && !AppColors.sober) ...[
                Image.asset(image!, width: 52, height: 52, cacheWidth: 156),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 13.5,
                        color: AppColors.inkMuted,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 9,
                ),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius: BorderRadius.circular(AppRadius.pill),
                ),
                child: Text(
                  action,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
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
