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
import '../panel.dart';
import 'kitchen_zones_grid.dart';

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
      padding: const EdgeInsets.only(top: AppSpacing.md),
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
    if (AppColors.warm) {
      return Semantics(
        button: true,
        label: '${l.medTitle}: ${l.medCount(count)}. $sub',
        excludeSemantics: true,
        onTap: _open,
        child: Panel(
          children: [
            ZonePanelRow(
              title: l.medTitle,
              count: count,
              alert: alert == null ? null : sub,
              art: AppColors.sober
                  ? Icon(
                      Icons.medical_services_outlined,
                      size: 40,
                      color: AppColors.inkMuted,
                    )
                  : Image.asset(
                      'assets/images/zona_botiquin.png',
                      width: 56,
                      height: 56,
                      cacheWidth: 168,
                    ),
              onTap: _open,
            ),
          ],
        ),
      );
    }
    return Semantics(
      button: true,
      label: '${l.medTitle}: ${l.medCount(count)}. $sub',
      excludeSemantics: true,
      child: PressScale(
        onTap: _open,
        pressedScale: 0.98,
        // Misma ficha que las zonas de la cocina, a lo ancho.
        child: Container(
          height: 104,
          decoration: BoxDecoration(
            color: AppColors.sageBg,
            borderRadius: BorderRadius.circular(AppRadius.lg),
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            children: [
              Positioned(
                right: 4,
                bottom: -6,
                child: AppColors.sober
                    ? Padding(
                        padding: const EdgeInsets.all(18),
                        child: Icon(
                          Icons.medical_services_outlined,
                          size: 52,
                          color: AppColors.sage,
                        ),
                      )
                    : Image.asset(
                        'assets/images/zona_botiquin.png',
                        width: 96,
                        height: 96,
                        cacheWidth: 288,
                      ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 112, 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.medTitle,
                      style: AppTextStyles.headline.copyWith(fontSize: 22),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      count > 0 && alert == null ? l.medCount(count) : sub,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: alert == null
                            ? FontWeight.w600
                            : FontWeight.w700,
                        color: alert ?? AppColors.ink.withValues(alpha: 0.72),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
