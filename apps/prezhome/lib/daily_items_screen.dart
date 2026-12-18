import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'l10n/l10n.dart';
import 'models/daily_item.dart';
import 'services/daily_items.dart';
import 'services/pantry_usage.dart' show convertMeasure;
import 'theme/app_theme.dart';
import 'utils/friendly_error.dart';
import 'utils/measure_format.dart';
import 'widgets/cat_glow.dart';
import 'widgets/plan/plan_parts.dart' show mealStyle;
import 'widgets/segmented_pill.dart';
import 'widgets/settings_parts.dart';

String dailyUnitLabel(String u) => u == 'l' ? 'L' : u;

/// "1 L", "250 ml", "2 ud". Lo guardado en ml o g pasa a L o kg desde 1000.
String dailyQty(double? q, String unit) {
  if (q == null) return '';
  if (unit == 'ml' && q >= 1000) return formatQuantityUnit(q / 1000, 'L');
  if (unit == 'g' && q >= 1000) return formatQuantityUnit(q / 1000, 'kg');
  return formatQuantityUnit(q, dailyUnitLabel(unit));
}

/// Mi hogar > Lo de cada día: lo que en casa se hace o se toma a diario.
class DailyItemsScreen extends StatefulWidget {
  const DailyItemsScreen({super.key, required this.homeId});

  final String homeId;

  @override
  State<DailyItemsScreen> createState() => _DailyItemsScreenState();
}

class _DailyItemsScreenState extends State<DailyItemsScreen> {
  final _client = Supabase.instance.client;
  late final _svc = DailyItems(_client);
  late Future<List<DailyItem>> _future = _svc.load(widget.homeId);

  void _reload() => setState(() => _future = _svc.load(widget.homeId));

