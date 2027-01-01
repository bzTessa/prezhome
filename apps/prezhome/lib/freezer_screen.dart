import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'freezer_combo_screen.dart';
import 'l10n/l10n.dart';
import 'models/inventory_item.dart';
import 'models/meal_plan_entry.dart';
import 'prep_session_screen.dart';
import 'recipe_detail_screen.dart';
import 'services/freezer_actions.dart';
import 'services/freezer_stock.dart';
import 'services/offline_provider.dart';
import 'theme/app_theme.dart';
import 'utils/friendly_error.dart';
import 'utils/offline_actions.dart';
import 'widgets/empty_state.dart';
import 'widgets/error_view.dart';
import 'widgets/freezer_parts.dart';
import 'widgets/plan/add_to_plan_sheet.dart';
import 'widgets/plan/warm_plan_parts.dart';
import 'widgets/shopping/shopping_parts.dart';
import 'widgets/tactile_button.dart';

/// "Mi congelador": organizado en 3 bloques claros (comidas preparadas, listo
/// para cocinar como marinados/bolsas e ingredientes picados o bases), con alta
/// rápida, filtro y conexión con En casa y el plan.
class FreezerScreen extends StatefulWidget {
  const FreezerScreen({super.key, this.loader, this.actions});

  /// Otra forma de cargar los datos (pruebas y vistas previas).
  final Future<FreezerData?> Function()? loader;

  /// Acciones de escritura inyectables en tests.
  final FreezerActions? actions;

  @override
  State<FreezerScreen> createState() => _FreezerScreenState();
}

