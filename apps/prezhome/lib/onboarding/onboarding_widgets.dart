import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
import '../theme/app_motion.dart';
import '../theme/app_theme.dart';
import '../widgets/animations/press_scale.dart';
import '../widgets/miau_character.dart';
import '../widgets/tactile_button.dart';
import '../widgets/cat_glow.dart';

/// Piezas visuales del cuestionario inicial.

/// Botón del cuestionario: el principal es el [TactileButton] terracota de la
/// app; el secundario, una píldora de papel con borde suave editorial.
class OnboardingButton extends StatelessWidget {
  const OnboardingButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.outlined = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool outlined;

  @override
  Widget build(BuildContext context) {
    if (!outlined) {
      return SizedBox(
        width: double.infinity,
        child: TactileButton(label: label, onPressed: onPressed),
      );
    }
    return OutlinedButton(
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        minimumSize: const Size.fromHeight(52),
        backgroundColor: AppColors.paper,
        foregroundColor: AppColors.ink,
        side: BorderSide(color: AppColors.cardEdge, width: 1.25),
        textStyle: AppTextStyles.title,
      ),
      child: Text(label),
    );
  }
}

/// Barra de progreso por pasos (un segmento por pregunta).
class StepProgress extends StatelessWidget {
  const StepProgress({super.key, required this.step, required this.total});

  /// Paso actual, empezando en 1.
  final int step;
  final int total;

