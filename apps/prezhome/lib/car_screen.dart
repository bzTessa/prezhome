import 'utils/calendar_days.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'bills_screen.dart';
import 'l10n/l10n.dart';
import 'models/home_extras.dart';
import 'pets_screen.dart' show dueLabel, shortDate;
import 'services/home_extras.dart';
import 'theme/app_section.dart';
import 'theme/app_theme.dart';
import 'widgets/home/module_header.dart';
import 'utils/friendly_error.dart';
import 'widgets/empty_state.dart';
import 'widgets/error_view.dart';

/// "Cada año", "Cada 2 años", "Cada 6 meses".
String carRhythm(AppLocalizations l, int months) =>
    months % 12 == 0 ? l.carEveryYears(months ~/ 12) : l.careEvery(months);

IconData carCareIcon(String kind) => switch (kind) {
  'itv' => Icons.fact_check_outlined,
  'service' => Icons.build_outlined,
  'tyres' => Icons.tire_repair_outlined,
  'tax' => Icons.account_balance_outlined,
  _ => Icons.event_repeat_rounded,
};

/// Ritmo habitual de cada revisión (la ITV cambia con los años del coche:
/// la persona lo ajusta).
const _defaultMonths = {'itv': 24, 'service': 12, 'tyres': 48, 'tax': 12};

/// El coche de casa: ITV, taller, ruedas e impuesto, con cuándo toca, aviso
/// y "Hecho". El seguro sale de Facturas para no apuntarlo dos veces.
class CarScreen extends StatefulWidget {
  const CarScreen({super.key, required this.homeId});

  final String homeId;

  @override
  State<CarScreen> createState() => _CarScreenState();
}

