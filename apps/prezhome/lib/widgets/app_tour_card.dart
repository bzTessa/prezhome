import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../theme/app_motion.dart';
import '../theme/app_theme.dart';

/// Una parada del minitour: dibujo, título y una frase.
@immutable
class TourStop {
  const TourStop({
    required this.image,
    required this.title,
    required this.body,
  });

  final String image;
  final String title;
  final String body;
}

/// Capa del minitour sobre la pestaña de verdad: la pantalla se ve detrás,
/// algo apagada, y abajo una tarjeta con el dibujo y la explicación. Se
/// avanza con botones (sin deslizar) y se puede saltar en cualquier momento.
class AppTourLayer extends StatelessWidget {
  const AppTourLayer({
    super.key,
    required this.stops,
    required this.index,
    required this.onNext,
    required this.onBack,
    required this.onSkip,
  });

  final List<TourStop> stops;
  final int index;
  final VoidCallback onNext;
  final VoidCallback onBack;
  final VoidCallback onSkip;

  @override
  Widget build(BuildContext context) {
    final last = index == stops.length - 1;
    final l = context.l;
    final reduce = MediaQuery.of(context).disableAnimations;
    final muted = TextStyle(color: AppColors.inkMuted);
    return Stack(
      children: [
        // Apaga la pantalla y evita tocarla mientras dura el tour.
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {},
            child: ColoredBox(
              color: Colors.black.withValues(
                alpha: AppColors.dark ? 0.5 : 0.32,
              ),
            ),
          ),
        ),
        Positioned(
          left: 16,
          right: 16,
          bottom: 12,
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Semantics(
                container: true,
                liveRegion: true,
                child: Material(
                  color: AppColors.card,
                  elevation: 4,
                  shadowColor: AppColors.softShadow,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24),
                    side: BorderSide(color: AppColors.cardEdge),
                  ),
                  clipBehavior: Clip.antiAlias,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 14, 14, 12),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AnimatedSize(
                          duration: reduce ? Duration.zero : AppMotion.base,
                          curve: AppMotion.easeOut,
                          alignment: Alignment.bottomCenter,
                          child: AnimatedSwitcher(
                            duration: reduce ? Duration.zero : AppMotion.base,
                            layoutBuilder: (current, previous) => Stack(
                              alignment: Alignment.topLeft,
                              children: [...previous, ?current],
                            ),
                            child: _StopBody(
                              key: ValueKey(index),
                              stop: stops[index],
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            _Dots(index: index, total: stops.length),
                            const SizedBox(width: 8),
                            Text(
                              '${index + 1}/${stops.length}',
                              style: AppTextStyles.numeric(
                                AppTextStyles.labelMuted,
                              ),
                            ),
                            const Spacer(),
                            if (!last) ...[
                              TextButton(
                                onPressed: onSkip,
                                child: Text(l.tourSkip, style: muted),
                              ),
                              if (index > 0)
                                IconButton(
                                  onPressed: onBack,
                                  tooltip: l.tourBack,
                                  icon: Icon(
                                    Icons.arrow_back_rounded,
                                    size: 18,
                                    color: AppColors.inkMuted,
                                  ),
                                ),
                            ] else if (index > 0)
                              TextButton(
                                onPressed: onBack,
                                child: Text(l.tourBack, style: muted),
                              ),
                            const SizedBox(width: 4),
                            FilledButton(
                              onPressed: onNext,
                              style: FilledButton.styleFrom(
                                backgroundColor: AppColors.terracotta,
                                foregroundColor: AppColors.onTerracotta,
                                shape: const StadiumBorder(),
                                minimumSize: const Size(0, 42),
                              ),
                              child: Text(last ? l.tourDone : l.tourNext),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _StopBody extends StatelessWidget {
  const _StopBody({super.key, required this.stop});

  final TourStop stop;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(stop.title, style: AppTextStyles.sheetTitle),
                const SizedBox(height: 6),
                Text(
                  stop.body,
                  style: TextStyle(
                    fontSize: 15,
                    height: 1.4,
                    color: AppColors.ink,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 10),
        Image.asset(
          stop.image,
          width: 92,
          height: 92,
          cacheWidth: 276,
          excludeFromSemantics: true,
        ),
      ],
    );
  }
}

class _Dots extends StatelessWidget {
  const _Dots({required this.index, required this.total});

  final int index;
  final int total;

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < total; i++)
            Container(
              width: i == index ? 16 : 6,
              height: 6,
              margin: const EdgeInsets.only(right: 4),
              decoration: BoxDecoration(
                color: i <= index ? AppColors.terracotta : AppColors.line,
                borderRadius: BorderRadius.circular(3),
              ),
            ),
        ],
      ),
    );
  }
}