  @override
  Widget build(BuildContext context) {
    final reduced = AppMotion.reduceMotionOf(context);
    return Row(
      children: [
        for (var i = 1; i <= total; i++) ...[
          if (i > 1) const SizedBox(width: 6),
          Expanded(
            child: AnimatedContainer(
              duration: AppMotion.effectiveDuration(
                AppMotion.base,
                reduceMotion: reduced,
              ),
              height: 5,
              decoration: BoxDecoration(
                color: i <= step ? AppColors.ink : AppColors.line,
                borderRadius: BorderRadius.circular(999),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

/// Estructura de cada pregunta: progreso, título, subtítulo, contenido y
/// botón de continuar abajo.
class QuestionScaffold extends StatelessWidget {
  const QuestionScaffold({
    super.key,
    required this.section,
    required this.step,
    required this.total,
    required this.title,
    required this.child,
    required this.onContinue,
    required this.onBack,
    this.subtitle,
    this.continueLabel,
    this.illustration,
    this.catMood,
  });

  final String section;
  final int step;
  final int total;
  final String title;
  final String? subtitle;
  final Widget child;
  final VoidCallback? onContinue;
  final VoidCallback onBack;
  final String? continueLabel;

  /// Dibujo opcional encima de la pregunta (assets/images/onb_*.png).
  final String? illustration;

  /// Pose del gato que acompaña la pregunta (en grande si no hay ilustración).
  final MiauMood? catMood;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: onBack,
                      icon: const Icon(Icons.arrow_back_rounded),
                      tooltip: context.l.back,
                    ),
                    Expanded(
                      child: Text(
                        section,
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: AppColors.inkMuted,
                        ),
                      ),
                    ),
                    if (illustration != null && catMood != null)
                      MiauCharacter(
                        mood: catMood!,
                        size: 40,
                        interactive: true,
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                StepProgress(step: step, total: total),
                SizedBox(
                  height: illustration == null && catMood == null ? 32 : 12,
                ),
                // Todo baja junto: con la pregunta fija arriba, las opciones
                // quedaban en una ventanita y no se veía que había más.
                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        if (illustration != null) ...[
                          CatGlow(
                            child: Image.asset(
                              illustration!,
                              height: 104,
                              cacheHeight: 312,
                              errorBuilder: (_, _, _) =>
                                  const SizedBox.shrink(),
                            ),
                          ),
                          const SizedBox(height: 12),
                        ] else if (catMood != null) ...[
                          Center(
                            child: MiauCharacter(
                              mood: catMood!,
                              size: 104,
                              interactive: true,
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                        Text(
                          title,
                          textAlign: TextAlign.center,
                          style: AppTextStyles.display,
                        ),
                        if (subtitle != null) ...[
                          const SizedBox(height: 10),
                          Text(
                            subtitle!,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 17,
                              height: 1.4,
                              color: AppColors.inkMuted,
                            ),
                          ),
                        ],
                        const SizedBox(height: 24),
                        child,
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                OnboardingButton(
                  label: continueLabel ?? context.l.continueLabel,
                  onPressed: onContinue,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Opción grande con icono de color, título, subtítulo y marca de elegida.
class OptionCard extends StatelessWidget {
  const OptionCard({
    super.key,
    required this.icon,
    required this.color,
    required this.title,
    required this.selected,
    required this.onTap,
    this.subtitle,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String? subtitle;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final reduced = AppMotion.reduceMotionOf(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Semantics(
        selected: selected,
        button: true,
        child: PressScale(
          pressedScale: 0.98,
          onTap: () {
            HapticFeedback.selectionClick();
            onTap();
          },
          child: AnimatedContainer(
            duration: AppMotion.effectiveDuration(
              AppMotion.fast,
              reduceMotion: reduced,
            ),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              // Elegida: borde de tinta, como en el resto de la app. El color
              // del icono solo dice de qué va cada opción.
              color: AppColors.card,
              borderRadius: BorderRadius.circular(AppRadius.lg),
              border: Border.all(
                color: selected ? AppColors.ink : AppColors.cardEdge,
                width: selected ? 2 : 1,
              ),
              boxShadow: selected ? AppElevation.level0 : AppElevation.level1,
            ),
            child: Row(
              children: [
                AnimatedContainer(
                  duration: AppMotion.effectiveDuration(
                    AppMotion.fast,
                    reduceMotion: reduced,
                  ),
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(AppRadius.md),
                  ),
                  child: Icon(icon, color: color, size: 26),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          color: AppColors.ink,
                        ),
                      ),
                      if (subtitle != null)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(
                            subtitle!,
                            style: TextStyle(
                              fontSize: 15,
                              color: AppColors.inkMuted,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                // Sin marcar se ve el hueco: así se entiende que se toca.
                AnimatedContainer(
                  duration: AppMotion.effectiveDuration(
                    AppMotion.fast,
                    reduceMotion: reduced,
                  ),
                  width: 28,
                  height: 28,
                  decoration: BoxDecoration(
                    color: selected ? AppColors.ink : Colors.transparent,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: selected ? AppColors.ink : AppColors.cardEdge,
                      width: 2,
                    ),
                  ),
                  child: selected
                      ? Icon(
                          Icons.check_rounded,
                          size: 18,
                          color: AppColors.cream,
                        )
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Barra de 10 segmentos para la carga mental (resultado del cuestionario).
class LoadMeter extends StatelessWidget {
  const LoadMeter({
    super.key,
    required this.label,
    required this.value,
    required this.valueLabel,
    required this.color,
  });

  final String label;

  /// De 1 a 10.
  final int value;
  final String valueLabel;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 15,
                  color: AppColors.ink,
                ),
              ),
            ),
            Text(
              valueLabel,
              style: TextStyle(fontWeight: FontWeight.w700, color: color),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            for (var i = 1; i <= 10; i++) ...[
              if (i > 1) const SizedBox(width: 5),
              Expanded(
                child: TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: i <= value ? 1 : 0),
                  duration: AppMotion.reduceMotionOf(context)
                      ? Duration.zero
                      : Duration(milliseconds: 250 + i * 60),
                  builder: (context, t, _) => Container(
                    height: 12,
                    decoration: BoxDecoration(
                      color: Color.lerp(
                        AppColors.wood.withValues(alpha: 0.3),
                        color,
                        t,
                      ),
                      borderRadius: BorderRadius.circular(999),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }
}
