import 'package:flutter/material.dart';

import '../animations/press_scale.dart';
import '../../l10n/l10n.dart';
import '../../models/recipe.dart';
import '../../theme/app_motion.dart';
import '../../theme/app_theme.dart';
import '../animations/animated_counter.dart';
import '../cat_glow.dart';
import '../dish_illustration.dart';
import '../panel.dart';
import '../recipe_image.dart';

/// Escena de la cabecera de Hoy según el momento del día. Del 18 de
/// diciembre al 6 de enero, de día, la de Navidad.
String daySceneAsset(DateTime now) {
  final h = now.hour;
  final night = h >= 21 || h < 6;
  final christmas =
      (now.month == 12 && now.day >= 18) || (now.month == 1 && now.day <= 6);
  final name = night
      ? 'noche'
      : christmas
      ? 'navidad'
      : h < 12
      ? 'manana'
      : h < 15
      ? 'mediodia'
      : 'tarde';
  return 'assets/images/hoy_$name.png';
}

/// Hoy en el estilo "Cocina cálida": la comida que toca, con la foto a lo
/// grande y el nombre y el botón encima.
class WarmMealHero extends StatelessWidget {
  const WarmMealHero({
    super.key,
    required this.tag,
    required this.title,
    required this.subtitle,
    required this.mealType,
    required this.actionLabel,
    required this.onOpen,
    this.recipe,
    this.onNotCooking,
    this.heroTag,
  });

  final String tag;
  final String title;
  final String subtitle;
  final String mealType;
  final String actionLabel;
  final VoidCallback onOpen;
  final Recipe? recipe;

  /// "Hoy no me apetece": cambia la comida por algo ya hecho.
  final VoidCallback? onNotCooking;

  /// La foto crece hasta la ficha de la receta al abrirla.
  final String? heroTag;

  static const _minH = 330.0;

  @override
  Widget build(BuildContext context) {
    final r = recipe;
    return PressScale(pressedScale: 0.98, child: _card(context, r));
  }

