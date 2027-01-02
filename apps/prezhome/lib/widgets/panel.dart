import 'package:flutter/material.dart';

import '../theme/app_motion.dart';
import '../theme/app_theme.dart';
import 'animations/staggered_entrance.dart';

/// Panel blanco de la app: una sola superficie por grupo, con las filas
/// separadas por una línea fina en vez de una caja para cada una.
class Panel extends StatelessWidget {
  const Panel({super.key, required this.children, this.indent = 14});

  final List<Widget> children;

  /// Sangría de las líneas a los dos lados.
  final double indent;

  @override
  Widget build(BuildContext context) => Material(
    color: AppColors.card,
    borderRadius: AppRadius.lgRadius,
    clipBehavior: Clip.antiAlias,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var i = 0; i < children.length; i++) ...[
          if (i > 0)
            Divider(
              height: 1,
              thickness: 1,
              indent: indent,
              endIndent: indent,
              color: AppColors.line,
            ),
          // Con la clave del hijo, para que al reordenar cada fila conserve
          // su estado.
          EnterItem(
            key: children[i].key is LocalKey ? children[i].key : null,
            child: children[i],
          ),
        ],
      ],
    ),
  );
}

/// Fila de un [Panel]: dibujo o foto, texto normal y una sola cosa a la
/// derecha (una cifra, una acción o el círculo de marcar).
class PanelRow extends StatelessWidget {
  const PanelRow({
    super.key,
    required this.title,
    this.leading,
    this.sub,
    this.alert = false,
    this.done = false,
    this.extra,
    this.trailing,
    this.onTap,
    this.titleLines = 2,
  });

  final String title;
  final Widget? leading;

  /// Solo si dice algo que el título no dice.
  final String? sub;

  /// Atrasado o caducado: la segunda línea va en rojo de aviso.
  final bool alert;

  /// Tachado y en gris.
  final bool done;
  final Widget? extra;
  final Widget? trailing;
  final VoidCallback? onTap;
  final int titleLines;

  @override
  Widget build(BuildContext context) {
    final s = sub;
    return InkWell(
      onTap: onTap,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 64),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Row(
            children: [
              if (leading != null) ...[
                SizedBox(width: 44, child: Center(child: leading)),
                const SizedBox(width: 12),
              ],
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    StruckText(title, done: done, maxLines: titleLines),
                    if (s != null && s.isNotEmpty)
                      Text(
                        s,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 15,
                          height: 1.3,
                          color: alert ? AppColors.expired : AppColors.inkMuted,
                        ),
                      ),
                    if (extra != null) ...[const SizedBox(height: 6), extra!],
                  ],
                ),
              ),
              if (trailing != null) ...[const SizedBox(width: 10), trailing!],
            ],
          ),
        ),
      ),
    );
  }
}

/// Texto de una fila; al hacerse, la raya cruza de izquierda a derecha.
class StruckText extends StatelessWidget {
  const StruckText(this.text, {super.key, this.done = false, this.maxLines});

  final String text;
  final bool done;
  final int? maxLines;

  @override
  Widget build(BuildContext context) => Strike(
    done: done,
    text: Text(
      text,
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
      style: AppFonts.sans(
        fontSize: 17,
        height: 1.25,
        color: done ? AppColors.inkMuted : AppColors.ink,
      ),
    ),
  );
}

/// Dibuja la raya de tachado sobre [text], línea a línea, como con un boli.
/// Al desmarcar, la raya se recoge. Con «reducir movimiento» sale ya puesta.
class Strike extends StatelessWidget {
  const Strike({super.key, required this.done, required this.text});

  final bool done;
  final Text text;

