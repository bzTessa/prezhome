import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// El gato es negro: en modo oscuro se perdía contra el fondo. Le dibuja
/// detrás su propia silueta en crema y difuminada, así queda un contorno
/// suave que sigue orejas, cola y patas (solo en oscuro; en claro no cambia).
class CatGlow extends StatelessWidget {
  const CatGlow({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (!AppColors.dark) return child;
    return Stack(
      alignment: Alignment.center,
      children: [
        ExcludeSemantics(
          child: IgnorePointer(
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: 2.2, sigmaY: 2.2),
              child: ColorFiltered(
                colorFilter: const ColorFilter.mode(
                  Color(0xFFF3E6D3),
                  BlendMode.srcIn,
                ),
                child: child,
              ),
            ),
          ),
        ),
        child,
      ],
    );
  }
}
