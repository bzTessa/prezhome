import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../l10n/l10n.dart';
import '../../models/home_person.dart';
import '../../models/inventory_item.dart';
import '../../models/kid_school.dart';
import '../../services/home_people.dart';
import '../../services/kid_plan_sync.dart';
import '../../services/offline_provider.dart';
import '../../services/school_sandwiches.dart';
import '../../theme/app_motion.dart';
import '../../theme/app_theme.dart';

/// La semana de cole de un peque en «Peques»: comedor, vacaciones,
/// almuerzo (con los bocadillos del congelador) y extraescolares. Cada
/// cambio se guarda al momento.
class KidSchoolSection extends StatefulWidget {
  const KidSchoolSection({
    super.key,
    required this.homeId,
    required this.kid,
    this.client,
    this.initial,
    this.initialItems,
  });

  final String homeId;
  final HomePerson kid;
  final SupabaseClient? client;

  /// Para tests y vistas previas: datos ya cargados (no se lee nada).
  @visibleForTesting
  final KidSchool? initial;
  @visibleForTesting
  final List<InventoryItem>? initialItems;

  @override
  State<KidSchoolSection> createState() => _KidSchoolSectionState();
}

class _KidSchoolSectionState extends State<KidSchoolSection> {
  KidSchool _school = const KidSchool();
  List<InventoryItem> _items = const [];
  bool _loaded = false;

  SupabaseClient get _client => widget.client ?? Supabase.instance.client;

  @override
  void initState() {
    super.initState();
    if (widget.initial case final s?) {
      _school = s;
      _items = widget.initialItems ?? const [];
      _loaded = true;
    } else {
      _load();
    }
  }

  Future<void> _load() async {
    final id = widget.kid.id;
    if (id == null) return;
    final schools = await HomePeople(_client).schools(widget.homeId);
    final items = await _readItems();
    if (!mounted || widget.kid.id != id) return;
    setState(() {
      _school = schools[id] ?? const KidSchool();
      _items = items;
      _loaded = true;
    });
  }

  Future<List<InventoryItem>> _readItems() async {
    try {
      return [
        for (final row in await OfflineProvider.instance.inventory.readCached())
          InventoryItem.fromMap(row),
      ];
    } catch (_) {
      return const [];
    }
  }

