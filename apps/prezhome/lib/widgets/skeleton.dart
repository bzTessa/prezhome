import 'package:flutter/material.dart';

import '../theme/app_motion.dart';
import '../theme/app_theme.dart';
import '../l10n/l10n.dart';

/// Esqueletos de carga con la MISMA forma que la pantalla que va a salir:
/// mismas medidas, radios, márgenes y columnas. Las tarjetas son planas (sin
/// trazo ni sombra dura), para que no asomen bordes negros mientras carga.

/// Late suavemente lo que lleva dentro; con "reducir movimiento" queda quieto.
class Skeleton extends StatefulWidget {
  const Skeleton({super.key, required this.child});

  final Widget child;

  @override
  State<Skeleton> createState() => _SkeletonState();
}

class _SkeletonState extends State<Skeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (AppMotion.reduceMotionOf(context)) {
      _pulse.stop();
    } else if (!_pulse.isAnimating) {
      _pulse.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: context.l.loading,
      child: ExcludeSemantics(
        child: FadeTransition(
          opacity: Tween(
            begin: 0.55,
            end: 1.0,
          ).animate(CurvedAnimation(parent: _pulse, curve: Curves.easeInOut)),
          child: widget.child,
        ),
      ),
    );
  }
}

/// Hueco de un texto, foto o icono.
class Bone extends StatelessWidget {
  const Bone({
    super.key,
    this.width,
    required this.height,
    this.radius = 6,
    this.color,
  });

  const Bone.circle(double size, {super.key, this.color})
    : width = size,
      height = size,
      radius = 999;

  final double? width;
  final double height;
  final double radius;
  final Color? color;

  @override
  Widget build(BuildContext context) => Container(
    width: width,
    height: height,
    decoration: BoxDecoration(
      color: color ?? AppColors.line,
      borderRadius: BorderRadius.circular(radius),
    ),
  );
}

/// Superficie plana de tarjeta, sin borde ni sombra.
class BoneCard extends StatelessWidget {
  const BoneCard({
    super.key,
    required this.child,
    this.radius = AppRadius.lg,
    this.padding = const EdgeInsets.all(AppSpacing.md),
    this.height,
  });

  final Widget child;
  final double radius;
  final EdgeInsetsGeometry padding;
  final double? height;

  @override
  Widget build(BuildContext context) => Container(
    height: height,
    padding: padding,
    clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(radius),
    ),
    child: child,
  );
}

/// Dos líneas de texto (título y detalle) alineadas a la izquierda.
Widget _lines(double title, double detail, {double gap = AppSpacing.sm}) =>
    Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Bone(width: title, height: 14),
        SizedBox(height: gap),
        Bone(width: detail, height: 10),
      ],
    );

/// Lista de esqueleto que no se desplaza: va a pantalla completa o dentro de
/// otra lista.
Widget _list(EdgeInsets padding, List<Widget> children) => Skeleton(
  child: ListView(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    padding: padding,
    children: children,
  ),
);

/// Estilo cálido: un panel de filas con hueco a la izquierda y a la derecha.
Widget _panel(
  int rows, {
  required Widget leading,
  Widget? trailing,
  double height = 62,
  double title = 130,
  double? detail,
}) => BoneCard(
  padding: const EdgeInsets.symmetric(horizontal: 14),
  child: Column(
    children: [
      for (var i = 0; i < rows; i++)
        SizedBox(
          height: height,
          child: Row(
            children: [
              leading,
              const SizedBox(width: 12),
              Expanded(
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: detail == null
                      ? Bone(width: i.isEven ? title : title - 30, height: 14)
                      : _lines(i.isEven ? title : title - 30, detail, gap: 6),
                ),
              ),
              ?trailing,
            ],
          ),
        ),
    ],
  ),
);

const Widget _headline = Align(
  alignment: Alignment.centerLeft,
  child: Bone(width: 120, height: 20),
);

/// Dos piezas iguales, una al lado de la otra.
Widget _pair(Widget child) => Row(
  children: [
    Expanded(child: child),
    const SizedBox(width: 12),
    Expanded(child: child),
  ],
);

