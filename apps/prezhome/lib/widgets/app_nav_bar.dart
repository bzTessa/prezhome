import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:prez_ui/prez_ui.dart';

import '../theme/app_motion.dart';
import '../theme/app_theme.dart';

/// Barra de abajo del estilo cálido: blanca, pegada al borde, con el nombre de
/// cada pestaña siempre a la vista y el "+" en medio.
///
/// Deslizar el dedo a lo largo de la barra va cambiando de pestaña.
class AppNavBar extends StatelessWidget {
  const AppNavBar({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onSelected,
    required this.action,
  });

  final List<FloatingNavItem> items;
  final int selectedIndex;
  final ValueChanged<int> onSelected;
  final FloatingNavAction action;

  @override
  Widget build(BuildContext context) {
    final half = (items.length / 2).ceil();
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.card,
        border: Border(top: BorderSide(color: AppColors.line)),
      ),
      child: SafeArea(
        top: false,
        child: SizedBox(
          height: 56 + MediaQuery.textScalerOf(context).scale(16),
          child: LayoutBuilder(
            builder: (context, c) {
              void scrub(double dx) {
                final slots = items.length + 1;
                final slot = (dx / c.maxWidth * slots).floor().clamp(
                  0,
                  slots - 1,
                );
                if (slot == half) return;
                final i = slot > half ? slot - 1 : slot;
                if (i != selectedIndex) onSelected(i);
              }

              return GestureDetector(
                behavior: HitTestBehavior.translucent,
                onHorizontalDragStart: (d) => scrub(d.localPosition.dx),
                onHorizontalDragUpdate: (d) => scrub(d.localPosition.dx),
                child: Row(
                  children: [
                    for (var i = 0; i < items.length; i++) ...[
                      if (i == half) Expanded(child: Center(child: _plus())),
                      Expanded(
                        child: _NavTab(
                          item: items[i],
                          selected: i == selectedIndex,
                          onTap: () => onSelected(i),
                        ),
                      ),
                    ],
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _plus() => Tooltip(
    message: action.tooltip,
    child: Semantics(
      button: true,
      label: action.tooltip,
      excludeSemantics: true,
      child: Material(
        color: AppColors.terracotta,
        borderRadius: AppRadius.mdRadius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: action.onPressed,
          child: SizedBox.square(
            dimension: 52,
            child: Icon(action.icon, color: AppColors.onTerracotta, size: 28),
          ),
        ),
      ),
    ),
  );
}

class _NavTab extends StatelessWidget {
  const _NavTab({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  final FloatingNavItem item;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.terracottaText : AppColors.inkMuted;
    return Semantics(
      button: true,
      selected: selected,
      label: item.label,
      excludeSemantics: true,
      child: InkResponse(
        onTap: () {
          if (!selected) HapticFeedback.selectionClick();
          onTap();
        },
        radius: 40,
        child: SizedBox.expand(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedSwitcher(
                duration: AppMotion.reduceMotionOf(context)
                    ? Duration.zero
                    : AppMotion.fast,
                child: Icon(
                  selected ? item.selectedIcon ?? item.icon : item.icon,
                  key: ValueKey(selected),
                  size: 26,
                  color: color,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                item.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 13,
                  height: 1.2,
                  fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