class _FreezerScreenState extends State<FreezerScreen> {
  late final FreezerActions _actions =
      widget.actions ?? FreezerActions(Supabase.instance.client);
  FreezerData? _data;
  Object? _error;
  bool _loading = true;
  FreezerGroup? _filter;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    try {
      final data = await (widget.loader ?? _actions.load)();
      if (!mounted) return;
      setState(() {
        _data = data;
        _error = null;
        _loading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e;
        _loading = false;
      });
    }
  }

  Future<void> _open(Widget screen) async {
    final changed = await Navigator.of(
      context,
    ).push<bool>(MaterialPageRoute(builder: (_) => screen));
    if (changed == true) await _load();
  }

  Future<void> _toPlan(InventoryItem i) async {
    final data = _data!;
    final recipe = data.recipesById[i.recipeId];
    final added = await addToPlan(
      context,
      homeId: data.homeId,
      title: i.name,
      recipeId: i.recipeId,
      servings: i.unit == 'bolsas'
          ? (FreezerStock.portionsOf(i) / i.quantity).round().clamp(1, 12)
          : data.eaters,
      mealTypes: recipe?.mealTypes ?? const ['lunch', 'dinner'],
      inventoryItemId: i.id,
    );
    if (added) await _load();
  }

  String _groupLabel(AppLocalizations l, FreezerGroup g) => switch (g) {
    FreezerGroup.ready => l.frzGroupReady,
    FreezerGroup.semi => l.frzGroupSemi,
    FreezerGroup.ingredients => l.frzGroupIng,
  };

  Future<void> _openAddSheet(
    FreezerData data, {
    FreezerGroup initialGroup = FreezerGroup.ready,
  }) async {
    final added = await showModalBottomSheet<bool>(
      context: context,
      backgroundColor: AppColors.cream,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (_) => _AddFreezerItemSheet(
        homeId: data.homeId,
        actions: _actions,
        existing: data.freezer,
        initialGroup: initialGroup,
      ),
    );
    if (added == true) await _load();
  }

  Future<void> _runItemAction(
    Future<void> Function() op,
    String feedback,
  ) async {
    final l = context.l;
    final messenger = ScaffoldMessenger.of(context);
    try {
      await op();
      HapticFeedback.selectionClick();
      if (!mounted) return;
      messenger.showSnackBar(SnackBar(content: Text(feedback)));
      await _load();
    } catch (e) {
      if (!mounted) return;
      messenger.showSnackBar(
        SnackBar(content: Text(friendlyError(e, l.couldNotSave))),
      );
    }
  }

  Future<void> _actionsFor(InventoryItem i) async {
    final l = context.l;
    final recipe = _data!.recipesById[i.recipeId];
    var selectedGroup = FreezerStock.groupOf(i);
    final canPlan =
        i.recipeId != null &&
        !isLocalId(i.id) &&
        selectedGroup != null &&
        selectedGroup != FreezerGroup.ingredients;

    final pick = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.cream,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) => SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                  child: Text(i.name, style: AppTextStyles.sheetTitle),
                ),
                ListTile(
                  leading: const Icon(Icons.remove_circle_outline_rounded),
                  title: Text(l.frzActionUse),
                  onTap: () => Navigator.of(ctx).pop('use'),
                ),
                ListTile(
                  leading: const Icon(Icons.add_circle_outline_rounded),
                  title: Text(l.frzActionAddOne),
                  onTap: () => Navigator.of(ctx).pop('add_one'),
                ),
                if (canPlan)
                  ListTile(
                    leading: const Icon(Icons.event_available_rounded),
                    title: Text(l.frzActionPlan),
                    onTap: () => Navigator.of(ctx).pop('plan'),
                  ),
                if (recipe != null)
                  ListTile(
                    leading: const Icon(Icons.menu_book_rounded),
                    title: Text(l.frzActionRecipe),
                    onTap: () => Navigator.of(ctx).pop('recipe'),
                  ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 6),
                  child: Text(l.frzActionMove, style: AppTextStyles.labelMuted),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final g in FreezerGroup.values)
                        ChoiceChip(
                          label: Text(_groupLabel(l, g)),
                          selected: selectedGroup == g,
                          onSelected: (_) {
                            setSheet(() => selectedGroup = g);
                            Navigator.of(ctx).pop('group:${g.name}');
                          },
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                ListTile(
                  leading: Icon(
                    Icons.delete_outline_rounded,
                    color: AppColors.expired,
                  ),
                  title: Text(
                    l.frzActionDelete,
                    style: TextStyle(color: AppColors.expired),
                  ),
                  onTap: () => Navigator.of(ctx).pop('delete'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    if (!mounted || pick == null) return;
    if (pick == 'use') {
      await _runItemAction(() => _actions.take({i: 1}), l.frzActionUsed);
    } else if (pick == 'add_one') {
      await _runItemAction(() => _actions.addMore(i, 1), l.frzAddSaved);
    } else if (pick == 'plan') {
      await _toPlan(i);
    } else if (pick == 'recipe' && recipe != null) {
      await _open(RecipeDetailScreen(recipe: recipe));
    } else if (pick == 'delete') {
      await _runItemAction(() => _actions.removeItem(i), l.frzActionUsed);
    } else if (pick.startsWith('group:')) {
      final name = pick.substring(6);
      final target = FreezerGroup.values.firstWhere((g) => g.name == name);
      await _runItemAction(
        () => _actions.setGroup(i, target),
        _groupLabel(l, target),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: Text(l.frzTitle),
        actions: [
          if (_data != null)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: TextButton.icon(
                onPressed: () => _openAddSheet(_data!),
                icon: const Icon(Icons.add_rounded, size: 18),
                label: Text(l.frzAdd),
              ),
            ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null || _data == null
          ? ErrorView(error: _error, onRetry: _load)
          : RefreshIndicator(onRefresh: _load, child: _body(_data!)),
    );
  }

  Widget _body(FreezerData data) {
    final l = context.l;
    final bottomPad = MediaQuery.paddingOf(context).bottom + 36;
    final freezer = data.freezer;
    final summary = FreezerStock.summarize(freezer);

    final readyItems = <InventoryItem>[];
    final semiItems = <InventoryItem>[];
    final ingItems = <InventoryItem>[];
    final others = <InventoryItem>[];

    for (final i in freezer) {
      switch (FreezerStock.groupOf(i)) {
        case FreezerGroup.ready:
          readyItems.add(i);
        case FreezerGroup.semi:
          semiItems.add(i);
        case FreezerGroup.ingredients:
          ingItems.add(i);
        case null:
          others.add(i);
      }
    }

    final hasClassified =
        readyItems.isNotEmpty || semiItems.isNotEmpty || ingItems.isNotEmpty;

    if (!hasClassified) {
      return ListView(
        padding: EdgeInsets.fromLTRB(16, 20, 16, bottomPad),
        children: [
          EmptyState(
            image: 'assets/images/frz_vacio.png',
            title: l.frzEmptyTitle,
            message: l.frzEmptyMsg,
            actionLabel: l.frzAddTitle,
            actionIcon: Icons.add_rounded,
            onAction: () => _openAddSheet(data),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () => _open(PrepSessionScreen(data: data)),
            icon: const Icon(Icons.kitchen_rounded),
            label: Text(l.frzIdeasTitle),
          ),
          if (others.isNotEmpty) ...[
            FreezerSectionTitle(l.frzOthersTitle, hint: l.frzOthersHint),
            FreezerCard(children: [for (final i in others) _itemRow(i)]),
          ],
        ],
      );
    }

    final combos = FreezerStock.combos(freezer);
    final soon = FreezerStock.useSoon(freezer);
    final readyCount = readyItems.fold<int>(
      0,
      (sum, i) => sum + FreezerStock.portionsOf(i),
    );
    final semiCount = semiItems.fold<int>(
      0,
      (sum, i) => sum + FreezerStock.portionsOf(i),
    );
    final ingCount = ingItems.length;

    return ListView(
      padding: EdgeInsets.fromLTRB(16, 4, 16, bottomPad),
      children: [
        _SummaryCard(
          summary: summary,
          readyCount: readyCount,
          semiCount: semiCount,
          ingCount: ingCount,
        ),
        const SizedBox(height: 12),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              ChoiceChip(
                label: Text(l.frzFilterAll),
                selected: _filter == null,
                onSelected: (_) => setState(() => _filter = null),
              ),
              const SizedBox(width: 8),
              for (final g in FreezerGroup.values) ...[
                ChoiceChip(
                  label: Text(_groupLabel(l, g)),
                  selected: _filter == g,
                  onSelected: (_) =>
                      setState(() => _filter = _filter == g ? null : g),
                ),
                const SizedBox(width: 8),
              ],
            ],
          ),
        ),
        const SizedBox(height: 12),
        WarmPlanPanel(
          title: l.frzIdeasTitle,
          subtitle: summary.total < 6 ? l.frzRestock : l.frzSessionHint,
          action: l.view,
          image: 'assets/images/frz_sesion.png',
          onTap: () => _open(PrepSessionScreen(data: data)),
        ),
        if (_filter == null && data.week.isNotEmpty) ...[
          FreezerSectionTitle(l.frzWeek),
          FreezerCard(children: [for (final e in data.week) _weekRow(data, e)]),
        ],
        if (_filter == null && soon.isNotEmpty) ...[
          FreezerSectionTitle(l.frzUseSoon),
          FreezerCard(
            children: [for (final i in soon) _itemRow(i, soon: true)],
          ),
        ],
        if (_filter == null && combos.isNotEmpty) ...[
          FreezerSectionTitle(
            l.frzCombos,
            hint: l.frzCombosHint,
            image: 'assets/images/frz_taper.png',
          ),
          FreezerCard(
            children: [
              for (final c in combos)
                FreezerRow(
                  name: freezerComboName(c.parts),
                  leading: FreezerPieceStack(parts: c.parts),
                  subtitle: l.frzComboCount(c.portions),
                  trailing: Icon(
                    Icons.chevron_right_rounded,
                    color: AppColors.inkMuted,
                  ),
                  onTap: () =>
                      _open(FreezerComboScreen(data: data, initial: c)),
                ),
              FreezerRow(
                name: l.frzComboOwn,
                leading: SizedBox(
                  width: 42,
                  child: Icon(Icons.tune_rounded, color: AppColors.ink),
                ),
                onTap: () => _open(FreezerComboScreen(data: data)),
              ),
            ],
          ),
        ],
        if ((_filter == null || _filter == FreezerGroup.ready) &&
            readyItems.isNotEmpty) ...[
          FreezerSectionTitle(l.frzGroupReady, hint: l.frzGroupReadyHint),
          FreezerCard(
            children: [
              for (final i in readyItems)
                _itemRow(
                  i,
                  extraHint: FreezerStock.roleOf(i) == 'wrapped'
                      ? l.frzNoThaw
                      : null,
                ),
            ],
          ),
        ],
        if ((_filter == null || _filter == FreezerGroup.semi) &&
            semiItems.isNotEmpty) ...[
          FreezerSectionTitle(
            l.frzGroupSemi,
            hint: l.frzGroupSemiHint,
            image: 'assets/images/frz_bolsa.png',
          ),
          FreezerCard(children: [for (final i in semiItems) _itemRow(i)]),
        ],
        if ((_filter == null || _filter == FreezerGroup.ingredients) &&
            ingItems.isNotEmpty) ...[
          FreezerSectionTitle(l.frzGroupIng, hint: l.frzGroupIngHint),
          FreezerCard(
            children: [for (final i in ingItems) _itemRow(i, showRole: true)],
          ),
        ],
        if (_filter == null && others.isNotEmpty) ...[
          FreezerSectionTitle(l.frzOthersTitle, hint: l.frzOthersHint),
          FreezerCard(children: [for (final i in others) _itemRow(i)]),
        ],
      ],
    );
  }

  Widget _weekRow(FreezerData data, MealPlanEntry e) {
    final l = context.l;
    final locale = Localizations.localeOf(context).toString();
    final item = data.itemById(e.inventoryItemId);
    final recipe = data.recipesById[e.recipeId];
    final name = item?.name ?? recipe?.title ?? l.frzRole('dish');
    final today = DateUtils.dateOnly(DateTime.now());
    final day = DateUtils.dateOnly(e.date);
    final when = day == today
        ? l.frzToday
        : DateFormat.EEEE(locale).format(day);
    return FreezerRow(
      name: name,
      imageUrl: item?.imageUrl ?? recipe?.imageUrl,
      subtitle:
          '${l.mealType(e.mealType)} · $when · '
          '${item != null && FreezerStock.roleOf(item) == 'wrapped' ? l.frzNoThaw : l.frzThawNight}',
      onTap: recipe == null
          ? null
          : () => _open(RecipeDetailScreen(recipe: recipe)),
    );
  }

  Widget _itemRow(
    InventoryItem i, {
    bool soon = false,
    bool showRole = false,
    String? extraHint,
  }) {
    final l = context.l;
    final locale = Localizations.localeOf(context).toString();
    final role = FreezerStock.roleOf(i);
    final group = FreezerStock.groupOf(i);
    final parts = <String>[
      if (showRole && role != null) l.frzRole(role),
      freezerAmount(context, i),
      ?extraHint,
      if (i.frozenOn != null)
        l.frzSince(DateFormat.MMMd(locale).format(i.frozenOn!)),
    ];
    final plannable =
        group != null &&
        group != FreezerGroup.ingredients &&
        i.recipeId != null &&
        !isLocalId(i.id);
    return FreezerRow(
      name: i.name,
      imageUrl: i.imageUrl,
      subtitle: parts.join(' · '),
      subtitleColor: soon ? AppColors.soon : null,
      trailing: soon && plannable
          ? TextButton(onPressed: () => _toPlan(i), child: Text(l.frzToPlan))
          : Icon(Icons.chevron_right_rounded, color: AppColors.inkMuted),
      onTap: () => _actionsFor(i),
    );
  }
}

