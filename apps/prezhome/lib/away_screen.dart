import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'l10n/l10n.dart';
import 'models/home_extras.dart';
import 'models/inventory_item.dart';
import 'pets_screen.dart' show shortDate;
import 'services/home_extras.dart';
import 'services/offline_provider.dart';
import 'services/shelf_life_memory.dart' show zoneMoveDates;
import 'theme/app_theme.dart';
import 'utils/friendly_error.dart';
import 'utils/offline_actions.dart';
import 'widgets/error_view.dart';
import 'widgets/home_extras_sheet.dart' show awayChecklistImage;

/// Lo de siempre para cerrar la casa, por clave (el texto sale de l10n).
const awayChecklistKeys = [
  'fridge',
  'trash',
  'plants',
  'pets',
  'windows',
  'plugs',
  'heating',
  'water',
  'keys',
];

/// Modo «nos vamos»: fechas del viaje (el plan no pone comidas esos días y
/// los avisos de cocina se callan), lo que caduca antes de volver y la
/// lista para cerrar la casa.
class AwayScreen extends StatefulWidget {
  const AwayScreen({super.key, required this.homeId});

  final String homeId;

  @override
  State<AwayScreen> createState() => _AwayScreenState();
}

class _AwayScreenState extends State<AwayScreen> {
  final _client = Supabase.instance.client;
  late final _svc = HomeExtras(_client);
  final _custom = TextEditingController();
  AwayTrip? _trip;
  List<InventoryItem> _expiring = const [];
  bool _loading = true;
  Object? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _custom.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      final trip = await _svc.trip(widget.homeId);
      var expiring = <InventoryItem>[];
      if (trip != null) {
        final today = DateTime.now();
        final rows = await _client
            .from('inventory_items')
            .select()
            .eq('home_id', widget.homeId)
            .gt('quantity', 0);
        expiring = [
          for (final r in rows as List)
            if (InventoryItem.fromMap(r) case final i
                when i.itemType == 'comida' &&
                    expiresDuringTrip(
                      i.effectiveExpiry,
                      i.category,
                      trip,
                      today,
                    ))
              i,
        ]..sort((a, b) => a.effectiveExpiry!.compareTo(b.effectiveExpiry!));
      }
      if (!mounted) return;
      setState(() {
        _trip = trip;
        _expiring = expiring;
        _loading = false;
        _error = null;
      });
    } catch (e) {
      if (mounted) {
        setState(() {
          _loading = false;
          _error = e;
        });
      }
    }
  }

  void _fail(Object e) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(friendlyError(e, context.l.couldNotSave)),
        backgroundColor: AppColors.expired,
      ),
    );
  }

  Future<void> _pickDates() async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final t = _trip;
    final r = await showDateRangePicker(
      context: context,
      firstDate: today,
      lastDate: DateTime(now.year + 2),
      initialDateRange: t == null
          ? null
          : DateTimeRange(
              start: t.from.isBefore(today) ? today : t.from,
              end: t.until,
            ),
      helpText: context.l.awWhen,
    );
    if (r == null) return;
    final next = AwayTrip(
      from: r.start,
      until: r.end,
      done: t?.done ?? const {},
      custom: t?.custom ?? const [],
    );
    try {
      await _svc.saveTrip(widget.homeId, next);
      HapticFeedback.lightImpact();
      await _load();
    } catch (e) {
      _fail(e);
    }
  }

  Future<void> _cancelTrip() async {
    final l = context.l;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.awCancelQ),
        content: Text(l.awCancelBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.awCancel),
          ),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await _svc.saveTrip(widget.homeId, null);
      await _load();
    } catch (e) {
      _fail(e);
    }
  }

  Future<void> _saveChecklist(AwayTrip next) async {
    final before = _trip;
    setState(() => _trip = next);
    try {
      await _svc.saveTrip(widget.homeId, next);
    } catch (e) {
      setState(() => _trip = before);
      _fail(e);
    }
  }

  void _toggle(String key, bool on) {
    final t = _trip;
    if (t == null) return;
    HapticFeedback.selectionClick();
    _saveChecklist(
      t.copyWith(done: on ? {...t.done, key} : ({...t.done}..remove(key))),
    );
  }

  void _addCustom() {
    final t = _trip;
    final text = _custom.text.trim();
    if (t == null || text.isEmpty || t.custom.contains(text)) return;
    _custom.clear();
    _saveChecklist(t.copyWith(custom: [...t.custom, text]));
  }

  void _removeCustom(String text) {
    final t = _trip;
    if (t == null) return;
    _saveChecklist(
      t.copyWith(
        custom: [...t.custom]..remove(text),
        done: {...t.done}..remove('c:$text'),
      ),
    );
  }

  Future<void> _toFreezer(InventoryItem item) async {
    HapticFeedback.selectionClick();
    final now = DateTime.now();
    try {
      final repo = OfflineProvider.instance.inventory;
      await repo.applyLocalWrite(
        buildUpdateOp(
          table: kInventoryTable,
          id: item.id,
          changes: {
            'category': 'Congelador',
            ...zoneMoveDates(item, 'Congelador', today: now),
          },
          nowMillis: now.millisecondsSinceEpoch,
          seq: 0,
        ),
      );
      setState(() => _expiring = [..._expiring]..remove(item));
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(context.l.awFrozen(item.name)),
            persist: false,
          ),
        );
    } catch (e) {
      _fail(e);
    }
  }

  Widget _header(AwayTrip t) {
    final l = context.l;
    final go = t.daysToGo(DateTime.now());
    final status = go > 1
        ? l.awLeaveIn(go)
        : go == 1
        ? l.awLeaveTomorrow
        : go == 0
        ? l.awLeaveToday
        : l.awAwayUntil(shortDate(context, t.until));
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.surfaceDecoration(radius: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              if (AppColors.sober)
                Icon(Icons.luggage_outlined, color: AppColors.terracotta)
              else
                Image.asset(
                  'assets/images/casa_viaje.png',
                  width: 44,
                  height: 44,
                  cacheWidth: 132,
                ),
              const SizedBox(width: 10),
              Expanded(child: Text(status, style: AppTextStyles.title)),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            l.awRange(
              shortDate(context, t.from),
              shortDate(context, t.until),
              t.nights,
            ),
            style: AppTextStyles.bodyMuted,
          ),
          const SizedBox(height: 4),
          Text(l.awWhatChanges, style: AppTextStyles.labelMuted),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            children: [
              OutlinedButton(
                onPressed: _pickDates,
                child: Text(l.awChangeDates),
              ),
              TextButton(onPressed: _cancelTrip, child: Text(l.awCancel)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String text) => Padding(
    padding: const EdgeInsets.fromLTRB(4, 22, 4, 8),
    child: Text(
      text.toUpperCase(),
      style: TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w800,
        letterSpacing: 0.8,
        color: AppColors.inkMuted,
      ),
    ),
  );

  Widget _expiringList() {
    final l = context.l;
    if (_expiring.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4),
        child: Text(l.awNothingExpires, style: AppTextStyles.bodyMuted),
      );
    }
    return DecoratedBox(
      decoration: AppTheme.surfaceDecoration(radius: 18),
      child: Column(
        children: [
          for (var i = 0; i < _expiring.length; i++) ...[
            if (i > 0) const Divider(height: 1, indent: 16),
            ListTile(
              title: Text(_expiring[i].name, style: AppTextStyles.titleSmall),
              subtitle: Text(
                l.awExpiresOn(
                  shortDate(context, _expiring[i].effectiveExpiry!),
                ),
                style: AppTextStyles.labelMuted,
              ),
              trailing: _expiring[i].kind == 'ingredient'
                  ? TextButton(
                      onPressed: () => _toFreezer(_expiring[i]),
                      child: Text(l.awToFreezer),
                    )
                  : null,
            ),
          ],
        ],
      ),
    );
  }

  Widget _checklist(AwayTrip t) {
    final l = context.l;
    final pets = HomeExtras.current.value.contains(HomeExtra.pets);
    final items = [
      for (final k in awayChecklistKeys)
        if (k != 'pets' || pets) (k, l.awChk(k)),
      for (final c in t.custom) ('c:$c', c),
    ];
    final done = items.where((i) => t.done.contains(i.$1)).length;
    final all = items.isNotEmpty && done == items.length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Todo hecho: la casa se queda lista.
        AnimatedSize(
          duration: const Duration(milliseconds: 250),
          child: all
              ? Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Column(
                    children: [
                      Image.asset(
                        'assets/images/casa_viaje_listo.png',
                        height: 140,
                        cacheWidth: 420,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        l.awAllDone,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.title,
                      ),
                    ],
                  ),
                )
              : const SizedBox(width: double.infinity),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
          child: Text(
            l.awChecklistCount(done, items.length),
            style: AppTextStyles.labelMuted,
          ),
        ),
        DecoratedBox(
          decoration: AppTheme.surfaceDecoration(radius: 18),
          child: Column(
            children: [
              for (final (key, text) in items)
                CheckboxListTile(
                  value: t.done.contains(key),
                  onChanged: (v) => _toggle(key, v ?? false),
                  controlAffinity: ListTileControlAffinity.leading,
                  title: Text(
                    text,
                    style: AppTextStyles.body.copyWith(
                      decoration: t.done.contains(key)
                          ? TextDecoration.lineThrough
                          : null,
                      color: t.done.contains(key) ? AppColors.inkMuted : null,
                    ),
                  ),
                  secondary: key.startsWith('c:')
                      ? IconButton(
                          tooltip: l.remove,
                          icon: const Icon(Icons.close_rounded, size: 20),
                          onPressed: () => _removeCustom(key.substring(2)),
                        )
                      : AppColors.sober
                      ? null
                      : Opacity(
                          opacity: t.done.contains(key) ? 0.45 : 1,
                          child: Image.asset(
                            awayChecklistImage(key),
                            width: 36,
                            height: 36,
                            cacheWidth: 108,
                          ),
                        ),
                ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 8, 8),
                child: TextField(
                  controller: _custom,
                  textCapitalization: TextCapitalization.sentences,
                  onSubmitted: (_) => _addCustom(),
                  decoration: InputDecoration(
                    hintText: l.awAddItem,
                    border: InputBorder.none,
                    suffixIcon: IconButton(
                      tooltip: l.awAddItem,
                      icon: const Icon(Icons.add_rounded),
                      onPressed: _addCustom,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final t = _trip;
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(title: Text(l.xtTrips)),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
          ? ErrorView(error: _error)
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
              children: t == null
                  ? [
                      const SizedBox(height: 24),
                      Image.asset(
                        'assets/images/casa_viaje.png',
                        height: 160,
                        cacheWidth: 480,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        l.awEmptyTitle,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.headline,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l.awEmptyMsg,
                        textAlign: TextAlign.center,
                        style: AppTextStyles.bodyMuted,
                      ),
                      const SizedBox(height: 24),
                      FilledButton.icon(
                        onPressed: _pickDates,
                        icon: const Icon(Icons.event_outlined),
                        label: Text(l.awWhen),
                      ),
                    ]
                  : [
                      _header(t),
                      if (t.daysToGo(DateTime.now()) >= 0) ...[
                        _sectionTitle(l.awBeforeLeaving),
                        _expiringList(),
                      ],
                      _sectionTitle(l.awCloseHouse),
                      _checklist(t),
                    ],
            ),
    );
  }
}
