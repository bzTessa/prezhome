import 'package:flutter/material.dart';

import 'staggered_entrance.dart';
import '../../theme/app_motion.dart';

/// Transición de página de la app: la nueva pantalla entra con un fundido y
/// un pequeño deslizamiento hacia arriba; la de debajo se apaga un poco.
/// En iOS se mantiene la de Cupertino (deslizar para volver).
/// Con "reducir movimiento" la pantalla aparece sin animar.
class AppPageTransitionsBuilder extends PageTransitionsBuilder {
  const AppPageTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (AppMotion.reduceMotionOf(context)) return child;
    final enter = CurvedAnimation(
      parent: animation,
      curve: AppMotion.easeOut,
      reverseCurve: Curves.easeInCubic,
    );
    return FadeTransition(
      opacity: Tween<double>(begin: 1, end: 0.6).animate(secondaryAnimation),
      child: FadeTransition(
        opacity: enter,
        child: SlideTransition(
          position: Tween(
            begin: const Offset(0, 0.04),
            end: Offset.zero,
          ).animate(enter),
          child: child,
        ),
      ),
    );
  }
}

/// Feedback de pulsación para los botones Material (vía tema): el contenido
/// se hunde un poco mientras se mantiene pulsado y vuelve al soltar.
Widget pressFeedbackBuilder(
  BuildContext context,
  Set<WidgetState> states,
  Widget? child,
) {
  final reduce = AppMotion.reduceMotionOf(context);
  return AnimatedScale(
    scale: !reduce && states.contains(WidgetState.pressed) ? 0.93 : 1,
    duration: AppMotion.fast,
    curve: AppMotion.easeOut,
    child: child,
  );
}

/// [FutureBuilder] que funde el esqueleto de carga con el contenido real en
/// vez de cambiarlo de golpe. Se usa igual que un FutureBuilder.
class FadeFutureBuilder<T> extends StatelessWidget {
  const FadeFutureBuilder({
    super.key,
    required this.future,
    required this.builder,
  });

  final Future<T>? future;
  final AsyncWidgetBuilder<T> builder;

  @override
  Widget build(BuildContext context) {
    final duration = AppMotion.effectiveDuration(
      AppMotion.base,
      reduceMotion: AppMotion.reduceMotionOf(context),
    );
    return FutureBuilder<T>(
      future: future,
      builder: (context, snapshot) => AnimatedSwitcher(
        duration: duration,
        switchInCurve: AppMotion.easeOut,
        layoutBuilder: (current, previous) => Stack(
          alignment: Alignment.topCenter,
          children: [...previous, ?current],
        ),
        // Solo cambia de clave al pasar de "cargando" a "datos/error", así
        // las recargas posteriores no vuelven a hacer el fundido.
        child: KeyedSubtree(
          key: ValueKey(snapshot.hasData || snapshot.hasError),
          // Al llegar los datos, las filas de la lista entran una tras otra.
          child: snapshot.hasData
              ? EnterScope(child: builder(context, snapshot))
              : builder(context, snapshot),
        ),
      ),
    );
  }
}

/// Aparición suave (fundido + leve subida) cada vez que [active] pasa a
/// `true`, sin reconstruir [child]: conserva su estado. Para el cambio de
/// pestaña de la barra inferior.
class FadeInOnActivate extends StatefulWidget {
  const FadeInOnActivate({
    super.key,
    required this.active,
    required this.child,
  });

  final bool active;
  final Widget child;

  @override
  State<FadeInOnActivate> createState() => _FadeInOnActivateState();
}

class _FadeInOnActivateState extends State<FadeInOnActivate>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: AppMotion.normal,
    value: 1,
  );
  late final Animation<double> _curve = CurvedAnimation(
    parent: _c,
    curve: AppMotion.easeOut,
  );

  @override
  void didUpdateWidget(FadeInOnActivate old) {
    super.didUpdateWidget(old);
    if (widget.active && !old.active && !AppMotion.reduceMotionOf(context)) {
      _c.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
    opacity: _curve,
    child: SlideTransition(
      position: Tween(
        begin: const Offset(0, 0.015),
        end: Offset.zero,
      ).animate(_curve),
      child: widget.child,
    ),
  );
}

/// `frameBuilder` para fotos de red: mientras se descarga y decodifica se ve
/// [placeholder] y, al tener el primer fotograma, la foto aparece con un
/// fundido corto en vez de saltar. Si ya estaba en caché o se pide reducir
/// movimiento, sale directamente.
Widget fadeInPhoto({
  required BuildContext context,
  required Widget image,
  required int? frame,
  required bool wasSynchronouslyLoaded,
  required Widget placeholder,
}) {
  if (wasSynchronouslyLoaded) return image;
  return AnimatedSwitcher(
    duration: AppMotion.effectiveDuration(
      AppMotion.normal,
      reduceMotion: AppMotion.reduceMotionOf(context),
    ),
    switchInCurve: AppMotion.easeOut,
    // Sin layoutBuilder propio: Stack centrado que ocupa el hueco del padre.
    layoutBuilder: (current, previous) =>
        Stack(fit: StackFit.expand, children: [...previous, ?current]),
    child: frame == null
        ? KeyedSubtree(key: const ValueKey(false), child: placeholder)
        : KeyedSubtree(key: const ValueKey(true), child: image),
  );
}

/// Pliega [child] hasta altura 0 (con fundido) cuando [collapsed] pasa a
/// `true`, para que lo que hay debajo suba suave en vez de dar un salto al
/// quitarlo de la lista. Con "reducir movimiento" se pliega sin animar.
class CollapseOut extends StatelessWidget {
  const CollapseOut({super.key, required this.collapsed, required this.child});

  final bool collapsed;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(end: collapsed ? 0 : 1),
      duration: AppMotion.effectiveDuration(
        AppMotion.slow,
        reduceMotion: AppMotion.reduceMotionOf(context),
      ),
      curve: AppMotion.easeOut,
      builder: (context, t, child) => ClipRect(
        child: Align(
          alignment: Alignment.topCenter,
          heightFactor: t,
          child: Opacity(opacity: t, child: child),
        ),
      ),
      child: child,
    );
  }
}
