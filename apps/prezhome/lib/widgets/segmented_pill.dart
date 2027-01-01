import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../theme/app_motion.dart';
import '../theme/app_section.dart';
import '../theme/app_theme.dart';
import 'animations/spring_value.dart';

/// Selector de vistas en píldora editorial: el indicador elevado se desliza
/// con un muelle (interrumpible) hasta la opción elegida.
class SegmentedPill extends StatelessWidget {
  const SegmentedPill({
    super.key,
    required this.labels,
    required this.selected,
    required this.onChanged,
    this.underline = false,
  });

  /// Pestañas de cabecera: texto con subrayado fino en el color de la
  /// sección, sin píldora de color (dirección «tranquila y ordenada»).
  final bool underline;

  final List<String> labels;
  final int selected;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    if (AppColors.warm) return _track(context);
    if (underline) return _underlineTabs(context);
    // Dentro de una pestaña, la opción elegida va en el color de su sección.
    final sec = SectionScope.colorsOf(context);
    final selectedFill = sec?.color ?? AppColors.card;
    final selectedText = sec?.onColor ?? AppColors.ink;
    final flat = sec != null;
    return Container(
      height: 44,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.iconTile,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: AppColors.cardEdge, width: 1),
      ),
      child: LayoutBuilder(
        builder: (context, c) {
          final w = c.maxWidth / labels.length;
          return Stack(
            children: [
              Positioned.fill(
                child: SpringValue(
                  value: selected.toDouble(),
                  spring: AppMotion.fluidBouncy,
                  builder: (context, x, child) => Transform.translate(
                    offset: Offset(x * w, 0),
                    child: child,
                  ),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      width: w,
                      height: double.infinity,
                      decoration: BoxDecoration(
                        color: selectedFill,
                        borderRadius: BorderRadius.circular(999),
                        border: flat
                            ? null
                            : Border.all(
                                color: AppColors.cardEdge.withValues(
                                  alpha: 0.6,
                                ),
                                width: 0.5,
                              ),
                        boxShadow: flat ? null : AppElevation.level1,
                      ),
                    ),
                  ),
                ),
              ),
              Row(
                children: [
                  for (var i = 0; i < labels.length; i++)
                    Expanded(
                      child: Semantics(
                        button: true,
                        selected: i == selected,
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          // Responde al tocar, sin esperar a levantar el dedo.
                          onTapDown: (_) {
                            if (i == selected) return;
                            HapticFeedback.selectionClick();
                            onChanged(i);
                          },
                          child: Center(
                            child: Text(
                              labels[i],
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: i == selected
                                    ? FontWeight.w700
                                    : FontWeight.w600,
                                color: i == selected
                                    ? selectedText
                                    : AppColors.inkMuted,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  /// Estilo cálido: carril beige con la opción elegida en blanco, que se
  /// desliza. Cada hueco mide según su texto, para que quepan nombres largos.
  Widget _track(BuildContext context) {
    TextStyle style(bool on) => AppFonts.sans(
      fontSize: 15,
      height: 1.2,
      fontWeight: on ? FontWeight.w700 : FontWeight.w400,
      color: on ? AppColors.ink : AppColors.inkMuted,
    );
    final scaler = MediaQuery.textScalerOf(context);
    return Container(
      constraints: const BoxConstraints(minHeight: 50),
      height: 50 + (scaler.scale(15) - 15).clamp(0, 30),
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: AppColors.track,
        borderRadius: AppRadius.mdRadius,
      ),
      child: LayoutBuilder(
        builder: (context, c) {
          final text = [
            for (final l in labels)
              (TextPainter(
                text: TextSpan(text: l, style: style(true)),
                textDirection: Directionality.of(context),
                textScaler: scaler,
                maxLines: 1,
              )..layout()).width,
          ];
          final total = text.fold(0.0, (a, b) => a + b);
          final spare = (c.maxWidth - total) / labels.length;
          final widths = [
            for (final w in text)
              spare > 0 ? w + spare : c.maxWidth * w / total,
          ];
          double left(double x) {
            final i = x.floor().clamp(0, labels.length - 1);
            final start = widths.take(i).fold(0.0, (a, b) => a + b);
            return start + widths[i] * (x - i);
          }

          double width(double x) {
            final i = x.floor().clamp(0, labels.length - 1);
            final j = (i + 1).clamp(0, labels.length - 1);
            return widths[i] + (widths[j] - widths[i]) * (x - i).clamp(0, 1);
          }

          return Stack(
            children: [
              Positioned.fill(
                child: SpringValue(
                  value: selected.toDouble(),
                  spring: AppMotion.fluidDefault,
                  builder: (context, x, child) => Align(
                    alignment: Alignment.centerLeft,
                    child: Transform.translate(
                      offset: Offset(left(x), 0),
                      child: SizedBox(
                        width: width(x),
                        height: double.infinity,
                        child: child,
                      ),
                    ),
                  ),
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.dark
                          ? const Color(0xFF4A4138)
                          : AppColors.card,
                      borderRadius: BorderRadius.circular(AppRadius.sm + 1),
                    ),
                  ),
                ),
              ),
              Row(
                children: [
                  for (var i = 0; i < labels.length; i++)
                    SizedBox(
                      width: widths[i],
                      height: double.infinity,
                      child: Semantics(
                        button: true,
                        selected: i == selected,
                        child: GestureDetector(
                          behavior: HitTestBehavior.opaque,
                          // Responde al tocar, sin esperar a levantar el dedo.
                          onTapDown: (_) {
                            if (i == selected) return;
                            HapticFeedback.selectionClick();
                            onChanged(i);
                          },
                          child: Center(
                            child: Text(
                              labels[i],
                              maxLines: 1,
                              softWrap: false,
                              overflow: TextOverflow.ellipsis,
                              style: style(i == selected),
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _underlineTabs(BuildContext context) {
    final mark = SectionScope.colorsOf(context)?.color ?? AppColors.ink;
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: AppColors.cardEdge)),
      ),
      child: Row(
        children: [
          for (var i = 0; i < labels.length; i++) ...[
            if (i > 0) const SizedBox(width: 22),
            Semantics(
              button: true,
              selected: i == selected,
              child: GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTapDown: (_) {
                  if (i == selected) return;
                  HapticFeedback.selectionClick();
                  onChanged(i);
                },
                child: AnimatedContainer(
                  duration: AppMotion.fast,
                  constraints: const BoxConstraints(minHeight: 44),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    border: Border(
                      bottom: BorderSide(
                        color: i == selected ? mark : Colors.transparent,
                        width: 3,
                      ),
                    ),
                  ),
                  child: Text(
                    labels[i],
                    maxLines: 1,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: i == selected ? AppColors.ink : AppColors.inkMuted,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
