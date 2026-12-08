import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/l10n.dart';
import '../theme/app_theme.dart';

/// "Semanas listas": temas que entiende `plan-week` (`themes.ts`) con su
/// dibujo. 'balanced' es la semana equilibrada de siempre (sin tema).
const planThemes = [
  ('balanced', 'assets/images/ilust_plan_semana.png'),
  ('cheap', 'assets/images/ilust_ahorro.png'),
  ('quick', 'assets/images/cat_rapidas.png'),
  ('protein', 'assets/images/pas_carnes_pescados.png'),
  ('veggie', 'assets/images/pas_frutas_verduras.png'),
  ('light', 'assets/images/cat_ligeras.png'),
  ('no_oven', 'assets/images/coc_freir.png'),
  ('lunchbox', 'assets/images/ilust_tanda.png'),
  ('kids', 'assets/images/peq_nino.png'),
  ('pantry', 'assets/images/zona_despensa.png'),
];

/// 'no_oven' → 'noOven' (las claves de los textos van sin guion bajo).
String camelKey(String key) =>
    key.replaceAllMapped(RegExp(r'_([a-z])'), (m) => m.group(1)!.toUpperCase());

/// Elige el tema de la semana. Devuelve su clave o null si se cierra.
Future<String?> showPlanThemeSheet(BuildContext context) {
  return showModalBottomSheet<String>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: AppColors.cream,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (ctx) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.86,
      maxChildSize: 0.95,
      builder: (ctx, scroll) => ListView(
        controller: scroll,
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
        children: [
          Text(ctx.l.ptTitle, style: AppTextStyles.sheetTitle),
          const SizedBox(height: 4),
          Text(ctx.l.ptHint, style: AppTextStyles.bodyMuted),
          const SizedBox(height: 14),
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 0.98,
            children: [
              for (final (key, image) in planThemes)
                _ThemeCard(
                  name: ctx.l.ptName(camelKey(key)),
                  blurb: ctx.l.ptBlurb(camelKey(key)),
                  image: image,
                  onTap: () {
                    HapticFeedback.selectionClick();
                    Navigator.pop(ctx, key);
                  },
                ),
            ],
          ),
        ],
      ),
    ),
  );
}

class _ThemeCard extends StatelessWidget {
  const _ThemeCard({
    required this.name,
    required this.blurb,
    required this.image,
    required this.onTap,
  });

  final String name;
  final String blurb;
  final String image;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: '$name. $blurb',
      excludeSemantics: true,
      child: Material(
        type: MaterialType.transparency,
        child: InkWell(
          borderRadius: AppRadius.lgRadius,
          onTap: onTap,
          child: Ink(
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: AppRadius.lgRadius,
              border: AppElevation.border,
              boxShadow: AppElevation.level1,
            ),
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Center(child: Image.asset(image, cacheWidth: 240)),
                ),
                const SizedBox(height: 8),
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodyStrong,
                ),
                const SizedBox(height: 2),
                Text(
                  blurb,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.bodyMuted.copyWith(
                    fontSize: 12.5,
                    height: 1.25,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