  @override
  Widget build(BuildContext context) {
    final base = DefaultTextStyle.of(context);
    final style = base.style.merge(text.style);
    return TweenAnimationBuilder<double>(
      tween: Tween(end: done ? 1 : 0),
      duration: AppMotion.effectiveDuration(
        const Duration(milliseconds: 280),
        reduceMotion: AppMotion.reduceMotionOf(context),
      ),
      curve: AppMotion.easeOut,
      builder: (context, t, child) => CustomPaint(
        foregroundPainter: t == 0
            ? null
            : _StrikePainter(
                t: t,
                color: AppColors.inkMuted,
                span: TextSpan(
                  text: text.data,
                  style: style,
                  children: [?text.textSpan],
                ),
                align: text.textAlign ?? base.textAlign ?? TextAlign.start,
                direction: Directionality.of(context),
                scaler: MediaQuery.textScalerOf(context),
                maxLines: text.maxLines ?? base.maxLines,
              ),
        child: child,
      ),
      child: text,
    );
  }
}

class _StrikePainter extends CustomPainter {
  _StrikePainter({
    required this.t,
    required this.color,
    required this.span,
    required this.align,
    required this.direction,
    required this.scaler,
    required this.maxLines,
  });

  final double t;
  final Color color;
  final TextSpan span;
  final TextAlign align;
  final TextDirection direction;
  final TextScaler scaler;
  final int? maxLines;

  @override
  void paint(Canvas canvas, Size size) {
    final painter = TextPainter(
      text: span,
      textAlign: align,
      textDirection: direction,
      textScaler: scaler,
      maxLines: maxLines,
      ellipsis: maxLines == null ? null : '\u2026',
    )..layout(minWidth: size.width, maxWidth: size.width);
    final lines = painter.computeLineMetrics();
    painter.dispose();
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;
    var left = lines.fold(0.0, (a, l) => a + l.width) * t;
    for (final l in lines) {
      if (left <= 0) break;
      final w = left < l.width ? left : l.width;
      final y = l.baseline - l.ascent * 0.3;
      canvas.drawLine(Offset(l.left, y), Offset(l.left + w, y), paint);
      left -= l.width;
    }
  }

  @override
  bool shouldRepaint(_StrikePainter old) =>
      old.t != t ||
      old.color != color ||
      old.span != span ||
      old.scaler != scaler ||
      old.direction != direction;
}

/// Cifra o palabra a la derecha de una fila. Con [action], en terracota y
/// negrita: es lo que pasa al tocar.
class RowValue extends StatelessWidget {
  const RowValue(this.text, {super.key, this.action = false});

  final String text;
  final bool action;

  @override
  Widget build(BuildContext context) => Text(
    text,
    maxLines: 1,
    style: AppTextStyles.numeric(
      AppFonts.sans(
        fontSize: action ? 15 : 17,
        fontWeight: action ? FontWeight.w700 : FontWeight.w400,
        color: action ? AppColors.terracottaText : AppColors.inkMuted,
      ),
    ),
  );
}

/// Círculo de marcar: 28 px a la vista y 48 para el dedo. Al hacerse se
/// rellena de verde con un pequeño rebote.
class RoundCheck extends StatelessWidget {
  const RoundCheck({
    super.key,
    required this.done,
    required this.label,
    this.onTap,
  });

  final bool done;

  /// Qué se marca, para el lector de pantalla.
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final still = AppMotion.reduceMotionOf(context);
    return Semantics(
      checked: done,
      button: onTap != null,
      label: label,
      excludeSemantics: true,
      onTap: onTap,
      child: InkResponse(
        onTap: onTap,
        radius: 24,
        child: SizedBox.square(
          dimension: 48,
          child: Center(
            child: TweenAnimationBuilder<double>(
              tween: Tween(end: done ? 1 : 0),
              duration: still
                  ? Duration.zero
                  : const Duration(milliseconds: 320),
              curve: Curves.easeOutBack,
              builder: (context, v, _) => Container(
                width: 28,
                height: 28,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: done ? AppColors.done : null,
                  border: done
                      ? null
                      : Border.all(color: AppColors.control, width: 2),
                ),
                child: done
                    ? Transform.scale(
                        scale: v.clamp(0, 1.3),
                        child: Icon(
                          Icons.check_rounded,
                          size: 19,
                          color: AppColors.dark
                              ? AppColors.cream
                              : AppColors.onTerracotta,
                        ),
                      )
                    : null,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
