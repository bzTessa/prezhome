import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../l10n/l10n.dart';
import '../../theme/app_motion.dart';
import '../../theme/app_theme.dart';
import '../../utils/meal_states.dart';
import '../../utils/sentence_case.dart';
import '../cat_glow.dart';
import '../panel.dart';
import 'plan_parts.dart';

/// Plan de la semana en el estilo cálido: los días con la foto de su plato y
/// las comidas en filas de un solo panel.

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
    final past = d.isBefore(DateTime(t.year, t.month, t.day));
    final meals = strip.mealsPerDay[i];
    final abbr = DateFormat.E(locale).format(d).replaceAll('.', '');
    final image = strip.images.elementAtOrNull(i);
    final ink = selected ? AppColors.cream : AppColors.ink;
    return Semantics(
      button: true,
      selected: selected,
      label: context.l.ppDayMeals('$abbr ${d.day}', meals),
      excludeSemantics: true,
      onTap: () => strip.onSelect(i),
      child: InkWell(
        onTap: () => strip.onSelect(i),
        borderRadius: AppRadius.smRadius,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // El plato del día; un día vacío invita a poner algo.
              Opacity(
                opacity: past && !selected ? 0.5 : 1,
                child: Container(
                  width: photo,
                  height: photo,
                  clipBehavior: Clip.antiAlias,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: meals == 0
                        ? Border.all(color: AppColors.control, width: 1.5)
                        : null,
                    color: meals == 0 ? null : AppColors.track,
                  ),
                  child: meals == 0
                      ? Icon(
                          Icons.add_rounded,
                          size: 20,
                          color: AppColors.inkMuted,
                        )
                      : image ??
                            Icon(
                              Icons.restaurant_rounded,
                              size: 18,
                              color: AppColors.inkMuted,
                            ),
                ),
              ),
              const SizedBox(height: 6),
              AnimatedContainer(
                duration: AppMotion.fast,
                height: 26 * MediaQuery.textScalerOf(context).scale(1),
                padding: const EdgeInsets.symmetric(horizontal: 5),
                decoration: BoxDecoration(
                  color: selected
                      ? AppColors.ink
                      : AppColors.ink.withValues(alpha: 0),
                  borderRadius: AppRadius.smRadius,
                ),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(letter, style: _label(ink, selected)),
                      const SizedBox(width: 3),
                      Text('${d.day}', style: _label(ink, selected)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Lado de la foto de cada día: siete caben en un móvil de 360.
  static const photo = 42.0;

  TextStyle _label(Color c, bool on) => AppTextStyles.numeric(
    AppFonts.sans(
      fontSize: 13,
      fontWeight: on ? FontWeight.w700 : FontWeight.w400,
      color: c,
    ),
  );
}

/// Hueco de comida cálido: una fila del panel del día, con la foto del plato.
/// Mismos datos que [MealSlotCard].
class WarmMealSlotCard extends StatelessWidget {
  const WarmMealSlotCard({super.key, required this.card});

  final MealSlotCard card;

  /// Foto de cada comida del día.
  static const photo = Size(104, 78);

  @override
  Widget build(BuildContext context) {
    final c = card;
    if (c.title == null) return _add(context);
    final next = c.state == MealSlotState.next && !c.skipped;
    final done = c.state == MealSlotState.done && !c.skipped;
    final overline = [
      context.l.mealType(c.mealType).sentenceCase,
      if (c.time != null) c.inFast ? context.l.ppFastTime(c.time!) : c.time!,
    ].join(' · ');

    return InkWell(
      onTap: c.onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 10, 8, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                _photo(),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        c.skipped
                            ? '$overline ${context.l.ppEatOut}'
                            : overline,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.numeric(
                          AppFonts.sans(
                            fontSize: 15,
                            color: AppColors.inkMuted,
                          ),
                        ),
                      ),
                      const SizedBox(height: 2),
                      StruckText(c.title!, done: c.skipped, maxLines: 2),
                      if (next)
                        _note(
                          null,
                          c.cooks ? context.l.planCookNow : context.l.kindNow,
                          AppColors.terracottaText,
                          bold: true,
                        )
                      else if (c.detail != null)
                        c.detail!,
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
                const SizedBox(width: 8),
                if (done)
                  Tooltip(
                    message: context.l.planEaten,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Icon(
                        Icons.check_circle_rounded,
                        color: AppColors.done,
                        size: 28,
                      ),
                    ),
                  )
                else
                  SizedBox(
                    width: 40,
                    child: Icon(
                      Icons.more_vert_rounded,
                      color: AppColors.ink,
                      size: 22,
                    ),
                  ),
              ],
            ),
            for (final x in c.extras) _extra(x),
            if (c.onAddDish != null)
              Padding(
                padding: EdgeInsets.only(left: photo.width),
                child: TextButton.icon(
                  onPressed: c.onAddDish,
                  icon: const Icon(Icons.add_rounded, size: 18),
                  label: Text(context.l.planAddDish),
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// Comida sin plan: una línea con «+», sin recuadro ni dibujo.
  Widget _add(BuildContext context) => InkWell(
    onTap: card.onTap,
    child: ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 52),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        child: Row(
          children: [
            Icon(Icons.add_rounded, size: 24, color: AppColors.ink),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                context.l.mealAdd(card.mealType),
                style: AppFonts.sans(fontSize: 17, color: AppColors.ink),
              ),
            ),
            if (card.time != null)
              RowValue(
                card.inFast ? context.l.ppFastTime(card.time!) : card.time!,
              ),
            const SizedBox(width: 6),
          ],
        ),
      ),
    ),
  );

  Widget _photo() {
    final s = mealStyle(card.mealType);
    return ClipRRect(
      borderRadius: AppRadius.smRadius,
      child: SizedBox.fromSize(
        size: photo,
        child: Opacity(
          opacity: card.skipped ? 0.4 : 1,
          child:
              card.image ??
              ColoredBox(
                color: AppColors.track,
                child: Icon(s.icon, color: AppColors.inkMuted, size: 26),
              ),
        ),
      ),
    );
  }

  Widget _note(IconData? icon, String text, Color color, {bool bold = false}) =>
      Padding(
        padding: const EdgeInsets.only(top: 2),
        child: Row(
          children: [
            if (icon != null) ...[
              Icon(icon, size: 15, color: color),
              const SizedBox(width: 4),
            ],
            Flexible(
              child: Text(
                text,
                style: AppFonts.sans(
                  fontSize: 15,
                  color: color,
                  fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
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
        borderRadius: AppRadius.smRadius,
        onTap: x.onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: Padding(
            padding: EdgeInsets.only(left: photo.width + 12),
            child: Row(
              children: [
                Icon(Icons.add_rounded, size: 16, color: AppColors.inkMuted),
                const SizedBox(width: 6),
                Expanded(
                  child: StruckText(x.title, done: card.skipped, maxLines: 1),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Acceso de una fila (modo cocina, congelador): panel blanco con dibujo,
/// título y la acción en terracota.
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
  Widget build(BuildContext context) => Panel(
    children: [
      PanelRow(
        title: title,
        sub: subtitle,
        onTap: onTap,
        leading: image != null && !AppColors.sober
            ? ExcludeSemantics(
                child: CatGlow(
                  child: Image.asset(
                    image!,
                    width: 44,
                    height: 44,
                    cacheWidth: 132,
                    fit: BoxFit.contain,
                  ),
                ),
              )
            : null,
        trailing: RowValue(action, action: true),
      ),
    ],
  );
}
