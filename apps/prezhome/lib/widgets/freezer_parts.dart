import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../models/inventory_item.dart';
import '../services/freezer_stock.dart';
import '../theme/app_theme.dart';
import 'food_image.dart';

/// Nombre corto de lo del congelador: sin "en raciones" ni "en bolsa".
String freezerShortName(String name) => name
    .replaceAll(RegExp(r' en raciones$', caseSensitive: false), '')
    .replaceAll(RegExp(r' en bolsa$', caseSensitive: false), '')
    .trim();

/// "A + B + C" con nombres cortos, en minúscula salvo el primero.
String freezerComboName(List<InventoryItem> parts) {
  final names = [for (final p in parts) freezerShortName(p.name)];
  return [
    for (final (i, n) in names.indexed)
      i == 0 || n.isEmpty ? n : n[0].toLowerCase() + n.substring(1),
  ].join(' + ');
}

/// Lo que da una cosa del congelador: "2 bolsas · 4 raciones" o "3 raciones".
String freezerAmount(BuildContext context, InventoryItem i) {
  final l = context.l;
  if (i.unit == 'bolsas') {
    return l.frzBags(i.quantity.round(), FreezerStock.portionsOf(i));
  }
  if (i.unit == 'unidades' && i.kind != 'ingredient') {
    return l.frzUnits(i.quantity.round());
  }
  return l.frzPortions(FreezerStock.portionsOf(i));
}

/// Título de sección de Mi congelador, con apoyo opcional al lado.
class FreezerSectionTitle extends StatelessWidget {
  const FreezerSectionTitle(this.title, {super.key, this.hint, this.image});

  final String title;
  final String? hint;

  /// Dibujo pequeño a la izquierda (no con el estilo sobrio).
  final String? image;

  @override
  Widget build(BuildContext context) {
    final img = image;
    final text = Semantics(
      header: true,
      child: Text.rich(
        TextSpan(
          text: title,
          style: AppTextStyles.headline,
          children: [
            if (hint != null)
              TextSpan(text: '  $hint', style: AppTextStyles.labelMuted),
          ],
        ),
      ),
    );
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 22, 4, 8),
      child: img == null || AppColors.sober
          ? text
          : Row(
              children: [
                Image.asset(img, width: 40, height: 40, cacheWidth: 120),
                const SizedBox(width: 10),
                Expanded(child: text),
              ],
            ),
    );
  }
}

/// Tarjeta de papel con filas separadas por una línea.
class FreezerCard extends StatelessWidget {
  const FreezerCard({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: AppTheme.cardDecoration(radius: AppRadius.lg),
      child: Material(
        type: MaterialType.transparency,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        clipBehavior: Clip.antiAlias,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
          child: Column(
            children: [
              for (final (i, c) in children.indexed) ...[
                if (i > 0) Divider(height: 1, color: AppColors.line),
                c,
              ],
            ],
          ),
        ),
      ),
    );
  }
}

/// Una fila: foto o dibujo, nombre, apoyo y algo a la derecha.
class FreezerRow extends StatelessWidget {
  const FreezerRow({
    super.key,
    required this.name,
    this.imageUrl,
    this.subtitle,
    this.subtitleColor,
    this.trailing,
    this.onTap,
    this.leading,
  });

  final String name;
  final String? imageUrl;
  final String? subtitle;
  final Color? subtitleColor;
  final Widget? trailing;
  final VoidCallback? onTap;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppRadius.md),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 56),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              leading ??
                  FoodImage(
                    name: freezerShortName(name),
                    imageUrl: imageUrl,
                    size: 42,
                    radius: 12,
                  ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.bodyStrong,
                    ),
                    if (subtitle != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        subtitle!,
                        style: AppTextStyles.labelMuted.copyWith(
                          color: subtitleColor,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              if (trailing != null) ...[const SizedBox(width: 8), trailing!],
            ],
          ),
        ),
      ),
    );
  }
}

/// Piezas de un táper, una encima de otra.
class FreezerPieceStack extends StatelessWidget {
  const FreezerPieceStack({super.key, required this.parts, this.size = 34});

  final List<InventoryItem> parts;
  final double size;

  @override
  Widget build(BuildContext context) {
    final step = size * 0.62;
    return SizedBox(
      width: size + step * (parts.length - 1),
      height: size,
      child: Stack(
        children: [
          for (final (i, p) in parts.indexed)
            Positioned(
              left: step * i,
              child: Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.card, width: 2),
                ),
                child: ClipOval(
                  child: FoodImage(
                    name: p.name,
                    imageUrl: p.imageUrl,
                    size: size - 4,
                    radius: size,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