/// Comidas > Plan (vista día): cabecera de semana, tira de 7 días, título del día y los huecos de comida (foto 64 + dos líneas).
class PlanSkeleton extends StatelessWidget {
  const PlanSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return _list(const EdgeInsets.fromLTRB(16, 8, 16, 96), [
      const SizedBox(
        height: 48,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Bone(width: 80, height: 10),
            SizedBox(height: 6),
            Bone(width: 150, height: 16),
          ],
        ),
      ),
      const SizedBox(height: 12),
      Row(
        children: [
          for (var i = 0; i < 7; i++)
            const Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 6),
                child: Column(
                  children: [
                    Bone(width: 26, height: 12),
                    SizedBox(height: 6),
                    Bone.circle(40),
                    SizedBox(height: 12),
                  ],
                ),
              ),
            ),
        ],
      ),
      const SizedBox(height: 16),
      const Align(
        alignment: Alignment.centerLeft,
        child: Bone(width: 110, height: 26, radius: 8),
      ),
      const SizedBox(height: 12),
      if (AppColors.warm)
        _panel(
          3,
          height: 104,
          leading: const Bone(width: 104, height: 78, radius: AppRadius.sm),
          title: 120,
          detail: 80,
        ),
      for (var i = 0; i < (AppColors.warm ? 0 : 4); i++)
        Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.md),
          child: BoneCard(
            child: Row(
              children: [
                const Bone(width: 64, height: 64, radius: 16),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: _lines(i.isEven ? 70 : 90, i.isEven ? 160 : 120),
                  ),
                ),
                const Bone.circle(24),
              ],
            ),
          ),
        ),
    ]);
  }
}

