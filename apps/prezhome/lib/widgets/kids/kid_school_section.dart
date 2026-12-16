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
import '../freezer_parts.dart';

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

  // Almuerzo para el cole desde primaria (también en el instituto).
  bool get _big => switch (widget.kid.groupOn(DateTime.now())) {
    AgeGroup.child || AgeGroup.teen => true,
    _ => false,
  };

  @override
  Widget build(BuildContext context) {
    if (!_loaded) return const SizedBox.shrink();
    final l = context.l;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _weekCard(),
        if (_big) ...[
          FreezerSectionTitle(l.kidSnackShort),
          FreezerCard(children: _snackRows()),
        ],
        FreezerSectionTitle(l.kidActivitiesTitle),
        FreezerCard(
          children: [
            for (final (i, a) in _school.activities.indexed) _activityRow(i, a),
            FreezerRow(
              name: l.kidActivityAdd,
              subtitle: _school.activities.isEmpty
                  ? l.kidActivitiesEmpty
                  : null,
              leading: _tile(Icon(Icons.add_rounded, color: AppColors.ink)),
              onTap: () => _editActivity(null),
            ),
          ],
        ),
        FreezerSectionTitle(l.kidHolidaysTitle),
        FreezerCard(children: [_holidayRow()]),
      ],
    );
  }

  /// Ficha cuadrada de la izquierda de cada fila.
  Widget _tile(Widget child, {Color? color}) => Container(
    width: 46,
    height: 46,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: color ?? AppColors.iconTile,
      borderRadius: BorderRadius.circular(14),
    ),
    child: child,
  );

  Widget _drawing(String asset) => _tile(
    ExcludeSemantics(
      child: Image.asset(asset, width: 34, height: 34, cacheWidth: 102),
    ),
  );

  // ---------------------------------------------------------------------
  // Su semana: comedor o casa, y las extraescolares de cada día
  // ---------------------------------------------------------------------

  Widget _weekCard() {
    final l = context.l;
    final today = DateTime.now().weekday;
    final days = [
      for (var d = 1; d <= 7; d++)
        if (d <= 5 || _school.activities.any((a) => a.days.contains(d))) d,
    ];
    return KidPaper(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Expanded(child: Text(l.kidWeekTitle, style: AppTextStyles.title)),
              Text(l.kidWeekHint, style: AppTextStyles.labelMuted),
            ],
          ),
          if (!_school.canteenAnswered) ...[
            const SizedBox(height: 8),
            Text(l.kidCanteenAsk, style: AppTextStyles.body),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                // Las dos respuestas pesan igual: ninguna parece ya elegida.
                OutlinedButton(
                  onPressed: () => _save(
                    _school.copyWith(
                      canteenDays: KidSchool.schoolDays,
                      canteenAnswered: true,
                    ),
                  ),
                  child: Text(l.kidCanteenWeekdays),
                ),
                OutlinedButton(
                  onPressed: () =>
                      _save(_school.copyWith(canteenAnswered: true)),
                  child: Text(l.kidCanteenNever),
                ),
              ],
            ),
          ],
          const SizedBox(height: 12),
          IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (i, d) in days.indexed) ...[
                  if (i > 0) const SizedBox(width: 6),
                  Expanded(child: _dayTile(d, d == today)),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _dayTile(int d, bool today) {
    final l = context.l;
    final locale = Localizations.localeOf(context).toString();
    final s = _school;
    final weekday = d <= 5;
    final canteen = s.canteenDays.contains(d);
    final fg = today ? AppColors.cream : AppColors.ink;
    // 2024-01-01 fue lunes.
    final date = DateTime(2024, 1, d);
    final unknown = weekday && !s.canteenAnswered;
    final label = canteen
        ? l.kidSchoolTitle
        : unknown
        ? l.kidDayUnset
        : l.kidAtHome;
    return Semantics(
      button: weekday,
      selected: canteen,
      label: '${DateFormat.EEEE(locale).format(date)}: $label',
      excludeSemantics: true,
      child: Material(
        color: today ? AppColors.ink : AppColors.iconTile,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: !weekday
              ? null
              : () {
                  HapticFeedback.selectionClick();
                  _save(
                    s.copyWith(
                      canteenDays: canteen
                          ? ({...s.canteenDays}..remove(d))
                          : {...s.canteenDays, d},
                      canteenAnswered: true,
                    ),
                  );
                },
          child: Padding(
            padding: const EdgeInsets.fromLTRB(2, 10, 2, 8),
            child: Column(
              children: [
                Text(
                  DateFormat.EEEEE(locale).format(date).toUpperCase(),
                  style: AppTextStyles.label.copyWith(
                    color: fg,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6),
                AnimatedSwitcher(
                  duration: AppMotion.fast,
                  child: unknown
                      ? SizedBox(
                          key: const ValueKey('unknown'),
                          width: 34,
                          height: 34,
                          child: Icon(
                            Icons.help_outline_rounded,
                            color: fg.withValues(alpha: 0.6),
                          ),
                        )
                      : Image.asset(
                          canteen
                              ? 'assets/images/cat_comida.png'
                              : 'assets/images/hoy_mediodia.png',
                          key: ValueKey(canteen),
                          width: 34,
                          height: 34,
                          cacheWidth: 102,
                        ),
                ),
                const SizedBox(height: 4),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    label,
                    style: AppTextStyles.label.copyWith(
                      color: fg,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                for (final a in s.activities.where(
                  (a) => a.days.contains(d),
                )) ...[
                  const SizedBox(height: 5),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    decoration: BoxDecoration(
                      color: AppColors.lilacBg,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        a.name,
                        maxLines: 1,
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: AppColors.ink,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------
  // Vacaciones
  // ---------------------------------------------------------------------

  Widget _holidayRow() {
    final l = context.l;
    final s = _school;
    final holiday = s.onHoliday(DateTime.now()) ? s.holidaysUntil : null;
    if (holiday != null) {
      return FreezerRow(
        name: l.kidHolidaysUntil(_dateLabel(holiday)),
        leading: _tile(
          Icon(Icons.beach_access_rounded, color: AppColors.woodDark),
          color: AppColors.goldBg,
        ),
        trailing: TextButton(
          onPressed: () => _save(s.copyWith(clearHolidays: true)),
          child: Text(l.kidHolidaysEnd),
        ),
        onTap: _pickHolidays,
      );
    }
    return FreezerRow(
      name: l.kidSchoolOn,
      subtitle: l.kidHolidaysTap,
      leading: _tile(
        Icon(Icons.beach_access_rounded, color: AppColors.inkMuted),
      ),
      trailing: Icon(Icons.chevron_right_rounded, color: AppColors.inkMuted),
      onTap: _pickHolidays,
    );
  }

  String _dateLabel(DateTime d) =>
      DateFormat.MMMMd(Localizations.localeOf(context).toString()).format(d);

  Future<void> _pickHolidays() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _school.holidaysUntil ?? now.add(const Duration(days: 7)),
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

  List<Widget> _snackRows() {
    final l = context.l;
    final s = _school;
    final on = s.snackDays.isNotEmpty && s.snack.isNotEmpty;
    final bread = s.snack.contains('bocadillo') || s.snack.contains('sandwich');
    if (!on) {
      return [
        FreezerRow(
          name: l.kidSnackNone,
          subtitle: l.kidTapToSet,
          leading: _drawing('assets/images/pas_panaderia.png'),
          trailing: Icon(
            Icons.chevron_right_rounded,
            color: AppColors.inkMuted,
          ),
          onTap: _editSnack,
        ),
      ];
    }
    final items = [
      for (final item in [...kSnackItems, ...s.snack.where(isCustomSnack)])
        if (s.snack.contains(item)) snackName(l, item),
    ].join(', ');
    final fillings = bread
        ? [
            for (final f in s.fillings) fillingName(l, f),
          ].join(', ').toLowerCase()
        : '';
    final n = SchoolSandwiches.count(_items);
    return [
      FreezerRow(
        name: _capital(items.toLowerCase()),
        subtitle: [
          if (fillings.isNotEmpty) _capital(fillings),
          activityDaysLabel(context, s.snackDays),
        ].join(' · '),
        leading: _drawing('assets/images/pas_panaderia.png'),
        trailing: Icon(Icons.chevron_right_rounded, color: AppColors.inkMuted),
        onTap: _editSnack,
      ),
      if (bread)
        FreezerRow(
          name: l.kidFrozenCount(n),
          leading: _drawing('assets/images/cat_congelador.png'),
          trailing: TextButton.icon(
            style: TextButton.styleFrom(
              visualDensity: VisualDensity.compact,
              padding: const EdgeInsets.symmetric(horizontal: 8),
            ),
            onPressed: _addFrozen,
            icon: const Icon(Icons.add_rounded, size: 20),
            label: Text(l.kidFrozenAdd),
          ),
          onTap: _addFrozen,
        ),
    ];
  }

  static String _capital(String t) =>
      t.isEmpty ? t : t[0].toUpperCase() + t.substring(1);

  Future<void> _editSnack() async {
    final s = _school;
    final start = s.snackDays.isNotEmpty && s.snack.isNotEmpty
        ? s
        : s.copyWith(
            snackDays: s.snackDays.isEmpty ? KidSchool.schoolDays : null,
            snack: s.snack.isEmpty ? const {'bocadillo', 'fruta'} : null,
            fillings: s.fillings.isEmpty ? const ['york', 'queso'] : null,
          );
    final res = await showModalBottomSheet<KidSchool>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      backgroundColor: AppColors.cream,
      builder: (_) => _SnackSheet(initial: start),
    );
    if (res == null || !mounted) return;
    await _save(res);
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
        name: isCustomSnack(filling)
            ? l.kidSandwichCustom(filling.toLowerCase())
            : l.kidSandwichItem(filling),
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

  /// Una extraescolar: la hora en su ficha, qué días y qué llevar.
  Widget _activityRow(int i, KidActivity a) {
    final l = context.l;
    return FreezerRow(
      name: a.name,
      subtitle: [
        activityDaysLabel(context, a.days),
        if (a.bring != null) a.bring!,
      ].join(' · '),
      leading: _tile(
        a.time == null
            ? Icon(Icons.schedule_rounded, color: AppColors.inkMuted)
            : Text(
                a.time!,
                semanticsLabel: l.kidActivityTime,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w800,
                  color: AppColors.woodDark,
                ),
              ),
      ),
      trailing: Icon(Icons.chevron_right_rounded, color: AppColors.inkMuted),
      onTap: () => _editActivity(i),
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
    // Nombre vacío = «Quitar» desde la hoja.
    if (res.name.isEmpty) {
      if (index != null) await _deleteActivity(index);
      return;
    }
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

/// Pide un texto propio (almuerzo o relleno). Null si se cancela.
Future<String?> _askKidText(BuildContext context, String title) async {
  final text = await showDialog<String>(
    context: context,
    builder: (_) => _TextDialog(title: title),
  );
  final t = text?.trim() ?? '';
  if (t.isEmpty) return null;
  return t.length > 40 ? t.substring(0, 40) : t;
}

/// Hoja del almuerzo: qué días, qué se lleva y de qué el bocadillo.
class _SnackSheet extends StatefulWidget {
  const _SnackSheet({required this.initial});

  final KidSchool initial;

  @override
  State<_SnackSheet> createState() => _SnackSheetState();
}

class _SnackSheetState extends State<_SnackSheet> {
  late KidSchool _s = widget.initial;

  bool get _bread =>
      _s.snack.contains('bocadillo') || _s.snack.contains('sandwich');

  void _toggleItem(String item) {
    final next = {..._s.snack};
    if (!next.remove(item)) {
      next.add(item);
      // Bocadillo o sándwich, uno de los dos.
      if (item == 'bocadillo') next.remove('sandwich');
      if (item == 'sandwich') next.remove('bocadillo');
    }
    if (next.isEmpty) return;
    setState(() => _s = _s.copyWith(snack: next));
  }

  void _toggleFilling(String f) {
    final next = [..._s.fillings];
    if (!next.remove(f)) next.add(f);
    setState(() => _s = _s.copyWith(fillings: next));
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l.kidSnackTitle, style: AppTextStyles.sheetTitle),
            const SizedBox(height: 16),
            Text(l.kidSnackDays, style: AppTextStyles.titleSmall),
            const SizedBox(height: 8),
            WeekdayPills(
              selected: _s.snackDays,
              onChanged: (d) => setState(() => _s = _s.copyWith(snackDays: d)),
            ),
            const SizedBox(height: 18),
            Text(l.kidSnackWhat, style: AppTextStyles.titleSmall),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final item in [
                  ...kSnackItems,
                  ..._s.snack.where(isCustomSnack),
                ])
                  KidChip(
                    label: snackName(l, item),
                    selected: _s.snack.contains(item),
                    onTap: () => _toggleItem(item),
                  ),
                KidChip(
                  label: l.kidOther,
                  selected: false,
                  icon: Icons.add_rounded,
                  onTap: () async {
                    final text = await _askKidText(context, l.kidOtherSnack);
                    if (text == null || !mounted) return;
                    setState(
                      () => _s = _s.copyWith(snack: {..._s.snack, text}),
                    );
                  },
                ),
              ],
            ),
            if (_bread) ...[
              const SizedBox(height: 18),
              Text(l.kidSnackFillings, style: AppTextStyles.titleSmall),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final f in [
                    ...kSnackFillings,
                    ..._s.fillings.where(isCustomSnack),
                  ])
                    KidChip(
                      label: fillingName(l, f),
                      selected: _s.fillings.contains(f),
                      onTap: () => _toggleFilling(f),
                    ),
                  KidChip(
                    label: l.kidOther,
                    selected: false,
                    icon: Icons.add_rounded,
                    onTap: () async {
                      final text = await _askKidText(
                        context,
                        l.kidOtherFilling,
                      );
                      if (text == null || !mounted) return;
                      if (_s.fillings.contains(text)) return;
                      setState(
                        () =>
                            _s = _s.copyWith(fillings: [..._s.fillings, text]),
                      );
                    },
                  ),
                ],
              ),
            ],
            const SizedBox(height: 22),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: _s.snackDays.isEmpty
                    ? null
                    : () => Navigator.pop(context, _s),
                child: Text(l.save),
              ),
            ),
            if (widget.initial.snackDays.isNotEmpty)
              Center(
                child: TextButton(
                  onPressed: () => Navigator.pop(
                    context,
                    widget.initial.copyWith(snackDays: const {}),
                  ),
                  child: Text(l.kidSnackStop),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// «Bocadillo de queso, fruta».
String kidSnackLabel(AppLocalizations l, KidSchool s, DateTime day) {
  final f = s.fillingOn(day);
  final parts = [
    for (final item in [...kSnackItems, ...s.snack.where(isCustomSnack)])
      if (s.snack.contains(item))
        (item == 'bocadillo' || item == 'sandwich') && f != null
            ? l.kidSnackWith(snackName(l, item), fillingName(l, f))
            : snackName(l, item),
  ];
  final text = parts.join(', ').toLowerCase();
  return text.isEmpty ? text : text[0].toUpperCase() + text.substring(1);
}

/// Nombre de lo que se lleva: el de la lista o lo que escribió.
String snackName(AppLocalizations l, String key) =>
    kSnackItems.contains(key) ? l.kidSnackItem(key) : key;

/// Nombre de un relleno: el de la lista o lo que escribió.
String fillingName(AppLocalizations l, String key) =>
    kSnackFillings.contains(key) ? l.kidFilling(key) : key;

/// Diálogo con su propio campo de texto (el controlador vive con él).
class _TextDialog extends StatefulWidget {
  const _TextDialog({required this.title});

  final String title;

  @override
  State<_TextDialog> createState() => _TextDialogState();
}

class _TextDialogState extends State<_TextDialog> {
  final _text = TextEditingController();

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(widget.title),
    content: TextField(
      controller: _text,
      autofocus: true,
      maxLength: 40,
      textCapitalization: TextCapitalization.sentences,
      onSubmitted: (v) => Navigator.pop(context, v),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: Text(context.l.cancel),
      ),
      TextButton(
        onPressed: () => Navigator.pop(context, _text.text),
        child: Text(context.l.add),
      ),
    ],
  );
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
            Text(l.kidFrozenSheetTitle, style: AppTextStyles.sheetTitle),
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
                    label: fillingName(l, f),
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
              if (widget.initial != null)
                Center(
                  child: TextButton(
                    onPressed: () =>
                        Navigator.pop(context, const KidActivity(name: '')),
                    child: Text(
                      l.delete,
                      style: TextStyle(color: AppColors.expired),
                    ),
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
            color: on ? AppColors.ink : Colors.transparent,
            border: Border.all(
              color: on
                  ? AppColors.ink
                  : AppColors.stroke.withValues(alpha: 0.45),
            ),
          ),
          child: Text(
            DateFormat.EEEEE(locale).format(day).toUpperCase(),
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: on ? AppColors.cream : AppColors.ink,
            ),
          ),
        ),
      ),
    );
  }
}

/// Chip de elegir con el estilo de la app (tinta al marcarlo).
class KidChip extends StatelessWidget {
  const KidChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  /// Icono delante (p. ej. + en «Otro…»).
  final IconData? icon;

  @override
  Widget build(BuildContext context) => FilterChip(
    // Sin el difuminado del chip: en web cortaba la letra por abajo.
    label: Text(label, overflow: TextOverflow.visible),
    selected: selected,
    avatar: icon == null ? null : Icon(icon, size: 18, color: AppColors.ink),
    onSelected: (_) {
      HapticFeedback.selectionClick();
      onTap();
    },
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
