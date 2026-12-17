import 'dart:math' as math;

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

/// Hoy en el estilo "Cocina cálida": la comida que toca en tarjeta clara de
/// papel (foto limpia + acento verde de Comida en el botón principal).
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

  static const _photoH = 158.0;

  @override
  Widget build(BuildContext context) {
    final comida = SectionColors.of(AppSection.comida);
    final r = recipe;
    return Material(
      color: AppColors.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: AppColors.cardEdge),
      ),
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
                  Positioned(
                    left: 14,
                    top: 14,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 11,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF241C15).withValues(alpha: 0.76),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        tag,
                        style: const TextStyle(
                          fontSize: 11,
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
              padding: const EdgeInsets.fromLTRB(18, 14, 18, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: AppFonts.serif(
                      fontSize: title.length > 30 ? 21 : 24,
                      height: 1.12,
                      color: AppColors.ink,
                    ),
                  ),
                  if (subtitle.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Icon(
                          Icons.restaurant_rounded,
                          size: 14,
                          color: comida.text,
                        ),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            subtitle,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 13.5,
                              color: AppColors.inkMuted,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton(
                          onPressed: onOpen,
                          style: FilledButton.styleFrom(
                            backgroundColor: comida.color,
                            foregroundColor: comida.onColor,
                            minimumSize: const Size(0, 44),
                            // Con el relleno de serie, «Cocinar ahora» se
                            // cortaba en móviles de 400 px.
                            padding: const EdgeInsets.symmetric(horizontal: 10),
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
                              foregroundColor: AppColors.ink,
                              side: BorderSide(color: AppColors.cardEdge),
                              minimumSize: const Size(0, 44),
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

/// Resumen del día: cuadrícula 2×2 con código de colores ([grid] true) y/o
/// lista en tarjeta de papel con cifras centradas.
class WarmTiles extends StatelessWidget {
  const WarmTiles({super.key, required this.tiles, this.grid = false});

  final List<WarmTileData> tiles;
  final bool grid;

  @override
  Widget build(BuildContext context) {
    if (!grid || tiles.length < 2) return _TileList(tiles);
    final top = tiles.take(4).toList();
    final rest = tiles.skip(4).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _TileGrid(top),
        if (rest.isNotEmpty) ...[const SizedBox(height: 10), _TileList(rest)],
      ],
    );
  }
}

(Color bg, Color accent) _tileColors(WarmTileTone tone) {
  (Color, Color) sec(AppSection s) {
    final c = SectionColors.of(s);
    return (c.tint, c.text);
  }

  return switch (tone) {
    WarmTileTone.terracotta => (
      AppColors.terracottaBg,
      AppColors.terracottaText,
    ),
    WarmTileTone.sage => (AppColors.sageBg, AppColors.sage),
    WarmTileTone.peach => (AppColors.peachBg, AppColors.peach),
    WarmTileTone.frost => (AppColors.frostBg, AppColors.frost),
    WarmTileTone.plain => (AppColors.line, AppColors.inkMuted),
    WarmTileTone.hoy => sec(AppSection.hoy),
    WarmTileTone.comida => sec(AppSection.comida),
    WarmTileTone.compra => sec(AppSection.compra),
    WarmTileTone.casa => sec(AppSection.casa),
  };
}

Widget _tileCountPill(String value, TextStyle style) {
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

class _TileGrid extends StatelessWidget {
  const _TileGrid(this.tiles);

  final List<WarmTileData> tiles;

  @override
  Widget build(BuildContext context) {
    final scale = MediaQuery.textScalerOf(context).scale(1.0);
    final h = 114.0 + 22.0 * math.max(0.0, scale - 1.0);
    return Column(
      children: [
        for (var i = 0; i < tiles.length; i += 2) ...[
          if (i > 0) const SizedBox(height: 10),
          // Si queda una sola, ocupa la fila entera en vez de dejar un hueco.
          if (i + 1 >= tiles.length)
            SizedBox(height: h, child: _gridCard(tiles[i]))
          else
            Row(
              children: [
                for (var col = 0; col < 2; col++) ...[
                  if (col > 0) const SizedBox(width: 10),
                  Expanded(
                    child: SizedBox(
                      height: h,
                      child: _gridCard(tiles[i + col]),
                    ),
                  ),
                ],
              ],
            ),
        ],
      ],
    );
  }

  Widget _gridCard(WarmTileData d) {
    final (bg, accent) = _tileColors(d.tone);
    final sub = d.number ? d.sub?.replaceAll('\n', ' · ') : d.value;
    final zero = d.number && d.value == '0';
    final isAlert = d.alert && !zero;
    final badgeBg = isAlert
        ? AppColors.expiredBg
        : (zero ? AppColors.line : bg);
    final badgeFg = isAlert
        ? AppColors.expired
        : (zero ? AppColors.inkMuted : accent);
    return Material(
      color: AppColors.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: isAlert
              ? AppColors.expired.withValues(alpha: 0.35)
              : AppColors.cardEdge,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: d.onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: bg,
                      borderRadius: BorderRadius.circular(11),
                    ),
                    alignment: Alignment.center,
                    child: d.image != null && !AppColors.sober
                        ? ExcludeSemantics(
                            child: CatGlow(
                              child: Image.asset(
                                d.image!,
                                width: 30,
                                height: 30,
                                fit: BoxFit.contain,
                                cacheWidth: 96,
                              ),
                            ),
                          )
                        : Icon(
                            d.icon ?? Icons.circle_outlined,
                            size: 20,
                            color: accent,
                          ),
                  ),
                  const Spacer(),
                  if (d.number)
                    Container(
                      constraints: const BoxConstraints(
                        minWidth: 34,
                        minHeight: 28,
                      ),
                      alignment: Alignment.center,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: badgeBg,
                        borderRadius: BorderRadius.circular(99),
                      ),
                      child: _tileCountPill(
                        d.value,
                        AppTextStyles.numeric(
                          TextStyle(
                            fontSize: 14,
                            height: 1.15,
                            fontWeight: FontWeight.w800,
                            color: badgeFg,
                          ),
                        ),
                      ),
                    )
                  else
                    Icon(Icons.chevron_right_rounded, size: 20, color: accent),
                ],
              ),
              const Spacer(),
              Text(
                d.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 14.5,
                  height: 1.2,
                  fontWeight: FontWeight.w800,
                  color: AppColors.ink,
                ),
              ),
              if (sub != null && sub.isNotEmpty) ...[
                const SizedBox(height: 2),
                Text(
                  sub,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12.5,
                    height: 1.2,
                    color: isAlert ? AppColors.expired : AppColors.inkMuted,
                    fontWeight: isAlert ? FontWeight.w600 : null,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Una sola tarjeta de papel con una fila por dato: dibujo, nombre, línea de
/// apoyo y la cifra centrada a la derecha.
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

  Widget _row(WarmTileData d) {
    final dk = AppColors.dark;
    final (bg, accent) = _tileColors(d.tone);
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
                constraints: const BoxConstraints(minWidth: 36, minHeight: 28),
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: zero ? AppColors.line : bg,
                  borderRadius: BorderRadius.circular(99),
                ),
                child: _tileCountPill(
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
