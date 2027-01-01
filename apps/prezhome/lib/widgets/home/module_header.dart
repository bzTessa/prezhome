import 'package:flutter/material.dart';

import '../../theme/app_section.dart';
import '../../theme/app_theme.dart';

/// Cabecera de un apartado de Casa (Mascotas, Coche, Facturas, Invitados):
/// el dibujo del apartado sobre el tono de Casa, lo que hay y para qué sirve.
/// Con el estilo sobrio, un icono en lugar del dibujo.
class ModuleHeader extends StatelessWidget {
  const ModuleHeader({
    super.key,
    required this.image,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final String image;
  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final c = SectionColors.of(AppSection.casa);
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.fromLTRB(18, 14, 12, 14),
      decoration: BoxDecoration(
        color: c.tint,
        borderRadius: BorderRadius.circular(AppRadius.lg),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTextStyles.headline.copyWith(color: c.text),
                ),
                const SizedBox(height: 4),
                Text(subtitle, style: AppTextStyles.bodyMuted),
              ],
            ),
          ),
          const SizedBox(width: 12),
          if (AppColors.sober)
            CircleAvatar(
              radius: 28,
              backgroundColor: c.color.withValues(alpha: 0.12),
              child: Icon(icon, color: c.color, size: 28),
            )
          else
            Image.asset(
              image,
              width: 88,
              height: 88,
              cacheWidth: 264,
              fit: BoxFit.contain,
              excludeFromSemantics: true,
            ),
        ],
      ),
    );
  }
}
