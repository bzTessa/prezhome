import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'l10n/l10n.dart';
import 'models/home_person.dart';
import 'models/inventory_item.dart';
import 'models/kid_school.dart';
import 'models/peques_guide.dart';
import 'models/shopping_list_item.dart';
import 'onboarding/members_editor.dart';
import 'services/home_people.dart';
import 'theme/app_theme.dart';
import 'utils/shopping_categories.dart';
import 'widgets/freezer_parts.dart';
import 'widgets/kids/kid_school_section.dart';

/// Espacio «Peques»: solo existe si en casa hay bebés o niños. Una ficha por
/// peque con lo que hay que vigilar a su edad, los alimentos que ya ha
/// probado y lo que se repone del bebé. Guía general, nunca consejo médico.
class PequesScreen extends StatefulWidget {
  const PequesScreen({
    super.key,
    required this.homeId,
    required this.kids,
    this.initial = 0,
    this.client,
    this.previewSchool,
    this.previewItems,
  });

  /// Para tests y vistas previas: la semana de cole ya cargada.
  @visibleForTesting
  final KidSchool? previewSchool;
  @visibleForTesting
  final List<InventoryItem>? previewItems;

  final String homeId;
  final List<HomePerson> kids;
  final int initial;

  /// Para tests; si no, el de la app.
  final SupabaseClient? client;

  @override
  State<PequesScreen> createState() => _PequesScreenState();
}

class _PequesScreenState extends State<PequesScreen> {
  late int _index = widget.initial.clamp(0, widget.kids.length - 1);
  Map<String, String> _tried = {};
  final Set<String> _added = {};

  SupabaseClient get _client => widget.client ?? Supabase.instance.client;
  HomePerson get _kid => widget.kids[_index];

  @override
  void initState() {
    super.initState();
    _loadTried();
  }

  Future<void> _loadTried() async {
    final id = _kid.id;
    if (id == null) return;
    try {
      final t = await HomePeople(_client).triedFoods(id);
      if (mounted && _kid.id == id) setState(() => _tried = t);
    } catch (_) {
      // Sin red, la lista sale sin marcar.
    }
  }

  void _pick(int i) {
    if (i == _index) return;
    setState(() {
      _index = i;
      _tried = {};
    });
    _loadTried();
  }

