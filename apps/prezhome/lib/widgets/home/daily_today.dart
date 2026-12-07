import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../services/daily_items.dart';
import '../../theme/app_theme.dart';
import '../cat_glow.dart';
import 'warm_today.dart';

const _image = 'assets/images/hab_cada_dia.png';

/// Ya hecho hoy: el vaso servido.
const _doneImage = 'assets/images/hab_hecho.png';

/// Línea de estado de algo casero hoy: toca, hecho o cuándo toca.
String dailyStatus(BuildContext context, DailyToday d, DateTime now) {
  final l = context.l;
  if (d.madeToday) return l.dlyMadeToday;
  if (d.due || d.lastMade == null) return l.dlyDue;
  final last = d.lastMade!;
  final next = DateTime(last.year, last.month, last.day + d.item.everyDays!);
  final today = DateTime(now.year, now.month, now.day);
  return l.dlyNext(next.difference(today).inDays);
}

/// Botón redondo de "Hecho": vacío mientras toca, con el tick al hacerlo.
class DailyDoneButton extends StatelessWidget {
  const DailyDoneButton({
    super.key,
    required this.done,
    required this.busy,
    required this.onPressed,
    this.due = false,
  });

  final bool done;

  /// Toca hoy: el aro en terracota.
  final bool due;
  final bool busy;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final ring = done
        ? AppColors.sage
        : (due ? AppColors.terracotta : AppColors.inkMuted.withAlpha(110));
    return Semantics(
      button: true,
      label: context.l.dlyDone,
      checked: done,
      child: InkResponse(
        onTap: done || busy ? null : onPressed,
        radius: 26,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: done ? AppColors.sage : Colors.transparent,
            border: Border.all(color: ring, width: 2),
          ),
          child: busy
              ? Padding(
                  padding: const EdgeInsets.all(10),
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: AppColors.sage,
                  ),
                )
              : Icon(
                  Icons.check_rounded,
                  size: 22,
                  color: done ? AppColors.cream : ring,
                ),
        ),
      ),
    );
  }
}

/// Opción A: una fila por cosa dentro de la lista de papel de Hoy.
WarmTileData dailyTile(
  BuildContext context,
  DailyToday d, {
  required bool busy,
  required VoidCallback onDone,
  required VoidCallback onOpen,
}) {
  return WarmTileData(
    label: d.item.name,
    value: dailyStatus(context, d, DateTime.now()),
    number: false,
    image: d.madeToday ? _doneImage : _image,
    tone: d.due ? WarmTileTone.terracotta : WarmTileTone.sage,
    onTap: onOpen,
    trailing: DailyDoneButton(
      done: d.madeToday,
      due: d.due,
      busy: busy,
      onPressed: onDone,
    ),
  );
}

/// Opción B: tarjeta propia "Lo de cada día" bajo la lista de Hoy, con una
/// pastilla por cosa.
class DailyTodayCard extends StatelessWidget {
  const DailyTodayCard({
    super.key,
    required this.items,
    required this.busy,
    required this.onDone,
    required this.onOpen,
  });

  final List<DailyToday> items;
  final Set<String> busy;
  final ValueChanged<DailyToday> onDone;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    return Material(
      color: AppColors.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(color: AppColors.cardEdge),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 12, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              onTap: onOpen,
              borderRadius: BorderRadius.circular(12),
              child: Row(
                children: [
                  SizedBox.square(
                    dimension: 36,
                    child: ExcludeSemantics(
                      child: CatGlow(
                        child: Image.asset(_image, cacheWidth: 108),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      context.l.dlyTitle,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                      ),
                    ),
                  ),
                  Icon(
                    Icons.chevron_right_rounded,
                    size: 20,
                    color: AppColors.inkMuted,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final d in items) _pill(d, dailyStatus(context, d, now)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _pill(DailyToday d, String status) {
    final done = d.madeToday;
    final isBusy = busy.contains(d.item.id);
    final fg = done
        ? AppColors.sage
        : (d.due ? AppColors.terracottaText : AppColors.inkMuted);
    final bg = done
        ? AppColors.sageBg
        : (d.due ? AppColors.terracottaBg : AppColors.line);
    return Semantics(
      button: true,
      checked: done,
      label: '${d.item.name}, $status',
      child: Material(
        color: bg,
        shape: const StadiumBorder(),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: done || isBusy ? null : () => onDone(d),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(6, 6, 16, 6),
            child: ExcludeSemantics(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  DailyDoneButton(
                    done: done,
                    due: d.due,
                    busy: isBusy,
                    onPressed: () => onDone(d),
                  ),
                  const SizedBox(width: 8),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        d.item.name,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AppColors.ink,
                        ),
                      ),
                      Text(status, style: TextStyle(fontSize: 12, color: fg)),
                    ],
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
