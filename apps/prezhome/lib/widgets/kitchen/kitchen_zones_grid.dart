import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../theme/app_motion.dart';
import '../../theme/app_theme.dart';
import '../../utils/kitchen_zones.dart';
import '../animations/press_scale.dart';

/// Cómo se pintan las zonas de "Mi cocina".
enum ZoneGridStyle {
  /// Dos columnas de fichas grandes: dibujo, nombre en serif y estado.
  /// Tocar una abre la zona en su propia pantalla.
  cards,

  /// Tres columnas de pestañas bajas: la zona elegida se ve debajo.
  tabs,

  /// Solo texto, como los selectores "tinta": borde fino y la elegida
  /// rellena de tinta. Sin dibujos ni colores por zona.
  ink,
}

/// "Mi cocina": las zonas (nevera, congelador, despensa…) con sus
/// ilustraciones, en fichas o en pestañas según [style].
class KitchenZonesGrid extends StatelessWidget {
  const KitchenZonesGrid({
    super.key,
    required this.zones,
    required this.selected,
    required this.onSelect,
    this.style = ZoneGridStyle.tabs,
    this.onAdd,
    this.onSearch,
    this.trailing,
  });

  final List<ZoneSummary> zones;
  final KitchenZone? selected;
  final ValueChanged<KitchenZone> onSelect;
  final ZoneGridStyle style;

  /// Botón rápido "+" en la cabecera (p. ej. dentro de Compra > En casa).
  final VoidCallback? onAdd;

  /// Lupa de la cabecera para buscar en casa.
  final VoidCallback? onSearch;

  /// Acciones de la cabecera (p. ej. el menú para limpiar).
  final Widget? trailing;

  static ({Color bg, Color fg, IconData icon}) styleOf(KitchenZone z) =>
      switch (z) {
        KitchenZone.nevera => (
          bg: AppColors.sageBg,
          fg: AppColors.sage,
          icon: Icons.kitchen_rounded,
        ),
        KitchenZone.congelador => (
          bg: AppColors.frostBg,
          fg: AppColors.frost,
          icon: Icons.ac_unit_rounded,
        ),
        KitchenZone.despensa => (
          bg: AppColors.peachBg,
          fg: AppColors.peach,
          icon: Icons.inventory_2_rounded,
        ),
        KitchenZone.especias => (
          bg: AppColors.soonBg,
          fg: AppColors.soon,
          icon: Icons.grass_rounded,
        ),
        KitchenZone.limpieza => (
          bg: AppColors.lilacBg,
          fg: AppColors.lilac,
          icon: Icons.cleaning_services_rounded,
        ),
        KitchenZone.hogar => (
          bg: AppColors.frostBg,
          fg: AppColors.frost,
          icon: Icons.soap_rounded,
        ),
      };

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      headerOnly(context),
      const SizedBox(height: AppSpacing.sm),
      bodyOnly(context),
    ],
  );

  /// Título "Mi cocina", cuántas cosas hay y los botones.
  Widget headerOnly(BuildContext context) {
    final total = zones.fold<int>(0, (s, z) => s + z.count);
    return Row(
      children: [
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Flexible(
                child: Text(
                  context.l.kzMyKitchen,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.headline,
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              Text(
                context.l.zoneItemCount(total),
                style: AppTextStyles.labelMuted,
              ),
            ],
          ),
        ),
        if (onSearch != null)
          IconButton(
            tooltip: context.l.panSearchHint,
            visualDensity: VisualDensity.compact,
            icon: Icon(Icons.search_rounded, color: AppColors.ink),
            onPressed: onSearch,
          ),
        if (onAdd != null)
          IconButton(
            tooltip: context.l.panAddTooltip,
            visualDensity: VisualDensity.compact,
            icon: Icon(Icons.add_rounded, color: AppColors.ink),
            onPressed: onAdd,
          ),
        ?trailing,
      ],
    );
  }

  /// Las zonas, en filas de dos fichas o de tres pestañas.
  Widget bodyOnly(BuildContext context) {
    final cards = style == ZoneGridStyle.cards;
    final cols = cards ? 2 : 3;
    final rows = <List<ZoneSummary>>[
      for (var i = 0; i < zones.length; i += cols)
        zones.skip(i).take(cols).toList(),
    ];
    final gap = cards ? AppSpacing.md : AppSpacing.sm;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var r = 0; r < rows.length; r++) ...[
          if (r > 0) SizedBox(height: gap),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var c = 0; c < cols; c++) ...[
                  if (c > 0) SizedBox(width: gap),
                  Expanded(
                    child: c >= rows[r].length
                        ? const SizedBox.shrink()
                        : cards
                        ? _ZoneCard(
                            summary: rows[r][c],
                            onTap: () => onSelect(rows[r][c].zone),
                          )
                        : style == ZoneGridStyle.ink
                        ? _ZoneInk(
                            summary: rows[r][c],
                            selected: selected == rows[r][c].zone,
                            onTap: () => onSelect(rows[r][c].zone),
                          )
                        : _ZoneTab(
                            summary: rows[r][c],
                            selected: selected == rows[r][c].zone,
                            onTap: () => onSelect(rows[r][c].zone),
                          ),
                  ),
                ],
              ],
            ),
          ),
        ],
      ],
    );
  }
}

/// Dibujo de la zona; si falta el archivo, su icono.
class _ZoneArt extends StatelessWidget {
  const _ZoneArt(this.zone, {required this.size});

  final KitchenZone zone;
  final double size;

  @override
  Widget build(BuildContext context) {
    final s = KitchenZonesGrid.styleOf(zone);
    return Image.asset(
      zone.assetPath,
      width: size,
      height: size,
      fit: BoxFit.contain,
      cacheWidth: (size * 3).round(),
      errorBuilder: (_, _, _) => Icon(s.icon, size: size * 0.75, color: s.fg),
    );
  }
}