  Future<void> _save(KidSchool next) async {
    final id = widget.kid.id;
    if (id == null) return;
    final before = _school;
    setState(() => _school = next);
    try {
      await HomePeople(_client).setSchool(id, next);
      // El plan ya hecho cuenta o deja de contar su comida esos días.
      if (!_sameSet(before.canteenDays, next.canteenDays) ||
          before.holidaysUntil != next.holidaysUntil) {
        unawaited(
          KidPlanSync(_client).lunchServings(
            homeId: widget.homeId,
            kidId: id,
            before: before,
            after: next,
          ),
        );
      }
    } catch (_) {
      if (!mounted) return;
      setState(() => _school = before);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l.couldNotSave)));
    }
  }

  static bool _sameSet(Set<int> a, Set<int> b) =>
      a.length == b.length && a.containsAll(b);

  bool get _big => widget.kid.groupOn(DateTime.now()) == AgeGroup.child;

  @override
  Widget build(BuildContext context) {
    if (!_loaded) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _schoolCard(),
        if (_big) ...[const SizedBox(height: AppSpacing.lg), _snackCard()],
        const SizedBox(height: AppSpacing.lg),
        _activitiesCard(),
      ],
    );
  }

  // ---------------------------------------------------------------------
  // El cole: comedor y vacaciones
  // ---------------------------------------------------------------------

  Widget _schoolCard() {
    final l = context.l;
    final s = _school;
    final today = DateTime.now();
    final holiday = s.onHoliday(today) ? s.holidaysUntil : null;
    return KidPaper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          KidCardTitle(
            image: 'assets/images/cat_comida.png',
            title: l.kidSchoolTitle,
          ),
          const SizedBox(height: 12),
          Text(l.kidCanteen, style: AppTextStyles.titleSmall),
          const SizedBox(height: 8),
          WeekdayPills(
            selected: s.canteenDays,
            onChanged: (d) => _save(s.copyWith(canteenDays: d)),
          ),
          const SizedBox(height: 6),
          Text(
            l.kidCanteenHint,
            style: TextStyle(fontSize: 13, color: AppColors.inkMuted),
          ),
          const SizedBox(height: 10),
          if (holiday != null)
            Row(
              children: [
                Icon(Icons.beach_access_rounded, color: AppColors.gold),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    l.kidHolidaysUntil(_dateLabel(holiday)),
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
                TextButton(
                  onPressed: () => _save(s.copyWith(clearHolidays: true)),
                  child: Text(l.kidHolidaysEnd),
                ),
              ],
            )
          else
            TextButton.icon(
              style: TextButton.styleFrom(padding: EdgeInsets.zero),
              onPressed: _pickHolidays,
              icon: const Icon(Icons.beach_access_rounded, size: 20),
              label: Text(l.kidHolidaysSet),
            ),
        ],
      ),
    );
  }

  String _dateLabel(DateTime d) =>
      DateFormat.MMMMd(Localizations.localeOf(context).toString()).format(d);

  Future<void> _pickHolidays() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now.add(const Duration(days: 7)),
      firstDate: now,
      lastDate: now.add(const Duration(days: 120)),
      helpText: context.l.kidHolidaysHint,
    );
    if (picked == null) return;
    await _save(_school.copyWith(holidaysUntil: picked));
  }

  // ---------------------------------------------------------------------
  // Almuerzo y bocadillos del congelador
  // ---------------------------------------------------------------------

  Widget _snackCard() {
    final l = context.l;
    final s = _school;
    final on = s.snackDays.isNotEmpty && s.snack.isNotEmpty;
    final bread = s.snack.contains('bocadillo') || s.snack.contains('sandwich');
    return KidPaper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: KidCardTitle(
                  image: 'assets/images/pas_panaderia.png',
                  title: l.kidSnackTitle,
                ),
              ),
              Semantics(
                label: l.kidSnackOn,
                child: Switch(
                  value: on,
                  onChanged: (v) => _save(
                    v
                        ? s.copyWith(
                            snackDays: s.snackDays.isEmpty
                                ? KidSchool.schoolDays
                                : null,
                            snack: s.snack.isEmpty
                                ? const {'bocadillo', 'fruta'}
                                : null,
                            fillings: s.fillings.isEmpty
                                ? const ['york', 'queso']
                                : null,
                          )
                        : s.copyWith(snackDays: const {}),
                  ),
                ),
              ),
            ],
          ),
          if (on) ...[
            const SizedBox(height: 10),
            Text(l.kidSnackDays, style: AppTextStyles.titleSmall),
            const SizedBox(height: 8),
            WeekdayPills(
              selected: s.snackDays,
              onChanged: (d) => _save(s.copyWith(snackDays: d)),
            ),
            const SizedBox(height: 14),
            Text(l.kidSnackWhat, style: AppTextStyles.titleSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final item in kSnackItems)
                  KidChip(
                    label: l.kidSnackItem(item),
                    selected: s.snack.contains(item),
                    onTap: () {
                      final next = {...s.snack};
                      if (!next.remove(item)) {
                        next.add(item);
                        // Bocadillo o sándwich, uno de los dos.
                        if (item == 'bocadillo') next.remove('sandwich');
                        if (item == 'sandwich') next.remove('bocadillo');
                      }
                      if (next.isEmpty) return;
                      _save(s.copyWith(snack: next));
                    },
                  ),
              ],
            ),
            if (bread) ...[
              const SizedBox(height: 14),
              Text(l.kidSnackFillings, style: AppTextStyles.titleSmall),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final f in kSnackFillings)
                    KidChip(
                      label: l.kidFilling(f),
                      selected: s.fillings.contains(f),
                      onTap: () {
                        final next = [...s.fillings];
                        if (!next.remove(f)) next.add(f);
                        _save(s.copyWith(fillings: next));
                      },
                    ),
                ],
              ),
            ],
            const SizedBox(height: 8),
            Text(
              l.kidSnackHint,
              style: TextStyle(fontSize: 13, color: AppColors.inkMuted),
            ),
            if (bread) ...[const SizedBox(height: 14), _frozenBox()],
          ],
        ],
      ),
    );
  }

  /// Cuántos bocadillos quedan en el congelador.
  Widget _frozenBox() {
    final l = context.l;
    final n = SchoolSandwiches.count(_items);
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
      decoration: BoxDecoration(
        color: AppColors.frostBg,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              SizedBox.square(
                dimension: 44,
                child: ExcludeSemantics(
                  child: Image.asset(
                    'assets/images/cat_congelador.png',
                    cacheWidth: 132,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.kidFrozenTitle,
                      style: TextStyle(fontSize: 13, color: AppColors.inkMuted),
                    ),
                    Text(
                      l.kidFrozenCount(n),
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          TextButton.icon(
            style: TextButton.styleFrom(padding: EdgeInsets.zero),
            onPressed: _addFrozen,
            icon: const Icon(Icons.add_rounded, size: 20),
            label: Text(l.kidFrozenAdd),
          ),
        ],
      ),
    );
  }

  Future<void> _addFrozen() async {
    final res = await showModalBottomSheet<(int, String)>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: AppColors.cream,
      builder: (_) => _FrozenSheet(
        fillings: _school.fillings.isEmpty ? kSnackFillings : _school.fillings,
      ),
    );
    if (res == null || !mounted) return;
    final (n, filling) = res;
    final messenger = ScaffoldMessenger.of(context);
    final l = context.l;
    try {
      await SchoolSandwiches.add(
        homeId: widget.homeId,
        name: l.kidSandwichItem(filling),
        n: n,
        existing: _items,
      );
      unawaited(HapticFeedback.lightImpact());
      final items = await _readItems();
      if (!mounted) return;
      setState(() => _items = items);
      messenger.showSnackBar(SnackBar(content: Text(l.kidFrozenSaved(n))));
    } catch (_) {
      messenger.showSnackBar(SnackBar(content: Text(l.couldNotSave)));
    }
  }

  // ---------------------------------------------------------------------
  // Extraescolares
  // ---------------------------------------------------------------------

  Widget _activitiesCard() {
    final l = context.l;
    final list = _school.activities;
    return KidPaper(
      padding: const EdgeInsets.fromLTRB(18, 16, 10, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          KidCardTitle(
            image: 'assets/images/hoy_tarde.png',
            title: l.kidActivitiesTitle,
          ),
          if (list.isEmpty) ...[
            const SizedBox(height: 6),
            Text(
              l.kidActivitiesEmpty,
              style: TextStyle(fontSize: 13, color: AppColors.inkMuted),
            ),
          ],
          for (final (i, a) in list.indexed)
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(
                a.name,
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
              subtitle: Text(
                [
                  activityDaysLabel(context, a.days),
                  ?a.time,
                  if (a.bring != null) l.kidActivityBringLine(a.bring!),
                ].join(' · '),
              ),
              onTap: () => _editActivity(i),
              trailing: IconButton(
                tooltip: l.delete,
                icon: Icon(Icons.close_rounded, color: AppColors.inkMuted),
                onPressed: () => _deleteActivity(i),
              ),
            ),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton.icon(
              onPressed: () => _editActivity(null),
              icon: const Icon(Icons.add_rounded),
              label: Text(l.kidActivityAdd),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _editActivity(int? index) async {
    final list = [..._school.activities];
    final res = await showModalBottomSheet<KidActivity>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: AppColors.cream,
      builder: (_) =>
          _ActivitySheet(initial: index == null ? null : list[index]),
    );
    if (res == null) return;
    if (index == null) {
      list.add(res);
    } else {
      list[index] = res;
    }
    await _save(_school.copyWith(activities: list));
  }

  Future<void> _deleteActivity(int index) async {
    final a = _school.activities[index];
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(ctx.l.kidActivityDelete(a.name)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(ctx.l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(ctx.l.delete),
          ),
        ],
      ),
    );
    if (ok != true) return;
    await _save(
      _school.copyWith(activities: [..._school.activities]..removeAt(index)),
    );
  }
}