  Future<void> _edit([DailyItem? item]) async {
    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => DailyItemEditor(homeId: widget.homeId, item: item),
      ),
    );
    if (saved == true) _reload();
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: Text(l.dlyTitle)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _edit(),
        icon: const Icon(Icons.add_rounded),
        label: Text(l.dlyAdd),
      ),
      body: FutureBuilder<List<DailyItem>>(
        future: _future,
        builder: (context, snap) {
          if (snap.hasError) {
            return Center(
              child: Text(friendlyError(snap.error!, l.couldNotLoad)),
            );
          }
          if (!snap.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final items = snap.data!;
          if (items.isEmpty) return _empty();
          return ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.xl,
              AppSpacing.lg,
              AppSpacing.xl,
              120,
            ),
            children: [
              SettingsGroup(
                children: [
                  for (final i in items)
                    SettingsRow(
                      icon: Icons.local_drink_outlined,
                      image: 'assets/images/cat_bebida.png',
                      title: i.active ? i.name : '${i.name} · ${l.dlyPaused}',
                      subtitle: dailySummary(context, i),
                      onTap: () => _edit(i),
                    ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _empty() => ListView(
    padding: const EdgeInsets.all(AppSpacing.xl),
    children: [
      const SizedBox(height: AppSpacing.xl),
      SizedBox(
        height: 140,
        child: CatGlow(
          child: Image.asset('assets/images/hab_vacio.png', cacheWidth: 420),
        ),
      ),
      const SizedBox(height: AppSpacing.lg),
      Text(
        context.l.dlyEmpty,
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 15, height: 1.4, color: AppColors.inkMuted),
      ),
    ],
  );
}

/// "Todos los días · 250 ml cada uno · 2 personas".
String dailySummary(BuildContext context, DailyItem i) {
  final l = context.l;
  return [
    if (i.homemade) l.dlyEveryDays(i.everyDays!) else l.dlyBought,
    if (i.portionQty != null) l.dlyEach(dailyQty(i.portionQty, i.unit)),
    if (i.takers.length > 1) l.dlyPeople(i.takers.length),
  ].join(' · ');
}

/// Crear o editar una cosa de "Lo de cada día".
class DailyItemEditor extends StatefulWidget {
  const DailyItemEditor({
    super.key,
    required this.homeId,
    this.item,
    this.recipeId,
    this.name,
  });

  final String homeId;
  final DailyItem? item;

  /// Desde una receta ("Lo hago cada día").
  final String? recipeId;
  final String? name;

  @override
  State<DailyItemEditor> createState() => _DailyItemEditorState();
}

typedef _Person = ({String id, String name});
typedef _RecipeRef = ({String id, String title, double? kcal});

class _DailyItemEditorState extends State<DailyItemEditor> {
  final _client = Supabase.instance.client;
  late final _svc = DailyItems(_client);

  late final _name = TextEditingController(
    text: widget.item?.name ?? widget.name ?? '',
  );
  final _batch = TextEditingController(text: '1');
  final _portion = TextEditingController(text: '250');
  final _kcal = TextEditingController();

  bool _homemade = true;
  int _every = 1;

  /// Unidad de la tanda (L, kg, ud) si es casero, o de la toma si se compra.
  String _unit = 'l';
  String _mealType = 'breakfast';
  bool _diary = true;
  bool _active = true;
  Set<String> _takers = {};
  String? _recipeId;

  List<_Person> _people = const [];
  List<_RecipeRef> _recipes = const [];
  bool _saving = false;

  /// Unidad de la toma: la de la tanda en pequeño (L → ml, kg → g).
  String get _portionUnit => switch (_unit) {
    'l' => 'ml',
    'kg' => 'g',
    final u => u,
  };

  static String _num(double? v) =>
      v == null ? '' : (v % 1 == 0 ? v.toStringAsFixed(0) : v.toString());

  static double? _parse(String s) =>
      double.tryParse(s.trim().replaceAll(',', '.'));

  @override
  void initState() {
    super.initState();
    _recipeId = widget.recipeId;
    final it = widget.item;
    if (it != null) {
      _homemade = it.homemade;
      _every = it.everyDays ?? 1;
      _mealType = it.mealType;
      _diary = it.logToDiary;
      _active = it.active;
      _takers = {...it.takers};
      _recipeId = it.recipeId;
      _kcal.text = _num(it.portionKcal);
      _portion.text = _num(it.portionQty);
      // Se guarda en ml/g/ud; la tanda se enseña en L/kg.
      _unit = switch (it.unit) {
        'ml' when it.homemade => 'l',
        'g' when it.homemade => 'kg',
        final u => u,
      };
      final b = it.batchQty;
      _batch.text = _num(
        b == null ? 1 : (convertMeasure(b, it.unit, _unit) ?? b),
      );
    }
    _loadRefs();
  }

  Future<void> _loadRefs() async {
    final uid = _client.auth.currentUser?.id;
    try {
      final profs = await _client
          .from('profiles')
          .select('id, full_name')
          .eq('home_id', widget.homeId);
      final guests = await _client
          .from('home_people')
          .select('id, name')
          .eq('home_id', widget.homeId)
          .order('created_at', ascending: true);
      final recs = await _client
          .from('recipes')
          .select('id, title, calories_per_serving, servings')
          .eq('home_id', widget.homeId)
          .order('title', ascending: true);
      if (!mounted) return;
      final me = context.l.dlyMe;
      setState(() {
        _people = [
          for (final p in profs as List)
            (
              id: p['id'] as String,
              name: (p['full_name'] as String?)?.trim().isNotEmpty == true
                  ? (p['full_name'] as String).trim().split(' ').first
                  : me,
            ),
          for (final g in guests as List)
            (id: g['id'] as String, name: g['name'] as String),
        ];
        _recipes = [
          for (final r in recs as List)
            (
              id: r['id'] as String,
              title: r['title'] as String? ?? '',
              kcal: r['calories_per_serving'] == null
                  ? null
                  : (r['calories_per_serving'] as num).toDouble() *
                        ((r['servings'] as num?)?.toDouble() ?? 1),
            ),
        ];
        if (widget.item == null && _takers.isEmpty && uid != null) {
          _takers = {uid};
        }
      });
      _suggestKcal();
    } catch (_) {}
  }

  _RecipeRef? get _recipe =>
      _recipes.where((r) => r.id == _recipeId).firstOrNull;

  /// Calorías de una toma sacadas de la receta entera (una tanda).
  double? get _recipeKcal {
    final r = _recipe;
    final batch = _parse(_batch.text);
    final portion = _parse(_portion.text);
    if (r?.kcal == null || batch == null || portion == null || batch <= 0) {
      return null;
    }
    final p = convertMeasure(portion, _portionUnit, _unit);
    if (p == null) return null;
    return (r!.kcal! * p / batch).roundToDouble();
  }

  void _suggestKcal() {
    final k = _recipeKcal;
    if (k != null && _kcal.text.trim().isEmpty) _kcal.text = _num(k);
  }

  Future<void> _pickRecipe() async {
    final picked = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppColors.cream,
      builder: (ctx) => _RecipePicker(recipes: _recipes),
    );
    if (picked == null || !mounted) return;
    setState(() {
      _recipeId = picked.isEmpty ? null : picked;
      final r = _recipe;
      if (r != null && _name.text.trim().isEmpty) _name.text = r.title;
      _kcal.clear();
    });
    _suggestKcal();
  }

  Future<void> _save() async {
    final l = context.l;
    final name = _name.text.trim();
    if (name.isEmpty) return;
    setState(() => _saving = true);
    // Se guarda en la unidad pequeña (ml, g, ud) para sumar y restar.
    final batch = _parse(_batch.text);
    final item = DailyItem(
      id: widget.item?.id,
      homeId: widget.homeId,
      name: name,
      recipeId: _homemade ? _recipeId : null,
      everyDays: _homemade ? _every : null,
      batchQty: _homemade && batch != null
          ? convertMeasure(batch, _unit, _portionUnit)
          : null,
      unit: _portionUnit,
      portionQty: _parse(_portion.text),
      takers: _takers.toList(),
      mealType: _mealType,
      portionKcal: _parse(_kcal.text),
      logToDiary: _diary,
      active: _active,
      createdAt: widget.item?.createdAt,
    );
    try {
      await _svc.save(item);
      HapticFeedback.mediumImpact();
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      if (!mounted) return;
      setState(() => _saving = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(friendlyError(e, l.couldNotSave)),
          backgroundColor: AppColors.expired,
        ),
      );
    }
  }

  Future<void> _delete() async {
    final l = context.l;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.dlyDeleteQ(widget.item!.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.delete),
          ),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await _svc.remove(widget.item!.id!);
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(friendlyError(e, l.couldNotDelete))),
      );
    }
  }

  @override
  void dispose() {
    _name.dispose();
    _batch.dispose();
    _portion.dispose();
    _kcal.dispose();
    super.dispose();
  }

  Widget _label(String t) => Padding(
    padding: const EdgeInsets.only(top: AppSpacing.xl, bottom: AppSpacing.sm),
    child: Text(
      t,
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w700,
        color: AppColors.ink,
      ),
    ),
  );

  Widget _qtyField(TextEditingController c, String unit) => SizedBox(
    width: 130,
    child: TextField(
      controller: c,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      onChanged: (_) => setState(() {}),
      decoration: InputDecoration(suffixText: dailyUnitLabel(unit)),
    ),
  );

  Widget _unitChips(List<String> units) => Wrap(
    spacing: 6,
    children: [
      for (final u in units)
        ChoiceChip(
          label: Text(dailyUnitLabel(u)),
          selected: _unit == u,
          onSelected: (_) => setState(() => _unit = u),
        ),
    ],
  );

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final editing = widget.item != null;
    final uid = _client.auth.currentUser?.id;
    final iTake = uid != null && _takers.contains(uid);
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: Text(editing ? widget.item!.name : l.dlyNew),
        actions: [
          if (editing)
            IconButton(
              tooltip: l.delete,
              icon: const Icon(Icons.delete_outline_rounded),
              onPressed: _delete,
            ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xl,
          0,
          AppSpacing.xl,
          AppSpacing.xxxl * 2,
        ),
        children: [
          _label(l.dlyName),
          TextField(
            controller: _name,
            textCapitalization: TextCapitalization.sentences,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(hintText: l.dlyNameHint),
          ),
          const SizedBox(height: AppSpacing.lg),
          SegmentedPill(
            labels: [l.dlyMade, l.dlyBought],
            selected: _homemade ? 0 : 1,
            onChanged: (i) => setState(() {
              _homemade = i == 0;
              _unit = _homemade
                  ? (_unit == 'ml' ? 'l' : (_unit == 'g' ? 'kg' : _unit))
                  : _portionUnit;
            }),
          ),
          if (_homemade) ...[
            _label(l.dlyRecipe),
            Material(
              color: AppColors.card,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
                side: BorderSide(color: AppColors.cardEdge),
              ),
              clipBehavior: Clip.antiAlias,
              child: ListTile(
                leading: Icon(
                  Icons.menu_book_rounded,
                  color: AppColors.terracotta,
                ),
                title: Text(_recipe?.title ?? l.dlyRecipeNone),
                subtitle: Text(l.dlyRecipeHint),
                trailing: const Icon(Icons.chevron_right_rounded),
                onTap: _pickRecipe,
              ),
            ),
            _label(l.dlyEvery),
            Row(
              children: [
                IconButton.filledTonal(
                  tooltip: l.dlyLess,
                  onPressed: _every > 1 ? () => setState(() => _every--) : null,
                  icon: const Icon(Icons.remove_rounded),
                ),
                Expanded(
                  child: Text(
                    l.dlyEveryDays(_every),
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                      color: AppColors.ink,
                    ),
                  ),
                ),
                IconButton.filledTonal(
                  tooltip: l.dlyMore,
                  onPressed: _every < 60
                      ? () => setState(() => _every++)
                      : null,
                  icon: const Icon(Icons.add_rounded),
                ),
              ],
            ),
            _label(l.dlyBatch),
            Row(
              children: [
                _qtyField(_batch, _unit),
                const SizedBox(width: AppSpacing.md),
                Expanded(child: _unitChips(const ['l', 'kg', 'ud'])),
              ],
            ),
          ] else ...[
            _label(l.dlyUnit),
            _unitChips(const ['ml', 'g', 'ud']),
          ],
          _label(l.dlyPortion),
          _qtyField(_portion, _portionUnit),
          _label(l.dlyWho),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final p in _people)
                FilterChip(
                  label: Text(p.name),
                  selected: _takers.contains(p.id),
                  onSelected: (on) => setState(() {
                    on ? _takers.add(p.id) : _takers.remove(p.id);
                  }),
                ),
            ],
          ),
          _label(l.dlyMeal),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final t in const ['breakfast', 'lunch', 'snack', 'dinner'])
                ChoiceChip(
                  label: Text(mealStyle(t).label),
                  selected: _mealType == t,
                  onSelected: (_) => setState(() => _mealType = t),
                ),
            ],
          ),
          if (iTake) ...[
            const SizedBox(height: AppSpacing.lg),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: _diary,
              onChanged: (v) => setState(() => _diary = v),
              title: Text(l.dlyDiary),
              subtitle: Text(l.dlyDiarySub),
            ),
            if (_diary)
              Row(
                children: [
                  SizedBox(
                    width: 130,
                    child: TextField(
                      controller: _kcal,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: InputDecoration(
                        suffixText: 'kcal',
                        labelText: l.dlyKcal,
                      ),
                    ),
                  ),
                ],
              ),
          ],
          if (editing)
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              value: _active,
              onChanged: (v) => setState(() => _active = v),
              title: Text(l.dlyActive),
              subtitle: Text(l.dlyActiveSub),
            ),
          const SizedBox(height: AppSpacing.xl),
          FilledButton(
            onPressed: _saving || _name.text.trim().isEmpty ? null : _save,
            child: Text(l.save),
          ),
        ],
      ),
    );
  }
}

class _RecipePicker extends StatefulWidget {
  const _RecipePicker({required this.recipes});

  final List<_RecipeRef> recipes;

  @override
  State<_RecipePicker> createState() => _RecipePickerState();
}

class _RecipePickerState extends State<_RecipePicker> {
  String _q = '';

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final q = _q.trim().toLowerCase();
    final shown = [
      for (final r in widget.recipes)
        if (q.isEmpty || r.title.toLowerCase().contains(q)) r,
    ];
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.viewInsetsOf(context).bottom,
        ),
        child: SizedBox(
          height: MediaQuery.sizeOf(context).height * 0.7,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: TextField(
                  onChanged: (v) => setState(() => _q = v),
                  decoration: InputDecoration(
                    prefixIcon: const Icon(Icons.search_rounded),
                    hintText: l.dlySearchRecipe,
                  ),
                ),
              ),
              ListTile(
                leading: const Icon(Icons.block_rounded),
                title: Text(l.dlyRecipeNone),
                onTap: () => Navigator.pop(context, ''),
              ),
              Expanded(
                child: ListView(
                  children: [
                    for (final r in shown)
                      ListTile(
                        title: Text(r.title),
                        onTap: () => Navigator.pop(context, r.id),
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