class _AddFreezerItemSheet extends StatefulWidget {
  const _AddFreezerItemSheet({
    required this.homeId,
    required this.actions,
    required this.existing,
    required this.initialGroup,
  });

  final String homeId;
  final FreezerActions actions;
  final List<InventoryItem> existing;
  final FreezerGroup initialGroup;

  @override
  State<_AddFreezerItemSheet> createState() => _AddFreezerItemSheetState();
}

class _AddFreezerItemSheetState extends State<_AddFreezerItemSheet> {
  final _name = TextEditingController();
  late FreezerGroup _group = widget.initialGroup;
  bool _manualGroup = false;
  int _qty = 2;
  int _perBag = 1;
  bool _saving = false;

  static const _examples = <FreezerGroup, List<String>>{
    FreezerGroup.ready: [
      'Lentejas guisadas',
      'Lasaña',
      'Crema de verduras',
      'Burritos',
    ],
    FreezerGroup.semi: ['Pollo marinado', 'Fajitas en bolsa', 'Salmón adobado'],
    FreezerGroup.ingredients: [
      'Cebolla picada',
      'Sofrito',
      'Caldo casero',
      'Arroz cocido',
      'Ajo picado',
    ],
  };

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  void _onNameChanged(String text) {
    if (_manualGroup) return;
    final guess = FreezerStock.guessRole(text);
    if (guess == null) return;
    final next = FreezerStock.groupForRole(guess);
    if (next != _group) setState(() => _group = next);
  }

