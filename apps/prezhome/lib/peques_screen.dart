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
              children: [
                for (var i = 0; i < widget.kids.length; i++)
                  _FoodChip(
                    label: widget.kids[i].name,
                    tried: i == _index,
                    check: false,
                    onTap: () => _pick(i),
                  ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
          ],
          _header(kid, today),
          const SizedBox(height: AppSpacing.lg),
          // Desde que va a la guarde: comedor, almuerzo y extraescolares.
          if ((kid.monthsOn(today) ?? 12) >= 12) ...[
            KidSchoolSection(
              key: ValueKey('school-${kid.id}'),
              homeId: widget.homeId,
              kid: kid,
              client: widget.client,
              initial: widget.previewSchool,
              initialItems: widget.previewItems,
            ),
            const SizedBox(height: AppSpacing.lg),
          ],
          if (rules.isNotEmpty) ...[
            _AgeCard(rules: rules),
            const SizedBox(height: AppSpacing.lg),
          ],
          if (PequesGuide.showsFoods(kid, today)) ...[
            _foods(),
            const SizedBox(height: AppSpacing.lg),
          ],
          if (PequesGuide.showsBabyItems(kid, today)) _babyItems(),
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
                style: TextStyle(fontSize: 14, color: AppColors.inkMuted),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _foods() {
    final l = context.l;
    final count = PequesGuide.triedCount(_tried);
    return _Paper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const _Drawing('assets/images/peq_alimentos.png'),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l.pqFoodsTitle, style: AppTextStyles.sheetTitle),
                    Text(
                      l.pqTriedCount(count, pequesFoods.length),
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.sage,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            l.pqFoodsHint,
            style: TextStyle(fontSize: 13, color: AppColors.inkMuted),
          ),
          for (final g in FoodGroup.values) ...[
            const SizedBox(height: 14),
            Text(l.pqFoodGroup(g.name), style: AppTextStyles.titleSmall),
            if (g == FoodGroup.allergen) ...[
              const SizedBox(height: 2),
              Text(
                l.pqAllergenHint,
                style: TextStyle(fontSize: 12.5, color: AppColors.inkMuted),
              ),
            ],
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final f in pequesFoods.entries)
                  if (f.value == g)
                    _FoodChip(
                      label: l.pqFood(f.key),
                      tried: _tried.containsKey(f.key),
                      onTap: () => _toggle(f.key),
                    ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _babyItems() {
    final l = context.l;
    return _Paper(
      padding: const EdgeInsets.fromLTRB(18, 16, 8, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const _Drawing('assets/images/peq_bebe_cosas.png'),
              const SizedBox(width: 10),
              Expanded(
                child: Text(l.pqBabyTitle, style: AppTextStyles.sheetTitle),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: Text(
              l.pqBabyHint,
              style: TextStyle(fontSize: 13, color: AppColors.inkMuted),
            ),
          ),
          const SizedBox(height: 4),
          for (final item in pequesBabyItems)
            Row(
              children: [
                Expanded(
                  child: Text(
                    l.pqBabyItem(item),
                    style: TextStyle(fontSize: 15, color: AppColors.ink),
                  ),
                ),
                _added.contains(item)
                    ? Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 14,
                        ),
                        child: Text(
                          l.pqInList,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppColors.sage,
                          ),
                        ),
                      )
                    : TextButton.icon(
                        onPressed: () => _addToList(item),
                        icon: const Icon(Icons.add_rounded, size: 18),
                        label: Text(l.pqAddToList),
                      ),
              ],
            ),
        ],
      ),
    );
  }
}

/// Pastilla tocable: crema con borde; marcada, en salvia con su tic.
class _FoodChip extends StatelessWidget {
  const _FoodChip({
    required this.label,
    required this.tried,
    required this.onTap,
    this.check = true,
  });

  final String label;
  final bool tried;
  final bool check;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    selected: tried,
    child: Material(
      color: tried ? AppColors.sageBg : AppColors.cream,
      shape: StadiumBorder(
        side: BorderSide(color: tried ? AppColors.sage : AppColors.cardEdge),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (tried && check) ...[
                Icon(Icons.check_rounded, size: 16, color: AppColors.sage),
                const SizedBox(width: 4),
              ],
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: tried ? AppColors.sage : AppColors.ink,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

/// Dibujo pequeño junto al título de cada tarjeta.
class _Drawing extends StatelessWidget {
  const _Drawing(this.asset);

  final String asset;

  @override
  Widget build(BuildContext context) => SizedBox.square(
    dimension: 48,
    child: ExcludeSemantics(
      child: Image.asset(asset, fit: BoxFit.contain, cacheWidth: 144),
    ),
  );
}

class _Paper extends StatelessWidget {
  const _Paper({
    required this.child,
    this.padding = const EdgeInsets.fromLTRB(18, 16, 18, 18),
  });

  final Widget child;
  final EdgeInsets padding;

  @override
  Widget build(BuildContext context) => Container(
    padding: padding,
    decoration: BoxDecoration(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(22),
      border: Border.all(color: AppColors.cardEdge),
    ),
    child: child,
  );
}

/// «Ojo a su edad»: lo que conviene evitar ahora y la nota de su pediatra.
class _AgeCard extends StatelessWidget {
  const _AgeCard({required this.rules});

  final List<PequesRule> rules;

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return _Paper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const _Drawing('assets/images/peq_ojo.png'),
              const SizedBox(width: 10),
              Expanded(
                child: Text(l.pqAgeTitle, style: AppTextStyles.sheetTitle),
              ),
            ],
          ),
          const SizedBox(height: 8),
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
                        fontSize: 14.5,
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
              fontSize: 12.5,
              height: 1.35,
              color: AppColors.inkMuted,
            ),
          ),
        ],
      ),
    );
  }
}
