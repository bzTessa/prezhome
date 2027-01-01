import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../services/first_steps.dart';
import '../../theme/app_motion.dart';
import '../../theme/app_theme.dart';

/// «Primeros pasos» en Hoy: tres o cuatro cosas para que la app sirva desde
/// el primer día. Se tachan solas al hacerlas y la tarjeta se va al acabar
/// (o al cerrarla). Solo para cuentas nuevas: sin estado no pinta nada.
class FirstStepsCard extends StatelessWidget {
  const FirstStepsCard({super.key, required this.onOpen});

  /// Lleva a donde se hace cada paso.
  final void Function(FirstStep step) onOpen;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<FirstStepsState?>(
      valueListenable: FirstSteps.state,
      builder: (context, s, _) {
        final show = s != null && s.showCard;
        return AnimatedSize(
          duration: AppMotion.slow,
          curve: AppMotion.easeOut,
          alignment: Alignment.topCenter,
          child: show
              ? Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: _Card(state: s, onOpen: onOpen),
                )
              : const SizedBox(width: double.infinity),
        );
      },
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.state, required this.onOpen});

  final FirstStepsState state;
  final void Function(FirstStep step) onOpen;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final steps = state.steps;
    final nextStep = steps.where((s) => !state.done.contains(s)).firstOrNull;
    final progress = steps.isEmpty ? 0.0 : state.doneCount / steps.length;
    return Material(
      color: AppColors.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        side: BorderSide(color: AppColors.panelEdge),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 10, 4, 0),
            child: Row(
              children: [
                Expanded(
                  child: Text(l.fsTitle, style: AppTextStyles.sheetTitle),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.sageBg,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    l.fsProgress(state.doneCount, steps.length),
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.sage,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: l.fsHide,
                  onPressed: FirstSteps.dismiss,
                  icon: Icon(
                    Icons.close_rounded,
                    size: 20,
                    color: AppColors.inkMuted,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 0, 18, 4),
            child: Text(
              l.fsSubtitle,
              style: TextStyle(fontSize: 13, color: AppColors.inkMuted),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 6, 18, 8),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: TweenAnimationBuilder<double>(
                tween: Tween(end: progress),
                duration: AppMotion.normal,
                builder: (_, v, _) => LinearProgressIndicator(
                  value: v,
                  minHeight: 5,
                  backgroundColor: AppColors.iconTile,
                  color: AppColors.sage,
                ),
              ),
            ),
          ),
          for (var i = 0; i < steps.length; i++) ...[
            if (i > 0) Divider(height: 1, indent: 58, color: AppColors.line),
            _StepRow(
              step: steps[i],
              done: state.done.contains(steps[i]),
              isNext: steps[i] == nextStep,
              onTap: () => onOpen(steps[i]),
            ),
          ],
          const SizedBox(height: 6),
        ],
      ),
    );
  }
}

class _StepRow extends StatelessWidget {
  const _StepRow({
    required this.step,
    required this.done,
    required this.isNext,
    required this.onTap,
  });

  final FirstStep step;
  final bool done;
  final bool isNext;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final (title, sub) = switch (step) {
      FirstStep.plan => (l.fsPlan, l.fsPlanSub),
      FirstStep.list => (l.fsList, l.fsListSub),
      FirstStep.pantry => (l.fsPantry, l.fsPantrySub),
      FirstStep.tasks => (l.fsTasks, l.fsTasksSub),
      FirstStep.invite => (l.fsInvite, l.fsInviteSub),
    };
    return Semantics(
      button: true,
      checked: done,
      child: Ink(
        color: isNext && !done
            ? AppColors.terracottaBg.withValues(alpha: 0.45)
            : Colors.transparent,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 10, 12, 10),
            child: Row(
              children: [
                AnimatedContainer(
                  duration: AppMotion.normal,
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: done ? AppColors.sage : Colors.transparent,
                    border: Border.all(
                      color: done
                          ? AppColors.sage
                          : (isNext
                                ? AppColors.terracotta
                                : AppColors.inkMuted),
                      width: 2,
                    ),
                  ),
                  child: done
                      ? Icon(
                          Icons.check_rounded,
                          size: 16,
                          color: AppColors.card,
                        )
                      : null,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: TextStyle(
                          fontSize: 15,
                          height: 1.3,
                          fontWeight: FontWeight.w700,
                          color: done ? AppColors.inkMuted : AppColors.ink,
                          decoration: done ? TextDecoration.lineThrough : null,
                          decorationColor: AppColors.inkMuted,
                        ),
                      ),
                      if (!done)
                        Text(
                          sub,
                          style: TextStyle(
                            fontSize: 13,
                            height: 1.3,
                            color: AppColors.inkMuted,
                          ),
                        ),
                    ],
                  ),
                ),
                if (!done)
                  Icon(
                    Icons.chevron_right_rounded,
                    color: isNext ? AppColors.terracotta : AppColors.inkMuted,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