  Future<void> _save() async {
    final text = _name.text.trim();
    if (text.isEmpty || _saving) return;
    setState(() => _saving = true);
    final l = context.l;
    final messenger = ScaffoldMessenger.of(context);
    try {
      final item = FreezerActions.manualItem(
        homeId: widget.homeId,
        name: text,
        group: _group,
        quantity: _qty,
        bagPortions: _group == FreezerGroup.semi ? _perBag : 1,
      );
      await widget.actions.addToFreezer([item], existing: widget.existing);
      HapticFeedback.mediumImpact();
      messenger.showSnackBar(SnackBar(content: Text(l.frzAddSaved)));
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      messenger.showSnackBar(
        SnackBar(content: Text(friendlyError(e, l.couldNotSave))),
      );
    }
  }

  String _qtyLabel(AppLocalizations l) => switch (_group) {
    FreezerGroup.semi =>
      '$_qty ${_qty == 1 ? l.frzGroupSemi.toLowerCase() : 'bolsas'}',
    _ => l.frzPortions(_qty),
  };

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final bottom = MediaQuery.viewInsetsOf(context).bottom;
    return Padding(
      padding: EdgeInsets.fromLTRB(20, 0, 20, bottom + 20),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l.frzAddTitle, style: AppTextStyles.sheetTitle),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final (g, title) in [
                  (FreezerGroup.ready, l.frzGroupReady),
                  (FreezerGroup.semi, l.frzGroupSemi),
                  (FreezerGroup.ingredients, l.frzGroupIng),
                ])
                  ChoiceChip(
                    label: Text(title),
                    selected: _group == g,
                    onSelected: (_) => setState(() {
                      _group = g;
                      _manualGroup = true;
                    }),
                  ),
              ],
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _name,
              autofocus: true,
              textCapitalization: TextCapitalization.sentences,
              onChanged: (v) {
                setState(() {});
                _onNameChanged(v);
              },
              onSubmitted: (_) => _save(),
              decoration: InputDecoration(
                hintText: l.frzAddNameHint,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final ex in _examples[_group] ?? const <String>[])
                  ActionChip(
                    label: Text(ex),
                    onPressed: () {
                      setState(() {
                        _name.text = ex;
                        _name.selection = TextSelection.collapsed(
                          offset: ex.length,
                        );
                      });
                    },
                  ),
              ],
            ),
            const SizedBox(height: 14),
            QuantityStepper(
              label: _group == FreezerGroup.semi
                  ? l.frzBags(_qty, _qty * _perBag)
                  : _qtyLabel(l),
              onMinus: _qty <= 1 ? null : () => setState(() => _qty -= 1),
              onPlus: () {
                if (_qty < 12) setState(() => _qty += 1);
              },
            ),
            if (_group == FreezerGroup.semi) ...[
              const SizedBox(height: 10),
              QuantityStepper(
                label: l.frzBagSize(_perBag),
                onMinus: _perBag <= 1
                    ? null
                    : () => setState(() => _perBag -= 1),
                onPlus: () {
                  if (_perBag < 6) setState(() => _perBag += 1);
                },
              ),
            ],
            const SizedBox(height: 18),
            TactileButton(
              label: l.frzAddSave,
              icon: Icons.ac_unit_rounded,
              onPressed: _saving || _name.text.trim().isEmpty ? null : _save,
            ),
          ],
        ),
      ),
    );
  }
}