/// «Bocadillo de queso, fruta».
String kidSnackLabel(AppLocalizations l, KidSchool s, DateTime day) {
  final f = s.fillingOn(day);
  final parts = [
    for (final item in kSnackItems)
      if (s.snack.contains(item))
        (item == 'bocadillo' || item == 'sandwich') && f != null
            ? l.kidSnackWith(l.kidSnackItem(item), l.kidFilling(f))
            : l.kidSnackItem(item),
  ];
  final text = parts.join(', ').toLowerCase();
  return text.isEmpty ? text : text[0].toUpperCase() + text.substring(1);
}

/// «lun, mié».
String activityDaysLabel(BuildContext context, Set<int> days) {
  final sorted = days.toList()..sort();
  return sorted.map((d) => context.l.weekdayShortName('$d')).join(', ');
}

/// Hoja para apuntar bocadillos congelados: cuántos y de qué.
class _FrozenSheet extends StatefulWidget {
  const _FrozenSheet({required this.fillings});

  final List<String> fillings;

  @override
  State<_FrozenSheet> createState() => _FrozenSheetState();
}

class _FrozenSheetState extends State<_FrozenSheet> {
  int _n = 10;
  late String _filling = widget.fillings.first;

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
            Text(l.kidFrozenAdd, style: AppTextStyles.sheetTitle),
            const SizedBox(height: 6),
            Text(
              l.kidFrozenHow,
              style: TextStyle(fontSize: 13.5, color: AppColors.inkMuted),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: Text(l.kidHowMany, style: AppTextStyles.titleSmall),
                ),
                IconButton.outlined(
                  tooltip: '−',
                  onPressed: _n > 1 ? () => setState(() => _n--) : null,
                  icon: const Icon(Icons.remove_rounded),
                ),
                SizedBox(
                  width: 48,
                  child: Text(
                    '$_n',
                    textAlign: TextAlign.center,
                    style: AppTextStyles.headline,
                  ),
                ),
                IconButton.outlined(
                  tooltip: '+',
                  onPressed: _n < 40 ? () => setState(() => _n++) : null,
                  icon: const Icon(Icons.add_rounded),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final f in widget.fillings)
                  KidChip(
                    label: l.kidFilling(f),
                    selected: f == _filling,
                    onTap: () => setState(() => _filling = f),
                  ),
              ],
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => Navigator.pop(context, (_n, _filling)),
                child: Text(l.kidFrozenSave),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Hoja para crear o cambiar una extraescolar.
