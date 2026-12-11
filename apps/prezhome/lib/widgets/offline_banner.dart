import 'package:flutter/material.dart';
import '../l10n/l10n.dart';

import '../theme/app_theme.dart';
import 'cat_glow.dart';

/// Aviso fijo arriba del shell cuando el servidor no responde, o cuando hay un
/// aviso de incidencias publicado. Sin rojos de error: es informativo.
class OfflineBanner extends StatelessWidget {
  /// `false` si el servidor no responde.
  final bool online;

  /// Aviso de incidencias publicado (o `null`).
  final String? notice;

  /// Reintento manual al tocar el aviso cuando no hay conexión.
  final VoidCallback? onTap;

  const OfflineBanner({
    super.key,
    required this.online,
    this.notice,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    if (online && notice == null) return const SizedBox.shrink();
    final retry = !online ? onTap : null;
    final content = Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.goldBg,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: AppElevation.border,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!online && AppColors.warm)
            CatGlow(
              child: Image.asset(
                'assets/images/sin_conexion.png',
                width: 40,
                height: 40,
                cacheWidth: 120,
                excludeFromSemantics: true,
              ),
            )
          else
            Icon(
              online ? Icons.campaign_outlined : Icons.cloud_off_outlined,
              size: 20,
              color: AppColors.ink,
            ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (!online)
                  Text(context.l.offlineNow, style: AppTextStyles.label),
                if (notice != null)
                  Padding(
                    padding: EdgeInsets.only(top: online ? 0 : 2),
                    child: Text(
                      notice!,
                      style: online
                          ? AppTextStyles.label
                          : AppTextStyles.bodyMuted,
                    ),
                  ),
                if (!online)
                  Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      context.l.offlineExplain,
                      style: AppTextStyles.bodyMuted,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
    return Semantics(
      liveRegion: true,
      button: retry != null,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
        child: retry == null
            ? content
            : Material(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(AppRadius.md),
                clipBehavior: Clip.antiAlias,
                child: InkWell(onTap: retry, child: content),
              ),
      ),
    );
  }
}
