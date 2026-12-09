import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../theme/app_motion.dart';
import '../../theme/app_theme.dart';
import '../cat_glow.dart';
import '../miau_character.dart';
import 'confetti.dart';
import 'spring_value.dart';

/// Micro-celebración ligera y reutilizable de PrezHome.
///
/// Muestra un "pop" con rebote, halo cálido y confeti (o rayos radiales en
/// [check]) por encima de todo mediante un [OverlayEntry] que se autodestruye.
///
/// No bloquea la interacción (el overlay ignora los toques) y respeta
/// "reducir movimiento": con [AppMotion.reduceMotionOf] en `true` no monta el
/// overlay visual.
class Celebrate {
  const Celebrate._();

  /// Dispara la celebración de forma imperativa sobre el [context] dado.
  ///
  /// Con [image] (un asset de assets/images) se ve esa ilustración en lugar
  /// del gato celebrando.
  static void show(BuildContext context, {double size = 120, String? image}) {
    final OverlayState? overlay = Overlay.maybeOf(context);
    if (overlay == null) return;
    HapticFeedback.heavyImpact();
    if (AppMotion.reduceMotionOf(context)) return;

    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (context) => _CelebrationBurst(
        size: size,
        image: image,
        onCompleted: () => entry.remove(),
      ),
    );
    overlay.insert(entry);
  }

  /// Tarea hecha: un check grueso que se dibuja a mano con estallido radial de
  /// chispas y, si hay [points], una insignia dorada "+N" que sube flotando.
  static void check(BuildContext context, {int? points}) {
    final OverlayState? overlay = Overlay.maybeOf(context);
    if (overlay == null) return;
    HapticFeedback.mediumImpact();
    if (AppMotion.reduceMotionOf(context)) return;

    late final OverlayEntry entry;
    entry = OverlayEntry(
      builder: (context) =>
          _CheckBurst(points: points, onCompleted: () => entry.remove()),
    );
    overlay.insert(entry);
  }
}

class _CheckBurst extends StatefulWidget {
  const _CheckBurst({required this.points, required this.onCompleted});

  final int? points;
  final VoidCallback onCompleted;

  @override
  State<_CheckBurst> createState() => _CheckBurstState();
}