/// Comidas > Recetas: buscador, fila de filtros pequeños, la primera
/// sección abierta (3 filas con foto pequeña) y las demás plegadas.
class RecipesSkeleton extends StatelessWidget {
  const RecipesSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    if (AppColors.warm) {
      const photo = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AspectRatio(
            aspectRatio: 1.16,
            child: Bone(height: 0, radius: AppRadius.md),
          ),
          SizedBox(height: 10),
          Bone(width: 110, height: 14),
          SizedBox(height: 6),
          Bone(width: 50, height: 10),
        ],
      );
      return _list(const EdgeInsets.fromLTRB(16, 12, 16, 120), [
        const BoneCard(height: 48, radius: AppRadius.md, child: SizedBox()),
        const SizedBox(height: 10),
        const Row(
          children: [
            Bone(width: 140, height: 44, radius: AppRadius.md),
            SizedBox(width: 8),
            Bone(width: 48, height: 44, radius: AppRadius.md),
            SizedBox(width: 8),
            Bone(width: 48, height: 44, radius: AppRadius.md),
          ],
        ),
        const SizedBox(height: 24),
        _headline,
        const SizedBox(height: 14),
        _pair(photo),
        const SizedBox(height: 16),
        _pair(photo),
      ]);
    }
    return Skeleton(
      child: ListView(
        physics: const NeverScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 120),
        children: [
          const BoneCard(height: 48, radius: 16, child: SizedBox()),
          const SizedBox(height: 10),
          const Row(
            children: [
              Bone(width: 160, height: 40, radius: 20),
              SizedBox(width: 8),
              Bone(width: 110, height: 40, radius: 20),
              SizedBox(width: 8),
              Bone(width: 64, height: 40, radius: 20),
            ],
          ),
          const SizedBox(height: 22),
          const Align(
            alignment: Alignment.centerLeft,
            child: Bone(width: 150, height: 20),
          ),
          const SizedBox(height: 12),
          BoneCard(
            radius: 18,
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            child: Column(
              children: [
                for (var i = 0; i < 3; i++)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Row(
                      children: [
                        const Bone(width: 54, height: 54, radius: 12),
                        const SizedBox(width: 12),
                        _lines(i.isEven ? 170 : 130, 90),
                      ],
                    ),
                  ),
              ],
            ),
          ),
          for (var i = 0; i < 4; i++) ...[
            const SizedBox(height: 8),
            BoneCard(
              radius: 16,
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  Bone(width: i.isEven ? 150 : 120, height: 18),
                  const Spacer(),
                  const Bone(width: 66, height: 26, radius: 9),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Comidas > Diario: selector de día, tarjeta de calorías y comidas
/// agrupadas (icono 44 + nombre y kcal + papelera).
class DiarySkeleton extends StatelessWidget {
  const DiarySkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    if (AppColors.warm) {
      return _list(const EdgeInsets.fromLTRB(16, 16, 16, 96), [
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Bone(width: 18, height: 18),
            Bone(width: 60, height: 16),
            Bone(width: 18, height: 18),
          ],
        ),
        const SizedBox(height: 28),
        Center(
          child: Container(
            width: 184,
            height: 184,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.line, width: 16),
            ),
          ),
        ),
        const SizedBox(height: 20),
        const Center(child: Bone(width: 130, height: 14)),
        const SizedBox(height: 24),
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Bone(width: 60, height: 20),
            Bone(width: 60, height: 20),
            Bone(width: 60, height: 20),
          ],
        ),
        const SizedBox(height: 24),
        _panel(
          3,
          leading: const Bone(width: 44, height: 44, radius: AppRadius.sm),
          detail: 70,
          trailing: const Bone(width: 56, height: 14),
        ),
      ]);
    }
    Widget entry(int i) => Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: BoneCard(
        radius: 18,
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            const Bone(width: 44, height: 44, radius: 16),
            const SizedBox(width: 12),
            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                child: _lines(i.isEven ? 150 : 110, 60, gap: 6),
              ),
            ),
            const Bone(width: 22, height: 22),
            const SizedBox(width: 13),
          ],
        ),
      ),
    );
    const header = Padding(
      padding: EdgeInsets.only(top: 4, bottom: 8),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Bone(width: 70, height: 10),
      ),
    );
    return _list(const EdgeInsets.fromLTRB(16, 16, 16, 96), [
      const BoneCard(
        height: 56,
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Bone(width: 18, height: 18),
            Bone(width: 90, height: 14),
            Bone(width: 18, height: 18),
          ],
        ),
      ),
      const SizedBox(height: 12),
      const BoneCard(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Bone(width: 130, height: 14),
            SizedBox(height: 12),
            Bone(width: 150, height: 32, radius: 8),
            SizedBox(height: 10),
            Bone(width: 90, height: 12),
            SizedBox(height: 14),
            Bone(height: 10, radius: 8),
            SizedBox(height: 10),
            Bone(width: 140, height: 12),
          ],
        ),
      ),
      const SizedBox(height: 16),
      header,
      entry(0),
      const SizedBox(height: 8),
      header,
      entry(1),
      entry(2),
    ]);
  }
}

