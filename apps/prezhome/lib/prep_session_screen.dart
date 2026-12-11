import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'data/freezer_prep_recipes.dart';
import 'l10n/l10n.dart';
import 'models/recipe.dart';
import 'services/calendar_sync.dart';
import 'services/freezer_actions.dart';
import 'services/freezer_stock.dart';
import 'services/plan_prefs.dart';
import 'theme/app_theme.dart';
import 'utils/friendly_error.dart';
import 'utils/shopping_categories.dart';
import 'widgets/freezer_parts.dart';
import 'widgets/shopping/shopping_parts.dart';
import 'widgets/tactile_button.dart';

/// "Ideas para preparar": propone combinaciones equilibradas para el congelador
/// según tu tiempo, deja ver ingredientes/pasos y elegir o ajustar raciones, y
/// guarda todo en el congelador (y opcionalmente los faltantes en la compra).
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
  final Set<String> _forced = {};
  final Map<String, int> _portions = {};
  late PrepSession _session;
  List<String> _missing = const [];
  int _missingToken = 0;
  bool _saving = false;

  int get _bag => widget.data.eaters.clamp(1, 4);

  static String _key(String s) => normalizeCategoryText(s);

  late final Map<String, FreezerPrepRecipe> _catalog = {
    for (final c in freezerPrepRecipes) _key(c.title): c,
  };

  late final Map<String, Recipe> _homeByKey = {
    for (final r in widget.data.recipes)
      if (r.freezerPrep != null && !r.trial) _key(r.title): r,
  };

  int _defaultCatalogServings(FreezerPrepRecipe c) {
    if (c.role == 'chopped' || c.role == 'base' || c.role == 'sauce') {
      return math.min(c.servings, 6);
    }
    return math.min(c.servings, math.max(3, widget.data.eaters * 2));
  }

  List<PrepCandidate> _allCandidates() {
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
          portions: _portions[_key(r.title)] ?? math.max(1, r.servings),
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
            portions: _portions[_key(c.title)] ?? _defaultCatalogServings(c),
            ingredients: [for (final (n, _, _) in c.ingredients) n],
            bagPortions: _bag,
          ),
    ];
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
    final all = _allCandidates();
    final forcedPicks = [
      for (final c in all)
        if (_forced.contains(_key(c.title)) &&
            !_excluded.contains(_key(c.title)))
          c,
    ];
    final autoCandidates = [
      for (final c in all)
        if (!_excluded.contains(_key(c.title)) &&
            !_forced.contains(_key(c.title)))
          c,
    ];
    if (forcedPicks.isEmpty) {
      _session = FreezerStock.planSession(
        candidates: autoCandidates,
        minutes: _minutes,
        processor: _processor,
        stock: FreezerStock.stockByRole(widget.data.freezer),
      );
    } else {
      final usedMinutes = FreezerStock.sessionMinutes(
        forcedPicks,
        processor: _processor,
      );
      final remaining = math.max(0, _minutes - usedMinutes);
      final extra = forcedPicks.length >= 5
          ? const <PrepCandidate>[]
          : FreezerStock.planSession(
              candidates: autoCandidates,
              minutes: remaining,
              processor: _processor,
              stock: FreezerStock.stockByRole(widget.data.freezer),
              maxPicks: 5 - forcedPicks.length,
            ).picks;
      final combined = [...forcedPicks, ...extra];
      _session = PrepSession(
        picks: combined,
        minutes: FreezerStock.sessionMinutes(combined, processor: _processor),
        steps: FreezerStock.steps(combined),
      );
    }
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

  String _groupLabel(AppLocalizations l, FreezerGroup g) => switch (g) {
    FreezerGroup.ready => l.frzGroupReady,
    FreezerGroup.semi => l.frzGroupSemi,
    FreezerGroup.ingredients => l.frzGroupIng,
  };

  List<String> _ingredientsFor(PrepCandidate p, int chosenPortions) {
    final k = _key(p.title);
    final home = _homeByKey[k];
    if (home != null) {
      return home.ingredientNames;
    }
    final cat = _catalog[k];
    if (cat == null) return p.ingredients;
    final ratio = cat.servings > 0 ? chosenPortions / cat.servings : 1.0;
    return [
      for (final (name, qty, unit) in cat.ingredients)
        if (qty == null)
          name
        else
          '${_fmtQty(qty * ratio)}${unit == null ? '' : ' $unit'} · $name',
    ];
  }

  String _fmtQty(double q) {
    final rounded = (q * 10).round() / 10;
    if (rounded == rounded.roundToDouble()) return rounded.round().toString();
    return rounded.toString().replaceAll('.', ',');
  }

  List<String> _stepsFor(PrepCandidate p) {
    final k = _key(p.title);
    final home = _homeByKey[k];
    if (home?.instructions != null && home!.instructions!.trim().isNotEmpty) {
      return home.instructions!
          .split('\n')
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty)
          .toList();
    }
    return _catalog[k]?.steps ?? const [];
  }

  Future<void> _openPreview(PrepCandidate p) async {
    final l = context.l;
    final k = _key(p.title);
    var portions = p.portions;
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.cream,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) {
          final group = FreezerStock.groupForRole(p.role);
          final ings = _ingredientsFor(p, portions);
          final steps = _stepsFor(p);
          return ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(ctx).height * 0.85,
            ),
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                20,
                0,
                20,
                MediaQuery.paddingOf(ctx).bottom + 24,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.iconTile,
                      borderRadius: BorderRadius.circular(AppRadius.pill),
                    ),
                    child: Text(
                      _groupLabel(l, group),
                      style: AppTextStyles.labelMuted.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(p.title, style: AppTextStyles.sheetTitle),
                  const SizedBox(height: 4),
                  Text(
                    [
                      if (p.prepMinutes > 0) '${p.prepMinutes} min',
                      if (p.cookMinutes > 0) l.frzCookMinutes(p.cookMinutes),
                    ].join(' · '),
                    style: AppTextStyles.bodyMuted,
                  ),
                  const SizedBox(height: 14),
                  QuantityStepper(
                    label: l.frzPortions(portions),
                    onMinus: portions <= 1
                        ? null
                        : () {
                            setSheet(() => portions -= 1);
                            _replan(() => _portions[k] = portions);
                          },
                    onPlus: () {
                      if (portions >= 12) return;
                      setSheet(() => portions += 1);
                      _replan(() => _portions[k] = portions);
                    },
                  ),
                  if (ings.isNotEmpty) ...[
                    const SizedBox(height: 18),
                    Text(
                      l.frzPreviewIngredients,
                      style: AppTextStyles.titleSmall,
                    ),
                    const SizedBox(height: 8),
                    for (final item in ings)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 3),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('·  ', style: AppTextStyles.bodyStrong),
                            Expanded(
                              child: Text(item, style: AppTextStyles.body),
                            ),
                          ],
                        ),
                      ),
                  ],
                  if (steps.isNotEmpty) ...[
                    const SizedBox(height: 18),
                    Text(l.frzPreviewSteps, style: AppTextStyles.titleSmall),
                    const SizedBox(height: 8),
                    for (final (idx, st) in steps.indexed)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${idx + 1}. ',
                              style: AppTextStyles.bodyStrong,
                            ),
                            Expanded(
                              child: Text(st, style: AppTextStyles.body),
                            ),
                          ],
                        ),
                      ),
                  ],
                  if (p.recipeId == null) ...[
                    const SizedBox(height: 12),
                    Text(
                      l.frzPreviewRecipeNote,
                      style: AppTextStyles.labelMuted,
                    ),
                  ],
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _openPicker() async {
    final l = context.l;
    final all = _allCandidates();
    final grouped = <FreezerGroup, List<PrepCandidate>>{};
    for (final c in all) {
      grouped.putIfAbsent(FreezerStock.groupForRole(c.role), () => []).add(c);
    }
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppColors.cream,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) {
          final chosenKeys = {for (final p in _session.picks) _key(p.title)};
          return ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.sizeOf(ctx).height * 0.8,
            ),
            child: ListView(
              shrinkWrap: true,
              padding: EdgeInsets.fromLTRB(
                16,
                0,
                16,
                MediaQuery.paddingOf(ctx).bottom + 24,
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
                  child: Text(
                    l.frzPickerTitle,
                    style: AppTextStyles.sheetTitle,
                  ),
                ),
                for (final g in FreezerGroup.values)
                  if (grouped[g] case final list? when list.isNotEmpty) ...[
                    FreezerSectionTitle(_groupLabel(l, g)),
                    FreezerCard(
                      children: [
                        for (final c in list)
                          ListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              c.title,
                              style: AppTextStyles.bodyStrong,
                            ),
                            subtitle: Text(
                              l.frzPortions(c.portions),
                              style: AppTextStyles.labelMuted,
                            ),
                            trailing: Icon(
                              chosenKeys.contains(_key(c.title))
                                  ? Icons.check_circle_rounded
                                  : Icons.add_circle_outline_rounded,
                              color: chosenKeys.contains(_key(c.title))
                                  ? AppColors.sage
                                  : AppColors.inkMuted,
                            ),
                            onTap: () {
                              final ck = _key(c.title);
                              final selected = chosenKeys.contains(ck);
                              _replan(() {
                                if (selected) {
                                  _forced.remove(ck);
                                  _excluded.add(ck);
                                } else {
                                  _excluded.remove(ck);
                                  _forced.add(ck);
                                }
                              });
                              setSheet(() {});
                            },
                          ),
                      ],
                    ),
                  ],
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _confirmShopping() async {
    if (_missing.isEmpty) return;
    final l = context.l;
    final messenger = ScaffoldMessenger.of(context);
    final selected = {..._missing};
    final ok = await showModalBottomSheet<bool>(
      context: context,
      backgroundColor: AppColors.cream,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) => ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(ctx).height * 0.78,
          ),
          child: Padding(
            padding: EdgeInsets.fromLTRB(
              16,
              0,
              16,
              MediaQuery.paddingOf(ctx).bottom + 20,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
                  child: Text(
                    l.frzShoppingSheetTitle,
                    style: AppTextStyles.sheetTitle,
                  ),
                ),
                Flexible(
                  child: ListView(
                    shrinkWrap: true,
                    children: [
                      for (final name in _missing)
                        CheckboxListTile(
                          value: selected.contains(name),
                          dense: true,
                          title: Text(name, style: AppTextStyles.body),
                          onChanged: (v) => setSheet(() {
                            if (v == true) {
                              selected.add(name);
                            } else {
                              selected.remove(name);
                            }
                          }),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                TactileButton(
                  label: l.frzShoppingConfirm(selected.length),
                  icon: Icons.shopping_basket_outlined,
                  onPressed: selected.isEmpty
                      ? null
                      : () => Navigator.of(ctx).pop(true),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    if (ok != true || selected.isEmpty || !mounted) return;
    try {
      final list = selected.toList();
      await _actions.toShopping(widget.data.homeId, list);
      HapticFeedback.selectionClick();
      if (!mounted) return;
      setState(
        () => _missing = [
          for (final m in _missing)
            if (!selected.contains(m)) m,
        ],
      );
      messenger.showSnackBar(
        SnackBar(content: Text(l.frzShoppingDone(list.length))),
      );
    } catch (e) {
      if (!mounted) return;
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
    final bottomPad = MediaQuery.paddingOf(context).bottom + 32;
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: Text(l.frzIdeasTitle)),
      body: ListView(
        padding: EdgeInsets.fromLTRB(16, 4, 16, bottomPad),
        children: [
          if (!AppColors.sober)
            Center(
              child: Image.asset(
                'assets/images/frz_sesion.png',
                height: 110,
                cacheWidth: 330,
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
                    onTap: () => _openPreview(p),
                    subtitle: p.isKit
                        ? l.frzOutKit(p.bags, p.bagPortions)
                        : p.isWrapped
                        ? '${l.frzUnits(p.portions)} · ${l.frzNoThaw}'
                        : '${_groupLabel(l, FreezerStock.groupForRole(p.role))} · '
                              '${l.frzPortions(p.portions)}',
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          tooltip: l.frzRemove,
                          icon: const Icon(Icons.close_rounded, size: 20),
                          onPressed: () {
                            final pk = _key(p.title);
                            _replan(() {
                              _forced.remove(pk);
                              _excluded.add(pk);
                            });
                          },
                        ),
                        Icon(
                          Icons.chevron_right_rounded,
                          color: AppColors.inkMuted,
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: _openPicker,
              icon: const Icon(Icons.add_rounded),
              label: Text(l.frzPickMore),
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
              onPressed: _missing.isEmpty ? null : _confirmShopping,
              icon: const Icon(Icons.shopping_basket_outlined),
              label: Text(l.frzShopping(_missing.length)),
            ),
          ],
        ],
      ),
    );
  }
}
