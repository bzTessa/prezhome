import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../models/recipe.dart';
import '../../theme/app_theme.dart';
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
      : h < 16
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
                        : ColoredBox(
                            color: AppColors.dark
                                ? AppColors.card
                                : const Color(0xFFF7EBD9),
                            child: Padding(
                              padding: const EdgeInsets.all(24),
                              child: DishIllustration(
                                title: title,
                                mealTypes: [mealType],
                              ),
                            ),
                          ),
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
                          child: Text(actionLabel, maxLines: 1),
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

enum WarmTileTone { plain, terracotta, sage, peach, frost }

class WarmTileData {
  const WarmTileData({
    required this.label,
    required this.value,
    required this.tone,
    this.sub,
    this.onTap,
    this.number = true,
    this.icon,
    this.image,
  });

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
}

/// Fichas de dos en dos; si sobra una, ocupa todo el ancho.
class WarmTiles extends StatelessWidget {
  const WarmTiles({super.key, required this.tiles});

  final List<WarmTileData> tiles;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var i = 0; i < tiles.length; i += 2) ...[
          if (i > 0) const SizedBox(height: 12),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(child: _Tile(tiles[i])),
                if (i + 1 < tiles.length) ...[
                  const SizedBox(width: 12),
                  Expanded(child: _Tile(tiles[i + 1])),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile(this.d);

  final WarmTileData d;

  @override
  Widget build(BuildContext context) {
    final dk = AppColors.dark;
    final (Color bg, Color fg) = switch (d.tone) {
      WarmTileTone.plain => (AppColors.card, AppColors.inkMuted),
      WarmTileTone.terracotta => (
        AppColors.terracottaBg,
        dk ? AppColors.terracottaText : const Color(0xFF6E2A12),
      ),
      WarmTileTone.sage => (
        AppColors.sageBg,
        dk ? AppColors.sage : const Color(0xFF2F4D31),
      ),
      WarmTileTone.peach => (
        AppColors.peachBg,
        dk ? AppColors.peach : const Color(0xFF6B4614),
      ),
      WarmTileTone.frost => (
        AppColors.frostBg,
        dk ? AppColors.frost : const Color(0xFF2C4656),
      ),
    };
    return Material(
      color: bg,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: BorderSide(color: fg.withValues(alpha: dk ? 0.22 : 0.14)),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: d.onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 150),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 12, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    if (d.icon != null && d.image == null) ...[
                      Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: fg.withValues(alpha: 0.12),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(d.icon, size: 17, color: fg),
                      ),
                      const SizedBox(width: 8),
                    ],
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          d.label,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: fg,
                          ),
                        ),
                      ),
                    ),
                    if (d.image != null)
                      // El dibujo entero, arriba a la derecha, sin recortar.
                      ExcludeSemantics(
                        child: Container(
                          width: 58,
                          height: 58,
                          padding: const EdgeInsets.all(5),
                          decoration: BoxDecoration(
                            color: AppColors.card.withValues(
                              alpha: dk ? 0.35 : 0.7,
                            ),
                            shape: BoxShape.circle,
                          ),
                          child: Image.asset(
                            d.image!,
                            fit: BoxFit.contain,
                            cacheWidth: 174,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  d.value,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: d.number
                      ? AppTextStyles.numeric(
                          AppFonts.serif(
                            fontSize: 36,
                            height: 1,
                            color: AppColors.ink,
                          ),
                        )
                      : AppTextStyles.title.copyWith(height: 1.25),
                ),
                if (d.sub != null && d.sub!.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    d.sub!,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 13, color: fg),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