class _CarScreenState extends State<CarScreen> {
  final _client = Supabase.instance.client;
  late final _svc = HomeExtras(_client);
  List<Car> _cars = const [];
  List<CarCare> _care = const [];
  List<HomeBill> _insurance = const [];
  bool _loading = true;
  Object? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final withBills = HomeExtras.current.value.contains(HomeExtra.bills);
      final r = await Future.wait<List<Object>>([
        _svc.cars(widget.homeId),
        _svc.carCare(widget.homeId),
        withBills ? _svc.bills(widget.homeId) : Future.value(<HomeBill>[]),
      ]);
      if (!mounted) return;
      setState(() {
        _cars = r[0].cast<Car>();
        _care = r[1].cast<CarCare>();
        _insurance = [
          for (final b in r[2].cast<HomeBill>())
            if (b.kind == 'car_insurance') b,
        ];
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

  Future<void> _editCar([Car? car]) async {
    final r = await showModalBottomSheet<Car>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _CarSheet(homeId: widget.homeId, car: car),
    );
    if (r == null) return;
    try {
      if (car?.id == null) {
        final row = await _client
            .from('cars')
            .insert(r.toMap())
            .select()
            .single();
        HapticFeedback.lightImpact();
        await _load();
        // Recién añadido, lo primero suele ser la ITV.
        if (mounted) {
          final c = Car.fromMap(row);
          await _editCare(c, care: _template(c, 'itv'));
        }
      } else {
        await _client.from('cars').update(r.toMap()).eq('id', car!.id!);
        HapticFeedback.lightImpact();
        await _load();
      }
    } catch (e) {
      _fail(e);
    }
  }

  CarCare _template(Car car, String kind) => CarCare(
    carId: car.id!,
    homeId: car.homeId,
    kind: kind,
    title: context.l.carCareKind(kind),
    everyMonths: _defaultMonths[kind],
  );

  Future<void> _deleteCar(Car car) async {
    final l = context.l;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.carDeleteQ(car.name)),
        content: Text(l.carDeleteBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l.delete, style: TextStyle(color: AppColors.expired)),
          ),
        ],
      ),
    );
    if (ok != true) return;
    try {
      await _client.from('cars').delete().eq('id', car.id!);
      HapticFeedback.mediumImpact();
      await _load();
    } catch (e) {
      _fail(e);
    }
  }

  Future<void> _editCare(Car car, {CarCare? care}) async {
    final r = await showModalBottomSheet<_CarCareResult>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _CarCareSheet(
        car: car,
        care: care,
        existing: {
          for (final c in _care)
            if (c.carId == car.id) c.kind,
        },
      ),
    );
    if (r == null) return;
    try {
      if (r.delete && care?.id != null) {
        await _client.from('car_care').delete().eq('id', care!.id!);
      } else if (r.care != null && care?.id == null) {
        await _client.from('car_care').insert(r.care!.toMap());
      } else if (r.care != null) {
        await _client
            .from('car_care')
            .update(r.care!.toMap())
            .eq('id', care!.id!);
      }
      HapticFeedback.lightImpact();
      await _load();
    } catch (e) {
      _fail(e);
    }
  }

  Future<void> _done(CarCare c) async {
    final l = context.l;
    HapticFeedback.mediumImpact();
    final now = DateTime.now();
    final done = c.doneOn(now);
    setState(() => _care = [for (final x in _care) x.id == c.id ? done : x]);
    try {
      await _svc.markCarCareDone(c, now);
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            persist: false,
            content: Text(
              done.nextDue == null
                  ? l.careDoneOnce(c.title)
                  : l.careDoneSnack(c.title, shortDate(context, done.nextDue!)),
            ),
            action: SnackBarAction(
              label: l.undo,
              onPressed: () async {
                try {
                  await _svc.undoCarCare(c);
                } catch (_) {}
                await _load();
              },
            ),
          ),
        );
    } catch (e) {
      _fail(e);
      await _load();
    }
  }

  Widget _carCard(Car car) {
    final l = context.l;
    final care =
        [
          for (final c in _care)
            if (c.carId == car.id) c,
        ]..sort((a, b) {
          final x = a.nextDue, y = b.nextDue;
          if (x == null) return y == null ? 0 : 1;
          if (y == null) return -1;
          return x.compareTo(y);
        });
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final missing = [
      for (final k in const ['itv', 'service', 'tax'])
        if (!care.any((c) => c.kind == k)) k,
    ];
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: AppTheme.surfaceDecoration(radius: AppRadius.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ListTile(
            contentPadding: const EdgeInsets.fromLTRB(16, 8, 4, 4),
            leading: CircleAvatar(
              radius: 22,
              backgroundColor: AppColors.frostBg,
              child: Icon(Icons.directions_car_outlined, color: AppColors.ink),
            ),
            title: Text(car.name, style: AppTextStyles.title),
            subtitle: (car.plate ?? '').isEmpty
                ? null
                : Text(car.plate!, style: AppTextStyles.labelMuted),
            trailing: PopupMenuButton<String>(
              onSelected: (v) => v == 'edit' ? _editCar(car) : _deleteCar(car),
              itemBuilder: (_) => [
                PopupMenuItem(value: 'edit', child: Text(l.edit)),
                PopupMenuItem(value: 'delete', child: Text(l.delete)),
              ],
            ),
          ),
          const Divider(height: 1, indent: 16),
          for (final c in care)
            ListTile(
              contentPadding: const EdgeInsets.fromLTRB(16, 0, 8, 0),
              leading: Icon(
                carCareIcon(c.kind),
                color: c.nextDue != null && c.nextDue!.isBefore(today)
                    ? AppColors.expired
                    : AppColors.inkMuted,
              ),
              title: Text(c.title, style: AppTextStyles.titleSmall),
              subtitle: Text(
                [
                  if (c.nextDue != null) dueLabel(context, c.nextDue!),
                  if (c.everyMonths != null) carRhythm(l, c.everyMonths!),
                ].join(' · '),
                style: AppTextStyles.labelMuted.copyWith(
                  color: c.nextDue != null && c.nextDue!.isBefore(today)
                      ? AppColors.expired
                      : null,
                ),
              ),
              trailing:
                  c.nextDue != null && calendarDays(today, c.nextDue!) <= 30
                  ? TextButton(
                      onPressed: () => _done(c),
                      child: Text(l.careDone),
                    )
                  : null,
              onTap: () => _editCare(car, care: c),
            ),
          // El seguro, tal como está en Facturas.
          for (final b in _insurance)
            ListTile(
              contentPadding: const EdgeInsets.fromLTRB(16, 0, 8, 0),
              leading: Icon(Icons.shield_outlined, color: AppColors.inkMuted),
              title: Text(
                (b.company ?? '').isEmpty ? l.billKind(b.kind) : b.company!,
                style: AppTextStyles.titleSmall,
              ),
              subtitle: b.nextRenewal(today) == null
                  ? null
                  : Text(
                      l.carInsuranceRenews(
                        shortDate(context, b.nextRenewal(today)!),
                      ),
                      style: AppTextStyles.labelMuted,
                    ),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => Navigator.of(context)
                  .push(
                    MaterialPageRoute<void>(
                      builder: (_) => BillsScreen(homeId: widget.homeId),
                    ),
                  )
                  .then((_) => _load()),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final k in missing)
                  ActionChip(
                    avatar: const Icon(Icons.add_rounded, size: 18),
                    label: Text(l.carCareKind(k)),
                    onPressed: () => _editCare(car, care: _template(car, k)),
                  ),
                ActionChip(
                  avatar: const Icon(Icons.add_rounded, size: 18),
                  label: Text(l.carCareOther),
                  onPressed: () => _editCare(car),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return SectionScope.wrap(
      context,
      section: AppSection.casa,
      child: _scaffold(l),
    );
  }

  Widget _scaffold(AppLocalizations l) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: Text(l.xtCar),
        actions: [
          if (_cars.isNotEmpty)
            IconButton(
              tooltip: l.carAdd,
              icon: const Icon(Icons.add_rounded),
              onPressed: _editCar,
            ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
          ? ErrorView(error: _error)
          : _cars.isEmpty
          ? EmptyState(
              image: 'assets/images/casa_coche.png',
              title: l.carEmptyTitle,
              message: l.carEmptyMsg,
              actionLabel: l.carAdd,
              actionIcon: Icons.add_rounded,
              onAction: _editCar,
            )
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 40),
                children: [
                  ModuleHeader(
                    image: 'assets/images/casa_coche.png',
                    icon: Icons.directions_car_rounded,
                    title: l.modCarsCount(_cars.length),
                    subtitle: l.modCarsSub,
                  ),
                  for (final c in _cars) _carCard(c),
                ],
              ),
            ),
    );
  }
}

