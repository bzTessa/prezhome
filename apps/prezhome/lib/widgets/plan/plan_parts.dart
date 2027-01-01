import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../l10n/l10n.dart';

import '../../services/meal_prep_planner.dart';
import '../../theme/app_motion.dart';
import '../../theme/app_theme.dart';
import '../../utils/meal_states.dart';
import '../../utils/sentence_case.dart';
import 'warm_plan_parts.dart';

/// Piezas visuales del plan semanal de comidas.

/// Estilo (etiqueta, icono, colores) de cada tipo de comida.
({String label, IconData icon, Color fg, Color bg}) mealStyle(String type) =>
    switch (type) {
      'breakfast' => (
        label: 'Desayuno',
        icon: Icons.free_breakfast_rounded,
        fg: AppColors.peach,
        bg: AppColors.peachBg,
      ),
      'lunch' => (
        label: 'Comida',
        icon: Icons.restaurant_rounded,
        fg: AppColors.sage,
        bg: AppColors.sageBg,
      ),
      'snack' => (
        label: 'Merienda',
        icon: Icons.cookie_rounded,
        fg: AppColors.terracotta,
        bg: AppColors.terracottaBg,
      ),
      'dinner' => (
        label: 'Cena',
        icon: Icons.dinner_dining_rounded,
        fg: AppColors.frost,
        bg: AppColors.frostBg,
      ),
      'dessert' => (
        label: 'Postre',
        icon: Icons.cake_rounded,
        fg: AppColors.soon,
        bg: AppColors.soonBg,
      ),
      _ => (
        label: type,
        icon: Icons.restaurant_menu_rounded,
        fg: AppColors.woodDark,
        bg: AppColors.cream,
      ),
    };

/// Tira de los 7 días de la semana. Cada día lleva puntitos con las comidas
/// planificadas; el elegido va relleno y hoy lleva aro.
class WeekDayStrip extends StatelessWidget {
  const WeekDayStrip({
    super.key,
    required this.days,
    required this.selected,
    required this.mealsPerDay,
    required this.onSelect,
    required this.today,
    this.images = const [],
  });

  /// Foto del plato de cada día (estilo cálido); null si no hay.
  final List<Widget?> images;

  final List<DateTime> days;
  final int selected;

  /// Comidas planificadas por índice de día (0 = lunes).
  final List<int> mealsPerDay;
  final ValueChanged<int> onSelect;
  final DateTime today;

