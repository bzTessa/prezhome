import 'dart:async';

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../animations/staggered_entrance.dart';
import '../../away_screen.dart';
import '../../bills_screen.dart';
import '../../car_screen.dart' show CarScreen, carCareIcon;
import '../../daily_items_screen.dart';
import '../../guests_screen.dart';
import '../../home_info_screen.dart';
import '../../l10n/l10n.dart';
import '../../medicine_cabinet_screen.dart';
import '../../models/home_extras.dart';
import '../../models/home_person.dart';
import '../../models/kid_school.dart';
import '../../models/peques_guide.dart';
import '../../peques_screen.dart';
import '../../pets_screen.dart';
import '../../plants_screen.dart';
import '../../services/home_extras.dart';
import '../../services/home_people.dart';
import '../../theme/app_section.dart';
import '../../theme/app_theme.dart';
import '../../utils/friendly_error.dart';
import '../home_extras_sheet.dart';
import '../panel.dart';
import 'warm_today.dart';

/// Qué es lo de la casa que toca, en una línea.
String houseDueText(BuildContext context, HouseDue d) {
  final l = context.l;
  return switch (d.kind) {
    'care' => '${d.title} · ${d.pet!.name}',
    'food' => l.xtFoodLow(d.pet!.name),
    'car' => '${d.title} · ${d.car!.name}',
    'guests' => l.xtGuestsDue(d.title, d.event!.people),
    'document' => l.docDueText(d.title),
    _ => [
      l.billKind(d.bill!.kind),
      if ((d.bill!.company ?? '').isNotEmpty) d.bill!.company!,
    ].join(' · '),
  };
}

/// Cuándo toca, en palabras.
String houseDueWhen(BuildContext context, HouseDue d) => d.kind == 'document'
    ? (d.on.isBefore(DateTime.now())
          ? context.l.hiExpired(shortDate(context, d.on))
          : context.l.hiExpires(shortDate(context, d.on)))
    : d.kind == 'renewal'
    ? context.l.billRenews(shortDate(context, d.on))
    : d.kind == 'food'
    ? context.l.petFoodRunsOut(shortDate(context, d.on))
    : dueLabel(context, d.on);

IconData houseDueIcon(HouseDue d) => switch (d.kind) {
  'renewal' => billIcon(d.bill!.kind),
  'food' => Icons.rice_bowl_outlined,
  'care' => petIcon(d.pet!.kind),
  'car' => carCareIcon(d.carCare!.kind),
  'document' => Icons.badge_outlined,
  _ => Icons.groups_outlined,
};

/// La pantalla del apartado de donde sale [d].
Widget houseDueScreen(String homeId, HouseDue d) => switch (d.kind) {
  'renewal' => BillsScreen(homeId: homeId),
  'car' => CarScreen(homeId: homeId),
  'guests' => GuestsScreen(homeId: homeId),
  'document' => HomeInfoScreen(homeId: homeId),
  _ => PetsScreen(homeId: homeId),
};

/// Arriba de la pestaña Casa: lo que toca de los apartados («Para la casa»)
/// y los apartados de la casa como fichas («Tu casa»), con «Añadir más»
/// para encender otros. Antes vivían en Mi hogar.
class CasaSection extends StatefulWidget {
  const CasaSection({
    super.key,
    required this.homeId,
    this.showDue = true,
    this.showTiles = true,
  });

  final String homeId;

  /// «Para la casa»: va arriba, con lo que hay que hacer.
  final bool showDue;

  /// «Tu casa»: las fichas, debajo de las tareas.
  final bool showTiles;

  @override
  State<CasaSection> createState() => _CasaSectionState();
}

class _CasaSectionState extends State<CasaSection> {
  // Lo último cargado por hogar: la sección se vuelve a crear al hacer
  // scroll (va en una lista perezosa) y así no aparece vacía ni salta.
  static final _cache =
      <String, (List<HouseDue>, List<HomePerson>, Map<String, KidSchool>)>{};

