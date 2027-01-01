import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../global_search_screen.dart';
import '../l10n/l10n.dart';
import '../theme/app_motion.dart';
import '../theme/app_theme.dart';
import 'animations/animated_counter.dart';
import 'miau_character.dart';

/// Estilo «Fotos grandes»: una franja mostaza con un solo número enorme, el
/// gato sentado en el borde y debajo una hoja con las fotos.
abstract final class BigTop {
  static const field = Color(0xFFF4B93A);
  static const ink = Color(0xFF241812);
  static const sheetRadius = Radius.circular(28);

  /// Color de la hoja que va bajo la franja.
  static Color get page => AppColors.dark ? AppColors.cream : AppColors.card;

  /// Relleno suave para botones y bloques sobre la hoja.
  static Color get tint =>
      AppColors.dark ? AppColors.card : const Color(0xFFF6F1E8);

  /// Botón oscuro y redondo de la acción principal.
  static Color get button => AppColors.dark ? field : ink;
  static Color get onButton => AppColors.dark ? ink : Colors.white;
}

/// Pestañas de texto sobre la franja mostaza, con la lupa a la derecha.
class BigTopTabs extends StatelessWidget {
  const BigTopTabs({
    super.key,
    required this.labels,
    required this.selected,
    required this.onChanged,
  });

  final List<String> labels;
  final int selected;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark,
      child: ColoredBox(
        color: BigTop.field,
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 10, 0),
            child: Row(
              children: [
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        for (var i = 0; i < labels.length; i++) ...[
                          if (i > 0) const SizedBox(width: 22),
                          _tab(i),
                        ],
                      ],
                    ),
                  ),
                ),
                IconButton(
                  tooltip: context.l.gsTitle,
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const GlobalSearchScreen(),
                    ),
                  ),
                  icon: const Icon(
                    Icons.search_rounded,
                    size: 26,
                    color: BigTop.ink,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _tab(int i) {
    final on = i == selected;
    return Semantics(
      button: true,
      selected: on,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          if (on) return;
          HapticFeedback.selectionClick();
          onChanged(i);
        },
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Center(
            child: Container(
              padding: const EdgeInsets.only(bottom: 4),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: on ? BigTop.ink : Colors.transparent,
                    width: 3,
                  ),
                ),
              ),
              child: Text(
                labels[i],
                maxLines: 1,
                style: AppFonts.sans(
                  fontSize: 17,
                  fontWeight: on ? FontWeight.w700 : FontWeight.w400,
                  color: on ? BigTop.ink : BigTop.ink.withValues(alpha: 0.78),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// El número enorme con su frase, la barra de progreso y el gato.
class BigTopNumber extends StatelessWidget {
  const BigTopNumber({
    super.key,
    required this.value,
    required this.formatter,
    required this.label,
    this.progress,
    this.planned = 0,
    this.caption,
    this.mood = MiauMood.greeting,
  });

  final double value;
  final String Function(double) formatter;
  final String label;

  /// Parte hecha, de 0 a 1. Sin valor no hay barra.
  final double? progress;

  /// Parte prevista que va detrás de [progress], de 0 a 1.
  final double planned;
  final String? caption;
  final MiauMood mood;

  static const _cat = 128.0;

  @override
  Widget build(BuildContext context) {
    final showCat = !AppColors.sober;
    final size = math.min(MediaQuery.sizeOf(context).width * 0.24, 94.0);
    final free = showCat ? _cat + 4 : 0.0;
    return ColoredBox(
      color: BigTop.field,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 14, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: MediaQuery.withNoTextScaling(
                    child: AnimatedCounter(
                      value: value,
                      formatter: formatter,
                      duration: const Duration(milliseconds: 600),
                      style: AppTextStyles.numeric(
                        TextStyle(
                          fontFamily: AppFonts.bricolage,
                          fontWeight: FontWeight.w800,
                          fontSize: size,
                          height: 0.95,
                          letterSpacing: -size * 0.045,
                          color: BigTop.ink,
                        ),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(right: free),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Text(
                        label,
                        style: AppFonts.serif(
                          fontSize: 22,
                          height: 1.15,
                          color: BigTop.ink,
                        ),
                      ),
                      if (progress != null) ...[
                        const SizedBox(height: 12),
                        _bar(context),
                      ],
                      if (caption != null) ...[
                        const SizedBox(height: 6),
                        Text(
                          caption!,
                          style: AppTextStyles.numeric(
                            AppFonts.sans(fontSize: 15, color: BigTop.ink),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (showCat)
            PositionedDirectional(
              end: 14,
              // El dibujo lleva aire debajo: así se sienta en la hoja.
              bottom: -12,
              child: ExcludeSemantics(
                child: MiauCharacter(mood: mood, size: _cat),
              ),
            ),
        ],
      ),
    );
  }

  Widget _bar(BuildContext context) {
    final done = progress!.clamp(0.0, 1.0);
    final all = (done + planned).clamp(0.0, 1.0);
    final time = AppMotion.reduceMotionOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 600);
    Widget part(double v, Color c) => TweenAnimationBuilder<double>(
      tween: Tween(end: v),
      duration: time,
      curve: Curves.easeOutCubic,
      builder: (_, x, _) => FractionallySizedBox(
        alignment: AlignmentDirectional.centerStart,
        widthFactor: x,
        heightFactor: 1,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: c,
            borderRadius: BorderRadius.circular(6),
          ),
        ),
      ),
    );
    return Container(
      constraints: const BoxConstraints(maxWidth: 190),
      height: 12,
      decoration: BoxDecoration(
        color: BigTop.ink.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Stack(
        children: [
          Positioned.fill(child: part(all, BigTop.ink.withValues(alpha: 0.32))),
          Positioned.fill(child: part(done, BigTop.ink)),
        ],
      ),
    );
  }
}

/// Franja y hoja en una sola lista. Al tirar hacia abajo sigue la mostaza.
class BigTopScroll extends StatelessWidget {
  const BigTopScroll({
    super.key,
    required this.top,
    required this.children,
    this.controller,
  });

  final Widget top;
  final List<Widget> children;
  final ScrollController? controller;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: 0,
          right: 0,
          top: 0,
          height: 200,
          child: const ColoredBox(color: BigTop.field),
        ),
        ListView(
          controller: controller,
          padding: EdgeInsets.zero,
          children: [
            top,
            ColoredBox(
              color: BigTop.field,
              child: Container(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                decoration: BoxDecoration(
                  color: BigTop.page,
                  borderRadius: const BorderRadius.vertical(
                    top: BigTop.sheetRadius,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: children,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
