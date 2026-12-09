import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../models/recipe.dart';
import '../../theme/app_motion.dart';
import '../../theme/app_section.dart';
import '../../theme/app_theme.dart';
import '../animations/animated_counter.dart';
import '../cat_glow.dart';
import '../dish_illustration.dart';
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

/// Hoy en el estilo "Cocina cálida": la comida que toca en grande, en
/// terracota, con el plato a la derecha y un botón para ponerse a cocinar.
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

  static const _photoH = 176.0;

  @override
  Widget build(BuildContext context) {
    final onT = AppColors.onTerracotta;
    // En oscuro el terracota de marca es claro y chillón: la tarjeta grande
    // va en un óxido profundo para que el texto crema se lea bien.
    final bg = AppColors.dark ? const Color(0xFF8A3518) : AppColors.terracotta;
    final r = recipe;
    // Foto entera arriba (sin recortes raros) y el texto debajo, en
    // terracota: nada se monta encima de nada.
    return Material(
      color: bg,
      borderRadius: BorderRadius.circular(28),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onOpen,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: _photoH,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  ExcludeSemantics(
                    child: r != null
                        ? RecipeImage(
                            recipe: r,
                            height: _photoH,
                            radius: 0,
                            cacheWidth: RecipeImage.fullCacheWidth,
                          )
                        : DishIllustration(title: title, mealTypes: [mealType]),
                  ),
                  // Funde la foto con el terracota de abajo.
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    height: 56,
                    child: IgnorePointer(
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [bg.withValues(alpha: 0), bg],
                          ),
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 16,
                    top: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF241C15).withValues(alpha: 0.72),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        tag,
                        style: const TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.8,
                          color: Color(0xFFFFF8EE),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 4, 22, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppFonts.serif(
                      fontSize: title.length > 30 ? 24 : 28,
                      height: 1.08,
                      color: onT,
                    ),
                  ),
                  if (subtitle.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 14,
                        color: onT.withValues(alpha: 0.9),
                      ),
                    ),
                  ],
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton(
                          onPressed: onOpen,
                          style: FilledButton.styleFrom(
                            backgroundColor: onT,
                            foregroundColor: const Color(0xFF241C15),
                            minimumSize: const Size(0, 48),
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
                        Expanded(
                          child: OutlinedButton(
                            onPressed: onNotCooking,
                            style: OutlinedButton.styleFrom(
                              foregroundColor: onT,
                              side: BorderSide(
                                color: onT.withValues(alpha: 0.6),
                              ),
                              minimumSize: const Size(0, 48),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                              ),
                            ),
                            child: Text(
                              context.l.ncAction,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

enum WarmTileTone {
  plain,
  terracotta,
  sage,
  peach,
  frost,

  /// Colores de sección: la fila lleva a esa pestaña ([AppSection]).
  hoy,
  comida,
  compra,
  casa,
}

class WarmTileData {
  const WarmTileData({
    required this.label,
    required this.value,
    required this.tone,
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
  final WarmTileTone tone;
  final VoidCallback? onTap;

  /// Cifra grande en serifa; si no, texto normal en negrita.
  final bool number;

  /// Algo atrasado o caducado: la línea de apoyo va en rojo de aviso.
  final bool alert;
}

/// Resumen del día en una lista de papel.
class WarmTiles extends StatelessWidget {
  const WarmTiles({super.key, required this.tiles});

  final List<WarmTileData> tiles;

  @override
  Widget build(BuildContext context) => _TileList(tiles);
}

/// Una sola tarjeta de papel con una fila por dato: dibujo, nombre, línea de
/// apoyo y la cifra a la derecha.
class _TileList extends StatelessWidget {
  const _TileList(this.tiles);

  final List<WarmTileData> tiles;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(color: AppColors.cardEdge),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          for (var i = 0; i < tiles.length; i++) ...[
            if (i > 0)
              Divider(
                height: 1,
                indent: 80,
                endIndent: 16,
                color: AppColors.line,
              ),
            _row(tiles[i]),
          ],
        ],
      ),
    );
  }

  /// La cifra de la pastilla: sube contando cuando es un número entero.
  Widget _pillNumber(String value, TextStyle style) {
    final n = int.tryParse(value);
    if (n == null) {
      return Text(value, textAlign: TextAlign.center, style: style);
    }
    return AnimatedCounter(
      value: n.toDouble(),
      formatter: (v) => v.round().toString(),
      style: style,
      duration: const Duration(milliseconds: 600),
    );
  }

  (Color, Color) _section(AppSection s) {
    final c = SectionColors.of(s);
    return (c.tint, c.text);
  }

  Widget _row(WarmTileData d) {
    final dk = AppColors.dark;
    final (Color bg, Color accent) = switch (d.tone) {
      WarmTileTone.terracotta => (
        AppColors.terracottaBg,
        AppColors.terracottaText,
      ),
      WarmTileTone.sage => (AppColors.sageBg, AppColors.sage),
      WarmTileTone.peach => (AppColors.peachBg, AppColors.peach),
      WarmTileTone.frost => (AppColors.frostBg, AppColors.frost),
      WarmTileTone.plain => (AppColors.line, AppColors.inkMuted),
      WarmTileTone.hoy => _section(AppSection.hoy),
      WarmTileTone.comida => _section(AppSection.comida),
      WarmTileTone.compra => _section(AppSection.compra),
      WarmTileTone.casa => _section(AppSection.casa),
    };
    // Sin cifra (Mañana), el texto va en la línea de abajo.
    final sub = d.number ? d.sub?.replaceAll('\n', ' · ') : d.value;
    final zero = d.number && d.value == '0';
    return InkWell(
      onTap: d.onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 12, 12, 12),
        child: Row(
          children: [
            SizedBox.square(
              dimension: 52,
              child: d.image != null && !AppColors.sober
                  ? ExcludeSemantics(
                      child: CatGlow(
                        child: Image.asset(
                          d.image!,
                          fit: BoxFit.contain,
                          cacheWidth: 156,
                        ),
                      ),
                    )
                  : Center(
                      child: Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: bg,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          d.icon ?? Icons.circle_outlined,
                          size: 22,
                          color: accent,
                        ),
                      ),
                    ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    d.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 15,
                      height: 1.3,
                      fontWeight: FontWeight.w700,
                      color: AppColors.ink,
                    ),
                  ),
                  if (sub != null && sub.isNotEmpty)
                    Text(
                      sub,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.3,
                        color: d.alert
                            ? AppColors.expired
                            : d.number
                            ? accent
                            : AppColors.inkMuted,
                        fontWeight: d.alert ? FontWeight.w600 : null,
                      ),
                    ),
                  if (d.extra != null) ...[const SizedBox(height: 6), d.extra!],
                ],
              ),
            ),
            if (d.trailing != null) ...[
              const SizedBox(width: 10),
              d.trailing!,
            ] else if (d.number) ...[
              const SizedBox(width: 10),
              Container(
                constraints: const BoxConstraints(minWidth: 34),
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: zero ? AppColors.line : bg,
                  borderRadius: BorderRadius.circular(99),
                ),
                child: _pillNumber(
                  d.value,
                  AppTextStyles.numeric(
                    TextStyle(
                      fontSize: 15,
                      height: 1.2,
                      fontWeight: FontWeight.w700,
                      color: zero
                          ? AppColors.inkMuted
                          : (dk ? accent : AppColors.ink),
                    ),
                  ),
                ),
              ),
            ],
            if (d.trailing == null) ...[
              const SizedBox(width: 4),
              Icon(
                Icons.chevron_right_rounded,
                size: 20,
                color: AppColors.inkMuted,
              ),
            ],
          ],
        ),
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
    return Row(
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
          fontSize: 12,
          fontWeight: FontWeight.w800,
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