  final _client = Supabase.instance.client;
  late List<HouseDue> _due = _cache[widget.homeId]?.$1 ?? const [];
  late List<HomePerson> _kids = _cache[widget.homeId]?.$2 ?? const [];
  late Map<String, KidSchool> _schools = _cache[widget.homeId]?.$3 ?? const {};

  @override
  void initState() {
    super.initState();
    HomeExtras.current.addListener(_reload);
    _reload();
  }

  @override
  void dispose() {
    HomeExtras.current.removeListener(_reload);
    super.dispose();
  }

  Future<void> _reload() async {
    try {
      final svc = HomeExtras(_client);
      final people = HomePeople(_client);
      final r = await Future.wait<Object>([
        svc.due(widget.homeId),
        people.loadPeople(widget.homeId),
        people.schools(widget.homeId),
      ]);
      if (!mounted) return;
      setState(() {
        _due = r[0] as List<HouseDue>;
        _kids = PequesGuide.kidsOf(r[1] as List<HomePerson>, DateTime.now());
        _schools = r[2] as Map<String, KidSchool>;
      });
      _cache[widget.homeId] = (_due, _kids, _schools);
    } catch (e) {
      debugPrint('CasaSection._reload error: $e');
    }
  }

  Future<void> _push(Widget screen) async {
    await Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => screen));
    if (mounted) unawaited(_reload());
  }

  @override
  Widget build(BuildContext context) {
    final l = context.l;
    final now = DateTime.now();
    final homeId = widget.homeId;
    final list = ValueListenableBuilder<Set<HomeExtra>>(
      valueListenable: HomeExtras.current,
      builder: (context, on, _) {
        final tiles = <_CasaTile>[
          for (final e in HomeExtra.values)
            if (on.contains(e))
              switch (e) {
                HomeExtra.pets => _CasaTile(
                  l.xtPets,
                  Icons.pets_rounded,
                  homeExtraImage(HomeExtra.pets),
                  () => _push(PetsScreen(homeId: homeId)),
                ),
                HomeExtra.bills => _CasaTile(
                  l.xtBills,
                  Icons.receipt_long_outlined,
                  homeExtraImage(HomeExtra.bills),
                  () => _push(BillsScreen(homeId: homeId)),
                ),
                HomeExtra.trips => _CasaTile(
                  l.xtTrips,
                  Icons.luggage_outlined,
                  homeExtraImage(HomeExtra.trips),
                  () => _push(AwayScreen(homeId: homeId)),
                ),
                HomeExtra.guests => _CasaTile(
                  l.xtGuests,
                  Icons.groups_outlined,
                  homeExtraImage(HomeExtra.guests),
                  () => _push(GuestsScreen(homeId: homeId)),
                ),
                HomeExtra.plants => _CasaTile(
                  l.xtPlants,
                  Icons.local_florist_outlined,
                  homeExtraImage(HomeExtra.plants),
                  () => _push(PlantsScreen(homeId: homeId)),
                ),
                HomeExtra.car => _CasaTile(
                  l.xtCar,
                  Icons.directions_car_outlined,
                  homeExtraImage(HomeExtra.car),
                  () => _push(CarScreen(homeId: homeId)),
                ),
                HomeExtra.meds => _CasaTile(
                  l.medTitle,
                  Icons.medical_services_outlined,
                  'assets/images/zona_botiquin.png',
                  () => _push(MedicineCabinetScreen(homeId: homeId)),
                ),
              },
          if (_kids.isNotEmpty)
            _CasaTile(
              l.pqTitle,
              Icons.child_care_rounded,
              'assets/images/peq_fila.png',
              () => _push(PequesScreen(homeId: homeId, kids: _kids)),
            ),
          _CasaTile(
            l.dlyTitle,
            Icons.local_drink_outlined,
            'assets/images/cat_bebida.png',
            () => _push(DailyItemsScreen(homeId: homeId)),
          ),
          _CasaTile(
            l.hiTile,
            Icons.home_work_outlined,
            'assets/images/casa_wifi.png',
            () => _push(HomeInfoScreen(homeId: homeId)),
          ),
        ];
        final dueSub = _dueByTile(context);
        final suggested = [
          for (final e in HomeExtra.values)
            if (!on.contains(e)) e,
        ];
        final activities = _todayActivities(now);
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (widget.showDue &&
                (_due.isNotEmpty || activities.isNotEmpty)) ...[
              _label(l.xtTodayLabel),
              WarmTiles(
                tiles: [
                  // Extraescolares de hoy de los peques, por hora.
                  for (final (i, kid, a) in activities)
                    WarmTileData(
                      label: '${a.name} · ${kid.name}',
                      value: a.time ?? l.today,
                      number: false,
                      icon: Icons.sports_soccer_rounded,
                      onTap: () => _push(
                        PequesScreen(homeId: homeId, kids: _kids, initial: i),
                      ),
                    ),
                  for (final d in _due.take(4))
                    WarmTileData(
                      label: houseDueText(context, d),
                      value: houseDueWhen(context, d),
                      number: false,
                      icon: houseDueIcon(d),
                      alert: d.overdue(now),
                      onTap: () => _push(houseDueScreen(homeId, d)),
                    ),
                ],
              ),
              const SizedBox(height: 16),
            ],
            if (widget.showTiles) ...[
              _grid([for (final t in tiles) _tile(t, dueSub[t.label])]),
              if (suggested.isNotEmpty) ...[
                const SizedBox(height: 24),
                _label(l.casaAlsoForHome),
                if (AppColors.warm)
                  Panel(
                    children: [
                      for (final e in suggested.take(4))
                        PanelRow(
                          title: homeExtraTitle(context, e),
                          onTap: () => _turnOn(e),
                          leading: SizedBox.square(
                            dimension: 44,
                            child: _art(homeExtraImage(e), homeExtraIcon(e)),
                          ),
                          trailing: RowValue(l.casaTurnOn, action: true),
                        ),
                    ],
                  )
                else
                  _grid([for (final e in suggested.take(4)) _suggestedTile(e)]),
              ],
              const SizedBox(height: 4),
              Center(
                child: TextButton.icon(
                  onPressed: () async {
                    await showHomeExtrasSheet(context, homeId);
                    if (mounted) unawaited(_reload());
                  },
                  icon: const Icon(Icons.tune_rounded, size: 18),
                  label: Text(l.casaManage),
                ),
              ),
              const SizedBox(height: 16),
            ],
          ],
        );
      },
    );
    // Entre las tareas ya entra con ellas; en «Tu casa» entran las fichas.
    return widget.showTiles ? EnterScope(child: list) : list;
  }

  /// Extraescolares de hoy que aún no han pasado (hasta una hora después de
  /// empezar), por hora. Con el índice del peque para abrir su ficha.
  List<(int, HomePerson, KidActivity)> _todayActivities(DateTime now) {
    final minutes = now.hour * 60 + now.minute;
    final out = <(int, HomePerson, KidActivity)>[
      for (final (i, kid) in _kids.indexed)
        if (_schools[kid.id] case final s?)
          for (final a in s.activitiesOn(now))
            if (a.minutes == null || minutes <= a.minutes! + 60) (i, kid, a),
    ];
    out.sort((a, b) => (a.$3.minutes ?? 0).compareTo(b.$3.minutes ?? 0));
    return out;
  }

  Widget _label(String text) => Padding(
    padding: EdgeInsets.fromLTRB(AppColors.warm ? 0 : 4, 0, 4, 8),
    child: Text(
      text,
      style: AppColors.warm
          ? AppTextStyles.headline
          : TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.inkMuted,
            ),
    ),
  );

  /// Lo próximo de cada apartado, por el nombre de su ficha.
  Map<String, String> _dueByTile(BuildContext context) {
    final l = context.l;
    final out = <String, String>{};
    for (final d in _due) {
      final label = switch (d.kind) {
        'care' || 'food' => l.xtPets,
        'renewal' => l.xtBills,
        'car' => l.xtCar,
        'guests' => l.xtGuests,
        'document' => l.hiTile,
        _ => null,
      };
      if (label != null) out.putIfAbsent(label, () => houseDueWhen(context, d));
    }
    return out;
  }

  Widget _grid(List<Widget> children) => GridView.count(
    crossAxisCount: 2,
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    mainAxisSpacing: 10,
    crossAxisSpacing: 10,
    childAspectRatio: 1.25,
    padding: EdgeInsets.zero,
    children: [for (final c in children) EnterItem(child: c)],
  );

  Widget _art(String? image, IconData icon, {bool faded = false}) => SizedBox(
    height: 64,
    child: image != null && !AppColors.sober
        ? ExcludeSemantics(
            child: Opacity(
              // En oscuro, a 0.55 los dibujos oscuros (el gato) desaparecían.
              opacity: faded ? (AppColors.dark ? 0.85 : 0.55) : 1,
              child: Image.asset(image, fit: BoxFit.contain, cacheWidth: 200),
            ),
          )
        : Icon(icon, size: 34, color: AppColors.inkMuted),
  );

  Widget _tileLabel(String text) => Text(
    text,
    maxLines: 1,
    textAlign: TextAlign.center,
    overflow: TextOverflow.ellipsis,
    style: TextStyle(
      fontSize: 15,
      height: 1.2,
      fontWeight: AppColors.warm ? FontWeight.w400 : FontWeight.w700,
      color: AppColors.ink,
    ),
  );

  Widget _tile(_CasaTile t, String? sub) {
    final c = SectionScope.colorsOf(context);
    return Material(
      color: AppColors.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        side: BorderSide(color: AppColors.panelEdge),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: t.onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(8, 10, 8, 10),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _art(t.image, t.icon),
              const SizedBox(height: 6),
              _tileLabel(t.label),
              if (sub != null)
                Text(
                  sub,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13,
                    color: c?.text ?? AppColors.inkMuted,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  /// Apartado aún apagado: en gris, con «Activar». Al tocarlo se enciende
  /// y se abre su pantalla.
  Widget _suggestedTile(HomeExtra e) {
    final c = SectionScope.colorsOf(context);
    return Semantics(
      button: true,
      child: InkWell(
        borderRadius: BorderRadius.circular(AppRadius.lg),
        onTap: () => _turnOn(e),
        child: Container(
          padding: const EdgeInsets.fromLTRB(8, 10, 8, 10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppRadius.lg),
            border: Border.all(
              color: (c?.color ?? AppColors.cardEdge).withValues(alpha: 0.45),
              width: 1.3,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _art(homeExtraImage(e), homeExtraIcon(e), faded: true),
              const SizedBox(height: 6),
              _tileLabel(homeExtraTitle(context, e)),
              const SizedBox(height: 3),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: c?.tint ?? AppColors.iconTile,
                  borderRadius: AppRadius.pillRadius,
                ),
                child: Text(
                  context.l.casaTurnOn,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: c?.text ?? AppColors.ink,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _turnOn(HomeExtra e) async {
    try {
      await HomeExtras(_client).set(widget.homeId, e, true);
    } catch (err) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(friendlyError(err, context.l.couldNotSave)),
          backgroundColor: AppColors.expired,
        ),
      );
      return;
    }
    if (!mounted) return;
    final id = widget.homeId;
    await _push(switch (e) {
      HomeExtra.pets => PetsScreen(homeId: id),
      HomeExtra.bills => BillsScreen(homeId: id),
      HomeExtra.trips => AwayScreen(homeId: id),
      HomeExtra.guests => GuestsScreen(homeId: id),
      HomeExtra.plants => PlantsScreen(homeId: id),
      HomeExtra.car => CarScreen(homeId: id),
      HomeExtra.meds => MedicineCabinetScreen(homeId: id),
    });
  }
}

class _CasaTile {
  const _CasaTile(this.label, this.icon, this.image, this.onTap);

  final String label;
  final IconData icon;
  final String? image;
  final VoidCallback onTap;
}
