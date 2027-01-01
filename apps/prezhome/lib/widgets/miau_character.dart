import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
import '../theme/app_motion.dart';
import 'cat_glow.dart';

/// Estados de ánimo de la mascota. Cada uno mapea a una imagen.
/// Si aún no tienes la imagen específica, cae a la imagen por defecto.
enum MiauMood {
  greeting,
  celebrating,
  sleeping,
  cooking,
  curious,
  shopping,
  worried,
  neutral,
}

/// La mascota como elemento gráfico limpio: muestra la ilustración según el
/// contexto, cambia de pose con transición suave y responde al toque cuando
/// [interactive] es true.
///
/// Saluda, celebra, compra, duerme y cocina en movimiento; con «reducir
/// movimiento», el dibujo quieto.
///
/// [float] y [showEffects] se conservan por compatibilidad con llamadas
/// existentes, evitando movimientos continuos o partículas dibujadas encima.
class MiauCharacter extends StatefulWidget {
  final MiauMood mood;
  final double size;
  final bool float;
  final bool interactive;
  final bool showEffects;
  final VoidCallback? onTap;

  const MiauCharacter({
    super.key,
    this.mood = MiauMood.neutral,
    this.size = 96,
    this.float = true,
    this.interactive = false,
    this.showEffects = true,
    this.onTap,
  });

  static const String _base = 'assets/images/presidente_prezhome.jpg';

  static const Map<MiauMood, String> _poseAssets = {
    MiauMood.greeting: 'assets/images/miau_saludando.png',
    MiauMood.celebrating: 'assets/images/miau_celebrando.png',
    MiauMood.sleeping: 'assets/images/miau_durmiendo.png',
    MiauMood.cooking: 'assets/images/miau_cocinando.png',
    MiauMood.curious: 'assets/images/miau_pensando.png',
    MiauMood.shopping: 'assets/images/miau_comprando.png',
    MiauMood.worried: 'assets/images/miau_triste.png',
    MiauMood.neutral: 'assets/images/miau_saludando.png',
  };

  /// El mismo dibujo en movimiento, en bucle. [scale], [dx] y [dy] (en partes
  /// del tamaño) lo encajan justo encima del dibujo quieto: el animado lleva
  /// aire alrededor para los saltos.
  static const _moving =
      <MiauMood, ({String asset, double scale, double dx, double dy})>{
        MiauMood.greeting: _greeting,
        MiauMood.neutral: _greeting,
        MiauMood.celebrating: (
          asset: 'assets/images/gato_celebra.webp',
          scale: 1.172,
          dx: -0.098,
          dy: -0.164,
        ),
        MiauMood.shopping: (
          asset: 'assets/images/gato_compra.webp',
          scale: 1.117,
          dx: -0.057,
          dy: -0.07,
        ),
        MiauMood.sleeping: (
          asset: 'assets/images/gato_duerme.webp',
          scale: 1.008,
          dx: -0.039,
          dy: 0.077,
        ),
        MiauMood.cooking: (
          asset: 'assets/images/coc_gato_olla.webp',
          scale: 0.889,
          dx: 0.059,
          dy: 0.051,
        ),
      };
  static const _greeting = (
    asset: 'assets/images/gato_saluda.webp',
    scale: 1.19,
    dx: -0.096,
    dy: -0.179,
  );

  /// Por debajo de este tamaño el movimiento no se aprecia: dibujo quieto.
  static const _minMoving = 54.0;

  @override
  State<MiauCharacter> createState() => _MiauCharacterState();
}

class _MiauCharacterState extends State<MiauCharacter>
    with SingleTickerProviderStateMixin {
  late final AnimationController _tap = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 220),
  );
  late final Animation<double> _tapScale = TweenSequence<double>([
    TweenSequenceItem(
      tween: Tween(
        begin: 1.0,
        end: 0.91,
      ).chain(CurveTween(curve: Curves.easeOut)),
      weight: 40,
    ),
    TweenSequenceItem(
      tween: Tween(
        begin: 0.91,
        end: 1.0,
      ).chain(CurveTween(curve: Curves.easeOutCubic)),
      weight: 60,
    ),
  ]).animate(_tap);

  void _onTap() {
    HapticFeedback.lightImpact();
    if (!AppMotion.reduceMotionOf(context)) {
      _tap.forward(from: 0);
    }
    widget.onTap?.call();
  }

  @override
  void dispose() {
    _tap.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reduce = AppMotion.reduceMotionOf(context);
    final posePath = MiauCharacter._poseAssets[widget.mood];
    final still = posePath != null
        ? Image.asset(
            posePath,
            width: widget.size,
            height: widget.size,
            cacheWidth: (widget.size * 3).round(),
            fit: BoxFit.contain,
            errorBuilder: (context, error, stack) => _baseImage(),
          )
        : _baseImage();
    final moving = reduce || widget.size < MiauCharacter._minMoving
        ? null
        : MiauCharacter._moving[widget.mood];
    final image = KeyedSubtree(
      key: ValueKey(widget.mood),
      child: moving == null
          ? still
          : Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  left: moving.dx * widget.size,
                  top: moving.dy * widget.size,
                  width: moving.scale * widget.size,
                  child: Image.asset(
                    moving.asset,
                    fit: BoxFit.fitWidth,
                    excludeFromSemantics: true,
                    // Mientras carga, el dibujo quieto en el mismo sitio.
                    frameBuilder: (_, child, frame, _) => frame == null
                        ? SizedBox(
                            height: moving.scale * widget.size,
                            child: Stack(
                              clipBehavior: Clip.none,
                              children: [
                                Positioned(
                                  left: -moving.dx * widget.size,
                                  top: -moving.dy * widget.size,
                                  child: still,
                                ),
                              ],
                            ),
                          )
                        : child,
                    errorBuilder: (_, _, _) => const SizedBox.shrink(),
                  ),
                ),
              ],
            ),
    );

    final Widget switcher = AnimatedSwitcher(
      duration: AppMotion.effectiveDuration(
        AppMotion.normal,
        reduceMotion: reduce,
      ),
      switchInCurve: AppMotion.easeOut,
      switchOutCurve: AppMotion.easeOut,
      transitionBuilder: (child, anim) => FadeTransition(
        opacity: anim,
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.96, end: 1.0).animate(anim),
          child: child,
        ),
      ),
      child: image,
    );

    final Widget body = CatGlow(
      child: SizedBox(
        width: widget.size,
        height: widget.size,
        child: widget.interactive
            ? ScaleTransition(scale: _tapScale, child: switcher)
            : switcher,
      ),
    );

    if (!widget.interactive) return body;
    return Semantics(
      button: true,
      label: context.l.mascot,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: _onTap,
        child: body,
      ),
    );
  }

  Widget _baseImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(widget.size * 0.28),
      child: Image.asset(
        MiauCharacter._base,
        width: widget.size,
        height: widget.size,
        cacheWidth: (widget.size * 3).round(),
        fit: BoxFit.cover,
      ),
    );
  }
}
