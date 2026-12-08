import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'data/freezer_prep_recipes.dart';
import 'l10n/l10n.dart';
import 'services/calendar_sync.dart';
import 'services/freezer_actions.dart';
import 'services/freezer_stock.dart';
import 'services/plan_prefs.dart';
import 'theme/app_theme.dart';
import 'utils/friendly_error.dart';
import 'utils/shopping_categories.dart';
import 'widgets/freezer_parts.dart';
import 'widgets/tactile_button.dart';

/// "Sesión de preparar": la app elige qué preparar en el tiempo que tienes
/// (primero lo que más falta en el congelador), ordena los pasos para no
/// repetir trabajo, apunta lo que falta en la compra y, al terminar, lo mete
/// todo en el congelador con su fecha.
class PrepSessionScreen extends StatefulWidget {
  const PrepSessionScreen({super.key, required this.data});

  final FreezerData data;

  @override
  State<PrepSessionScreen> createState() => _PrepSessionScreenState();
}

class _PrepSessionScreenState extends State<PrepSessionScreen> {
  final _actions = FreezerActions(Supabase.instance.client);
  int _minutes = 60;
  bool _processor = false;
  final Set<String> _excluded = {};
  late PrepSession _session;
  List<String> _missing = const [];
  int _missingToken = 0;
  bool _saving = false;

  int get _bag => widget.data.eaters.clamp(1, 4);

  static String _key(String s) => normalizeCategoryText(s);

  late final Map<String, FreezerPrepRecipe> _catalog = {
    for (final c in freezerPrepRecipes) _key(c.title): c,
  };

  List<PrepCandidate> get _candidates {
    final home = [
      for (final r in widget.data.recipes)
        if (r.freezerPrep != null && !r.trial) r,
    ];
    final homeTitles = {for (final r in home) _key(r.title)};
    return [
      for (final r in home)
        PrepCandidate(
          title: r.title,
          role: r.freezerPrep!,
          prepMinutes: r.prepTimeMinutes ?? 10,
          cookMinutes: r.cookTimeMinutes ?? 0,
          portions: math.max(1, r.servings),
          ingredients: r.ingredientNames,
          recipeId: r.id,
          favorite: r.isFavorite,
          bagPortions: _bag,
        ),
      for (final c in freezerPrepRecipes)
        if (!homeTitles.contains(_key(c.title)))
          PrepCandidate(
            title: c.title,
            role: c.role,
            prepMinutes: c.prepMinutes,
            cookMinutes: c.cookMinutes,
            portions: c.servings,
            ingredients: [for (final (n, _, _) in c.ingredients) n],
            bagPortions: _bag,
          ),
    ].where((c) => !_excluded.contains(_key(c.title))).toList();
  }

  @override
  void initState() {
    super.initState();
    _plan();
    unawaited(
      FreezerActions.processor().then((v) {
        if (v == null || !mounted) return;
        setState(() => _processor = v);
        _plan();
      }),
    );
  }

  void _plan() {
    _session = FreezerStock.planSession(
      candidates: _candidates,
      minutes: _minutes,
      processor: _processor,
      stock: FreezerStock.stockByRole(widget.data.freezer),
    );
    unawaited(_loadMissing());
  }

  Future<void> _loadMissing() async {
    final token = ++_missingToken;
    final names = [for (final p in _session.picks) ...p.ingredients];
    try {
      final m = await _actions.missing(
        widget.data.homeId,
        names,
        widget.data.items,
      );
      if (mounted && token == _missingToken) setState(() => _missing = m);
    } catch (_) {}
  }

  void _replan(VoidCallback change) {
    setState(() {
      change();
      _plan();
    });
  }