/// Cabecera: resumen visual de las 3 categorías del congelador.
class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.summary,
    required this.readyCount,
    required this.semiCount,
    required this.ingCount,
  });

  final FreezerSummary summary;
  final int readyCount;
  final int semiCount;
  final int ingCount;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final parts = [
      (readyCount, AppColors.terracotta, '${l.frzGroupReady}: $readyCount'),
      (semiCount, AppColors.gold, '${l.frzGroupSemi}: $semiCount'),
      (ingCount, AppColors.sage, '${l.frzGroupIng}: $ingCount'),
    ];
    return Container(
      decoration: AppTheme.cardDecoration(radius: AppRadius.lg),
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
      child: Row(
        children: [
          if (!AppColors.sober) ...[
            Image.asset(
              'assets/images/zona_congelador.png',
              width: 64,
              height: 64,
              cacheWidth: 192,
            ),
            const SizedBox(width: 14),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  summary.total > 0
                      ? l.frzReady(summary.total)
                      : '${l.frzGroupIng} ($ingCount)',
                  style: AppTextStyles.title,
                ),
                if (readyCount + semiCount + ingCount > 0) ...[
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(AppRadius.pill),
                    child: SizedBox(
                      height: 10,
                      child: Row(
                        children: [
                          for (final (n, color, _) in parts)
                            if (n > 0)
                              Expanded(
                                flex: n,
                                child: ColoredBox(color: color),
                              ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 12,
                    runSpacing: 4,
                    children: [
                      for (final (n, color, label) in parts)
                        if (n > 0)
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 9,
                                height: 9,
                                decoration: BoxDecoration(
                                  color: color,
                                  borderRadius: BorderRadius.circular(3),
                                ),
                              ),
                              const SizedBox(width: 5),
                              Text(label, style: AppTextStyles.labelMuted),
                            ],
                          ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Acceso a Mi congelador desde el plan, con las raciones que hay listas
/// (de lo guardado en el móvil, sin esperar a la red).
class FreezerEntryPanel extends StatefulWidget {
  const FreezerEntryPanel({super.key});

  @override
  State<FreezerEntryPanel> createState() => _FreezerEntryPanelState();
}

class _FreezerEntryPanelState extends State<FreezerEntryPanel> {
  int? _ready;

  @override
  void initState() {
    super.initState();
    unawaited(_count());
  }

  Future<void> _count() async {
    try {
      final rows = await OfflineProvider.instance.inventory.readCached();
      final items = [for (final r in rows) InventoryItem.fromMap(r)];
      final s = FreezerStock.summarize(items);
      if (mounted) setState(() => _ready = s.total);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return WarmPlanPanel(
      title: l.frzTitle,
      subtitle: l.frzEntrySub(_ready ?? 0),
      action: l.view,
      image: 'assets/images/cat_congelador.png',
      onTap: () async {
        await Navigator.of(
          context,
        ).push(MaterialPageRoute<void>(builder: (_) => const FreezerScreen()));
        unawaited(_count());
      },
    );
  }
}