class _CheckBurstState extends State<_CheckBurst>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(
          vsync: this,
          duration: const Duration(milliseconds: 1150),
        )
        ..addStatusListener((s) {
          if (s == AnimationStatus.completed) widget.onCompleted();
        })
        ..forward();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Material transparente: el texto del overlay usa el estilo de la app.
    return IgnorePointer(
      child: Material(
        type: MaterialType.transparency,
        child: Center(
          child: AnimatedBuilder(
            animation: _c,
            builder: (context, _) {
              final t = _c.value;
              // Rebote inicial del círculo, trazo del check y estallido de chispas.
              final circlePop = popScale(
                Curves.easeOut.transform((t / 0.32).clamp(0, 1)),
                rest: 0.65,
                peak: 1.14,
              );
              final draw = Curves.easeOutCubic.transform(
                (t / 0.38).clamp(0, 1),
              );
              final sparks = ((t - 0.16) / 0.62).clamp(0.0, 1.0);
              final fade =
                  1 - Curves.easeIn.transform(((t - 0.76) / 0.24).clamp(0, 1));
              final badge = ((t - 0.28) / 0.36).clamp(0.0, 1.0);
              final badgeLift = Curves.easeOutCubic.transform(badge);
              return Opacity(
                opacity: fade,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(
                      width: 210,
                      height: 210,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          if (sparks > 0 && sparks < 1)
                            CustomPaint(
                              size: const Size(210, 210),
                              painter: _SparksPainter(
                                progress: sparks,
                                colors: [
                                  AppColors.gold,
                                  AppColors.terracotta,
                                  AppColors.done,
                                  AppColors.sage,
                                ],
                              ),
                            ),
                          Transform.scale(
                            scale: circlePop,
                            child: Container(
                              width: 116,
                              height: 116,
                              decoration: BoxDecoration(
                                color: AppColors.paper,
                                shape: BoxShape.circle,
                                border: AppElevation.border,
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColors.stroke,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: CustomPaint(
                                painter: _CheckPainter(draw, AppColors.done),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (widget.points case final p? when p > 0) ...[
                      Transform.translate(
                        offset: Offset(0, -14 * badgeLift),
                        child: Transform.scale(
                          scale: badge == 0
                              ? 0
                              : popScale(
                                  Curves.easeOut.transform(badge),
                                  rest: 0.5,
                                  peak: 1.25,
                                ),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.goldBg,
                              borderRadius: BorderRadius.circular(999),
                              border: Border.all(
                                color: AppColors.gold,
                                width: 2,
                              ),
                              // Destello dorado que se apaga.
                              boxShadow: [
                                BoxShadow(
                                  color: AppColors.gold.withValues(
                                    alpha: 0.7 * (1 - badge),
                                  ),
                                  blurRadius: 24 * badge,
                                  spreadRadius: 6 * badge,
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(
                                  Icons.star_rounded,
                                  size: 20,
                                  color: AppColors.gold,
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '+$p',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w900,
                                    color: AppColors.ink,
                                  ),
                                ),
                              ],
                            ),
                          ),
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
}

/// Rayos radiales y puntitos cálidos que estallan alrededor del check.
class _SparksPainter extends CustomPainter {
  const _SparksPainter({required this.progress, required this.colors});

  final double progress;
  final List<Color> colors;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final ease = Curves.easeOutCubic.transform(progress);
    final alpha = (1 - Curves.easeIn.transform(progress)).clamp(0.0, 1.0);
    final maxR = size.width * 0.48;
    const rays = 8;

    for (var i = 0; i < rays; i++) {
      final angle = (i * 2 * math.pi / rays) - math.pi / 2;
      final dir = Offset(math.cos(angle), math.sin(angle));
      final color = colors[i % colors.length].withValues(alpha: alpha);

      // Rayo que sale desde el borde del círculo y se encoge al final.
      final inner = maxR * (0.58 + 0.34 * ease);
      final outer = maxR * (0.64 + 0.36 * math.sqrt(ease));
      canvas.drawLine(
        center + dir * inner,
        center + dir * outer,
        Paint()
          ..color = color
          ..strokeWidth = 4 * (1 - 0.4 * progress)
          ..strokeCap = StrokeCap.round,
      );

      // Puntito intercalado entre rayos para dar volumen al estallido.
      final dotAngle = angle + math.pi / rays;
      final dotDir = Offset(math.cos(dotAngle), math.sin(dotAngle));
      final dotDist = maxR * (0.56 + 0.38 * ease);
      canvas.drawCircle(
        center + dotDir * dotDist,
        3.5 * (1 - 0.5 * progress),
        Paint()
          ..color = colors[(i + 1) % colors.length].withValues(alpha: alpha),
      );
    }
  }

  @override
  bool shouldRepaint(_SparksPainter old) => old.progress != progress;
}

/// Check grueso con un trazo algo irregular, como el del logo. [progress] va
/// de 0 (nada) a 1 (dibujado entero).
class _CheckPainter extends CustomPainter {
  _CheckPainter(this.progress, this.color);

  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0) return;
    final w = size.width;
    final path = Path()
      ..moveTo(w * 0.27, w * 0.53)
      ..quadraticBezierTo(w * 0.36, w * 0.6, w * 0.44, w * 0.7)
      ..quadraticBezierTo(w * 0.57, w * 0.48, w * 0.75, w * 0.31);
    final metric = path.computeMetrics().first;
    canvas.drawPath(
      metric.extractPath(0, metric.length * progress),
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = w * 0.1
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round,
    );
  }

  @override
  bool shouldRepaint(_CheckPainter old) =>
      old.progress != progress || old.color != color;
}

/// Burst visual auto-contenido: confeti cálido + halo + rebote elástico de la
/// ilustración (~1,2 s). Se destruye llamando a [onCompleted] cuando termina.
class _CelebrationBurst extends StatefulWidget {
  final double size;
  final String? image;
  final VoidCallback onCompleted;

  const _CelebrationBurst({
    required this.size,
    required this.onCompleted,
    this.image,
  });

  @override
  State<_CelebrationBurst> createState() => _CelebrationBurstState();
}

class _CelebrationBurstState extends State<_CelebrationBurst>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _controller.addStatusListener((status) {
      if (status == AnimationStatus.completed) widget.onCompleted();
    });
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final illustration = CatGlow(
      child: widget.image != null
          ? Image.asset(
              widget.image!,
              width: widget.size,
              height: widget.size,
              cacheWidth: (widget.size * 3).round(),
              fit: BoxFit.contain,
            )
          : MiauCharacter(
              mood: MiauMood.celebrating,
              size: widget.size,
              float: false,
            ),
    );

    // IgnorePointer => nunca bloquea la interacción con la pantalla debajo.
    return IgnorePointer(
      child: Stack(
        fit: StackFit.expand,
        children: [
          const ConfettiBurst(duration: Duration(milliseconds: 1200)),
          Center(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                final t = _controller.value;
                final entryT = Curves.easeOut.transform((t / 0.36).clamp(0, 1));
                final scale = popScale(entryT, rest: 0.45, peak: 1.14);
                final opacity = t < 0.14
                    ? (t / 0.14)
                    : t > 0.78
                    ? (1 - (t - 0.78) / 0.22).clamp(0.0, 1.0)
                    : 1.0;
                final haloScale = 0.7 + 0.55 * Curves.easeOutCubic.transform(t);
                final haloAlpha = (0.32 * (1 - t)).clamp(0.0, 0.32);

                return Opacity(
                  opacity: opacity,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Transform.scale(
                        scale: haloScale,
                        child: Container(
                          width: widget.size * 1.15,
                          height: widget.size * 1.15,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(
                              colors: [
                                AppColors.gold.withValues(alpha: haloAlpha),
                                AppColors.terracotta.withValues(alpha: 0),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Transform.scale(scale: scale, child: child),
                    ],
                  ),
                );
              },
              child: illustration,
            ),
          ),
        ],
      ),
    );
  }
}
