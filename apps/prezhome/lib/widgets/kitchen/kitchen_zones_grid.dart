import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../theme/app_theme.dart';
import '../../utils/kitchen_zones.dart';
import '../animations/press_scale.dart';
import '../cat_glow.dart';
import '../panel.dart';

/// "Mi cocina": las zonas (nevera, congelador, despensa…) en fichas grandes
/// de su color con su dibujo. Tocar una la abre.
class KitchenZonesGrid extends StatelessWidget {
  const KitchenZonesGrid({
    super.key,
    required this.zones,
    required this.onSelect,
    this.onAdd,
    this.onSearch,
    this.trailing,
  });

  final List<ZoneSummary> zones;
  final ValueChanged<KitchenZone> onSelect;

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

  /// Las zonas, de dos en dos.
  Widget bodyOnly(BuildContext context) {
    if (AppColors.warm) {
      return Panel(
        children: [
          for (final z in zones) _ZoneRow(z, onTap: () => onSelect(z.zone)),
        ],
      );
    }
    const cols = 2;
    final rows = <List<ZoneSummary>>[
      for (var i = 0; i < zones.length; i += cols)
        zones.skip(i).take(cols).toList(),
    ];
    const gap = AppSpacing.md;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var r = 0; r < rows.length; r++) ...[
          if (r > 0) const SizedBox(height: gap),
          Row(
            children: [
              for (var c = 0; c < cols; c++) ...[
                if (c > 0) const SizedBox(width: gap),
                Expanded(
                  child: c >= rows[r].length
                      ? const SizedBox.shrink()
                      : _ZoneCard(
                          summary: rows[r][c],
                          onTap: () => onSelect(rows[r][c].zone),
                        ),
                ),
              ],
            ],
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

/// Una zona en una fila: su dibujo, el nombre y cuántas cosas hay.
class _ZoneRow extends StatelessWidget {
  const _ZoneRow(this.summary, {required this.onTap});

  final ZoneSummary summary;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final z = summary;
    return Semantics(
      button: true,
      label: _semanticLabel(context, z),
      excludeSemantics: true,
      onTap: onTap,
      child: ZonePanelRow(
        title: context.l.kitchenZone(z.zone.name),
        count: z.count,
        alert: _zoneAlert(context, z)?.$1,
        art: _ZoneArt(z.zone, size: 56),
        onTap: onTap,
      ),
    );
  }
}

/// Fila de zona (nevera, despensa, botiquín) con el dibujo a 56 px.
class ZonePanelRow extends StatelessWidget {
  const ZonePanelRow({
    super.key,
    required this.title,
    required this.count,
    required this.art,
    required this.onTap,
    this.alert,
  });

  final String title;
  final int count;
  final Widget art;
  final VoidCallback onTap;

  /// Lo que caduca o falta, en una línea.
  final String? alert;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 72),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        child: Row(
          children: [
            ExcludeSemantics(
              child: Opacity(
                opacity: count == 0 ? 0.55 : 1,
                child: CatGlow(child: art),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppFonts.sans(fontSize: 17, color: AppColors.ink),
                  ),
                  if (alert != null)
                    Text(
                      alert!,
                      style: AppFonts.sans(
                        fontSize: 15,
                        color: AppColors.expired,
                      ),
                    ),
                ],
              ),
            ),
            RowValue('$count'),
            const SizedBox(width: 4),
            Icon(
              Icons.chevron_right_rounded,
              size: 22,
              color: AppColors.inkMuted,
            ),
          ],
        ),
      ),
    ),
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
            borderRadius: BorderRadius.circular(AppRadius.lg),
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
                        style: AppTextStyles.headline.copyWith(fontSize: 22),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      z.count == 0
                          ? context.l.kzEmpty
                          : context.l.zoneItemCount(z.count),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.numeric(
                        TextStyle(
                          fontSize: 15,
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
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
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
