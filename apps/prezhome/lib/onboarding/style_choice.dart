import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../theme/app_theme.dart';
import '../theme/theme_preference.dart';

/// «¿Cómo la quieres ver?»: con dibujos en el día a día o sobria. Se aplica
/// al momento (lo guarda [ThemePreference]) y se cambia en Ajustes > Estilo.
class StyleChoice extends StatelessWidget {
  const StyleChoice({super.key});

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return Padding(
      padding: const EdgeInsets.only(top: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l.onbStyleTitle, style: AppTextStyles.titleSmall),
          const SizedBox(height: 10),
          ValueListenableBuilder<bool>(
            valueListenable: ThemePreference.drawings,
            builder: (context, on, _) => IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: _Tile(
                      selected: on,
                      title: l.onbStyleDrawings,
                      sub: l.onbStyleDrawingsSub,
                      preview: Image.asset(
                        'assets/images/hoy_manana.png',
                        fit: BoxFit.contain,
                        cacheWidth: 240,
                      ),
                      onTap: () => ThemePreference.setDrawings(true),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _Tile(
                      selected: !on,
                      title: l.onbStyleSober,
                      sub: l.onbStyleSoberSub,
                      preview: const _SoberPreview(),
                      onTap: () => ThemePreference.setDrawings(false),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            l.onbStyleHint,
            style: TextStyle(fontSize: 13, color: AppColors.inkMuted),
          ),
        ],
      ),
    );
  }
}

class _Tile extends StatelessWidget {
  const _Tile({
    required this.selected,
    required this.title,
    required this.sub,
    required this.preview,
    required this.onTap,
  });

  final bool selected;
  final String title;
  final String sub;
  final Widget preview;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    selected: selected,
    child: Material(
      color: AppColors.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        side: BorderSide(
          color: selected ? AppColors.ink : AppColors.cardEdge,
          width: selected ? 2 : 1,
        ),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 72,
                width: double.infinity,
                child: ExcludeSemantics(child: preview),
              ),
              const SizedBox(height: 10),
              Text(
                title,
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                ),
              ),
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
      ),
    ),
  );
}

/// Muestra de la versión sobria: renglones de una lista, sin dibujos.
class _SoberPreview extends StatelessWidget {
  const _SoberPreview();

  @override
  Widget build(BuildContext context) {
    Widget line(double w) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Container(
            width: 12,
            height: 12,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.inkMuted, width: 1.5),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: w,
              child: Container(
                height: 8,
                decoration: BoxDecoration(
                  color: AppColors.line,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
        ],
      ),
    );
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [line(0.9), line(0.7), line(0.8)],
    );
  }
}