  Future<void> _toShopping() async {
    final l = context.l;
    final messenger = ScaffoldMessenger.of(context);
    final names = _missing;
    try {
      await _actions.toShopping(widget.data.homeId, names);
      HapticFeedback.selectionClick();
      if (!mounted) return;
      setState(() => _missing = const []);
      messenger.showSnackBar(
        SnackBar(content: Text(l.frzShoppingDone(names.length))),
      );
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(content: Text(friendlyError(e, l.couldNotAdd))),
      );
    }
  }

  Future<void> _done() async {
    if (_saving || _session.isEmpty) return;
    setState(() => _saving = true);
    final l = context.l;
    final messenger = ScaffoldMessenger.of(context);
    try {
      final picks = _session.picks;
      final wanted = [
        for (final p in picks)
          if (p.recipeId == null) ?_catalog[_key(p.title)],
      ];
      final made = await _actions.ensureRecipes(
        widget.data.homeId,
        wanted,
        widget.data.recipes,
      );
      final byTitle = {
        for (final r in [...widget.data.recipes, ...made]) _key(r.title): r,
      };
      final items = [
        for (final p in picks)
          if (byTitle[_key(p.title)] case final r?)
            FreezerActions.itemFor(
              r,
              homeId: widget.data.homeId,
              portions: p.portions,
              bagPortions: p.bagPortions,
            ),
      ];
      await _actions.addToFreezer(items, existing: widget.data.freezer);
      HapticFeedback.mediumImpact();
      messenger.showSnackBar(
        SnackBar(content: Text(l.frzDoneMsg(items.length))),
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

  /// Con "Según mi calendario", el día más libre de los próximos 7.
  DateTime? get _bestDay {
    final prefs = PlanPrefs.current.value;
    if (!prefs.busyAware || prefs.dayLoads.isEmpty) return null;
    final today = DateUtils.dateOnly(DateTime.now());
    DateTime? best;
    int? bestLoad;
    for (var i = 0; i < 7; i++) {
      final d = today.add(Duration(days: i));
      final load = prefs.dayLoads[CalendarSync.dayKey(d)];
      if (load == null) continue;
      if (bestLoad == null || load < bestLoad) {
        best = d;
        bestLoad = load;
      }
    }
    return best;
  }

  int get _mealsSaved {
    var kits = 0;
    var base = 0;
    var protein = 0;
    for (final p in _session.picks) {
      if (p.isKit) kits += p.bags;
      if (p.isWrapped) kits += p.portions ~/ widget.data.eaters;
      if (p.role == 'base') base += p.portions;
      if (p.role == 'protein') protein += p.portions;
    }
    return kits + math.min(base, protein);
  }

  String _stepText(PrepStep s) {
    final l = context.l;
    return switch (s.kind) {
      PrepStepKind.cookFirst => l.frzStepCook(s.title, s.number),
      PrepStepKind.chopAll =>
        _processor ? l.frzStepChopProc(s.list) : l.frzStepChop(s.list),
      PrepStepKind.fillBags => l.frzStepFill(s.title, s.number),
      PrepStepKind.wrapEach => l.frzStepWrap(s.title, s.number),
      PrepStepKind.coolAndPortion => l.frzStepCool,
      PrepStepKind.label => l.frzStepLabel,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final locale = Localizations.localeOf(context).toString();
    final best = _bestDay;
    final saved = _mealsSaved;
    final s = _session;
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: Text(l.frzSessionTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 40),
        children: [
          if (!AppColors.sober)
            Center(
              child: Image.asset(
                'assets/images/frz_sesion.png',
                height: 120,
                cacheWidth: 360,
              ),
            ),
          if (!s.isEmpty)
            Text(
              [
                l.frzSessionSub(s.minutes),
                if (saved > 0) l.frzSessionSaves(saved),
              ].join(' · '),
              style: AppTextStyles.bodyMuted,
            ),
          if (best != null) ...[
            const SizedBox(height: 4),
            Text(
              l.frzBestDay(DateFormat.EEEE(locale).format(best)),
              style: AppTextStyles.labelMuted,
            ),
          ],
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final (m, label) in [
                (30, l.frzTime30),
                (60, l.frzTime60),
                (120, l.frzTime120),
              ])
                ChoiceChip(
                  label: Text(label),
                  selected: _minutes == m,
                  onSelected: (_) => _replan(() => _minutes = m),
                ),
              FilterChip(
                label: Text(l.frzProcessor),
                selected: _processor,
                onSelected: (on) {
                  unawaited(FreezerActions.setProcessor(on));
                  _replan(() => _processor = on);
                },
              ),
            ],
          ),
          if (s.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 24),
              child: Text(l.frzSessionEmpty, style: AppTextStyles.body),
            )
          else ...[
            FreezerSectionTitle(l.frzOut),
            FreezerCard(
              children: [
                for (final p in s.picks)
                  FreezerRow(
                    name: p.title,
                    subtitle: p.isKit
                        ? l.frzOutKit(p.bags, p.bagPortions)
                        : p.isWrapped
                        ? '${l.frzUnits(p.portions)} · ${l.frzNoThaw}'
                        : '${l.frzRole(p.role)} · '
                              '${l.frzPortions(p.portions)}',
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (p.recipeId == null)
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.goldBg,
                              borderRadius: BorderRadius.circular(
                                AppRadius.pill,
                              ),
                            ),
                            child: Text(
                              l.frzNew,
                              style: AppTextStyles.labelMuted.copyWith(
                                color: AppColors.ink,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        IconButton(
                          tooltip: l.frzRemove,
                          icon: const Icon(Icons.close_rounded, size: 20),
                          onPressed: () =>
                              _replan(() => _excluded.add(_key(p.title))),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            FreezerSectionTitle(l.frzOrder),
            FreezerCard(
              children: [
                for (final (i, step) in s.steps.indexed)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 26,
                          height: 26,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: AppColors.terracottaBg,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '${i + 1}',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              color: AppColors.terracottaText,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            _stepText(step),
                            style: AppTextStyles.body,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 20),
            TactileButton(
              label: l.frzDone,
              icon: Icons.ac_unit_rounded,
              onPressed: _saving ? null : _done,
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _missing.isEmpty ? null : _toShopping,
              icon: const Icon(Icons.shopping_basket_outlined),
              label: Text(l.frzShopping(_missing.length)),
            ),
          ],
        ],
      ),
    );
  }
}
