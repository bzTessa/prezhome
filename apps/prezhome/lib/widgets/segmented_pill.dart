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
    if (underline) return _underlineTabs(context);
    // En el estilo cálido la opción elegida va en tinta, como la barra de abajo.
    final warm = AppColors.warmLight;
    // Dentro de una pestaña, la opción elegida va en el color de su sección.
    final sec = SectionScope.colorsOf(context);
    final selectedFill = sec?.color ?? (warm ? AppColors.ink : AppColors.card);
    final selectedText =
        sec?.onColor ?? (warm ? AppColors.cream : AppColors.ink);
    final flat = warm || sec != null;
    return Container(
      height: 44,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: sec != null && AppColors.warm
            ? AppColors.card
            : AppColors.iconTile,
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
                                fontSize: 14,
                                fontWeight: i == selected
                                    ? FontWeight.w800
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
                      fontSize: 15.5,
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