  Future<void> _toggle(String food) async {
    final id = _kid.id;
    if (id == null) return;
    final before = Map<String, String>.from(_tried);
    final next = Map<String, String>.from(_tried);
    if (next.remove(food) == null) {
      final d = DateTime.now();
      next[food] =
          '${d.year}-${d.month.toString().padLeft(2, '0')}-'
          '${d.day.toString().padLeft(2, '0')}';
    }
    setState(() => _tried = next);
    try {
      await HomePeople(_client).setTriedFoods(id, next);
    } catch (_) {
      if (!mounted) return;
      setState(() => _tried = before);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l.couldNotSave)));
    }
  }

  Future<void> _addToList(String item) async {
    final name = context.l.pqBabyItem(item);
    setState(() => _added.add(item));
    try {
      await _client
          .from('shopping_list_items')
          .insert(
            ShoppingListItem(
              homeId: widget.homeId,
              name: name,
              category: defaultCategoryFor(name),
            ).toInsertMap(),
          );
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l.pqAdded(name))));
    } catch (_) {
      if (!mounted) return;
      setState(() => _added.remove(item));
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l.couldNotAdd)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final today = DateTime.now();
    final kid = _kid;
    final rules = PequesGuide.rulesFor(kid, today);
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: Text(l.pqTitle)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.lg,
          AppSpacing.sm,
          AppSpacing.lg,
          AppSpacing.xxxl,
        ),
        children: [
          if (widget.kids.length > 1) ...[
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (var i = 0; i < widget.kids.length; i++)
                  KidChip(
                    label: widget.kids[i].name,
                    selected: i == _index,
                    onTap: () => _pick(i),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
          ],
          _header(kid, today),
          const SizedBox(height: AppSpacing.lg),
          // Desde que va a la guarde: comedor, almuerzo y extraescolares.
          if ((kid.monthsOn(today) ?? 12) >= 12)
            KidSchoolSection(
              key: ValueKey('school-${kid.id}'),
              homeId: widget.homeId,
              kid: kid,
              client: widget.client,
              initial: widget.previewSchool,
              initialItems: widget.previewItems,
            ),
          if (rules.isNotEmpty) ...[
            FreezerSectionTitle(
              l.pqAgeTitle,
              image: 'assets/images/peq_ojo.png',
            ),
            _AgeCard(rules: rules),
          ],
          if (PequesGuide.showsFoods(kid, today)) ..._foods(),
          if (PequesGuide.showsBabyItems(kid, today)) ..._babyItems(kid, today),
        ],
      ),
    );
  }

  Widget _header(HomePerson kid, DateTime today) {
    final name = kid.name.trim();
    return Row(
      children: [
        SizedBox.square(
          dimension: 76,
          child: ExcludeSemantics(
            child: Image.asset(
              kid.groupOn(today) == AgeGroup.baby
                  ? 'assets/images/peq_bebe.png'
                  : 'assets/images/peq_nino.png',
              fit: BoxFit.contain,
              cacheWidth: 228,
            ),
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(name, style: AppTextStyles.headline),
              const SizedBox(height: 2),
              Text(
                personAgeLabel(context, kid, today),
                style: TextStyle(fontSize: 15, color: AppColors.inkMuted),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Alimentos nuevos: una fila por grupo con lo probado; los chips, en
  /// una hoja.
  List<Widget> _foods() {
    final l = context.l;
    final count = PequesGuide.triedCount(_tried);
    return [
      FreezerSectionTitle(
        l.pqFoodsTitle,
        hint: l.pqFoodsCount(count, pequesFoods.length),
        image: 'assets/images/peq_alimentos.png',
      ),
      FreezerCard(
        children: [for (final g in FoodGroup.values) _foodGroupRow(g)],
      ),
    ];
  }

  Widget _foodGroupRow(FoodGroup g) {
    final l = context.l;
    final foods = [
      for (final f in pequesFoods.entries)
        if (f.value == g) f.key,
    ];
    final tried = [
      for (final f in foods)
        if (_tried.containsKey(f)) l.pqFood(f),
    ];
    final all = tried.length == foods.length;
    return FreezerRow(
      name: l.pqFoodGroup(g.name),
      subtitle: tried.isEmpty
          ? l.pqFoodsNone
          : all
          ? l.pqFoodsDone
          : tried.join(', '),
      leading: Container(
        width: 46,
        height: 46,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: all ? AppColors.sageBg : AppColors.iconTile,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Text(
          '${tried.length}/${foods.length}',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w700,
            color: all ? AppColors.sage : AppColors.woodDark,
          ),
        ),
      ),
      trailing: Icon(Icons.chevron_right_rounded, color: AppColors.inkMuted),
      onTap: () => _openGroup(g, foods),
    );
  }

  Future<void> _openGroup(FoodGroup g, List<String> foods) =>
      showModalBottomSheet<void>(
        context: context,
        isScrollControlled: true,
        showDragHandle: true,
        backgroundColor: AppColors.cream,
        builder: (_) => _FoodSheet(
          group: g,
          foods: foods,
          tried: {..._tried.keys},
          onToggle: _toggle,
        ),
      );

  /// Lo del bebé que se repone: una fila por cosa, a la lista de un toque.
  List<Widget> _babyItems(HomePerson kid, DateTime today) {
    final l = context.l;
    // La leche de fórmula, solo el primer año.
    final items = [
      for (final i in pequesBabyItems)
        if (i != 'formula' || (kid.monthsOn(today) ?? 0) < 12) i,
    ];
    return [
      FreezerSectionTitle(
        l.pqBabyTitle,
        image: 'assets/images/peq_bebe_cosas.png',
      ),
      FreezerCard(
        children: [
          for (final item in items)
            FreezerRow(
              name: l.pqBabyItem(item),
              leading: Container(
                width: 46,
                height: 46,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.iconTile,
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Icon(_babyIcon(item), color: AppColors.woodDark),
              ),
              trailing: _added.contains(item)
                  ? Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.check_rounded,
                            size: 18,
                            color: AppColors.sage,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            l.pqInList,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                              color: AppColors.sage,
                            ),
                          ),
                        ],
                      ),
                    )
                  : TextButton.icon(
                      style: TextButton.styleFrom(
                        visualDensity: VisualDensity.compact,
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                      ),
                      onPressed: () => _addToList(item),
                      icon: const Icon(Icons.add_rounded, size: 20),
                      label: Text(l.pqAddToList),
                    ),
            ),
        ],
      ),
    ];
  }

  static IconData _babyIcon(String item) => switch (item) {
    'diapers' => Icons.child_care_rounded,
    'wipes' => Icons.layers_outlined,
    'formula' => Icons.local_drink_outlined,
    _ => Icons.healing_outlined,
  };
}

/// Hoja de un grupo de alimentos: se marca lo probado y se guarda al tocar.
class _FoodSheet extends StatefulWidget {
  const _FoodSheet({
    required this.group,
    required this.foods,
    required this.tried,
    required this.onToggle,
  });

  final FoodGroup group;
  final List<String> foods;
  final Set<String> tried;
  final Future<void> Function(String) onToggle;

  @override
  State<_FoodSheet> createState() => _FoodSheetState();
}

class _FoodSheetState extends State<_FoodSheet> {
  late final Set<String> _tried = {...widget.tried};

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l.pqFoodGroup(widget.group.name),
              style: AppTextStyles.sheetTitle,
            ),
            const SizedBox(height: 6),
            Text(
              widget.group == FoodGroup.allergen
                  ? l.pqAllergenHint
                  : l.pqFoodsHint,
              style: AppTextStyles.labelMuted,
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final f in widget.foods)
                  KidChip(
                    label: l.pqFood(f),
                    selected: _tried.contains(f),
                    icon: _tried.contains(f) ? Icons.check_rounded : null,
                    onTap: () {
                      setState(() {
                        if (!_tried.remove(f)) _tried.add(f);
                      });
                      widget.onToggle(f);
                    },
                  ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.pop(context),
                child: Text(l.ready),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// «Ojo a su edad»: lo que conviene evitar ahora y la nota de su pediatra.
class _AgeCard extends StatelessWidget {
  const _AgeCard({required this.rules});

  final List<PequesRule> rules;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return KidPaper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (final r in rules)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 7, right: 10),
                    child: Container(
                      width: 7,
                      height: 7,
                      decoration: BoxDecoration(
                        color: AppColors.terracotta,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  Expanded(
                    child: Text(
                      l.pqRule(r.name),
                      style: TextStyle(
                        fontSize: 15,
                        height: 1.35,
                        color: AppColors.ink,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 10),
          Text(
            l.pqDoctor,
            style: TextStyle(
              fontSize: 13,
              height: 1.35,
              color: AppColors.inkMuted,
            ),
          ),
        ],
      ),
    );
  }
}
