import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// El gato es negro: en modo oscuro se perdía contra el fondo. Le pone detrás
/// un halo cálido y suave (solo en oscuro; en claro no cambia nada).
class CatGlow extends StatelessWidget {
  const CatGlow({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!AppColors.dark) return child;
    return DecoratedBox(
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [Color(0x99F3E6D3), Color(0x40F3E6D3), Color(0x00F3E6D3)],
          stops: [0, 0.55, 0.75],
        ),
      ),
      child: child,
    );
  }
}
