import 'dart:async';

import 'package:flutter/material.dart';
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
import 'utils/offline_actions.dart';
import 'widgets/empty_state.dart';
import 'widgets/error_view.dart';
import 'widgets/freezer_parts.dart';
import 'widgets/plan/add_to_plan_sheet.dart';
import 'widgets/plan/warm_plan_parts.dart';

/// "Mi congelador": cuántas raciones hay listas, qué se saca esta semana,
/// qué tápers se pueden montar con las piezas, qué conviene gastar ya y una
/// sesión de preparar a la medida de cada casa.
class FreezerScreen extends StatefulWidget {
  const FreezerScreen({super.key, this.loader});

  /// Otra forma de cargar los datos (pruebas y vistas previas).
  final Future<FreezerData?> Function()? loader;

  @override
  State<FreezerScreen> createState() => _FreezerScreenState();
}

class _FreezerScreenState extends State<FreezerScreen> {
  final _actions = FreezerActions(Supabase.instance.client);
  FreezerData? _data;
  Object? _error;
  bool _loading = true;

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

  Future<void> _actionsFor(InventoryItem i) async {
    final l = context.l;
    final recipe = _data!.recipesById[i.recipeId];
    final canPlan = i.recipeId != null && !isLocalId(i.id);
    if (!canPlan && recipe == null) return;
    final pick = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.cream,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Text(i.name, style: AppTextStyles.sheetTitle),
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
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
    if (!mounted) return;
    if (pick == 'plan') await _toPlan(i);
    if (pick == 'recipe' && recipe != null) {
      await _open(RecipeDetailScreen(recipe: recipe));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: Text(l.frzTitle)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null || _data == null
          ? ErrorView(error: _error, onRetry: _load)
          : RefreshIndicator(onRefresh: _load, child: _body(_data!)),
    );
  }

  Widget _body(FreezerData data) {
    final l = context.l;
    final freezer = data.freezer;
    final summary = FreezerStock.summarize(freezer);
    final mine = [
      for (final i in freezer)
        if (FreezerStock.roleOf(i) != null) i,
    ];
    if (mine.isEmpty) {
      return ListView(
        padding: const EdgeInsets.fromLTRB(16, 24, 16, 40),
        children: [
          EmptyState(
            image: 'assets/images/frz_vacio.png',
            title: l.frzEmptyTitle,
            message: l.frzEmptyMsg,
            actionLabel: l.frzSessionTitle,
            actionIcon: Icons.kitchen_rounded,
            onAction: () => _open(PrepSessionScreen(data: data)),
          ),
          if (summary.others > 0)
            Padding(
              padding: const EdgeInsets.only(top: 16),
              child: Text(
                l.frzOthers(summary.others),
                textAlign: TextAlign.center,
                style: AppTextStyles.labelMuted,
              ),
            ),
        ],
      );
    }

    final byRole = <String, List<InventoryItem>>{};
    for (final i in mine) {
      byRole.putIfAbsent(FreezerStock.roleOf(i)!, () => []).add(i);
    }
    final combos = FreezerStock.combos(freezer);
    final soon = FreezerStock.useSoon(freezer);
    final soonIds = {for (final i in soon) i.id};
    final pieces = [for (final r in kFreezerPieceRoles) ...?byRole[r]];

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 48),
      children: [
        _SummaryCard(summary: summary),
        const SizedBox(height: 12),
        WarmPlanPanel(
          title: l.frzSessionTitle,
          subtitle: summary.total < 6 ? l.frzRestock : l.frzSessionHint,
          action: l.view,
          image: 'assets/images/frz_sesion.png',
          onTap: () => _open(PrepSessionScreen(data: data)),
        ),
        if (data.week.isNotEmpty) ...[
          FreezerSectionTitle(l.frzWeek),
          FreezerCard(children: [for (final e in data.week) _weekRow(data, e)]),
        ],
        if (combos.isNotEmpty) ...[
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
        if (soon.isNotEmpty) ...[
          FreezerSectionTitle(l.frzUseSoon),
          FreezerCard(
            children: [for (final i in soon) _itemRow(i, soon: true)],
          ),
        ],
        if (byRole['dish'] case final dishes?
            when dishes.any((i) => !soonIds.contains(i.id))) ...[
          FreezerSectionTitle(l.frzDishes),
          FreezerCard(
            children: [
              for (final i in dishes)
                if (!soonIds.contains(i.id)) _itemRow(i),
            ],
          ),
        ],
        if (byRole['wrapped'] case final wrapped?
            when wrapped.any((i) => !soonIds.contains(i.id))) ...[
          FreezerSectionTitle(l.frzWrapped, hint: l.frzNoThaw),
          FreezerCard(
            children: [
              for (final i in wrapped)
                if (!soonIds.contains(i.id)) _itemRow(i),
            ],
          ),
        ],
        if (byRole['kit'] case final kits?
            when kits.any((i) => !soonIds.contains(i.id))) ...[
          FreezerSectionTitle(l.frzKits, image: 'assets/images/frz_bolsa.png'),
          FreezerCard(
            children: [
              for (final i in kits)
                if (!soonIds.contains(i.id)) _itemRow(i),
            ],
          ),
        ],
        if (pieces.any((i) => !soonIds.contains(i.id))) ...[
          FreezerSectionTitle(l.frzPieces),
          FreezerCard(
            children: [
              for (final i in pieces)
                if (!soonIds.contains(i.id)) _itemRow(i, showRole: true),
            ],
          ),
        ],
        if (byRole['chopped'] case final chopped?
            when chopped.any((i) => !soonIds.contains(i.id))) ...[
          FreezerSectionTitle(l.frzRole('chopped')),
          FreezerCard(
            children: [
              for (final i in chopped)
                if (!soonIds.contains(i.id)) _itemRow(i),
            ],
          ),
        ],
        if (summary.others > 0)
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 16, 4, 0),
            child: Text(
              l.frzOthers(summary.others),
              style: AppTextStyles.labelMuted,
            ),
          ),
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