class _ActivitySheet extends StatefulWidget {
  const _ActivitySheet({this.initial});

  final KidActivity? initial;

  @override
  State<_ActivitySheet> createState() => _ActivitySheetState();
}

class _ActivitySheetState extends State<_ActivitySheet> {
  late final _name = TextEditingController(text: widget.initial?.name);
  late final _bring = TextEditingController(text: widget.initial?.bring);
  late Set<int> _days = {...?widget.initial?.days};
  late String? _time = widget.initial?.time;

  static const _suggest = [
    'natacion',
    'futbol',
    'ingles',
    'musica',
    'baile',
    'judo',
  ];

  @override
  void dispose() {
    _name.dispose();
    _bring.dispose();
    super.dispose();
  }

  bool get _valid => _name.text.trim().isNotEmpty && _days.isNotEmpty;

  Future<void> _pickTime() async {
    final m = KidActivity(name: '', time: _time).minutes ?? 17 * 60;
    final t = await showTimePicker(
      context: context,
      initialTime: TimeOfDay(hour: m ~/ 60, minute: m % 60),
    );
    if (t == null) return;
    setState(
      () => _time =
          '${t.hour.toString().padLeft(2, '0')}:'
          '${t.minute.toString().padLeft(2, '0')}',
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.initial?.name ?? l.kidActivityAdd,
                style: AppTextStyles.sheetTitle,
              ),
              const SizedBox(height: 14),
              TextField(
                controller: _name,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(labelText: l.kidActivityName),
                onChanged: (_) => setState(() {}),
              ),
              if (widget.initial == null) ...[
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final s in _suggest)
                      KidChip(
                        label: l.kidActivitySuggest(s),
                        selected: _name.text == l.kidActivitySuggest(s),
                        onTap: () => setState(
                          () => _name.text = l.kidActivitySuggest(s),
                        ),
                      ),
                  ],
                ),
              ],
              const SizedBox(height: 16),
              Text(l.kidActivityDays, style: AppTextStyles.titleSmall),
              const SizedBox(height: 8),
              WeekdayPills(
                selected: _days,
                onChanged: (d) => setState(() => _days = d),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      l.kidActivityTime,
                      style: AppTextStyles.titleSmall,
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: _pickTime,
                    icon: const Icon(Icons.schedule_rounded, size: 18),
                    label: Text(_time ?? l.kidActivityNoTime),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextField(
                controller: _bring,
                textCapitalization: TextCapitalization.sentences,
                decoration: InputDecoration(labelText: l.kidActivityBring),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: _valid
                      ? () => Navigator.pop(
                          context,
                          KidActivity(
                            name: _name.text.trim(),
                            days: _days,
                            time: _time,
                            bring: _bring.text.trim().isEmpty
                                ? null
                                : _bring.text.trim(),
                          ),
                        )
                      : null,
                  child: Text(l.save),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Siete pastillas L M X J V S D; las marcadas, en salvia.
class WeekdayPills extends StatelessWidget {
  const WeekdayPills({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  final Set<int> selected;
  final ValueChanged<Set<int>> onChanged;

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toString();
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [for (var d = 1; d <= 7; d++) _pill(locale, d)],
    );
  }

  Widget _pill(String locale, int d) {
    final on = selected.contains(d);
    // 2024-01-01 fue lunes.
    final day = DateTime(2024, 1, d);
    return Semantics(
      label: DateFormat.EEEE(locale).format(day),
      selected: on,
      button: true,
      excludeSemantics: true,
      child: InkResponse(
        onTap: () {
          HapticFeedback.selectionClick();
          onChanged(on ? ({...selected}..remove(d)) : {...selected, d});
        },
        radius: 24,
        child: AnimatedContainer(
          duration: AppMotion.fast,
          width: 40,
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: on ? AppColors.sage : AppColors.cream,
            border: Border.all(color: on ? AppColors.sage : AppColors.cardEdge),
          ),
          child: Text(
            DateFormat.EEEEE(locale).format(day).toUpperCase(),
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: on ? AppColors.card : AppColors.ink,
            ),
          ),
        ),
      ),
    );
  }
}

/// Pastilla tocable: crema con borde; marcada, en salvia con su tic.
class KidChip extends StatelessWidget {
  const KidChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    selected: selected,
    child: Material(
      color: selected ? AppColors.sageBg : AppColors.cream,
      shape: StadiumBorder(
        side: BorderSide(color: selected ? AppColors.sage : AppColors.cardEdge),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (selected) ...[
                Icon(Icons.check_rounded, size: 16, color: AppColors.sage),
                const SizedBox(width: 4),
              ],
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: selected ? AppColors.sage : AppColors.ink,
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}

class KidCardTitle extends StatelessWidget {
  const KidCardTitle({super.key, required this.image, required this.title});

  final String image;
  final String title;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      SizedBox.square(
        dimension: 48,
        child: ExcludeSemantics(
          child: Image.asset(image, fit: BoxFit.contain, cacheWidth: 144),
        ),
      ),
      const SizedBox(width: 10),
      Expanded(child: Text(title, style: AppTextStyles.sheetTitle)),
    ],
  );
}

class KidPaper extends StatelessWidget {
  const KidPaper({
    super.key,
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
