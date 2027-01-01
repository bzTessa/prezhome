import 'package:flutter/material.dart';

import 'l10n/l10n.dart';
import 'services/house_week.dart';
import 'theme/app_theme.dart';
import 'widgets/cat_glow.dart';

/// Mi colección: una ilustración por cada hito de semanas de la casa
/// completas (1, 2, 4, 8 y 16). Las que aún no se han ganado salen en gris
/// con lo que falta.
class CollectionScreen extends StatefulWidget {
  const CollectionScreen({super.key, this.best});

  /// Semanas completas (tests). Si es null, se lee del móvil.
  final int? best;

  static const pieces = <(int, String)>[
    (1, 'assets/images/miau_saludando.png'),
    (2, 'assets/images/miau_cocinando.png'),
    (4, 'assets/images/miau_comprando.png'),
    (8, 'assets/images/miau_celebrando.png'),
    (16, 'assets/images/miau_durmiendo.png'),
  ];

  @override
  State<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends State<CollectionScreen> {
  late int? _best = widget.best;

  @override
  void initState() {
    super.initState();
    if (_best == null) {
      HouseWeek.best().then((b) {
        if (mounted) setState(() => _best = b);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final best = _best ?? 0;
    final won = CollectionScreen.pieces.where((p) => best >= p.$1).length;
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: Text(context.l.colTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xl,
          AppSpacing.sm,
          AppSpacing.xl,
          AppSpacing.xxxl,
        ),
        children: [
          Text(
            context.l.colIntro(won, CollectionScreen.pieces.length),
            style: AppTextStyles.bodyMuted,
          ),
          const SizedBox(height: AppSpacing.lg),
          for (var i = 0; i < CollectionScreen.pieces.length; i += 2) ...[
            if (i > 0) const SizedBox(height: 12),
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(child: _piece(CollectionScreen.pieces[i], best)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: i + 1 < CollectionScreen.pieces.length
                        ? _piece(CollectionScreen.pieces[i + 1], best)
                        : const SizedBox.shrink(),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _piece((int, String) p, int best) {
    final (days, asset) = p;
    final won = best >= days;
    Widget img = CatGlow(
      child: Image.asset(
        asset,
        height: 120,
        cacheHeight: 360,
        fit: BoxFit.contain,
      ),
    );
    if (!won) {
      img = Opacity(
        opacity: 0.35,
        child: ColorFiltered(
          colorFilter: const ColorFilter.matrix([
            0.33, 0.33, 0.33, 0, 0, //
            0.33, 0.33, 0.33, 0, 0, //
            0.33, 0.33, 0.33, 0, 0, //
            0, 0, 0, 1, 0, //
          ]),
          child: img,
        ),
      );
    }
    return Semantics(
      label: won
          ? context.l.colWon(days)
          : context.l.colLocked(days, days - best),
      excludeSemantics: true,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: won ? AppColors.card : AppColors.iconTile,
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        child: Column(
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                img,
                if (!won)
                  Icon(Icons.lock_rounded, size: 28, color: AppColors.inkMuted),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              context.l.colDays(days),
              textAlign: TextAlign.center,
              style: AppFonts.serif(fontSize: 22, color: AppColors.ink),
            ),
            const SizedBox(height: 2),
            Text(
              won ? context.l.colWonShort : context.l.colMissing(days - best),
              textAlign: TextAlign.center,
              style: AppTextStyles.labelMuted,
            ),
          ],
        ),
      ),
    );
  }
}
