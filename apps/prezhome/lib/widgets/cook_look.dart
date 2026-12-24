import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_motion.dart';
import '../theme/app_theme.dart';
import '../utils/cook_step_hints.dart';
import 'food_image.dart';

/// Colores del modo cocina, la paleta cálida: un fondo por lo
/// que se hace en el paso (salvia, terracota, arena o mostaza) y una hoja de
/// papel debajo.
abstract final class CookColors {
  static Color get sheet => _pick(0xFFFFFDF7, 0xFF24201C);
  static Color get ink => _pick(0xFF2E1D14, 0xFFF2EBD9);
  static Color get soft => _pick(0xFF6B5A4B, 0xFFB5AB99);
  static Color get line => _pick(0xFFECDDC2, 0xFF3F382E);
  static const action = Color(0xFFBF4A26);
  static const actionEdge = Color(0xFF8C3216);
  static const mustard = Color(0xFFE8A923);
  static Color get done => _pick(0xFF55744B, 0xFF8DB07C);
  static Color get doneBg => _pick(0xFFEDF2E6, 0xFF2A3326);

  static Color get prep => _pick(0xFFD5DFC9, 0xFF35452C);
  static Color get wait => _pick(0xFFF1DDB5, 0xFF4A3D28);

  static Color scene(StepAction a) => switch (a) {
    StepAction.cut || StepAction.wash || StepAction.serve => prep,
    StepAction.fry || StepAction.oven => _pick(0xFFF0C4A8, 0xFF5E3726),
    StepAction.boil || StepAction.rest => wait,
    StepAction.mix ||
    StepAction.season ||
    StepAction.blend ||
    StepAction.other => _pick(0xFFF5D488, 0xFF57451A),
  };

  static Color _pick(int light, int dark) =>
      Color(AppColors.dark ? dark : light);
}

TextStyle cookText(
  double size, {
  FontWeight weight = FontWeight.w700,
  Color? color,
  double? height,
}) => GoogleFonts.bricolageGrotesque(
  fontSize: size,
  fontWeight: weight,
  color: color ?? CookColors.ink,
  height: height,
  letterSpacing: size >= 24 ? -0.4 : 0,
);

/// Botón con canto: baja al apretarlo.
class CookButton extends StatefulWidget {
  const CookButton({
    super.key,
    required this.onPressed,
    this.label,
    this.icon,
    this.tooltip,
    this.main = false,
    this.height = 62,
  });

  final VoidCallback? onPressed;
  final String? label;
  final IconData? icon;

  /// Para los que solo llevan icono.
  final String? tooltip;

  /// El de color: lo siguiente que hay que hacer. Uno por pantalla.
  final bool main;
  final double height;

  @override
  State<CookButton> createState() => _CookButtonState();
}

class _CookButtonState extends State<CookButton> {
  static const _edge = 5.0;
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    final fg = widget.main ? const Color(0xFFFFFDF7) : CookColors.ink;
    final button = Semantics(
      button: true,
      enabled: widget.onPressed != null,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: (_) => setState(() => _down = true),
        onTapCancel: () => setState(() => _down = false),
        onTapUp: (_) => setState(() => _down = false),
        onTap: widget.onPressed,
        child: Opacity(
          opacity: widget.onPressed == null ? 0.4 : 1,
          child: SizedBox(
            height: widget.height,
            width: widget.label == null ? widget.height : null,
            child: AnimatedContainer(
              duration: AppMotion.reduceMotionOf(context)
                  ? Duration.zero
                  : const Duration(milliseconds: 70),
              margin: EdgeInsets.only(
                top: _down ? _edge - 1 : 0,
                bottom: _down ? 1 : _edge,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: widget.main ? CookColors.action : CookColors.sheet,
                borderRadius: BorderRadius.circular(20),
                border: widget.main
                    ? null
                    : Border.all(color: CookColors.line, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: widget.main
                        ? CookColors.actionEdge
                        : CookColors.line,
                    offset: Offset(0, _down ? 1 : _edge),
                  ),
                ],
              ),
              child: widget.label == null
                  ? Icon(widget.icon, color: fg, size: 26)
                  : FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        widget.label!,
                        maxLines: 1,
                        style: cookText(widget.main ? 21 : 18, color: fg),
                      ),
                    ),
            ),
          ),
        ),
      ),
    );
    return widget.tooltip == null
        ? button
        : Tooltip(message: widget.tooltip!, child: button);
  }
}

/// Un ingrediente con su foto y la cantidad en grande; tocarlo lo marca.
class CookIngredientTile extends StatelessWidget {
  const CookIngredientTile({
    super.key,
    required this.name,
    required this.amount,
    required this.done,
    required this.onTap,
    this.photo,
  });

  final String name;

  /// "200 g"; vacío si ya se dijo en un paso anterior o no lleva cantidad.
  final String amount;
  final String? photo;
  final bool done;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      checked: done,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          HapticFeedback.selectionClick();
          onTap();
        },
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: ShapeDecoration(
            color: done ? CookColors.doneBg : CookColors.sheet,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
              side: BorderSide(
                color: done ? CookColors.done : CookColors.line,
                width: 2,
              ),
            ),
            shadows: [
              BoxShadow(
                color: done ? CookColors.done : CookColors.line,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Stack(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 10, 8, 10),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ExcludeSemantics(
                      child: Center(
                        child: FoodImage(
                          name: name,
                          imageUrl: photo,
                          size: 84,
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    // "2 cucharadas" entra en una línea; lo más largo, en dos.
                    if (amount.length > 14)
                      Text(
                        amount,
                        textAlign: TextAlign.center,
                        style: cookText(
                          15,
                          weight: FontWeight.w800,
                          height: 1.15,
                        ),
                      )
                    else if (amount.isNotEmpty)
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          amount,
                          maxLines: 1,
                          style: cookText(
                            22,
                            weight: FontWeight.w800,
                            height: 1.15,
                          ),
                        ),
                      ),
                    Text(
                      name,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: cookText(16, weight: FontWeight.w500, height: 1.2),
                    ),
                  ],
                ),
              ),
              if (done)
                Positioned(
                  top: 6,
                  right: 6,
                  child: CircleAvatar(
                    radius: 14,
                    backgroundColor: CookColors.done,
                    child: Icon(
                      Icons.check_rounded,
                      size: 20,
                      color: CookColors.sheet,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
