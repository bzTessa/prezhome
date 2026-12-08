import 'package:flutter/material.dart';

import '../../l10n/l10n.dart';
import '../../theme/app_motion.dart';
import '../../theme/app_theme.dart';

/// «Tus números» al final de Hoy: la semana de la casa, calorías y gasto
/// quedan plegados para que Hoy enseñe primero lo de hoy. Los hijos se
/// construyen siempre (conservan su estado y se refrescan aunque estén
/// cerrados); solo se pintan al abrir.
class FoldedNumbers extends StatefulWidget {
  const FoldedNumbers({super.key, required this.children});

  final List<Widget> children;

  /// Abierto o cerrado mientras la app siga abierta.
  static bool _open = false;

  @override
  State<FoldedNumbers> createState() => _FoldedNumbersState();
}

class _FoldedNumbersState extends State<FoldedNumbers> {
  bool get _open => FoldedNumbers._open;

  void _toggle() => setState(() => FoldedNumbers._open = !_open);

  @override
  Widget build(BuildContext context) {
    final reduced = AppMotion.reduceMotionOf(context);
    final duration = AppMotion.effectiveDuration(
      AppMotion.base,
      reduceMotion: reduced,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Semantics(
          button: true,
          expanded: _open,
          child: Material(
            color: AppColors.card,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(22),
              side: BorderSide(color: AppColors.cardEdge),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: _toggle,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 14, 14, 14),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            context.l.homeNumbersTitle,
                            style: TextStyle(
                              fontSize: 15,
                              height: 1.3,
                              fontWeight: FontWeight.w700,
                              color: AppColors.ink,
                            ),
                          ),
                          Text(
                            context.l.homeNumbersSub,
                            style: TextStyle(
                              fontSize: 13,
                              height: 1.3,
                              color: AppColors.inkMuted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    AnimatedRotation(
                      turns: _open ? 0.5 : 0,
                      duration: duration,
                      child: Icon(
                        Icons.expand_more_rounded,
                        color: AppColors.inkMuted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        AnimatedSize(
          duration: duration,
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: Visibility(
            visible: _open,
            maintainState: true,
            child: Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: widget.children,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
