import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'l10n/l10n.dart';
import 'models/inventory_item.dart';
import 'services/freezer_actions.dart';
import 'services/freezer_stock.dart';
import 'theme/app_theme.dart';
import 'utils/friendly_error.dart';
import 'widgets/freezer_parts.dart';
import 'widgets/tactile_button.dart';

/// "Monta un táper": una base, una proteína y, si se quiere, salsa y
/// verdura, todo de lo que hay en el congelador. Al montarlo se descuentan
/// las raciones; puede ser para ahora o para la nevera, para mañana.
class FreezerComboScreen extends StatefulWidget {
  const FreezerComboScreen({super.key, required this.data, this.initial});

  final FreezerData data;
  final FreezerCombo? initial;

  @override
  State<FreezerComboScreen> createState() => _FreezerComboScreenState();
}

class _FreezerComboScreenState extends State<FreezerComboScreen> {
  late final Map<String, List<InventoryItem>> _pieces = FreezerStock.pieces(
    widget.data.freezer,
  );
  final Map<String, InventoryItem?> _chosen = {};
  int _count = 1;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    final c =
        widget.initial ??
        FreezerStock.combos(widget.data.freezer, max: 1).firstOrNull;
    _chosen['base'] = c?.base ?? _pieces['base']?.firstOrNull;
    _chosen['protein'] = c?.protein ?? _pieces['protein']?.firstOrNull;
    _chosen['sauce'] = c?.sauce;
    _chosen['veg'] = c?.veg;
  }

  List<InventoryItem> get _parts => [
    for (final r in kFreezerPieceRoles) ?_chosen[r],
  ];

  bool get _ready => _chosen['base'] != null && _chosen['protein'] != null;

  int get _max {
    final ns = [for (final p in _parts) FreezerStock.portionsOf(p)];
    return ns.isEmpty ? 1 : ns.reduce((a, b) => a < b ? a : b).clamp(1, 99);
  }

  /// kcal y proteína por táper, si todas las piezas son de recetas que las
  /// tienen.
  ({int kcal, int protein})? get _facts {
    final byId = widget.data.recipesById;
    var kcal = 0;
    var protein = 0.0;
    for (final p in _parts) {
      final r = byId[p.recipeId];
      if (r == null || r.calories == null) return null;
      kcal += r.calories!;
      protein += r.protein ?? 0;
    }
    return (kcal: kcal, protein: protein.round());
  }

  Future<void> _make({required bool fridge}) async {
    if (!_ready || _saving) return;
    setState(() => _saving = true);
    final l = context.l;
    final messenger = ScaffoldMessenger.of(context);
    final actions = FreezerActions(Supabase.instance.client);
    try {
      await actions.take({for (final p in _parts) p: _count});
      if (fridge) {
        await actions.taperToFridge(
          homeId: widget.data.homeId,
          name: freezerComboName(_parts),
          portions: _count,
        );
      }
      HapticFeedback.mediumImpact();
      messenger.showSnackBar(
        SnackBar(
          content: Text(fridge ? l.frzComboDoneFridge : l.frzComboDoneNow),
        ),
      );
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      messenger.showSnackBar(
        SnackBar(content: Text(friendlyError(e, l.couldNotSave))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final facts = _ready ? _facts : null;
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: Text(l.frzCombos)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 40),
        children: [
          if (!AppColors.sober)
            Center(
              child: Image.asset(
                'assets/images/frz_taper.png',
                height: 110,
                cacheWidth: 330,
              ),
            ),
          Text(l.frzComboSub, style: AppTextStyles.bodyMuted),
          if (_pieces['base'] == null || _pieces['protein'] == null)
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: Text(l.frzComboNeed, style: AppTextStyles.body),
            ),
          for (final role in kFreezerPieceRoles)
            if (_pieces[role] case final list? when list.isNotEmpty) ...[
              FreezerSectionTitle(l.frzRole(role)),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final p in list)
                    ChoiceChip(
                      label: Text(
                        '${freezerShortName(p.name)} · '
                        '${FreezerStock.portionsOf(p)}',
                      ),
                      selected: _chosen[role]?.id == p.id,
                      onSelected: (_) => setState(() {
                        _chosen[role] = p;
                        _count = _count.clamp(1, _max);
                      }),
                    ),
                  if (role == 'sauce' || role == 'veg')
                    ChoiceChip(
                      label: Text(l.frzComboNone),
                      selected: _chosen[role] == null,
                      onSelected: (_) => setState(() => _chosen[role] = null),
                    ),
                ],
              ),
            ],
          if (_ready) ...[
            const SizedBox(height: 20),
            Container(
              decoration: AppTheme.cardDecoration(radius: AppRadius.lg),
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      FreezerPieceStack(parts: _parts, size: 40),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              freezerComboName(_parts),
                              style: AppTextStyles.bodyStrong,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              [
                                l.frzComboMicro,
                                if (facts != null)
                                  l.frzComboFacts(facts.kcal, facts.protein),
                              ].join(' · '),
                              style: AppTextStyles.labelMuted,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  if (_max > 1) ...[
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            l.frzComboCount(_count),
                            style: AppTextStyles.bodyStrong,
                          ),
                        ),
                        IconButton.outlined(
                          icon: const Icon(Icons.remove_rounded),
                          onPressed: _count <= 1
                              ? null
                              : () => setState(() => _count -= 1),
                        ),
                        const SizedBox(width: 8),
                        IconButton.outlined(
                          icon: const Icon(Icons.add_rounded),
                          onPressed: _count >= _max
                              ? null
                              : () => setState(() => _count += 1),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 16),
            TactileButton(
              label: l.frzComboNow,
              icon: Icons.microwave_rounded,
              onPressed: _saving ? null : () => _make(fridge: false),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _saving ? null : () => _make(fridge: true),
              icon: const Icon(Icons.kitchen_rounded),
              label: Text(l.frzComboFridge),
            ),
          ],
        ],
      ),
    );
  }
}