class _CarSheet extends StatefulWidget {
  const _CarSheet({required this.homeId, this.car});

  final String homeId;
  final Car? car;

  @override
  State<_CarSheet> createState() => _CarSheetState();
}

class _CarSheetState extends State<_CarSheet> {
  late final _name = TextEditingController(text: widget.car?.name ?? '');
  late final _plate = TextEditingController(text: widget.car?.plate ?? '');

  @override
  void dispose() {
    _name.dispose();
    _plate.dispose();
    super.dispose();
  }

  void _save() {
    if (_name.text.trim().isEmpty) return;
    Navigator.of(context).pop(
      Car(
        id: widget.car?.id,
        homeId: widget.homeId,
        name: _name.text,
        plate: _plate.text,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        20,
        4,
        20,
        20 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            widget.car == null ? l.carAdd : l.edit,
            style: AppTextStyles.sheetTitle,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _name,
            autofocus: widget.car == null,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(
              labelText: l.carName,
              hintText: l.carNameHint,
            ),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _plate,
            textCapitalization: TextCapitalization.characters,
            decoration: InputDecoration(labelText: l.carPlate),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _name.text.trim().isEmpty ? null : _save,
            child: Text(l.save),
          ),
        ],
      ),
    );
  }
}

class _CarCareResult {
  const _CarCareResult({this.care, this.delete = false});
  final CarCare? care;
  final bool delete;
}

class _CarCareSheet extends StatefulWidget {
  const _CarCareSheet({required this.car, this.care, this.existing = const {}});

  final Car car;