  @override
  Widget build(BuildContext context) {
    if (AppColors.warm) return WarmWeekDayStrip(strip: this);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 8),
      decoration: AppTheme.surfaceDecoration(radius: AppRadius.lg),
      child: Row(
        children: [
          for (var i = 0; i < days.length; i++)
            Expanded(child: _day(context, i)),
        ],
      ),
    );
  }

  Widget _day(BuildContext context, int i) {
    final d = days[i];
    final abbr = _weekdayAbbr(context, d);
    final isSelected = i == selected;
    final isToday =
        d.year == today.year && d.month == today.month && d.day == today.day;
    final meals = mealsPerDay[i];
    return Semantics(
      button: true,
      selected: isSelected,
      label: context.l.ppDayMeals('$abbr ${d.day}', meals),
      child: InkWell(
        onTap: () => onSelect(i),
        borderRadius: BorderRadius.circular(AppRadius.md),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Column(
            children: [
              Text(
                abbr,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: isSelected
                      ? AppColors.terracottaText
                      : AppColors.inkMuted,
                ),
              ),
              const SizedBox(height: 6),
              AnimatedContainer(
                duration: AppMotion.fast,
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.terracotta : Colors.transparent,
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isToday && !isSelected
                        ? AppColors.terracotta.withValues(alpha: 0.45)
                        : Colors.transparent,
                    width: 2,
                  ),
                ),
                child: Text(
                  '${d.day}',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: isSelected ? AppColors.onTerracotta : AppColors.ink,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              SizedBox(
                height: 6,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    for (var k = 0; k < meals.clamp(0, 4); k++)
                      Container(
                        width: 5,
                        height: 5,
                        margin: const EdgeInsets.symmetric(horizontal: 1.5),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? AppColors.terracotta
                              : AppColors.sage,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Hueco de una comida del día. Con receta: foto, título y raciones; vacío:
/// invitación a añadir.
class MealSlotCard extends StatelessWidget {
  const MealSlotCard({
    super.key,
    required this.mealType,
    required this.onTap,
    this.title,
    this.image,
    this.detail,
    this.skipped = false,
    this.fromFreezer = false,
    this.leftover = false,
    this.time,
    this.inFast = false,
    this.extras = const [],
    this.onAddDish,
    this.state = MealSlotState.normal,
    this.cooks = true,
  });

  final String mealType;

  /// Hay que cocinarlo; si no (café, preparado, del congelador), la etiqueta
  /// de la siguiente comida dice "Ahora" en vez de "Toca cocinar".
  final bool cooks;

  /// Hoy: comida ya hecha o la siguiente que toca cocinar.
  final MealSlotState state;

  /// Otros platos de la comida (postre, segundo...), debajo del principal.
  final List<
    ({String id, String title, VoidCallback onTap, VoidCallback onRemove})
  >
  extras;

  /// "+ Añadir otro plato"; null si el hueco está vacío.
  final VoidCallback? onAddDish;

  /// Hora de la comida ("14:00") y si cae en el ayuno.
  final String? time;
  final bool inFast;
  final VoidCallback onTap;

  /// Título de la receta, o null si el hueco está vacío.
  final String? title;
  final Widget? image;
  final Widget? detail;
  final bool skipped;
  final bool fromFreezer;

  /// Sobras de lo cocinado ayer (modo "Cada dos días").
  final bool leftover;

  @override
  Widget build(BuildContext context) {
    if (AppColors.warm) return WarmMealSlotCard(card: this);
    final s = mealStyle(mealType);
    final empty = title == null;
    // La comida que toca cocinar ahora: tarjeta grande con el plato.
    final hero = state == MealSlotState.next && !empty && !skipped;
    // Hueco con receta: tarjeta con sombra suave. Vacío: plano y tenue, para
    // que se vea que falta algo.
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          boxShadow: empty ? AppElevation.level0 : AppElevation.level1,
        ),
        child: Material(
          // Vacías, ranura ligera y compacta; con receta, tarjeta blanca elevada.
          color: empty
              ? AppColors.card.withValues(alpha: 0.72)
              : AppColors.card,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: Border.all(
                  color: empty ? AppColors.cardEdge : AppColors.cardEdge,
                ),
              ),
              padding: empty
                  ? const EdgeInsets.symmetric(horizontal: 14, vertical: 11)
                  : const EdgeInsets.all(AppSpacing.md),
              child: empty
                  ? Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: s.bg,
                            borderRadius: BorderRadius.circular(AppRadius.md),
                          ),
                          child: Icon(s.icon, color: s.fg, size: 20),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Text(
                                    context.l.mealType(mealType).sentenceCase,
                                    style: TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: s.fg,
                                    ),
                                  ),
                                  if (time != null) ...[
                                    const SizedBox(width: 6),
                                    Text(
                                      inFast
                                          ? context.l.ppFastTime(time!)
                                          : time!,
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: AppColors.inkMuted,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                              const SizedBox(height: 2),
                              Text(
                                context.l.mealAdd(mealType),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.inkMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: s.bg,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(Icons.add_rounded, color: s.fg, size: 20),
                        ),
                      ],
                    )
                  : Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (hero)
                          _hero(context)
                        else
                          Row(
                            children: [
                              if (!empty && image != null)
                                Opacity(
                                  opacity: skipped ? 0.4 : 1,
                                  child: image!,
                                )
                              else
                                Container(
                                  width: 64,
                                  height: 64,
                                  decoration: BoxDecoration(
                                    color: s.bg,
                                    borderRadius: BorderRadius.circular(
                                      AppRadius.md,
                                    ),
                                  ),
                                  child: Icon(s.icon, color: s.fg, size: 28),
                                ),
                              const SizedBox(width: AppSpacing.md),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (state == MealSlotState.next && !empty)
                                      Padding(
                                        padding: const EdgeInsets.only(
                                          bottom: 6,
                                        ),
                                        child: _StateChip(
                                          text: cooks
                                              ? context.l.planCookNow
                                              : context.l.kindNow,
                                          bg: AppColors.ink,
                                          fg: AppColors.card,
                                        ),
                                      ),
                                    Row(
                                      children: [
                                        Icon(s.icon, size: 14, color: s.fg),
                                        const SizedBox(width: 4),
                                        Text(
                                          context.l
                                              .mealType(mealType)
                                              .sentenceCase,
                                          style: TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w700,
                                            color: s.fg,
                                          ),
                                        ),
                                        if (time != null) ...[
                                          const SizedBox(width: 6),
                                          Text(
                                            inFast
                                                ? context.l.ppFastTime(time!)
                                                : time!,
                                            style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w600,
                                              color: AppColors.inkMuted,
                                            ),
                                          ),
                                        ],
                                        if (skipped) ...[
                                          const SizedBox(width: 6),
                                          Text(
                                            context.l.ppEatOut,
                                            style: TextStyle(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w700,
                                              color: AppColors.inkMuted,
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      empty
                                          ? context.l.mealAdd(mealType)
                                          : title!,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 17,
                                        fontWeight: FontWeight.w700,
                                        color: empty
                                            ? AppColors.inkMuted
                                            : AppColors.ink,
                                        decoration: skipped
                                            ? TextDecoration.lineThrough
                                            : null,
                                      ),
                                    ),
                                    if (!empty && detail != null) detail!,
                                    if (state == MealSlotState.done && !empty)
                                      Padding(
                                        padding: const EdgeInsets.only(top: 6),
                                        child: _StateChip(
                                          text: context.l.planEaten,
                                          icon: Icons.check_rounded,
                                          bg: AppColors.sageBg,
                                          fg: AppColors.sage,
                                        ),
                                      ),
                                    if (leftover)
                                      Padding(
                                        padding: EdgeInsets.only(top: 2),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.replay_rounded,
                                              size: 13,
                                              color: AppColors.woodDark,
                                            ),
                                            SizedBox(width: 4),
                                            Text(
                                              context.l.planLeftover,
                                              style: TextStyle(
                                                fontSize: 13,
                                                color: AppColors.woodDark,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    if (fromFreezer)
                                      Padding(
                                        padding: EdgeInsets.only(top: 2),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.ac_unit_rounded,
                                              size: 13,
                                              color: AppColors.frost,
                                            ),
                                            SizedBox(width: 4),
                                            Text(
                                              context.l.ppFromFreezer,
                                              style: TextStyle(
                                                fontSize: 13,
                                                color: AppColors.frost,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              Icon(
                                empty
                                    ? Icons.add_circle_rounded
                                    : Icons.more_horiz_rounded,
                                color: empty ? s.fg : AppColors.inkMuted,
                                size: empty ? 28 : 22,
                              ),
                            ],
                          ),
                        for (final x in extras)
                          Dismissible(
                            key: ValueKey(x.id),
                            direction: DismissDirection.endToStart,
                            onDismissed: (_) => x.onRemove(),
                            background: Container(
                              alignment: Alignment.centerRight,
                              padding: const EdgeInsets.only(right: 12),
                              child: Icon(
                                Icons.delete_outline,
                                color: AppColors.expired,
                              ),
                            ),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(AppRadius.sm),
                              onTap: x.onTap,
                              child: Padding(
                                padding: const EdgeInsets.fromLTRB(76, 8, 0, 4),
                                child: Row(
                                  children: [
                                    Icon(
                                      Icons.add_rounded,
                                      size: 14,
                                      color: s.fg,
                                    ),
                                    const SizedBox(width: 6),
                                    Expanded(
                                      child: Text(
                                        x.title,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                          color: skipped
                                              ? AppColors.inkMuted
                                              : AppColors.ink,
                                          decoration: skipped
                                              ? TextDecoration.lineThrough
                                              : null,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        if (onAddDish != null)
                          Padding(
                            padding: const EdgeInsets.only(left: 64),
                            child: TextButton.icon(
                              onPressed: onAddDish,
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
      ),
    );
  }

  /// Cabecera dorada con "Toca cocinar", la hora y el plato en grande;
  /// debajo, el título y los detalles.
  Widget _hero(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 132,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.md),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.goldBg,
                AppColors.gold.withValues(alpha: 0.55),
              ],
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            children: [
              Positioned(
                left: 12,
                top: 12,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _StateChip(
                      text: cooks ? context.l.planCookNow : context.l.kindNow,
                      bg: AppColors.ink,
                      fg: AppColors.card,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      [
                        context.l.mealType(mealType).sentenceCase,
                        if (time != null)
                          inFast ? context.l.ppFastTime(time!) : time!,
                      ].join(' · '),
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink.withValues(alpha: 0.7),
                      ),
                    ),
                  ],
                ),
              ),
              if (image != null)
                Positioned(right: 12, top: 6, bottom: 6, child: image!),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        Row(
          children: [
            Expanded(
              child: Text(
                title!,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                ),
              ),
            ),
            Icon(Icons.more_horiz_rounded, color: AppColors.inkMuted, size: 22),
          ],
        ),
        ?detail,
        if (leftover || fromFreezer)
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: Text(
              leftover ? context.l.planLeftover : context.l.ppFromFreezer,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: leftover ? AppColors.woodDark : AppColors.frost,
              ),
            ),
          ),
      ],
    );
  }
}

/// Icono y color de cada aviso de la cocina en lote.
({IconData icon, Color fg, Color bg}) prepEventStyle(PrepEventKind k) =>
    switch (k) {
      PrepEventKind.compra => (
        icon: Icons.shopping_cart_outlined,
        fg: AppColors.sage,
        bg: AppColors.sageBg,
      ),
      PrepEventKind.cocina => (
        icon: Icons.outdoor_grill_outlined,
        fg: AppColors.terracotta,
        bg: AppColors.terracottaBg,
      ),
      PrepEventKind.sacar => (
        icon: Icons.ac_unit_rounded,
        fg: AppColors.frost,
        bg: AppColors.frostBg,
      ),
    };

/// Un aviso de la cocina en lote (compra, cocinar, pasar a la nevera): icono
/// en un círculo de color, fecha pequeña y el texto sobre la tarjeta, sin
/// bloque de color de fondo.
class PrepEventTile extends StatelessWidget {
  const PrepEventTile({
    super.key,
    required this.event,
    this.showDate = false,
    this.batches = const [],
  });

  final PrepEvent event;

  /// En la agenda de la semana se antepone el día ("JUE 29").
  final bool showDate;

  /// Tandas de ese día de cocina: si vienen, cada receta se pinta en su fila
  /// con chips de adónde va (en lugar de las líneas de texto del aviso).
  final List<PrepBatch> batches;

  @override
  Widget build(BuildContext context) {
    final s = prepEventStyle(event.kind);
    final d = event.date;
    final structured = batches.isNotEmpty;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(color: s.bg, shape: BoxShape.circle),
            child: Icon(s.icon, size: 19, color: s.fg),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (showDate)
                  Text(
                    '${_weekdayAbbr(context, d)} ${d.day}',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: s.fg,
                    ),
                  ),
                Text(
                  event.title,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                    color: AppColors.ink,
                  ),
                ),
                if (structured) ...[
                  for (final b in batches) _BatchRow(batch: b, cookDay: d),
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(
                      context.l.ppTapersAuto,
                      style: TextStyle(
                        fontSize: 13,
                        fontStyle: FontStyle.italic,
                        color: AppColors.inkMuted,
                      ),
                    ),
                  ),
                ] else
                  for (final l in event.lines)
                    Padding(
                      padding: const EdgeInsets.only(top: 3),
                      child: Text(
                        l,
                        style: TextStyle(
                          fontSize: 13,
                          height: 1.3,
                          color: AppColors.inkMuted,
                        ),
                      ),
                    ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Una receta del día de cocina: nombre, raciones y chips de adónde va.
class _BatchRow extends StatelessWidget {
  const _BatchRow({required this.batch, required this.cookDay});

  final PrepBatch batch;
  final DateTime cookDay;

  @override
  Widget build(BuildContext context) {
    final t = batch.title;
    final n = batch.totalServings;
    return Container(
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      decoration: BoxDecoration(
        color: AppColors.cream,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  t.isEmpty ? t : t[0].toUpperCase() + t.substring(1),
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    height: 1.25,
                    color: AppColors.ink,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Text(
                context.l.ppServings(n),
                style: TextStyle(fontSize: 13, color: AppColors.inkMuted),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Wrap(
            spacing: 6,
            runSpacing: 6,
            children: [
              for (final (spot, days) in taperSpots(batch, cookDay))
                _spotChip(context, spot, days),
            ],
          ),
        ],
      ),
    );
  }

  Widget _spotChip(BuildContext context, TaperSpot spot, String days) {
    final (icon, label, fg, bg) = switch (spot) {
      TaperSpot.reciente => (
        Icons.restaurant_rounded,
        context.l.ppFresh,
        AppColors.woodDark,
        AppColors.goldBg,
      ),
      TaperSpot.nevera => (
        Icons.kitchen_outlined,
        context.l.ppFridge(days),
        AppColors.sage,
        AppColors.sageBg,
      ),
      TaperSpot.congelador => (
        Icons.ac_unit_rounded,
        context.l.ppFreezer(days),
        AppColors.frost,
        AppColors.frostBg,
      ),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppRadius.pill),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: fg),
          const SizedBox(width: 4),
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
    );
  }
}

/// Día de la semana abreviado en el idioma del dispositivo ("LUN", "MON").
String _weekdayAbbr(BuildContext context, DateTime d) => DateFormat.E(
  Localizations.localeOf(context).toString(),
).format(d).replaceAll('.', '').sentenceCase;

/// Etiqueta pequeña del estado de una comida ("Toca cocinar", "Comido").
class _StateChip extends StatelessWidget {
  const _StateChip({
    required this.text,
    required this.bg,
    required this.fg,
    this.icon,
  });

  final String text;
  final Color bg;
  final Color fg;
  final IconData? icon;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(AppRadius.pill),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) ...[
          Icon(icon, size: 13, color: fg),
          const SizedBox(width: 4),
        ],
        Text(
          text,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: fg,
          ),
        ),
      ],
    ),
  );
}