/// Línea de estado de una zona: lo caducado manda sobre lo que caduca pronto.
(String, Color)? _zoneAlert(BuildContext context, ZoneSummary z) {
  if (z.expired > 0) {
    return (context.l.kzExpiredCount(z.expired), AppColors.expired);
  }
  if (z.soon > 0) return (context.l.kzSoonCount(z.soon), AppColors.soon);
  return null;
}

String _semanticLabel(BuildContext context, ZoneSummary z) {
  final alert = _zoneAlert(context, z);
  return '${context.l.kitchenZone(z.zone.name)}: '
      '${context.l.zoneItemCount(z.count)}'
      '${alert == null ? '' : ', ${alert.$1}'}';
}

class _Dot extends StatelessWidget {
  const _Dot(this.color, {this.size = 7});

  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) => Container(
    width: size,
    height: size,
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  );
}

/// Ficha grande: fondo del color de la zona, nombre en serif arriba y el
/// dibujo grande abajo a la derecha, asomando por la esquina.
class _ZoneCard extends StatelessWidget {
  const _ZoneCard({required this.summary, required this.onTap});

  final ZoneSummary summary;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final z = summary;
    final s = KitchenZonesGrid.styleOf(z.zone);
    final alert = _zoneAlert(context, z);
    return Semantics(
      button: true,
      label: _semanticLabel(context, z),
      excludeSemantics: true,
      child: PressScale(
        onTap: onTap,
        pressedScale: 0.97,
        child: Container(
          height: 150,
          decoration: BoxDecoration(
            color: s.bg,
            borderRadius: BorderRadius.circular(24),
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            children: [
              Positioned(
                right: -6,
                bottom: -8,
                child: _ZoneArt(z.zone, size: 104),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 12, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        context.l.kitchenZone(z.zone.name),
                        maxLines: 1,
                        style: AppTextStyles.headline.copyWith(fontSize: 21),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      z.count == 0
                          ? context.l.kzEmpty
                          : context.l.zoneItemCount(z.count),
                      style: AppTextStyles.numeric(
                        TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.ink.withValues(alpha: 0.72),
                        ),
                      ),
                    ),
                    const Spacer(),
                    if (alert != null)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: alert.$2,
                          borderRadius: AppRadius.pillRadius,
                        ),
                        child: Text(
                          alert.$1,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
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

/// Pestaña baja: dibujo pequeño y cifra arriba, el nombre debajo. La elegida,
/// con el color de su zona.
class _ZoneTab extends StatelessWidget {
  const _ZoneTab({
    required this.summary,
    required this.selected,
    required this.onTap,
  });

  final ZoneSummary summary;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final z = summary;
    final s = KitchenZonesGrid.styleOf(z.zone);
    final alert = _zoneAlert(context, z);
    return Semantics(
      button: true,
      selected: selected,
      label: _semanticLabel(context, z),
      excludeSemantics: true,
      child: PressScale(
        onTap: onTap,
        pressedScale: 0.97,
        child: AnimatedContainer(
          duration: AppMotion.effectiveDuration(
            AppMotion.fast,
            reduceMotion: AppMotion.reduceMotionOf(context),
          ),
          padding: const EdgeInsets.fromLTRB(10, 8, 10, 9),
          decoration: BoxDecoration(
            color: selected ? s.bg : AppColors.card,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(
              color: selected ? s.fg : AppColors.cardEdge,
              width: selected ? 1.5 : 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _ZoneArt(z.zone, size: 34),
                  const Spacer(),
                  if (alert != null) ...[
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: _Dot(alert.$2, size: 6),
                    ),
                    const SizedBox(width: 4),
                  ],
                  Text(
                    '${z.count}',
                    style: AppTextStyles.numeric(
                      TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        color: z.count == 0
                            ? AppColors.inkMuted
                            : AppColors.ink,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                context.l.kitchenZone(z.zone.name),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Pestaña de texto: nombre y cifra; la elegida, rellena de tinta.
class _ZoneInk extends StatelessWidget {
  const _ZoneInk({
    required this.summary,
    required this.selected,
    required this.onTap,
  });

  final ZoneSummary summary;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final z = summary;
    final alert = _zoneAlert(context, z);
    final fg = selected ? AppColors.cream : AppColors.ink;
    return Semantics(
      button: true,
      selected: selected,
      label: _semanticLabel(context, z),
      excludeSemantics: true,
      child: PressScale(
        onTap: onTap,
        pressedScale: 0.97,
        child: AnimatedContainer(
          duration: AppMotion.effectiveDuration(
            AppMotion.fast,
            reduceMotion: AppMotion.reduceMotionOf(context),
          ),
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: selected ? AppColors.ink : Colors.transparent,
            borderRadius: AppRadius.pillRadius,
            border: Border.all(
              color: selected ? AppColors.ink : AppColors.line,
            ),
          ),
          // Encoge el texto antes que cortarlo ("Condimentos" en 320 px).
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Flexible(
                  fit: FlexFit.loose,
                  child: Text(
                    context.l.kitchenZone(z.zone.name),
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: fg,
                    ),
                  ),
                ),
                const SizedBox(width: 5),
                Text(
                  '${z.count}',
                  style: AppTextStyles.numeric(
                    TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: selected
                          ? AppColors.cream.withValues(alpha: 0.7)
                          : AppColors.inkMuted,
                    ),
                  ),
                ),
                if (alert != null) ...[
                  const SizedBox(width: 4),
                  _Dot(alert.$2, size: 6),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