  /// Con id: se edita. Sin id: plantilla para una nueva.
  final CarCare? care;
  final Set<String> existing;

  @override
  State<_CarCareSheet> createState() => _CarCareSheetState();
}

class _CarCareSheetState extends State<_CarCareSheet> {
  late final _title = TextEditingController(text: widget.care?.title ?? '');
  late final _amount = TextEditingController(
    text: widget.care?.amount == null
        ? ''
        : widget.care!.amount!.toStringAsFixed(
            widget.care!.amount! % 1 == 0 ? 0 : 2,
          ),
  );
  late String _kind = widget.care?.kind ?? 'other';
  late int? _every = widget.care == null ? 12 : widget.care!.everyMonths;
  late DateTime? _next = widget.care?.nextDue;

  static const _rhythms = [null, 6, 12, 24, 48];

  bool get _editing => widget.care?.id != null;

  @override
  void dispose() {
    _title.dispose();
    _amount.dispose();
    super.dispose();
  }

  Future<void> _pickNext() async {
    final now = DateTime.now();
    final d = await showDatePicker(
      context: context,
      initialDate: _next ?? now,
      firstDate: DateTime(now.year - 2),
      lastDate: DateTime(now.year + 10),
    );
    if (d != null) setState(() => _next = d);
  }

  void _save() {
    if (_title.text.trim().isEmpty) return;
    final amount = double.tryParse(_amount.text.trim().replaceAll(',', '.'));
    Navigator.of(context).pop(
      _CarCareResult(
        care: CarCare(
          id: widget.care?.id,
          carId: widget.car.id!,
          homeId: widget.car.homeId,
          title: _title.text,
          kind: _kind,
          everyMonths: _every,
          nextDue: _next ?? DateTime.now(),
          lastDone: widget.care?.lastDone,
          amount: amount,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(
        20,
        4,
        20,
        20 + MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            _editing ? widget.care!.title : l.carCareAddFor(widget.car.name),
            style: AppTextStyles.sheetTitle,
          ),
          const SizedBox(height: 4),
          Text(
            _kind == 'itv' ? l.carItvHint : l.carCareHint,
            style: AppTextStyles.bodyMuted,
          ),
          if (!_editing) ...[
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final k in CarCare.kinds)
                  if (k == 'other' || !widget.existing.contains(k))
                    ChoiceChip(
                      avatar: Icon(carCareIcon(k), size: 18),
                      label: Text(l.carCareKind(k)),
                      selected: _kind == k,
                      onSelected: (_) => setState(() {
                        _kind = k;
                        if (k != 'other') {
                          _title.text = l.carCareKind(k);
                          _every = _defaultMonths[k];
                        }
                      }),
                    ),
              ],
            ),
          ],
          const SizedBox(height: 14),
          TextField(
            controller: _title,
            textCapitalization: TextCapitalization.sentences,
            decoration: InputDecoration(labelText: l.careWhat),
            onChanged: (_) => setState(() {}),
          ),
          const SizedBox(height: 16),
          Text(l.careRhythm, style: AppTextStyles.titleSmall),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final m in _rhythms)
                ChoiceChip(
                  label: Text(m == null ? l.careOnce : carRhythm(l, m)),
                  selected: _every == m,
                  onSelected: (_) => setState(() => _every = m),
                ),
            ],
          ),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            onPressed: _pickNext,
            icon: const Icon(Icons.event_outlined),
            label: Text(
              _next == null
                  ? l.careNextPick
                  : l.careNextOn(shortDate(context, _next!)),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _amount,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(labelText: l.carAmount),
          ),
          const SizedBox(height: 20),
          FilledButton(
            onPressed: _title.text.trim().isEmpty ? null : _save,
            child: Text(l.save),
          ),
          if (_editing) ...[
            const SizedBox(height: 8),
            TextButton(
              onPressed: () =>
                  Navigator.of(context).pop(const _CarCareResult(delete: true)),
              child: Text(l.delete, style: TextStyle(color: AppColors.expired)),
            ),
          ],
        ],
      ),
    );
  }
}