/// Compra: resumen de la lista, barra de añadir rápido y secciones por
/// pasillo con filas de producto (check, foto 42, nombre y cantidad).
class ShoppingSkeleton extends StatelessWidget {
  const ShoppingSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    if (AppColors.warm) {
      Widget aisle(int rows) => Column(
        children: [
          const Row(
            children: [
              Bone(width: 32, height: 32, radius: AppRadius.sm),
              SizedBox(width: 10),
              Bone(width: 130, height: 14),
            ],
          ),
          const SizedBox(height: 10),
          _panel(
            rows,
            leading: const Bone(width: 42, height: 42, radius: AppRadius.sm),
            title: 100,
            trailing: const Bone.circle(28),
          ),
          const SizedBox(height: AppSpacing.lg),
        ],
      );
      return _list(const EdgeInsets.fromLTRB(16, 16, 16, 32), [
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [Bone(width: 150, height: 20), Bone(width: 80, height: 20)],
        ),
        const SizedBox(height: 16),
        const Bone(height: 8, radius: 999),
        const SizedBox(height: 16),
        const Row(
          children: [
            Bone.circle(40),
            Spacer(),
            Bone(width: 150, height: 46, radius: AppRadius.md),
          ],
        ),
        const SizedBox(height: 12),
        const BoneCard(height: 58, radius: AppRadius.md, child: SizedBox()),
        const SizedBox(height: AppSpacing.lg),
        aisle(3),
        aisle(2),
      ]);
    }
    Widget section(int rows, double title) => Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 6),
            child: Row(
              children: [
                const Bone.circle(28),
                const SizedBox(width: AppSpacing.sm),
                Bone(width: title, height: 14),
              ],
            ),
          ),
          for (var i = 0; i < rows; i++)
            Padding(
              padding: EdgeInsets.only(top: i == 0 ? 2 : 8),
              child: BoneCard(
                radius: 14,
                padding: const EdgeInsets.fromLTRB(12, 8, 8, 8),
                child: Row(
                  children: [
                    const Bone.circle(26),
                    const SizedBox(width: AppSpacing.md),
                    const Bone(width: 42, height: 42, radius: 10),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Bone(width: i.isEven ? 120 : 90, height: 14),
                      ),
                    ),
                    const Bone(width: 96, height: 40, radius: 999),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
    return _list(const EdgeInsets.fromLTRB(16, 16, 16, 32), [
      const BoneCard(
        padding: EdgeInsets.fromLTRB(12, 14, 12, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Bone(width: 160, height: 20),
            SizedBox(height: AppSpacing.sm),
            Bone(width: 120, height: 12),
            SizedBox(height: AppSpacing.md),
            Bone(height: 12, radius: 999),
          ],
        ),
      ),
      const SizedBox(height: AppSpacing.md),
      const BoneCard(height: 48, radius: AppRadius.md, child: SizedBox()),
      const SizedBox(height: AppSpacing.lg),
      section(3, 110),
      section(2, 80),
    ]);
  }
}