  Widget _card(BuildContext context, Recipe? r) {
    const white = Color(0xFFFFFFFF);
    return Material(
      color: const Color(0xFF241812),
      borderRadius: AppRadius.lgRadius,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onOpen,
        child: Stack(
          children: [
            Positioned.fill(
              child: ExcludeSemantics(
                child: r != null
                    ? RecipeHero(
                        tag: heroTag,
                        recipe: r,
                        radius: AppRadius.lg,
                        child: LayoutBuilder(
                          builder: (_, c) => RecipeImage(
                            recipe: r,
                            height: c.maxHeight,
                            radius: 0,
                            cacheWidth: RecipeImage.fullCacheWidth,
                          ),
                        ),
                      )
                    : DishIllustration(title: title, mealTypes: [mealType]),
              ),
            ),
            // Oscurece solo por abajo, donde va la letra.
            const Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0x00160D08),
                      Color(0x99160D08),
                      Color(0xEB160D08),
                    ],
                    stops: [0.34, 0.66, 1],
                  ),
                ),
              ),
            ),
            ConstrainedBox(
              constraints: const BoxConstraints(minHeight: _minH),
              child: Align(
                alignment: Alignment.bottomLeft,
                heightFactor: 1,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(18, 120, 18, 18),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        [tag, if (subtitle.isNotEmpty) subtitle].join(' · '),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 15,
                          height: 1.3,
                          color: white,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppFonts.serif(
                          fontSize: 28,
                          height: 1.12,
                          letterSpacing: -0.4,
                          color: white,
                        ),
                      ),
                      const SizedBox(height: 14),
                      // El botón se hunde solo, sin arrastrar la foto.
                      PressScaleExclude(
                        child: Row(
                          children: [
                            Expanded(
                              child: FilledButton(
                                onPressed: onOpen,
                                style: FilledButton.styleFrom(
                                  minimumSize: const Size(0, 48),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 10,
                                  ),
                                ),
                                child: Text(
                                  actionLabel,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                            if (onNotCooking != null) ...[
                              const SizedBox(width: 10),
                              IconButton(
                                tooltip: context.l.ncAction,
                                onPressed: onNotCooking,
                                style: IconButton.styleFrom(
                                  backgroundColor: white.withValues(alpha: 0.2),
                                  foregroundColor: white,
                                  fixedSize: const Size.square(48),
                                  shape: const RoundedRectangleBorder(
                                    borderRadius: AppRadius.mdRadius,
                                  ),
                                ),
                                icon: const Icon(
                                  Icons.sentiment_neutral_rounded,
                                  size: 26,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class WarmTileData {
  const WarmTileData({
    required this.label,
    required this.value,
    this.sub,
    this.onTap,
    this.number = true,
    this.alert = false,
    this.icon,
    this.image,
    this.extra,
    this.trailing,
  });

  /// En vez de la cifra y la flecha (el botón de "Hecho").
  final Widget? trailing;

  /// Algo dibujado bajo la línea de apoyo (los días de la semana de la casa).
  final Widget? extra;

  /// Dibujo pequeño en la esquina de abajo a la derecha.
  final String? image;

  /// Icono en una pastilla arriba, para leer la ficha de un vistazo.
  final IconData? icon;

  final String label;
  final String value;
  final String? sub;
  final VoidCallback? onTap;

  /// Cifra grande en serifa; si no, texto normal en negrita.
  final bool number;

  /// Algo atrasado o caducado: la línea de apoyo va en rojo de aviso.
  final bool alert;
}

/// Filas de resumen en un solo panel blanco: dibujo, nombre y una cifra.
class WarmTiles extends StatelessWidget {
  const WarmTiles({super.key, required this.tiles});

  final List<WarmTileData> tiles;

  @override
  Widget build(BuildContext context) =>
      Panel(children: [for (final t in tiles) WarmTileRow(t)]);
}

/// Una fila de [WarmTiles], suelta para mezclarla con otras en un [Panel].
class WarmTileRow extends StatelessWidget {
  const WarmTileRow(this.data, {super.key});

  final WarmTileData data;

  @override
  Widget build(BuildContext context) {
    final d = data;
    final n = d.number ? int.tryParse(d.value) : null;
    // Sin cifra (Mañana), el texto va en la línea de abajo.
    final sub = d.number ? d.sub?.replaceAll('\n', ' · ') : d.value;
    return PanelRow(
      onTap: d.onTap,
      title: d.label,
      sub: sub,
      alert: d.alert,
      extra: d.extra,
      leading: d.image != null && !AppColors.sober
          ? ExcludeSemantics(
              child: CatGlow(
                child: Image.asset(
                  d.image!,
                  width: 44,
                  height: 44,
                  fit: BoxFit.contain,
                  cacheWidth: 132,
                ),
              ),
            )
          : Icon(
              d.icon ?? Icons.circle_outlined,
              size: 24,
              color: AppColors.inkMuted,
            ),
      trailing:
          d.trailing ??
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (n != null)
                AnimatedCounter(
                  value: n.toDouble(),
                  formatter: (v) => v.round().toString(),
                  style: AppTextStyles.numeric(
                    AppFonts.sans(fontSize: 17, color: AppColors.inkMuted),
                  ),
                  duration: const Duration(milliseconds: 600),
                )
              else if (d.number)
                RowValue(d.value),
              const SizedBox(width: 4),
              Icon(
                Icons.chevron_right_rounded,
                size: 22,
                color: AppColors.inkMuted,
              ),
            ],
          ),
    );
  }
}

/// Los siete días de la semana de la casa: relleno si ese día la casa quedó
/// al día, con un aro en el de hoy.
class WeekDots extends StatelessWidget {
  const WeekDots({super.key, required this.days, required this.todayIndex});

  final List<bool> days;
  final int todayIndex;

  @override
  Widget build(BuildContext context) {
    // Iniciales de los días en el idioma de la app (empiezan en domingo).
    final narrow = MaterialLocalizations.of(context).narrowWeekdays;
    final instant = AppMotion.reduceMotionOf(context);
    // Encoge si al lado hay una cifra y no caben los siete.
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < 7; i++) ...[
            if (i > 0) const SizedBox(width: 6),
            _dot(
              narrow[(i + 1) % 7],
              done: days[i],
              today: i == todayIndex,
              future: i > todayIndex,
              instant: instant,
            ),
          ],
        ],
      ),
    );
  }

  Widget _dot(
    String letter, {
    required bool done,
    required bool today,
    required bool future,
    required bool instant,
  }) {
    // Al tachar algo hoy, el día se rellena con un pequeño rebote.
    return AnimatedContainer(
      duration: instant ? Duration.zero : const Duration(milliseconds: 420),
      curve: Curves.easeOutBack,
      width: 24,
      height: 24,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: done ? AppColors.sage : AppColors.line,
        border: today ? Border.all(color: AppColors.ink, width: 1.5) : null,
      ),
      child: Text(
        letter,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: done
              ? AppColors.card
              : future
              ? AppColors.inkMuted.withValues(alpha: 0.6)
              : AppColors.inkMuted,
        ),
      ),
    );
  }
}
