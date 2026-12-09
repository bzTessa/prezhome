import 'package:flutter/material.dart';

import '../l10n/l10n.dart';
import '../theme/app_theme.dart';
import '../utils/friendly_error.dart';
import 'cat_glow.dart';

/// Pantalla de fallo al cargar: dibujo (sin conexión o «algo ha fallado»),
/// el mensaje amable y, si se puede, «Reintentar». En estilo clásico solo
/// el texto, como antes.
class ErrorView extends StatelessWidget {
  const ErrorView({super.key, required this.error, this.what, this.onRetry});

  final Object? error;

  /// Qué no se ha podido cargar («No se pudo cargar la despensa»).
  final String? what;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final message = friendlyError(error, what);
    if (!AppColors.warm) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(message, textAlign: TextAlign.center),
        ),
      );
    }
    final image = isNetworkError(error)
        ? 'assets/images/sin_conexion.png'
        : 'assets/images/error_algo.png';
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CatGlow(
              child: Image.asset(
                image,
                width: 150,
                height: 150,
                cacheWidth: 450,
                excludeFromSemantics: true,
              ),
            ),
            const SizedBox(height: 16),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 300),
              child: Text(
                message,
                textAlign: TextAlign.center,
                style: AppTextStyles.bodyMuted,
              ),
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 16),
              OutlinedButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh_rounded),
                label: Text(context.l.retry),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