/// En casa: título "Mi cocina", "Para gastar ya" (tres filas con foto 52) y
/// las zonas en fichas grandes de dos en dos.
class PantrySkeleton extends StatelessWidget {
  const PantrySkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    if (AppColors.warm) {
      return _list(const EdgeInsets.fromLTRB(16, 16, 16, 112), [
        _headline,
        const SizedBox(height: 32),
        _headline,
        const SizedBox(height: 12),
        _panel(
          2,
          height: 72,
          leading: const Bone(width: 48, height: 48, radius: AppRadius.sm),
          title: 100,
          detail: 80,
        ),
        const SizedBox(height: AppSpacing.xl),
        _panel(
          6,
          height: 73,
          leading: const Bone(width: 52, height: 52, radius: AppRadius.sm),
          trailing: const Bone(width: 24, height: 14),
        ),
      ]);
    }
    return _list(
      const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.md,
        AppSpacing.lg,
        112,
      ),
      [
        const Row(
          children: [
            Bone(width: 120, height: 22, radius: 8),
            SizedBox(width: AppSpacing.sm),
            Bone(width: 80, height: 12),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        const Align(
          alignment: Alignment.centerLeft,
          child: Bone(width: 130, height: 18, radius: 6),
        ),
        const SizedBox(height: AppSpacing.sm),
        BoneCard(
          radius: AppRadius.lg,
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              for (var i = 0; i < 3; i++) ...[
                if (i > 0)
                  Divider(height: 1, indent: 80, color: AppColors.line),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                  child: Row(
                    children: [
                      const Bone(width: 52, height: 52, radius: 12),
                      const SizedBox(width: 12),
                      _lines(i.isEven ? 130 : 100, 70),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.xl),
        // Misma forma que KitchenZonesGrid: fichas de 150 de dos en dos.
        for (var r = 0; r < 3; r++) ...[
          if (r > 0) const SizedBox(height: AppSpacing.md),
          const Row(
            children: [
              Expanded(child: Bone(height: 150, radius: 24)),
              SizedBox(width: AppSpacing.md),
              Expanded(child: Bone(height: 150, radius: 24)),
            ],
          ),
        ],
      ],
    );
  }
}

/// Inicio: la comida de hoy (foto 190 + título), las tres fichas de un
/// vistazo y la racha. Va dentro de la lista de Inicio, sin relleno propio.
class HomeSkeleton extends StatelessWidget {
  const HomeSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return _list(EdgeInsets.zero, [
      const Bone(height: 330, radius: AppRadius.lg),
      const SizedBox(height: AppSpacing.xxl),
      _lines(110, 90),
      const SizedBox(height: AppSpacing.lg),
      BoneCard(
        padding: const EdgeInsets.symmetric(horizontal: 14),
        child: Column(
          children: [
            for (var i = 0; i < 4; i++)
              SizedBox(
                height: 64,
                child: Row(
                  children: [
                    const Bone(width: 44, height: 44, radius: AppRadius.sm),
                    const SizedBox(width: 12),
                    const Expanded(child: Bone(height: 14)),
                    const SizedBox(width: 60),
                    const Bone.circle(28),
                  ],
                ),
              ),
          ],
        ),
      ),
    ]);
  }
}

/// Tareas: resumen de hoy (anillo + texto), píldora de vistas, rejilla de
/// dos tarjetas por fila y el bloque de "Próximos días".
class TasksSkeleton extends StatelessWidget {
  const TasksSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    if (AppColors.warm) {
      const art = Bone(width: 44, height: 44, radius: AppRadius.sm);
      return _list(const EdgeInsets.fromLTRB(16, 8, 16, 32), [
        const Row(
          children: [
            Bone(width: 108, height: 40, radius: AppRadius.md),
            SizedBox(width: 8),
            Bone(width: 104, height: 40, radius: AppRadius.md),
            SizedBox(width: 8),
            Bone(width: 84, height: 40, radius: AppRadius.md),
          ],
        ),
        const SizedBox(height: 20),
        _headline,
        const SizedBox(height: 12),
        _panel(4, leading: art, trailing: const Bone.circle(28)),
        const SizedBox(height: 24),
        _headline,
        const SizedBox(height: 12),
        _panel(5, leading: art, trailing: const Bone(width: 50, height: 12)),
      ]);
    }
    Widget tile() => BoneCard(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Bone(height: 6, radius: 0, color: AppColors.cream),
          const Padding(
            padding: EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Bone(width: 48, height: 48, radius: 15),
                    Spacer(),
                    Bone.circle(40),
                  ],
                ),
                SizedBox(height: AppSpacing.md),
                Bone(width: 110, height: 14),
                SizedBox(height: AppSpacing.sm),
                Bone(width: 70, height: 10),
              ],
            ),
          ),
        ],
      ),
    );
    return _list(const EdgeInsets.fromLTRB(16, 8, 16, 32), [
      const BoneCard(
        child: Row(
          children: [
            Bone.circle(72),
            SizedBox(width: AppSpacing.lg),
            Expanded(child: _HeroLines()),
          ],
        ),
      ),
      const SizedBox(height: AppSpacing.lg),
      const Bone(height: 44, radius: 999),
      const SizedBox(height: AppSpacing.lg),
      const Bone(width: 120, height: 18),
      const SizedBox(height: AppSpacing.md),
      Row(
        children: [
          Expanded(child: tile()),
          const SizedBox(width: AppSpacing.md),
          Expanded(child: tile()),
        ],
      ),
      const SizedBox(height: AppSpacing.xl),
      const Bone(width: 140, height: 18),
      const SizedBox(height: AppSpacing.md),
      BoneCard(
        child: Column(
          children: [
            for (var i = 0; i < 3; i++)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    const Bone(width: 40, height: 40, radius: 13),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: _lines(i.isEven ? 140 : 110, 80, gap: 6),
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    ]);
  }
}

class _HeroLines extends StatelessWidget {
  const _HeroLines();

  @override
  Widget build(BuildContext context) =>
      Align(alignment: Alignment.centerLeft, child: _lines(70, 130, gap: 10));
}
