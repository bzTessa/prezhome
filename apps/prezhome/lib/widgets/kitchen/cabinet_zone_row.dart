import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../l10n/l10n.dart';
import '../../medicine_cabinet_screen.dart';
import '../../models/home_extras.dart';
import '../../models/medicine.dart';
import '../../services/home_extras.dart';
import '../../services/medicines.dart';
import '../../theme/app_theme.dart';
import '../animations/press_scale.dart';

/// En casa: fila del Botiquín bajo las zonas de la cocina. Solo sale si el
/// hogar lo tiene encendido (Mi hogar > Más cosas de casa).
class CabinetZoneRow extends StatefulWidget {
  const CabinetZoneRow({super.key, required this.homeId});

  /// Hogar abierto (se resuelve una vez).
  final Future<String> Function() homeId;

  @override
  State<CabinetZoneRow> createState() => _CabinetZoneRowState();
}

class _CabinetZoneRowState extends State<CabinetZoneRow> {
  final _client = Supabase.instance.client;
  String? _home;

  @override
  void initState() {
    super.initState();
    HomeExtras.current.addListener(_onExtras);
    _init();
  }

  @override
  void dispose() {
    HomeExtras.current.removeListener(_onExtras);
    super.dispose();
  }

  Future<void> _init() async {
    try {
      final id = await widget.homeId();
      _home = id;
      // Con lo último que se supo, mientras llega lo del servidor.
      if (mounted) setState(() {});
      await HomeExtras(_client).load(id);
    } catch (_) {
      // Sin red: lo último que se supo de los apartados.
    }
    if (mounted) setState(() {});
    await _refresh();
  }

  void _onExtras() {
    if (mounted) setState(() {});
    _refresh();
  }

  bool get _on => HomeExtras.current.value.contains(HomeExtra.meds);

  Future<void> _refresh() async {
    final id = _home;
    if (id == null || !_on) return;
    try {
      await Medicines(_client).list(id);
    } catch (_) {}
  }

  Future<void> _open() async {
    final id = _home;
    if (id == null) return;
    HapticFeedback.selectionClick();
    await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => MedicineCabinetScreen(homeId: id)),
    );
    await _refresh();
  }

  @override
  Widget build(BuildContext context) {
    if (_home == null || !_on) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.sm),
      child: ValueListenableBuilder<CabinetSummary?>(
        valueListenable: Medicines.summary,
        builder: (context, s, _) => _tile(context, s),
      ),
    );
  }

  /// Lo más urgente, en una línea.
  (String, Color?) _status(BuildContext context, CabinetSummary? s) {
    final l = context.l;
    if (s == null || s.count == 0) return (l.medZoneSub, null);
    if (s.expired > 0) return (l.medCountExpired(s.expired), AppColors.expired);
    if (s.soon > 0) return (l.medCountSoon(s.soon), AppColors.soon);
    if (s.low > 0) return (l.medCountLow(s.low), AppColors.soon);
    return (l.medAllGood, null);
  }

  Widget _tile(BuildContext context, CabinetSummary? s) {
    final l = context.l;
    final count = s?.count ?? 0;
    final (sub, alert) = _status(context, s);
    return Semantics(
      button: true,
      label: '${l.medTitle}: ${l.medCount(count)}. $sub',
      excludeSemantics: true,
      child: PressScale(
        onTap: _open,
        pressedScale: 0.98,
        child: Container(
          padding: const EdgeInsets.fromLTRB(10, 8, 12, 8),
          decoration: BoxDecoration(
            color: count > 0
                ? AppColors.sageBg.withValues(alpha: 0.32)
                : AppColors.card,
            borderRadius: BorderRadius.circular(AppRadius.md),
            border: Border.all(
              color: count > 0
                  ? AppColors.sage.withValues(alpha: 0.16)
                  : AppColors.cardEdge,
            ),
          ),
          child: Row(
            children: [
              if (AppColors.sober)
                SizedBox(
                  width: 46,
                  height: 46,
                  child: Icon(
                    Icons.medical_services_outlined,
                    size: 30,
                    color: AppColors.sage,
                  ),
                )
              else
                Image.asset(
                  'assets/images/zona_botiquin.png',
                  width: 46,
                  height: 46,
                  cacheWidth: 138,
                ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.medTitle,
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Text(
                      sub,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: alert == null
                            ? FontWeight.w500
                            : FontWeight.w700,
                        color: alert ?? AppColors.inkMuted,
                      ),
                    ),
                  ],
                ),
              ),
              if (count > 0)
                Text(
                  '$count',
                  style: AppTextStyles.numeric(
                    TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: AppColors.inkMuted,
                    ),
                  ),
                ),
              const SizedBox(width: 4),
              Icon(Icons.chevron_right_rounded, color: AppColors.inkMuted),
            ],
          ),
        ),
      ),
    );
  }
}