  Widget _itemRow(InventoryItem i, {bool soon = false, bool showRole = false}) {
    final l = context.l;
    final locale = Localizations.localeOf(context).toString();
    final role = FreezerStock.roleOf(i) ?? 'dish';
    final parts = <String>[
      if (showRole || soon) l.frzRole(role),
      freezerAmount(context, i),
      if (i.frozenOn != null)
        l.frzSince(DateFormat.MMMd(locale).format(i.frozenOn!)),
    ];
    final plannable =
        (role == 'dish' || role == 'kit' || role == 'wrapped') &&
        i.recipeId != null &&
        !isLocalId(i.id);
    return FreezerRow(
      name: i.name,
      imageUrl: i.imageUrl,
      subtitle: parts.join(' · '),
      subtitleColor: soon ? AppColors.soon : null,
      trailing: soon && plannable
          ? TextButton(onPressed: () => _toPlan(i), child: Text(l.frzToPlan))
          : null,
      onTap: () => _actionsFor(i),
    );
  }
}

/// Cabecera: raciones listas y de qué tipo.
class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.summary});

  final FreezerSummary summary;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final s = summary;
    final parts = [
      (s.dishPortions, AppColors.terracotta, l.frzLegendDishes(s.dishPortions)),
      (s.kitPortions, AppColors.gold, l.frzLegendKits(s.kitPortions)),
      (s.comboPortions, AppColors.sage, l.frzLegendCombos(s.comboPortions)),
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
                Text(l.frzReady(s.total), style: AppTextStyles.title),
                if (s.total > 0) ...[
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
      final n = FreezerStock.summarize([
        for (final r in rows) InventoryItem.fromMap(r),
      ]).total;
      if (mounted) setState(() => _ready = n);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return WarmPlanPanel(
      title: l.frzTitle,
      subtitle: l.frzEntrySub(_ready ?? 0),
      action: l.view,
      onTap: () async {
        await Navigator.of(
          context,
        ).push(MaterialPageRoute<void>(builder: (_) => const FreezerScreen()));
        unawaited(_count());
      },
    );
  }
}
