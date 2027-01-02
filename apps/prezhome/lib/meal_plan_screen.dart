import 'utils/calendar_days.dart';
import 'services/cooked_meals.dart';
import 'services/home_members.dart';
import 'widgets/error_view.dart';
import 'models/home_extras.dart';
import 'services/home_extras.dart';
import 'dart:async';

import 'package:device_calendar_plus/device_calendar_plus.dart' show Calendar;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'discover_recipes_screen.dart';
import 'recipe_detail_screen.dart';
import 'widgets/animations/celebrate.dart';
import 'package:intl/intl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'batch_prep_timeline_screen.dart';
import 'freezer_screen.dart';
import 'models/dashboard_prefs.dart';
import 'models/inventory_item.dart';
import 'models/meal_plan_entry.dart';
import 'models/nutrition_profile.dart';
import 'models/ready_meal.dart';
import 'services/home_supermarkets.dart';
import 'services/product_photo_resolver.dart';
import 'models/recipe.dart';
import 'month_calendar_screen.dart';
import 'services/calendar_sync.dart';
import 'services/home_people.dart';
import 'models/kid_school.dart';
import 'widgets/kids/kid_school_section.dart';
import 'services/household_servings.dart';
import 'services/leftovers.dart';
import 'services/home_food_restrictions.dart';
import 'services/meal_planner.dart';
import 'services/meal_prep_planner.dart';
import 'services/plan_adjuster.dart';
import 'services/plan_hints.dart';
import 'services/plan_prefs.dart';
import 'services/recipe_collections.dart';
import 'services/rows_cache.dart';
import 'services/taper_sync.dart';
import 'services/plan_repeats.dart';
import 'services/plan_prep.dart';
import 'services/plan_shopping.dart';
import 'services/balanced_week.dart';
import 'widgets/plan_theme_sheet.dart';
import 'utils/pantry_ideas.dart';
import 'services/saved_weeks.dart';
import 'services/starter_week.dart';
import 'main_shell.dart';
import 'shopping_list_screen.dart';
import 'widgets/food_image.dart';
import 'widgets/product_search_sheet.dart';
import 'theme/app_theme.dart';
import 'widgets/animations/press_scale.dart';
import 'widgets/miau_character.dart';
import 'widgets/tactile_button.dart';
import 'widgets/plan/plan_parts.dart';
import 'widgets/panel.dart';
import 'widgets/plan/warm_plan_parts.dart';
import 'utils/meal_states.dart';
import 'utils/recipe_browse.dart';
import 'utils/recipe_sections.dart';
import 'widgets/recipe_category_chips.dart';
import 'widgets/recipe_image.dart';
import 'widgets/segmented_pill.dart';
import 'utils/friendly_error.dart';
import 'utils/money.dart';
import 'widgets/skeleton.dart';
import 'widgets/animations/app_transitions.dart';
import 'l10n/l10n.dart';
import 'widgets/hide_fab_on_scroll.dart';
import 'widgets/cat_glow.dart';
import 'theme/soft_input_border.dart';

/// Planificador semanal de comidas (v1).
class MealPlanScreen extends StatefulWidget {
  const MealPlanScreen({super.key, this.embedded = false});

  /// Dentro de la pestaña Comidas: sin barra propia.
  final bool embedded;

  /// Lunes de una semana que hay que preparar (lo pide Inicio con "Preparar
  /// la semana que viene"): el plan va a esa semana y la genera.
  static final generateWeek = ValueNotifier<DateTime?>(null);

  /// "Planificar con estas" desde una sección de Recetas: el plan pregunta
  /// para cuánto tiempo y da prioridad a esas recetas ([ids]).
  static final planWithFocus = ValueNotifier<({String name, Set<String> ids})?>(
    null,
  );

  @override
  State<MealPlanScreen> createState() => MealPlanScreenState();
}

class MealPlanScreenState extends State<MealPlanScreen> {
  final SupabaseClient _client = Supabase.instance.client;
  late Future<_PlanData> _future;

  static const _mealTypes = [
    'breakfast',
    'lunch',
    'dinner',
    'snack',
    'dessert',
  ];

  String get _locale => Localizations.localeOf(context).toString();

  /// Calorías de una ración de lo planificado ese día frente al objetivo
  /// diario de la persona. Solo si tiene objetivo y alguna receta las sabe.
  Widget? _kcalBadge(_PlanData data, List<MealPlanEntry> entries) {
    final target = data.targetKcal;
    if (target == null || target <= 0) return null;
    var kcal = 0;
    for (final e in entries) {
      if (e.skipped) continue;
      kcal +=
          data.recipesById[e.recipeId]?.calories ??
          data.readyById[e.readyMealId]?.calories?.round() ??
          0;
    }
    if (kcal <= 0) return null;
    if (AppColors.warm) {
      return Tooltip(
        message: context.l.planKcalHint,
        child: RowValue(context.l.planKcalOf(kcal, target)),
      );
    }
    final ratio = kcal / target;
    final (Color bg, Color fg) = ratio > 1.1
        ? (AppColors.terracottaBg, AppColors.terracottaText)
        : ratio < 0.7
        ? (AppColors.goldBg, AppColors.ink)
        : (AppColors.sageBg, AppColors.sage);
    return Tooltip(
      message: context.l.planKcalHint,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(AppRadius.md),
        ),
        child: Text(
          context.l.planKcalOf(kcal, target),
          style: AppTextStyles.numeric(
            TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: fg),
          ),
        ),
      ),
    );
  }

  /// "Lunes 3" en el idioma de la app.
  String _dayLabel(DateTime d) {
    final name = DateFormat.EEEE(_locale).format(d);
    return '${name[0].toUpperCase()}${name.substring(1)} ${d.day}';
  }

  bool _generating = false;

  // Recetas con prioridad para el próximo plan ("Planificar con estas").
  ({String name, Set<String> ids})? _focus;
  int get _energyLevel => PlanPrefs.current.value.energy;

  // Día elegido en la tira de la semana (0 = lunes). null = hoy.
  int? _selectedDay;

  // Semanas desde la actual (0 = esta, 1 = la próxima…).
  int _weekOffset = 0;

  // Vista de la semana entera en vez de un solo día.
  bool _weekView = false;

  void _moveWeek(int delta) {
    _weekOffset += delta;
    _selectedDay = null;
    _reload();
  }

  /// Lleva el plan a la semana y el día de [day] (p. ej. desde el calendario).
  void _goToDay(DateTime day) {
    final monday = DateTime(day.year, day.month, day.day - (day.weekday - 1));
    _weekOffset += (monday.difference(_weekStart).inHours / (24 * 7)).round();
    _selectedDay = day.weekday - 1;
    _weekView = false;
    _reload();
  }

  /// Comidas cocinadas con la receta en este móvil ([CookedMeals]).
  Set<String> _cookedHere = const {};

  @override
  void initState() {
    super.initState();
    _future = _load();
    MealPlanScreen.generateWeek.addListener(_onGenerateWeek);
    MealPlanScreen.planWithFocus.addListener(_onPlanWithFocus);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _onGenerateWeek();
      _onPlanWithFocus();
    });
  }

  @override
  void dispose() {
    MealPlanScreen.generateWeek.removeListener(_onGenerateWeek);
    MealPlanScreen.planWithFocus.removeListener(_onPlanWithFocus);
    super.dispose();
  }

  Future<void> _onPlanWithFocus() async {
    final focus = MealPlanScreen.planWithFocus.value;
    if (focus == null || !mounted || _generating) return;
    MealPlanScreen.planWithFocus.value = null;
    final data = await _future;
    if (!mounted || data.homeId == null) return;
    _focus = focus;
    try {
      await _askPlanRange(data);
    } finally {
      _focus = null;
    }
  }

  Future<void> _onGenerateWeek() async {
    final monday = MealPlanScreen.generateWeek.value;
    if (monday == null || !mounted || _generating) return;
    MealPlanScreen.generateWeek.value = null;
    _goToDay(monday);
    final data = await _future;
    if (!mounted || data.homeId == null) return;
    await _generatePlan(data, _weekStart, 7);
  }

  /// Recarga el plan (p. ej. tras añadir algo desde el "+" global).
  void refresh() => _reload();

  /// Preparados ya buscados en esta sesión (con o sin foto encontrada).
  static final Set<String> _readyPhotoTried = {};

  /// «Canelones» comprados hechos sin foto: se busca la del súper (como en
  /// la lista de la compra) y se guarda, en vez de enseñar un dibujo.
  Future<void> _fillReadyPhotos(String homeId, List<ReadyMeal> meals) async {
    final missing = [
      for (final m in meals)
        if ((m.imageUrl ?? '').isEmpty && _readyPhotoTried.add(m.id)) m,
    ];
    if (missing.isEmpty) return;
    final resolver = ProductPhotoResolver(_client);
    final store = HomeSupermarkets.lastKeys.isEmpty
        ? null
        : HomeSupermarkets.lastKeys.first;
    var found = false;
    for (final m in missing) {
      try {
        final url = await resolver.photoFor(
          homeId: homeId,
          name: m.name,
          supermarketKey: store,
        );
        if (url == null || url.isEmpty) continue;
        await _client
            .from('ready_meals')
            .update({'image_url': url})
            .eq('id', m.id);
        found = true;
      } catch (_) {
        // Sin red: se vuelve a intentar al abrir la app otra vez.
      }
    }
    if (found && mounted) _reload();
  }

  void _reload() {
    final f = _load();
    setState(() {
      _future = f;
    });
  }

  DateTime get _weekStart {
    final now = DateTime.now();
    // Lunes de la semana mostrada
    return DateTime(
      now.year,
      now.month,
      now.day - (now.weekday - 1) + 7 * _weekOffset,
    );
  }

  Future<_PlanData> _load() async {
    final user = _client.auth.currentUser;
    if (user == null) throw 'No autenticado';
    // Sin conexión se enseña la última copia guardada de cada consulta.
    final profile = await RowsCache.fetchOne(
      'plan_profile:${user.id}',
      () => _client.from('profiles').select().eq('id', user.id).maybeSingle(),
    );
    final homeId = profile?['home_id'] as String?;
    if (homeId == null) return _PlanData(homeId: null);
    unawaited(CalendarSync.sync(_client));

    final myProfile = NutritionProfile.fromMap(profile!);
    // Comidas activas (con % > 0)
    final activeMeals = NutritionProfile.splitOrder
        .where((k) => (myProfile.mealSplit[k] ?? 0) > 0)
        .toList();

    // Todos los perfiles del hogar, para calcular raciones por comida según
    // quién come en casa cada día. El usuario actual se muestra como "tú".
    final profilesRes = await RowsCache.fetch(
      'plan_members:$homeId',
      () => _client.from('profiles').select().eq('home_id', homeId),
    );
    final members = <HouseholdMember>[];
    // El plan de cocción (meal prep) solo se activa si ALGÚN perfil del hogar
    // cocina en modo 'mealprep'. En modo 'daily' no mostramos nada nuevo.
    var isMealPrep = myProfile.isMealPrep;
    var isAlternate = myProfile.isAlternate;
    for (final m in (profilesRes as List)) {
      final p = NutritionProfile.fromMap(m);
      if (p.isMealPrep) isMealPrep = true;
      if (p.isAlternate) isAlternate = true;
      final isMe = p.id == user.id;
      members.add(
        HouseholdMember(
          name: (p.fullName?.trim().isNotEmpty ?? false)
              ? p.fullName!.trim()
              : appL10n.someone,
          isMe: isMe,
          mealsAtHome: p.mealsAtHome,
        ),
      );
    }
    // Quien tiene el perfil privado no sale arriba, pero come igual: cuenta
    // como un adulto que come en casa siempre.
    final seen = {for (final m in (profilesRes as List)) '${m['id']}'};
    try {
      for (final r in await homeMemberRows(_client, homeId)) {
        if (seen.contains('${r['id']}')) continue;
        final n = (r['full_name'] as String?)?.trim() ?? '';
        members.add(
          HouseholdMember(
            name: n.isEmpty ? appL10n.someone : n.split(' ').first,
            isMe: r['id'] == user.id,
          ),
        );
      }
    } catch (_) {}
    // Personas sin cuenta (niños, quien no usa la app): un niño cuenta
    // menos y, los días que come en el comedor, no cuenta en la comida.
    final today = DateTime.now();
    final schools = await HomePeople(_client).schools(homeId);
    final kidSchools = <String, KidSchool>{};
    for (final p in await HomePeople(_client).loadPeople(homeId)) {
      final s = schools[p.id];
      if (s != null && !s.isEmpty && p.isMinorOn(today)) kidSchools[p.name] = s;
      members.add(
        HouseholdMember(
          name: p.name,
          portion: p.portionOn(today),
          mealsAtHome: schools[p.id]?.mealsAtHome(_weekStart) ?? const {},
        ),
      );
    }
    // Garantizamos al menos al usuario actual (si profiles no lo devolviera).
    if (!members.any((m) => m.isMe)) {
      members.add(
        HouseholdMember(
          name: (myProfile.fullName?.trim().isNotEmpty ?? false)
              ? myProfile.fullName!.trim()
              : appL10n.someone,
          isMe: true,
          mealsAtHome: myProfile.mealsAtHome,
        ),
      );
    }

    // Recetas del hogar
    final recRes = await RowsCache.fetch(
      'plan_recipes:$homeId',
      () => _client
          .from('recipes')
          .select('*, recipe_ingredients(name)')
          .eq('home_id', homeId)
          .order('created_at', ascending: false),
    );
    final recipes = (recRes as List).map((m) => Recipe.fromMap(m)).toList();
    final readyRes = await RowsCache.fetch(
      'plan_ready:$homeId',
      () => _client
          .from('ready_meals')
          .select()
          .eq('home_id', homeId)
          .order('created_at', ascending: false),
    );
    final readyMeals = [for (final m in readyRes as List) ReadyMeal.fromMap(m)];
    unawaited(_fillReadyPhotos(homeId, readyMeals));

    // Plan de esta semana, con las comidas que se repiten ya puestas.
    final start = _weekStart;
    final end = start.add(const Duration(days: 7));
    try {
      await PlanRepeats.fill(
        _client,
        homeId,
        end,
        servingsFor: (type, d) =>
            servingsCountForMeal(members, type, d.weekday),
      );
    } catch (_) {
      // Sin conexión, las repeticiones se ponen la próxima vez.
    }
    final startDay = start.toIso8601String().split('T').first;
    final planRes = await RowsCache.fetch(
      'plan_week:$homeId:$startDay',
      () => _client
          .from('meal_plan_entries')
          .select()
          .eq('home_id', homeId)
          .gte('plan_date', startDay)
          .lt('plan_date', end.toIso8601String().split('T').first),
    );
    final entries = (planRes as List)
        .map((m) => MealPlanEntry.fromMap(m))
        .toList();
    _cookedHere = await CookedMeals.load();
    // En tandas, las semanas siguientes pueden sacar del congelador lo que se
    // cocina en esta (planes de varias semanas).
    final later = !isMealPrep
        ? const <MealPlanEntry>[]
        : await _laterEntries(homeId, end);
    return _PlanData(
      homeId: homeId,
      kidSchools: kidSchools,
      activeMeals: activeMeals.isEmpty ? ['lunch', 'dinner'] : activeMeals,
      recipes: recipes,
      recipesById: {for (final r in recipes) r.id: r},
      readyById: {for (final r in readyMeals) r.id: r},
      entries: entries,
      laterEntries: later,
      members: members,
      isMealPrep: isMealPrep,
      // Si alguien cocina en lote, manda el lote.
      isAlternate: isAlternate && !isMealPrep,
      targetKcal: myProfile.targetCalories,
      prefs: switch (profile['dashboard_prefs']) {
        final Map m => DashboardPrefs.fromJson(Map<String, dynamic>.from(m)),
        _ => null,
      },
    );
  }

  /// Lo planificado para las 9 semanas siguientes (tandas que salen del
  /// congelador). Sin conexión, la última copia.
  Future<List<MealPlanEntry>> _laterEntries(String homeId, DateTime end) async {
    final from = end.toIso8601String().split('T').first;
    final to = end
        .add(const Duration(days: 63))
        .toIso8601String()
        .split('T')
        .first;
    try {
      final rows = await RowsCache.fetch(
        'plan_later:$homeId:$from',
        () => _client
            .from('meal_plan_entries')
            .select()
            .eq('home_id', homeId)
            .gte('plan_date', from)
            .lt('plan_date', to),
      );
      return [for (final m in rows) MealPlanEntry.fromMap(m)];
    } catch (_) {
      return const [];
    }
  }

  /// ¿Para cuánto tiempo hacer el plan? Una semana, dos, un mes o las fechas
  /// que se elijan. Empieza en el lunes de la semana que se está viendo.
  Future<void> _askPlanRange(_PlanData data) async {
    final weeks = await showModalBottomSheet<int>(
      context: context,
      backgroundColor: AppColors.cream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
      ),
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 4),
              child: Text(
                context.l.planHowLong,
                style: AppTextStyles.sheetTitle,
              ),
            ),
            if (_focus case final f?)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 0, 20, 4),
                child: Text(
                  context.l.planFocusOn(f.name),
                  style: AppTextStyles.bodyMuted,
                ),
              ),
            for (final (n, label) in [
              (1, context.l.thisWeek),
              (2, context.l.planWeeks(2)),
              (4, context.l.planMonth4),
            ])
              ListTile(
                leading: Icon(
                  Icons.date_range_rounded,
                  color: AppColors.woodDark,
                ),
                title: Text(label),
                onTap: () => Navigator.of(ctx).pop(n),
              ),
            ListTile(
              leading: Icon(
                Icons.edit_calendar_rounded,
                color: AppColors.woodDark,
              ),
              title: Text(context.l.planPickDates),
              onTap: () => Navigator.of(ctx).pop(0),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
    if (!mounted || weeks == null) return;
    if (weeks > 0) {
      return _generatePlan(data, _weekStart, weeks * 7);
    }
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final range = await showDateRangePicker(
      context: context,
      firstDate: today,
      lastDate: today.add(const Duration(days: 365)),
      helpText: context.l.planDates,
    );
    if (range == null || !mounted) return;
    final days = calendarDays(range.start, range.end) + 1;
    if (days > 62) {
      _showMiau(context.l.planMaxTwoMonths);
      return;
    }
    await _generatePlan(data, range.start, days);
  }

  Future<void> _generatePlan(_PlanData data, DateTime start, int days) async {
    setState(() => _generating = true);
    // Hacer el plan tarda unos segundos: se dice qué está haciendo.
    final step = ValueNotifier<String>(context.l.pgStepRecipes);
    final nav = Navigator.of(context);
    var dialogOpen = true;
    unawaited(
      showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => PopScope(
          canPop: false,
          child: AlertDialog(
            content: Row(
              children: [
                const SizedBox(
                  width: 28,
                  height: 28,
                  child: CircularProgressIndicator(strokeWidth: 3),
                ),
                const SizedBox(width: 18),
                Expanded(
                  child: ValueListenableBuilder<String>(
                    valueListenable: step,
                    builder: (_, text, _) =>
                        Text(text, style: AppTextStyles.bodyStrong),
                  ),
                ),
              ],
            ),
          ),
        ),
      ).whenComplete(() => dialogOpen = false),
    );
    void closeDialog() {
      if (dialogOpen) {
        dialogOpen = false;
        nav.pop();
      }
    }

    var missing = <String, int>{};
    try {
      // Peso por receta a partir del feedback histórico.
      final fbRes = await _client
          .from('meal_plan_feedback')
          .select('recipe_id, action')
          .eq('home_id', data.homeId!);
      final scores = <String, int>{};
      for (final f in (fbRes as List)) {
        final id = f['recipe_id'] as String;
        scores[id] = (scores[id] ?? 0) + (f['action'] == 'accepted' ? 1 : -1);
      }
      // "Planificar con estas": mucho más probables que el resto (los huecos
      // que no cubran se llenan con las demás).
      for (final id in _focus?.ids ?? const <String>{}) {
        scores[id] = (scores[id] ?? 0) + 12;
      }

      // Platos ya congelados disponibles (kind='dish' en Congelador con receta).
      // Cada uno da para 'quantity' comidas de hogar. Los priorizamos.
      // También las bolsas para cocinar (cada bolsa, una comida) y lo
      // envuelto uno a uno (burritos). Se filtra
      // aquí y no en la consulta para no depender de la columna nueva.
      final freezerRes = await _client
          .from('inventory_items')
          .select()
          .eq('home_id', data.homeId!)
          .eq('category', 'Congelador')
          .not('recipe_id', 'is', null)
          .order('best_before', ascending: true, nullsFirst: false);
      // Cola de "comidas congeladas" disponibles: {recipeId, itemId} por unidad.
      final freezerQueue = <_FrozenMeal>[];
      for (final f in (freezerRes as List)) {
        if (f['kind'] != 'dish' &&
            f['freezer_role'] != 'kit' &&
            f['freezer_role'] != 'wrapped') {
          continue;
        }
        final recipeId = f['recipe_id'] as String?;
        final itemId = f['id'] as String;
        final qty = (f['quantity'] as num?)?.toDouble() ?? 0;
        if (recipeId == null) continue;
        for (var i = 0; i < qty.floor(); i++) {
          freezerQueue.add(_FrozenMeal(recipeId: recipeId, itemId: itemId));
        }
      }

      final frozenRecipeIds = freezerQueue.map((f) => f.recipeId).toSet();

      // Solo recetas que se pueden hacer con los aparatos que tiene y que
      // nadie de casa tenga prohibidas (alergias, dieta) ni, si hay donde
      // elegir, que no le gusten.
      final limits = await HomeFoodRestrictions.load(_client);
      // Las recetas nuevas de una semana con IA que aún no se han quedado no
      // entran en el plan automático.
      final allowed = limits.safeRecipes([
        for (final r in data.recipes)
          // Las piezas de congelador (arroz en raciones, salsas) no son una
          // comida por sí solas.
          if (!r.trial && !r.isFreezerPiece) r,
      ]);
      final cookable = allowed
          .where((r) => data.prefs.canCook(r.appliance))
          .toList();
      final hints = await PlanHints.load(_client, data.homeId!);
      // Con "Según mi calendario", lo ocupado de cada día. Se guarda para que
      // el día de cocina en lote no cambie hasta rehacer el plan.
      var prefs = PlanPrefs.current.value;
      if (prefs.busyAware && !kIsWeb) {
        final loads = await CalendarSync.dayLoads(start, days);
        final keep = CalendarSync.dayKey(
          DateTime.now().subtract(const Duration(days: 14)),
        );
        prefs = prefs.copyWith(
          dayLoads: {
            for (final e in prefs.dayLoads.entries)
              if (e.key.compareTo(keep) >= 0) e.key: e.value,
            ...loads,
          },
        );
        await PlanPrefs.save(prefs);
      }
      if (mounted) step.value = context.l.pgStepWeek;
      final planner = MealPlanner();
      final plan = planner.generate(
        startDate: start,
        days: days,
        mealTypes: PlanPrefs.current.value.planned(data.activeMeals),
        recipes: cookable.isEmpty ? allowed : cookable,
        scoreByRecipe: scores,
        frozenRecipeIds: frozenRecipeIds,
        energyLevel: _energyLevel,
        batch: data.isMealPrep,
        expiringIngredients: hints.expiring,
        costPerServing: hints.costPerServing,
        budgetPressure: hints.budgetPressure,
        dayLoads: prefs.busyAware ? prefs.dayLoads : const {},
        targetKcal: data.targetKcal,
      );
      if (data.isAlternate) {
        applyLeftovers(plan, start, PlanPrefs.current.value.leftoverMeals);
      }
      // De viaje no se come en casa: esos días se quedan sin plan.
      AwayTrip? trip;
      try {
        trip = await HomeExtras(_client).trip(data.homeId!);
      } catch (_) {}
      if (trip != null) plan.removeWhere((d, _) => trip!.covers(d));

      // Borrar el plan anterior de esas fechas y guardar el nuevo.
      final end = start.add(Duration(days: days));
      // Las comidas que se repiten se quedan y el plan llena el resto.
      await _client
          .from('meal_plan_entries')
          .delete()
          .eq('home_id', data.homeId!)
          .isFilter('repeat_id', null)
          .gte('plan_date', start.toIso8601String().split('T').first)
          .lt('plan_date', end.toIso8601String().split('T').first);
      await PlanRepeats.fill(
        _client,
        data.homeId!,
        end,
        servingsFor: (type, d) =>
            servingsCountForMeal(data.members, type, d.weekday),
      );
      if (trip != null) {
        // Tampoco las comidas que se repiten.
        await _client
            .from('meal_plan_entries')
            .delete()
            .eq('home_id', data.homeId!)
            .gte('plan_date', trip.from.toIso8601String().split('T').first)
            .lte('plan_date', trip.until.toIso8601String().split('T').first);
      }
      // Las comidas con invitados se quedan con sus platos y raciones.
      try {
        await HomeExtras(_client).refillPlan(data.homeId!, start, end);
      } catch (_) {}
      final keptRes = await _client
          .from('meal_plan_entries')
          .select('plan_date, meal_type')
          .eq('home_id', data.homeId!)
          .gte('plan_date', start.toIso8601String().split('T').first)
          .lt('plan_date', end.toIso8601String().split('T').first);
      final kept = {
        for (final k in keptRes as List) '${k['plan_date']}|${k['meal_type']}',
      };

      // Recetas que SÍ tienen platos congelados, para preferir usarlas primero.
      final frozenByRecipe = <String, List<_FrozenMeal>>{};
      for (final fm in freezerQueue) {
        frozenByRecipe.putIfAbsent(fm.recipeId, () => []).add(fm);
      }

      // Plan en tandas de varias semanas: lo que se congela bien se cocina la
      // primera semana que sale y las siguientes veces sale del congelador.
      final stockFreezer = data.isMealPrep && days > 7;
      final firstCookWeek = <String, DateTime>{};
      DateTime monday(DateTime d) =>
          DateTime(d.year, d.month, d.day - (d.weekday - 1));

      final rows = <Map<String, dynamic>>[];
      plan.forEach((date, meals) {
        meals.forEach((type, recipeId) {
          final day = date.toIso8601String().split('T').first;
          if (kept.contains('$day|$type')) return;
          // Si hay una unidad congelada de esta receta, la usamos (del congelador).
          _FrozenMeal? frozen;
          final pool = frozenByRecipe[recipeId];
          if (pool != null && pool.isNotEmpty) {
            frozen = pool.removeAt(0);
          }
          var fromFreezer = frozen != null;
          if (!fromFreezer &&
              stockFreezer &&
              (data.recipesById[recipeId]?.freezesWell ?? false)) {
            final week = firstCookWeek.putIfAbsent(
              recipeId,
              () => monday(date),
            );
            fromFreezer = monday(date).isAfter(week);
          }
          // Raciones = personas que comen en casa ese día/comida.
          final servings = servingsCountForMeal(
            data.members,
            type,
            date.weekday,
          );
          rows.add(
            MealPlanEntry(
              homeId: data.homeId!,
              date: date,
              mealType: type,
              recipeId: recipeId,
              fromFreezer: fromFreezer,
              inventoryItemId: frozen?.itemId,
              servings: servings,
            ).toMap(),
          );
        });
      });
      if (_energyLevel <= 0) _useReadyMains(data, rows);
      rows.addAll(
        _dessertRows(data, [
          for (final d in plan.keys)
            for (final t in PlanPrefs.current.value.dessertWith)
              if (plan[d]!.containsKey(t) ||
                  kept.contains('${d.toIso8601String().split('T').first}|$t'))
                (d, t),
        ]),
      );
      if (rows.isNotEmpty) {
        await _client.from('meal_plan_entries').insert(rows);
      }
      // Comidas que se quedaron sin nada por falta de recetas.
      final filled = {
        ...kept,
        for (final r in rows) '${r['plan_date']}|${r['meal_type']}',
      };
      for (var i = 0; i < days; i++) {
        final d = start.add(Duration(days: i));
        if (trip?.covers(d) ?? false) continue;
        final day = d.toIso8601String().split('T').first;
        for (final t in PlanPrefs.current.value.planned(data.activeMeals)) {
          if (!filled.contains('$day|$t')) missing[t] = (missing[t] ?? 0) + 1;
        }
      }
      _reload();
      if (rows.isNotEmpty) {
        if (mounted) step.value = context.l.pgStepShopping;
        await _fillShoppingFromPlan(data.homeId!, start, end);
        // Lo congelado ya está pagado: solo cuenta lo que hay que cocinar.
        var cost = 0.0;
        for (final r in rows) {
          if (r['from_freezer'] == true) continue;
          cost +=
              (hints.costPerServing[r['recipe_id']] ?? 0) *
              ((r['servings'] as num?) ?? 1);
        }
        if (cost > 0 && mounted) {
          _showMiau(context.l.planCostEstimate(money(cost, decimals: 0)));
        }
      }
      closeDialog();
      if (rows.isNotEmpty && mounted) {
        Celebrate.show(context, size: 220, image: 'assets/images/fin_plan.png');
      }
      if (missing.isNotEmpty && mounted) _explainEmpty(missing);
      await _offerRemoveOldTapers(data.homeId!, start, end);
    } catch (e) {
      closeDialog();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(friendlyError(e)),
            backgroundColor: AppColors.expired,
          ),
        );
      }
    } finally {
      closeDialog();
      step.dispose();
      if (mounted) setState(() => _generating = false);
    }
  }

  /// Dice qué comidas se quedaron vacías por falta de recetas y ofrece
  /// ideas, en vez de dejar huecos sin explicar.
  void _explainEmpty(Map<String, int> missing) {
    final total = missing.values.fold<int>(0, (a, b) => a + b);
    final meals = [
      for (final t in missing.keys) context.l.mealType(t).toLowerCase(),
    ].join(', ');
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        duration: const Duration(seconds: 8),
        content: Text(context.l.pgEmpty(total, meals)),
        action: SnackBarAction(
          label: context.l.pgEmptyAction,
          onPressed: () => Navigator.of(context).push(
            MaterialPageRoute(builder: (_) => const DiscoverRecipesScreen()),
          ),
        ),
      ),
    );
  }

  /// Al rehacer el plan, los tápers del plan anterior que siguen en la nevera
  /// ya no se darían por comidos nunca: se pregunta si quitarlos.
  Future<void> _offerRemoveOldTapers(
    String homeId,
    DateTime from,
    DateTime to,
  ) async {
    final old = await TaperSync.orphans(_client, homeId, from, to);
    if (old.isEmpty || !mounted) return;
    final remove = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(ctx.l.planOldTapersTitle),
        content: Text(
          ctx.l.planOldTapersBody(
            old.length,
            old.map((t) => t.name).join(', '),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(ctx.l.planOldTapersKeep),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(ctx.l.remove),
          ),
        ],
      ),
    );
    if (remove != true) return;
    await _client.from('inventory_items').delete().inFilter('id', [
      for (final t in old) t.id,
    ]);
  }

  /// Un postre como segundo plato de cada comida de [meals], rotando entre
  /// las recetas de postre del hogar para no repetir el mismo cada día.
  /// Con "Cocinar poco" y preparados de confianza, los postres son esos
  /// preparados en vez de recetas.
  List<Map<String, dynamic>> _dessertRows(
    _PlanData data,
    List<(DateTime, String)> meals,
  ) {
    final ready = _energyLevel <= 0
        ? [
            for (final r in data.readyById.values)
              if (r.trusted && r.isDessert) r.id,
          ]
        : const <String>[];
    final desserts = ready.isNotEmpty
        ? ready
        : [
            for (final r in data.recipes)
              if (r.mealTypes.contains('dessert')) r.id,
          ];
    if (desserts.isEmpty) return const [];
    desserts.shuffle();
    var i = 0;
    return [
      for (final (date, type) in meals)
        () {
          final id = desserts[i++ % desserts.length];
          return MealPlanEntry(
            homeId: data.homeId!,
            date: date,
            mealType: type,
            recipeId: ready.isEmpty ? id : null,
            readyMealId: ready.isEmpty ? null : id,
            servings: servingsCountForMeal(data.members, type, date.weekday),
            position: 1,
          ).toMap();
        }(),
    ];
  }

  /// "Cocinar poco": hasta dos cenas por semana (miércoles y sábado) son un
  /// preparado de confianza en vez de cocinar. Solo cenas que se cocinan.
  void _useReadyMains(_PlanData data, List<Map<String, dynamic>> rows) {
    final mains = [
      for (final r in data.readyById.values)
        if (r.trusted && !r.isDessert) r.id,
    ]..shuffle();
    if (mains.isEmpty) return;
    var i = 0;
    for (final row in rows) {
      final weekday = DateTime.parse(row['plan_date'] as String).weekday;
      if (row['meal_type'] == 'dinner' &&
          row['from_freezer'] != true &&
          (weekday == DateTime.wednesday || weekday == DateTime.saturday)) {
        row['recipe_id'] = null;
        row['ready_meal_id'] = mains[i++ % mains.length];
      }
    }
  }

  /// Guarda la semana que se ve como favorita, con el nombre que elija.
  Future<void> _saveWeek(_PlanData data) async {
    final homeId = data.homeId;
    if (homeId == null) return;
    final name = await showDialog<String>(
      context: context,
      builder: (_) => _NameDialog(
        initial: context.l.swDefaultName(
          DateFormat.MMMd(_locale).format(_weekStart),
        ),
      ),
    );
    if (name == null || name.trim().isEmpty || !mounted) return;
    try {
      await SavedWeeks(_client).save(homeId, name, data.entries);
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l.swSaved(name.trim()))));
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(friendlyError(e))));
    }
  }

  /// "Semanas listas": recetas nuevas para quien vive en casa, sin depender
  /// de las guardadas, con un tema (barata, rápida…) o equilibrada sin más.
  /// Sustituye la semana que se ve (salvo lo que se repite) y rehace la
  /// compra.
  Future<void> _balancedWeek(_PlanData data) async {
    final homeId = data.homeId;
    if (homeId == null) return;
    final theme = await showPlanThemeSheet(context);
    if (theme == null || !mounted) return;
    final themeName = context.l.ptName(camelKey(theme));
    final start = _weekStart;
    final nav = Navigator.of(context, rootNavigator: true);
    var open = true;
    unawaited(
      showDialog<void>(
        context: context,
        barrierDismissible: false,
        builder: (ctx) => AlertDialog(
          content: Row(
            children: [
              const CircularProgressIndicator(),
              const SizedBox(width: 16),
              Expanded(child: Text(ctx.l.ptWorking(themeName))),
            ],
          ),
        ),
      ).whenComplete(() => open = false),
    );
    try {
      final service = BalancedWeekService(_client);
      final hints = await PlanHints.load(_client, homeId);
      final week = await service.request(
        meals: PlanPrefs.current.value.planned(data.activeMeals),
        avoid: [for (final r in data.recipes) r.title],
        // "Con lo de casa" mira toda la despensa; el resto, lo que caduca.
        pantry: theme == 'pantry'
            ? await _pantryNames(homeId)
            : hints.expiring.take(25).toList(),
        appliances: data.prefs.appliances?.toList() ?? const [],
        theme: theme,
      );
      final n = await service.apply(
        week: week,
        homeId: homeId,
        monday: start,
        servingsFor: (type, weekday) =>
            servingsCountForMeal(data.members, type, weekday),
      );
      if (open) nav.pop();
      _reload();
      if (n > 0) {
        await _fillShoppingFromPlan(
          homeId,
          start,
          start.add(const Duration(days: 7)),
        );
      }
      if (!mounted) return;
      await showDialog<void>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(ctx.l.bwDoneTitle(n)),
          content: Text(
            [
              if (week.summary.isNotEmpty) week.summary,
              ctx.l.bwDoneHint,
            ].join('\n\n'),
          ),
          actions: [
            FilledButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(ctx.l.close),
            ),
          ],
        ),
      );
    } catch (e) {
      if (open) nav.pop();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(friendlyError(e)),
          backgroundColor: AppColors.expired,
        ),
      );
    }
  }

  /// Lo que hay en casa (nombres), lo que caduca antes primero.
  Future<List<String>> _pantryNames(String homeId) async {
    try {
      final rows = await _client
          .from('inventory_items')
          .select()
          .eq('home_id', homeId);
      final items = [
        for (final r in rows as List)
          InventoryItem.fromMap(Map<String, dynamic>.from(r)),
      ];
      return pantryNamesForIdeas(items, max: 80);
    } catch (_) {
      return const [];
    }
  }

  /// Semanas guardadas: tocar una la pone en la semana que se ve (solo los
  /// huecos o toda la semana); luego se cambia a mano lo que se quiera.
  Future<void> _openSavedWeeks(_PlanData data) async {
    final homeId = data.homeId;
    if (homeId == null) return;
    final service = SavedWeeks(_client);
    List<SavedWeek> weeks;
    try {
      weeks = await service.list(homeId);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(friendlyError(e))));
      return;
    }
    if (!mounted) return;
    final picked = await showModalBottomSheet<SavedWeek>(
      context: context,
      useSafeArea: true,
      backgroundColor: AppColors.card,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(ctx.l.swSavedWeeks, style: AppTextStyles.headline),
                const SizedBox(height: 4),
                Text(
                  weeks.isEmpty ? ctx.l.swEmpty : ctx.l.swPickHint,
                  style: TextStyle(color: AppColors.inkMuted),
                ),
                const SizedBox(height: 8),
                for (final w in weeks)
                  ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.bookmark_rounded),
                    title: Text(w.name),
                    subtitle: Text(ctx.l.swMeals(w.meals.length)),
                    onTap: () => Navigator.pop(ctx, w),
                    trailing: IconButton(
                      tooltip: ctx.l.delete,
                      icon: const Icon(Icons.delete_outline_rounded),
                      onPressed: () async {
                        await service.delete(w.id);
                        setSheet(() => weeks.remove(w));
                      },
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
    if (picked == null || !mounted) return;
    final hasMeals = data.entries.any((e) => !e.skipped);
    var replace = false;
    if (hasMeals) {
      final choice = await showDialog<bool>(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text(ctx.l.swApplyTitle(picked.name)),
          content: Text(ctx.l.swApplyHint),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(ctx.l.cancel),
            ),
            TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: Text(ctx.l.swFillEmpty),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(ctx.l.swReplace),
            ),
          ],
        ),
      );
      if (choice == null) return;
      replace = choice;
    }
    try {
      final start = _weekStart;
      final n = await service.apply(
        week: picked,
        homeId: homeId,
        monday: start,
        replace: replace,
        knownRecipes: data.recipesById.keys.toSet(),
        servingsFor: (type, weekday) =>
            servingsCountForMeal(data.members, type, weekday),
      );
      _reload();
      if (n > 0) {
        await _fillShoppingFromPlan(
          homeId,
          start,
          start.add(const Duration(days: 7)),
        );
      } else if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(context.l.swNothingToAdd)));
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(friendlyError(e))));
    }
  }

  /// La lista de la compra se hace sola con el plan nuevo: lo que piden las
  /// recetas menos lo que ya hay en casa, con foto de cada producto.
  Future<void> _fillShoppingFromPlan(
    String homeId,
    DateTime from,
    DateTime to,
  ) async {
    try {
      final service = PlanShoppingService(_client);
      final added = await service.syncFromPlan(
        homeId: homeId,
        from: from,
        to: to,
      );
      if (added.isNotEmpty) {
        unawaited(service.fillMissingPhotos(homeId, added));
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            added.isEmpty
                ? context.l.planReadyAllHome
                : context.l.planListReady(added.length),
          ),
          persist: false,
          action: added.isEmpty
              ? null
              : SnackBarAction(
                  label: context.l.view,
                  onPressed: _openShoppingTab,
                ),
        ),
      );
    } catch (e) {
      debugPrint('MealPlanScreen._fillShoppingFromPlan error: $e');
    }
  }

  /// La lista está en la pestaña Compra: se va allí en vez de abrir otra
  /// copia encima (al volver atrás no se perdía nadie en dos listas).
  void _openShoppingTab() {
    final shell = MainShell.current;
    if (shell == null) {
      Navigator.of(
        context,
      ).push(MaterialPageRoute(builder: (_) => const ShoppingListScreen()));
      return;
    }
    Navigator.of(context).popUntil((r) => r.isFirst);
    shell.openShopping();
  }

  /// Marca una comida como "hoy como fuera" (skip) o la reactiva.
  ///
  /// Al marcar "fuera" no se pierde el plato: el cerebro ([PlanAdjuster]) lo
  /// recoloca al primer hueco posterior libre del mismo tipo de comida y Miau
  /// explica qué hizo. Al reactivar simplemente se vuelve a dejar activo.
  Future<void> _toggleSkip(_PlanData data, MealPlanEntry e) async {
    if (e.id == null) return;
    final willSkip = !e.skipped;
    try {
      if (!willSkip) {
        // Reactivar: dejamos la comida de nuevo activa.
        await _mealQuery(
          data,
          e,
          _client.from('meal_plan_entries').update({'skipped': false}),
        );
        if (mounted) {
          _showMiau(context.l.planBackInPlan);
        }
        _reload();
        return;
      }

      // Marcar "fuera" + reajuste con la lógica pura del cerebro.
      final slots = _buildSlots(data);
      final before = {for (final s in slots) s.id: s};
      final adjustment = const PlanAdjuster().adjustForSkipped(slots, e.id!);

      // Metadatos del congelador del plato que se mueve (el del origen). Al
      // recolocarlo, deben VIAJAR al día destino y limpiarse en el origen, para
      // que no queden `from_freezer`/`inventory_item_id` huérfanos apuntando a
      // un plato que ya no está ahí. Las raciones NO viajan: cada día conserva
      // las suyas (calculadas para quién come en casa ese día).
      final movedToDate = adjustment.movedToDate;
      final movedFromFreezer = e.fromFreezer;
      final movedInventoryItemId = e.inventoryItemId;

      // Persistir solo las entradas que cambiaron (recipe_id/skipped y, si
      // procede, los metadatos del congelador).
      for (final slot in adjustment.slots) {
        final prev = before[slot.id];
        if (prev == null) continue;
        final recipeChanged = prev.recipeId != slot.recipeId;
        final skipChanged = prev.skipped != slot.skipped;
        final isOrigin = slot.id == e.id;
        final isDestination =
            movedToDate != null &&
            _isSameDay(slot.date, movedToDate) &&
            slot.mealType == e.mealType &&
            slot.recipeId == adjustment.movedRecipeId;
        if (!recipeChanged && !skipChanged && !isOrigin && !isDestination) {
          continue;
        }
        final update = <String, dynamic>{
          'recipe_id': slot.recipeId,
          'skipped': slot.skipped,
        };
        if (isOrigin) {
          // El plato deja de estar en el origen: limpiamos su vínculo con el
          // congelador/inventario para no dejar datos colgando.
          update['from_freezer'] = false;
          update['inventory_item_id'] = null;
        } else if (isDestination) {
          // El plato (y su posible origen congelado) viaja al destino.
          update['from_freezer'] = movedFromFreezer;
          update['inventory_item_id'] = movedInventoryItemId;
        }
        await _client
            .from('meal_plan_entries')
            .update(update)
            .eq('id', slot.id!);
      }

      // Los demás platos de esa comida (postre...) también se comen fuera.
      await _mealQuery(
        data,
        e,
        _client.from('meal_plan_entries').update({'skipped': true}),
      ).neq('id', e.id!);

      if (mounted) {
        final title = data.recipesById[adjustment.movedRecipeId]?.title;
        _showMiau(miauMoveMessage(adjustment, recipeTitle: title));
      }
      _reload();
    } catch (err) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(friendlyError(err)),
            backgroundColor: AppColors.expired,
          ),
        );
      }
    }
  }

  // --- EDICIÓN MANUAL DEL PLAN ----------------------------------------------

  /// Menú de acciones al tocar una comida del plan: cambiar receta, quitarla
  /// del plan o marcarla como fuera/en casa.
  Future<void> _openEntryActions(_PlanData data, MealPlanEntry e) async {
    final recipe = data.recipesById[e.recipeId];
    // Los platos extra van con su comida: quién come, fuera y repetir se
    // deciden en el plato principal.
    final extra = _dishesOf(data, e).first != e;
    final action = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.cream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
      ),
      builder: (ctx) => SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
                child: Text(
                  context.l.planEntryTitle(
                    context.l.mealType(e.mealType),
                    e.recipeId == null && e.readyMealId == null
                        ? context.l.planNoRecipe
                        : _dishTitle(data, e),
                  ),
                  style: AppTextStyles.sheetTitle,
                ),
              ),
              if (recipe != null)
                ListTile(
                  leading: Icon(
                    Icons.menu_book_rounded,
                    color: AppColors.inkMuted,
                  ),
                  title: Text(context.l.kindSeeRecipe),
                  onTap: () => Navigator.of(ctx).pop('open'),
                ),
              ListTile(
                leading: Icon(
                  Icons.swap_horiz_rounded,
                  color: AppColors.inkMuted,
                ),
                title: Text(context.l.planChangeRecipe),
                onTap: () => Navigator.of(ctx).pop('change'),
              ),
              // En el estilo cálido «Añadir otro plato» vive aquí, no en cada
              // tarjeta.
              if (AppColors.warm && !e.skipped && !extra)
                ListTile(
                  leading: Icon(Icons.add_rounded, color: AppColors.inkMuted),
                  title: Text(context.l.planAddDish),
                  onTap: () => Navigator.of(ctx).pop('dish'),
                ),
              if (data.members.length > 1 && !e.skipped && !extra)
                ListTile(
                  leading: Icon(
                    Icons.people_outline_rounded,
                    color: AppColors.inkMuted,
                  ),
                  title: Text(context.l.planWhoEats),
                  onTap: () => Navigator.of(ctx).pop('who'),
                ),
              if (!extra)
                ListTile(
                  leading: Icon(
                    e.skipped ? Icons.restore : Icons.no_meals_outlined,
                    color: AppColors.inkMuted,
                  ),
                  title: Text(
                    e.skipped ? context.l.planMarkHome : context.l.planMarkOut,
                  ),
                  onTap: () => Navigator.of(ctx).pop('skip'),
                ),
              if (!extra && e.repeatId != null)
                ListTile(
                  leading: Icon(
                    Icons.repeat_on_rounded,
                    color: AppColors.inkMuted,
                  ),
                  title: Text(context.l.planStopRepeat),
                  subtitle: Text(context.l.planStopRepeatHint),
                  onTap: () => Navigator.of(ctx).pop('unrepeat'),
                )
              else if (!extra && recipe != null && e.id != null)
                ListTile(
                  leading: Icon(
                    Icons.repeat_rounded,
                    color: AppColors.inkMuted,
                  ),
                  title: Text(context.l.planRepeat),
                  subtitle: Text(context.l.planRepeatHint),
                  onTap: () => Navigator.of(ctx).pop('repeat'),
                ),
              ListTile(
                leading: Icon(Icons.delete_outline, color: AppColors.expired),
                title: Text(context.l.planRemove),
                onTap: () => Navigator.of(ctx).pop('remove'),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
    if (!mounted || action == null) return;
    switch (action) {
      case 'open':
        await Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (_) => RecipeDetailScreen(
              recipe: recipe!,
              servings: e.servings,
              heroTag: AppColors.warm && e.id != null ? 'plan-${e.id}' : null,
            ),
          ),
        );
        _reload();
        break;
      case 'change':
        await _changeRecipe(data, e);
        break;
      case 'dish':
        await _addDish(data, e);
        break;
      case 'who':
        await _chooseDiners(data, e);
        break;
      case 'skip':
        await _toggleSkip(data, e);
        break;
      case 'remove':
        await _removeEntry(e, data.recipesById[e.recipeId]?.title);
        break;
      case 'repeat':
        await _repeatEntry(data, e);
        break;
      case 'unrepeat':
        try {
          await PlanRepeats.stop(_client, e.repeatId!);
          _reload();
        } catch (err) {
          _showError(err);
        }
        break;
    }
  }

  /// Repite esta comida cada N días, hasta una fecha o para siempre.
  Future<void> _repeatEntry(_PlanData data, MealPlanEntry e) async {
    var every = 1;
    int? months; // null = para siempre
    final ok = await showModalBottomSheet<bool>(
      context: context,
      backgroundColor: AppColors.cream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) {
          Widget chip(String label, bool selected, VoidCallback onTap) =>
              ChoiceChip(
                label: Text(label),
                selected: selected,
                onSelected: (_) => setSheet(onTap),
              );
          Widget label(String text) => Padding(
            padding: const EdgeInsets.only(top: 16, bottom: 8),
            child: Text(
              text,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: AppColors.inkMuted,
              ),
            ),
          );
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l.planRepeatTitle(context.l.mealType(e.mealType)),
                    style: AppTextStyles.sheetTitle,
                  ),
                  label(context.l.planHowOften),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final (n, text) in [
                        (1, context.l.planEveryDays(1)),
                        (2, context.l.planEveryDays(2)),
                        (3, context.l.planEveryDays(3)),
                        (7, context.l.planEveryWeeks(1)),
                        (14, context.l.planEveryWeeks(2)),
                      ])
                        chip(text, every == n, () => every = n),
                    ],
                  ),
                  label(context.l.planUntilWhen),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final (n, text) in [
                        (null, context.l.planForever),
                        (1, context.l.planMonths(1)),
                        (3, context.l.planMonths(3)),
                      ])
                        chip(text, months == n, () => months = n),
                    ],
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: TactileButton(
                      label: context.l.planRepeat,
                      icon: Icons.repeat_rounded,
                      onPressed: () => Navigator.of(ctx).pop(true),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
    if (ok != true || !mounted) return;
    try {
      await PlanRepeats.create(
        _client,
        homeId: data.homeId!,
        entryId: e.id!,
        recipeId: e.recipeId!,
        mealType: e.mealType,
        start: e.date,
        everyDays: every,
        end: months == null
            ? null
            : DateTime(e.date.year, e.date.month + months!, e.date.day),
      );
      if (mounted) _showMiau(context.l.planRepeatDone);
      _reload();
    } catch (err) {
      _showError(err);
    }
  }

  /// Quién come esta comida (p. ej. alguien come fuera ese día). Guarda las
  /// raciones y el plan de cocina en lote se recalcula con ellas. Si no come
  /// nadie, la comida pasa a "fuera" y se recoloca.
  Future<void> _chooseDiners(_PlanData data, MealPlanEntry e) async {
    final eating = [
      for (final m in data.members) m.eatsAtHome(e.mealType, e.date.weekday),
    ];
    final ok = await showModalBottomSheet<bool>(
      context: context,
      backgroundColor: AppColors.cream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) => SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 4),
                child: Text(
                  context.l.planWhoAtHome,
                  style: AppTextStyles.sheetTitle,
                ),
              ),
              for (var i = 0; i < data.members.length; i++)
                CheckboxListTile(
                  value: eating[i],
                  activeColor: AppColors.woodDark,
                  title: Text(_capitalize(data.members[i].label)),
                  onChanged: (v) => setSheet(() => eating[i] = v ?? false),
                ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () => Navigator.of(ctx).pop(true),
                    child: Text(context.l.save),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
    if (ok != true || !mounted) return;
    final count = eating.where((x) => x).length;
    if (count == 0) return _toggleSkip(data, e);
    try {
      await _mealQuery(
        data,
        e,
        _client.from('meal_plan_entries').update({'servings': count}),
      );
      _reload();
    } catch (err) {
      _showError(err);
    }
  }

  /// Elige el calendario del móvil donde se pasan comidas y tareas.
  Future<Calendar?> _pickCalendar(BuildContext ctx) async {
    final cals = await CalendarSync.writableCalendars();
    if (!ctx.mounted) return null;
    if (cals.isEmpty) {
      ScaffoldMessenger.of(
        ctx,
      ).showSnackBar(SnackBar(content: Text(ctx.l.planCalendarPermission)));
      return null;
    }
    return showModalBottomSheet<Calendar>(
      context: ctx,
      backgroundColor: AppColors.cream,
      builder: (c) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            for (final cal in cals)
              ListTile(
                leading: Icon(Icons.circle, color: cal.color, size: 14),
                title: Text(cal.name),
                onTap: () => Navigator.pop(c, cal),
              ),
          ],
        ),
      ),
    );
  }

  String _capitalize(String s) =>
      s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);

  /// Ajustes del plan, a un toque pero fuera de la vista: qué comidas se ven,
  /// a qué hora, ayuno, calendario y si se cocina en tanda.
  Future<void> _openPlanSettings(_PlanData data) async {
    var prefs = PlanPrefs.current.value;
    final hidden = {...prefs.hidden};
    final times = {...prefs.times};
    final dessertWith = {...prefs.dessertWith};
    var fast = prefs.fastHours;
    var calendarId = prefs.calendarId;
    var busyAware = prefs.busyAware;
    String? calendarName;
    final oldMode = data.isMealPrep
        ? 'mealprep'
        : data.isAlternate
        ? 'alternate'
        : 'daily';
    // "En lote" solo si se usa la cocina en lote (o ya se está en ese modo).
    final withBatch =
        data.prefs.isModuleEnabled(HomeModule.batchCooking) ||
        oldMode == 'mealprep';
    final modes = ['daily', 'alternate', if (withBatch) 'mealprep'];
    var mode = oldMode;
    final leftover = {...prefs.leftoverMeals};
    const fasts = [null, 12, 14, 16];
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: AppColors.cream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) {
          final draft = prefs.copyWith(times: times, fastHours: () => fast);
          final window = draft.eatingWindow;
          Widget mealSwitch(String type) => SwitchListTile(
            value: !hidden.contains(type),
            title: Text(context.l.mealType(type)),
            onChanged: (v) =>
                setSheet(() => v ? hidden.remove(type) : hidden.add(type)),
          );
          Widget mealTime(String type) => ListTile(
            dense: true,
            title: Text(context.l.mealType(type)),
            trailing: Text(
              draft.timeOf(type),
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: draft.inFast(type)
                    ? AppColors.inkMuted
                    : AppColors.woodDark,
              ),
            ),
            subtitle: draft.inFast(type) ? Text(context.l.planInFast) : null,
            onTap: () async {
              final m = draft.minutesOf(type);
              final t = await showTimePicker(
                context: ctx,
                initialTime: TimeOfDay(hour: m ~/ 60, minute: m % 60),
              );
              if (t != null) {
                setSheet(() => times[type] = t.hour * 60 + t.minute);
              }
            },
          );
          Widget title(String text) => Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
            child: Text(
              text,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 17,
                color: AppColors.ink,
              ),
            ),
          );
          return Padding(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(ctx).viewInsets.bottom,
            ),
            child: SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    title(context.l.planSettings),
                    mealSwitch('breakfast'),
                    mealSwitch('snack'),
                    title(context.l.planHowYouCook),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: SegmentedPill(
                        labels: [
                          context.l.planModeDaily,
                          context.l.planModeAlternate,
                          if (withBatch) context.l.planModeBatch,
                        ],
                        selected: modes.indexOf(mode),
                        onChanged: (i) => setSheet(() => mode = modes[i]),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                      child: Text(switch (mode) {
                        'mealprep' => context.l.planBatchCookHint,
                        'alternate' => context.l.nutAlternateSub,
                        _ => context.l.nutDailySub,
                      }, style: TextStyle(color: AppColors.inkMuted)),
                    ),
                    if (mode == 'alternate') ...[
                      title(context.l.planLeftoverMeals),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Wrap(
                          spacing: 8,
                          children: [
                            for (final t in _mainMealTypes)
                              if (!hidden.contains(t))
                                FilterChip(
                                  label: Text(context.l.mealType(t)),
                                  selected: leftover.contains(t),
                                  onSelected: (v) => setSheet(
                                    () => v
                                        ? leftover.add(t)
                                        : leftover.remove(t),
                                  ),
                                ),
                          ],
                        ),
                      ),
                    ],
                    title(context.l.planAutoDessert),
                    for (final t in const ['lunch', 'dinner'])
                      SwitchListTile(
                        value: dessertWith.contains(t),
                        title: Text(context.l.mealType(t)),
                        subtitle: t == 'lunch'
                            ? Text(context.l.planAutoDessertHint)
                            : null,
                        onChanged: (v) => setSheet(
                          () => v ? dessertWith.add(t) : dessertWith.remove(t),
                        ),
                      ),
                    title(context.l.planTimes),
                    for (final t in _mainMealTypes)
                      if (!hidden.contains(t)) mealTime(t),
                    title(context.l.planFasting),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: SegmentedPill(
                        labels: [context.l.no, '12:12', '14:10', '16:8'],
                        selected: fasts.indexOf(fast),
                        onChanged: (i) => setSheet(() => fast = fasts[i]),
                      ),
                    ),
                    if (window != null)
                      Padding(
                        padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
                        child: Text(
                          context.l.planEatWindow(
                            PlanPrefs.formatMinutes(window.start),
                            PlanPrefs.formatMinutes(window.end),
                          ),
                          style: TextStyle(color: AppColors.inkMuted),
                        ),
                      ),
                    // En web no hay calendario del dispositivo al que escribir.
                    if (!kIsWeb) title(context.l.planCalendar),
                    if (!kIsWeb)
                      ListTile(
                        leading: const Icon(Icons.event_rounded),
                        title: Text(
                          calendarId == null
                              ? context.l.planToCalendar
                              : (calendarName ?? context.l.planCalendarLinked),
                        ),
                        subtitle: Text(
                          calendarId == null
                              ? context.l.planCalendarHint
                              : context.l.planCalendarUpdates,
                        ),
                        trailing: calendarId == null
                            ? null
                            : TextButton(
                                onPressed: () =>
                                    setSheet(() => calendarId = null),
                                child: Text(context.l.remove),
                              ),
                        onTap: () async {
                          final cal = await _pickCalendar(ctx);
                          if (cal != null) {
                            setSheet(() {
                              calendarId = cal.id;
                              calendarName = cal.name;
                            });
                          }
                        },
                      ),
                    if (!kIsWeb)
                      SwitchListTile(
                        value: busyAware,
                        title: Text(context.l.planBusyAware),
                        subtitle: Text(context.l.planBusyAwareHint),
                        onChanged: (v) async {
                          if (v && !await CalendarSync.askPermission()) {
                            if (!ctx.mounted) return;
                            ScaffoldMessenger.of(ctx).showSnackBar(
                              SnackBar(
                                content: Text(ctx.l.planCalendarPermission),
                              ),
                            );
                            return;
                          }
                          setSheet(() => busyAware = v);
                        },
                      ),
                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
    prefs = prefs.copyWith(
      hidden: hidden,
      times: times,
      fastHours: () => fast,
      calendarId: () => calendarId,
      busyAware: busyAware,
      dayLoads: busyAware ? prefs.dayLoads : const {},
      leftoverMeals: leftover,
      dessertWith: dessertWith,
    );
    await PlanPrefs.save(prefs);
    if (calendarId != null) {
      CalendarSync.sync(_client, force: true);
    }
    if (mode != oldMode) {
      try {
        await _client
            .from('profiles')
            .update({'cooking_mode': mode})
            .eq('id', _client.auth.currentUser!.id);
      } catch (err) {
        _showError(err);
      }
      _reload();
    } else if (mounted) {
      setState(() {});
    }
  }

  /// Abre un selector de recetas y asigna la elegida a la comida [e]. Al cambiar
  /// la receta a mano, limpiamos el vínculo con el congelador (deja de ser "del
  /// congelador") porque el plato ya no es el mismo.
  Future<void> _changeRecipe(_PlanData data, MealPlanEntry e) async {
    if (e.id == null) return;
    final chosen = await _pickDish(
      data,
      title: context.l.planPickRecipe,
      mealType: e.mealType,
    );
    if (chosen == null) return;
    try {
      await _client
          .from('meal_plan_entries')
          .update({
            'recipe_id': chosen.recipeId,
            'ready_meal_id': chosen.readyMealId,
            'from_freezer': false,
            'inventory_item_id': null,
            // Al reasignar, la comida vuelve a estar "en casa".
            'skipped': false,
          })
          .eq('id', e.id!);
      _reload();
    } catch (err) {
      _showError(err);
    }
  }

  /// Elimina una comida del plan.
  Future<void> _removeEntry(MealPlanEntry e, String? title) async {
    if (e.id == null) return;
    final Map<String, dynamic> row;
    try {
      // Se guarda la fila entera para poder deshacer el borrado.
      row = await _client
          .from('meal_plan_entries')
          .select()
          .eq('id', e.id!)
          .single();
      await _client.from('meal_plan_entries').delete().eq('id', e.id!);
      _reload();
    } catch (err) {
      _showError(err);
      return;
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          context.l.shopRemovedOne(title ?? context.l.mealType(e.mealType)),
        ),
        persist: false,
        action: SnackBarAction(
          label: context.l.undo,
          onPressed: () async {
            try {
              await _client.from('meal_plan_entries').insert(row);
              _reload();
            } catch (err) {
              _showError(err);
            }
          },
        ),
      ),
    );
  }

  /// Añade una comida nueva a un día concreto. Pide tipo de comida (solo entre
  /// los que no existen ya ese día, por el UNIQUE home/día/tipo) y una receta.
  Future<void> _addEntryToDay(
    _PlanData data,
    DateTime date,
    List<MealPlanEntry> dayEntries, {
    String? presetMealType,
  }) async {
    final usados = dayEntries.map((e) => e.mealType).toSet();
    final disponibles = _mealTypes.where((t) => !usados.contains(t)).toList();
    if (disponibles.isEmpty) {
      _showMiau(context.l.planDayFull);
      return;
    }

    // Desde un hueco concreto (p. ej. "Cena") ya sabemos el tipo.
    final mealType =
        presetMealType ??
        await showModalBottomSheet<String>(
          context: context,
          backgroundColor: AppColors.cream,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(AppRadius.lg),
            ),
          ),
          builder: (ctx) => SafeArea(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: EdgeInsets.fromLTRB(20, 4, 20, 4),
                  child: Text(
                    context.l.planWhichMeal,
                    style: AppTextStyles.sheetTitle,
                  ),
                ),
                for (final t in disponibles)
                  ListTile(
                    title: Text(context.l.mealType(t)),
                    onTap: () => Navigator.of(ctx).pop(t),
                  ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        );
    if (!mounted || mealType == null) return;

    final chosen = await _pickDish(
      data,
      title: context.l.planPickRecipe,
      mealType: mealType,
    );
    if (chosen == null) return;

    try {
      final servings = servingsCountForMeal(
        data.members,
        mealType,
        date.weekday,
      );
      await _client
          .from('meal_plan_entries')
          .insert(
            MealPlanEntry(
              homeId: data.homeId!,
              date: date,
              mealType: mealType,
              recipeId: chosen.recipeId,
              readyMealId: chosen.readyMealId,
              servings: servings,
            ).toMap(),
          );
      _reload();
    } catch (err) {
      _showError(err);
    }
  }

  /// Platos de la comida de [e] (mismo día y tipo), el principal primero.
  List<MealPlanEntry> _dishesOf(_PlanData data, MealPlanEntry e) =>
      _sortedDishes([
        for (final x in data.entries)
          if (x.mealType == e.mealType && _isSameDay(x.date, e.date)) x,
      ]);

  static List<MealPlanEntry> _sortedDishes(List<MealPlanEntry> dishes) =>
      dishes..sort((a, b) => a.position.compareTo(b.position));

  /// Filtra [q] a todos los platos de la comida de [e].
  PostgrestFilterBuilder<T> _mealQuery<T>(
    _PlanData data,
    MealPlanEntry e,
    PostgrestFilterBuilder<T> q,
  ) => q
      .eq('home_id', data.homeId!)
      .eq('plan_date', e.date.toIso8601String().split('T').first)
      .eq('meal_type', e.mealType);

  /// "+ Añadir otro plato": un plato más (postre, segundo...) en la comida de
  /// [main], con sus mismas raciones.
  Future<void> _addDish(_PlanData data, MealPlanEntry main) async {
    final chosen = await _pickDish(
      data,
      title: context.l.planAddDish,
      mealType: 'dessert',
    );
    if (chosen == null) return;
    final dishes = _dishesOf(data, main);
    try {
      await _client
          .from('meal_plan_entries')
          .insert(
            MealPlanEntry(
              homeId: data.homeId!,
              date: main.date,
              mealType: main.mealType,
              recipeId: chosen.recipeId,
              readyMealId: chosen.readyMealId,
              servings: main.servings,
              skipped: main.skipped,
              position: dishes.last.position + 1,
            ).toMap(),
          );
      _reload();
    } catch (err) {
      _showError(err);
    }
  }

  /// Nombre de lo que hay en [e]: la receta o el preparado del súper.
  String _dishTitle(_PlanData data, MealPlanEntry e) =>
      data.recipesById[e.recipeId]?.title ??
      data.readyById[e.readyMealId]?.name ??
      context.l.recipe;

  /// Elige qué poner en un hueco: una receta del hogar (buscador) o, desde
  /// el mismo buscador, un preparado del súper. Null si se cancela.
  Future<({String? recipeId, String? readyMealId})?> _pickDish(
    _PlanData data, {
    required String title,
    String? mealType,
  }) async {
    final picked = await showModalBottomSheet<Object>(
      context: context,
      backgroundColor: AppColors.cream,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
      ),
      builder: (ctx) => _RecipePickerSheet(
        title: title,
        recipes: data.recipes,
        mealType: mealType,
      ),
    );
    if (picked is Recipe) return (recipeId: picked.id, readyMealId: null);
    if (picked != _RecipePickerSheet.boughtReady || !mounted) return null;
    final ready = await _pickReadyMeal(data, dessert: mealType == 'dessert');
    return ready == null ? null : (recipeId: null, readyMealId: ready.id);
  }

  /// "Tus preparados": los de confianza para elegir con un toque, quitarlos
  /// de la lista o buscar uno nuevo en el catálogo del súper.
  Future<ReadyMeal?> _pickReadyMeal(
    _PlanData data, {
    required bool dessert,
  }) async {
    final trusted =
        [
          for (final r in data.readyById.values)
            if (r.trusted) r,
        ]..sort(
          (a, b) => (a.isDessert == dessert ? 0 : 1).compareTo(
            b.isDessert == dessert ? 0 : 1,
          ),
        );
    final picked = await showModalBottomSheet<Object>(
      context: context,
      backgroundColor: AppColors.cream,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) => SafeArea(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(ctx).size.height * 0.8,
            ),
            child: ListView(
              shrinkWrap: true,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
                  child: Text(
                    context.l.planYourReady,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 22,
                      color: AppColors.ink,
                    ),
                  ),
                ),
                if (trusted.isEmpty)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
                    child: Text(
                      context.l.planReadyEmpty,
                      style: TextStyle(color: AppColors.inkMuted),
                    ),
                  ),
                for (final r in trusted)
                  ListTile(
                    leading: FoodImage(
                      name: r.name,
                      imageUrl: r.imageUrl,
                      size: 44,
                      radius: 12,
                    ),
                    title: Text(r.name),
                    subtitle: Text(
                      [
                        r.isDessert
                            ? context.l.planReadyDessert
                            : context.l.planReadyMain,
                        if (r.calories != null) '${r.calories!.round()} kcal',
                      ].join(' · '),
                    ),
                    trailing: IconButton(
                      tooltip: context.l.planReadyRemove,
                      icon: Icon(
                        Icons.close_rounded,
                        color: AppColors.inkMuted,
                      ),
                      onPressed: () async {
                        try {
                          await _client
                              .from('ready_meals')
                              .update({'trusted': false})
                              .eq('id', r.id);
                          setSheet(() => trusted.remove(r));
                        } catch (err) {
                          _showError(err);
                        }
                      },
                    ),
                    onTap: () => Navigator.of(ctx).pop(r),
                  ),
                ListTile(
                  leading: Icon(
                    Icons.search_rounded,
                    color: AppColors.woodDark,
                  ),
                  title: Text(context.l.planReadySearch),
                  onTap: () => Navigator.of(ctx).pop('search'),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
    if (picked is ReadyMeal) return picked;
    if (picked != 'search' || !mounted) return null;
    final product = await showProductSearchSheet(context, initialQuery: '');
    if (product == null || !mounted) return null;
    final form = await showDialog<({bool dessert, double? kcal})>(
      context: context,
      builder: (_) =>
          _ReadyMealForm(name: product.displayName, dessert: dessert),
    );
    if (form == null) return null;
    try {
      final row = await _client
          .from('ready_meals')
          .insert({
            'home_id': data.homeId,
            'name': product.displayName,
            'image_url': product.imageUrl,
            'calories': form.kcal,
            'kind': form.dessert ? 'dessert' : 'main',
          })
          .select()
          .single();
      return ReadyMeal.fromMap(row);
    } catch (err) {
      _showError(err);
      return null;
    }
  }

  void _showError(Object err) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(friendlyError(err)),
        backgroundColor: AppColors.expired,
      ),
    );
  }

  /// Convierte las entradas de la semana en huecos para el cerebro puro.
  /// Solo incluye las entradas reales (con id); el reajuste busca entre ellas
  /// el primer hueco posterior libre del mismo tipo de comida.
  List<PlanSlot> _buildSlots(_PlanData data) {
    return [
      for (final entry in data.entries)
        if (entry.id != null && _dishesOf(data, entry).first == entry)
          PlanSlot(
            id: entry.id,
            date: entry.date,
            mealType: entry.mealType,
            recipeId: entry.recipeId,
            skipped: entry.skipped,
          ),
    ];
  }

  /// Muestra un mensaje cozy de Miau en un SnackBar.
  void _showMiau(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: AppColors.wood,
        content: Row(
          children: [
            const MiauCharacter(mood: MiauMood.celebrating, size: 36),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: TextStyle(
                  color: AppColors.ink,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return HideFabOnScroll(
      child: Scaffold(
        backgroundColor: AppColors.cream,
        appBar: widget.embedded
            ? null
            : AppBar(title: Text(context.l.planTitle)),
        body: FadeFutureBuilder<_PlanData>(
          future: _future,
          builder: (context, snapshot) {
            final loading = snapshot.connectionState == ConnectionState.waiting;
            // Al cambiar de semana se queda lo anterior con una barrita, sin
            // parpadeo de pantalla en blanco.
            if (loading && !snapshot.hasData) {
              return const PlanSkeleton();
            }
            if (snapshot.hasError) {
              return ErrorView(error: snapshot.error);
            }
            final data = snapshot.data!;
            if (data.homeId == null) {
              return Center(child: Text(context.l.planNoHome));
            }
            if (data.recipes.isEmpty) {
              return _needRecipes(data);
            }
            return Stack(
              children: [
                _buildPlan(data, loading: loading),
                if (loading) const LinearProgressIndicator(minHeight: 2),
              ],
            );
          },
        ),
        floatingActionButton: widget.embedded
            ? null
            : HideFabOnScroll.fab(
                FutureBuilder<_PlanData>(
                  future: _future,
                  builder: (context, snap) {
                    final data = snap.data;
                    if (data == null ||
                        data.homeId == null ||
                        data.recipes.isEmpty) {
                      return const SizedBox.shrink();
                    }
                    return FloatingActionButton.extended(
                      heroTag: 'fab-meal-plan',
                      onPressed: _generating ? null : () => _askPlanRange(data),
                      icon: _generating
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Icon(Icons.event_available_rounded),
                      label: Text(
                        data.entries.isEmpty
                            ? context.l.planMake
                            : context.l.planRemake,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    );
                  },
                ),
              ),
      ),
    );
  }

  Widget _planActionPill(_PlanData data) => FilledButton.icon(
    onPressed: _generating ? null : () => _askPlanRange(data),
    icon: _generating
        ? const SizedBox.square(
            dimension: 16,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        : const Icon(Icons.event_available_rounded, size: 18),
    label: Text(
      data.entries.isEmpty ? context.l.planMake : context.l.planRemake,
    ),
    style: FilledButton.styleFrom(
      backgroundColor: AppColors.action,
      foregroundColor: AppColors.onAction,
      minimumSize: const Size(0, 44),
      padding: const EdgeInsets.symmetric(horizontal: 14),
    ),
  );

  bool _seeding = false;

  /// Hogar sin recetas (entró sin el cuestionario): recetas caseras de
  /// ejemplo con la semana planificada y la compra hecha, de un toque.
  Future<void> _seedStarter(_PlanData data) async {
    final homeId = data.homeId;
    if (homeId == null || _seeding) return;
    setState(() => _seeding = true);
    try {
      await StarterWeek.buildIfEmpty(
        _client,
        homeId,
        data.members.isEmpty ? 2 : data.members.length,
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(friendlyError(e))));
      }
    } finally {
      if (mounted) setState(() => _seeding = false);
    }
    _reload();
  }

  Widget _needRecipes(_PlanData data) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const MiauCharacter(mood: MiauMood.curious, size: 120),
            const SizedBox(height: 16),
            Text(
              context.l.planNeedRecipes,
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 17),
            ),
            const SizedBox(height: 4),
            Text(
              context.l.planNeedRecipesHint,
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.inkMuted),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: _seeding ? null : () => _seedStarter(data),
              icon: _seeding
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Icon(Icons.restaurant_menu_rounded),
              label: Text(context.l.planStarterRecipes),
            ),
            // Sin recetas guardadas también se puede empezar por un tema.
            const SizedBox(height: 8),
            TextButton(
              onPressed: _seeding ? null : () => _balancedWeek(data),
              child: Text(context.l.ptTitle),
            ),
          ],
        ),
      ),
    );
  }

  /// Platos de un día agrupados por comida, el principal primero.
  static Map<String, List<MealPlanEntry>> _dishesByType(
    List<MealPlanEntry> dayEntries,
  ) {
    final out = <String, List<MealPlanEntry>>{};
    for (final e in dayEntries) {
      out.putIfAbsent(e.mealType, () => []).add(e);
    }
    out.updateAll((_, v) => _sortedDishes(v));
    return out;
  }

  /// Tipos de comida que siempre se ven como huecos del día.
  static const _mainMealTypes = ['breakfast', 'lunch', 'snack', 'dinner'];

  /// Huecos de comida que se ven en un día: los principales (salvo los
  /// ocultos en ajustes, si están vacíos) y cualquier otro ya planificado.
  List<String> _slotTypes(Map<String, MealPlanEntry> byType) {
    final prefs = PlanPrefs.current.value;
    return [
      ..._mainMealTypes.where(
        (t) => !prefs.hidden.contains(t) || byType.containsKey(t),
      ),
      ...byType.keys.where((t) => !_mainMealTypes.contains(t)),
    ];
  }

  Future<void> _openCalendar() async {
    final day = await Navigator.of(context).push<DateTime>(
      MaterialPageRoute(builder: (_) => const MonthCalendarScreen()),
    );
    if (day != null && mounted) _goToDay(day);
  }

  Widget _buildPlan(_PlanData data, {bool loading = false}) {
    // Agrupar entries por fecha.
    String keyOf(DateTime d) => d.toIso8601String().split('T').first;
    final byDate = <String, List<MealPlanEntry>>{};
    for (final e in data.entries) {
      byDate.putIfAbsent(keyOf(e.date), () => []).add(e);
    }

    final days = List.generate(7, (i) => _weekStart.add(Duration(days: i)));
    final now = DateTime.now();
    final todayIndex = days.indexWhere((d) => _isSameDay(d, now));
    final sel = (_selectedDay ?? (todayIndex < 0 ? 0 : todayIndex)).clamp(0, 6);
    final last = days.last;
    final range = days.first.month == last.month
        ? '${days.first.day} – ${DateFormat.MMMMd(_locale).format(last)}'
        // Entre dos meses, abreviados: así cabe en una línea en el móvil.
        : '${DateFormat.MMMd(_locale).format(days.first)} – '
              '${DateFormat.MMMd(_locale).format(last)}';
    final date = days[sel];
    final dayEntries = byDate[keyOf(date)] ?? const <MealPlanEntry>[];
    final dishes = _dishesByType(dayEntries);
    final byType = {for (final t in dishes.keys) t: dishes[t]!.first};
    final prefs = PlanPrefs.current.value;
    final types = _slotTypes(byType);
    // Solo hoy: qué comidas ya pasaron y cuál toca cocinar ahora.
    final slotStates = sel == todayIndex
        ? mealSlotStates(
            [
              for (final t in types)
                (
                  type: t,
                  time: prefs.timeOf(t),
                  filled: byType[t] != null && !byType[t]!.skipped,
                ),
            ],
            now,
            cooked: {
              for (final t in types)
                if (byType[t] case final e?
                    when _cookedHere.contains(e.id) ||
                        (e.pantryUsedAt?.isBefore(planMealTime(e, prefs)) ??
                            false))
                  t,
            },
          )
        : const <String, MealSlotState>{};
    // Días vacíos seguidos desde el elegido (hoy o después) hasta el domingo.
    var emptyRun = 0;
    if (!date.isBefore(DateTime(now.year, now.month, now.day))) {
      for (var i = sel; i < 7; i++) {
        if ((byDate[keyOf(days[i])] ?? const []).isNotEmpty) break;
        emptyRun++;
      }
    }
    final pastEmpty = sel == todayIndex
        ? [
            for (final t in types)
              if (byType[t] == null && mealPassed(prefs.timeOf(t), now)) t,
          ]
        : const <String>[];
    final prepPlan = data.isMealPrep ? _buildMealPrepPlan(data) : null;
    final agenda = prepPlan == null
        ? const <PrepEvent>[]
        : prepAgenda(prepPlan, earliest: _today);

    final canCookWeek =
        _plannedRecipes(data).isNotEmpty &&
        (data.isMealPrep ||
            data.prefs.isModuleEnabled(HomeModule.batchCooking));

    Widget pastRow() => InkWell(
      borderRadius: BorderRadius.circular(AppRadius.md),
      onTap: () => _addEntryToDay(
        data,
        date,
        dayEntries,
        presetMealType: pastEmpty.first,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: AppColors.warm ? 16 : 4,
          vertical: AppColors.warm ? 14 : 8,
        ),
        child: Row(
          children: [
            Icon(Icons.history_rounded, size: 18, color: AppColors.inkMuted),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                context.l.planPastEmpty(
                  pastEmpty
                      .map((t) => context.l.mealType(t).toLowerCase())
                      .join(', '),
                ),
                style: TextStyle(fontSize: 15, color: AppColors.inkMuted),
              ),
            ),
            Text(
              context.l.planPastEmptyAdd,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
              ),
            ),
          ],
        ),
      ),
    );

    Widget slot(String t) {
      final e = byType[t];
      final state = slotStates[t] ?? MealSlotState.normal;
      final recipe = e == null ? null : data.recipesById[e.recipeId];
      final ready = e == null ? null : data.readyById[e.readyMealId];
      // La que toca cocinar va en grande, con el plato a la vista.
      final warm = AppColors.warm;
      final big = !warm && state == MealSlotState.next;
      final px = warm ? WarmMealSlotCard.photo.height : (big ? 120.0 : 78.0);
      final w = warm ? WarmMealSlotCard.photo.width : px;
      final rad = warm ? 0.0 : (big ? 60.0 : 16.0);
      return MealSlotCard(
        mealType: t,
        state: state,
        time: prefs.timeOf(t),
        inFast: prefs.inFast(t),
        title: e == null ? null : _dishTitle(data, e),
        image: recipe != null
            ? RecipeHero(
                tag: warm && e?.id != null ? 'plan-${e!.id}' : null,
                recipe: recipe,
                radius: AppRadius.sm,
                child: RecipeImage(
                  recipe: recipe,
                  width: w,
                  height: px,
                  radius: rad,
                ),
              )
            : ready != null
            ? FoodImage(
                name: ready.name,
                imageUrl: ready.imageUrl,
                size: px,
                width: w,
                radius: rad,
              )
            : null,
        detail: e == null
            ? null
            : ready != null
            ? Text(
                context.l.planBoughtReady,
                style: TextStyle(fontSize: 13, color: AppColors.inkMuted),
              )
            : warm && recipe != null
            ? _warmDetail(data, e, recipe)
            : _servingsLine(data, e),
        leftover: data.isAlternate && e != null && isLeftover(e, data.entries),
        skipped: e?.skipped ?? false,
        fromFreezer: e?.fromFreezer ?? false,
        cooks:
            ready == null &&
            !(e?.fromFreezer ?? false) &&
            (recipe?.needsCooking ?? true),
        extras: [
          for (final x in dishes[t]?.skip(1) ?? <MealPlanEntry>[])
            (
              id: x.id ?? '',
              title: _dishTitle(data, x),
              onTap: () => _openEntryActions(data, x),
              onRemove: () => _removeEntry(x, _dishTitle(data, x)),
            ),
        ],
        onAddDish: e == null || e.skipped || warm
            ? null
            : () => _addDish(data, e),
        onTap: e == null
            ? () => _addEntryToDay(data, date, dayEntries, presetMealType: t)
            : () => _openEntryActions(data, e),
      );
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
      children: [
        Row(
          children: [
            IconButton(
              tooltip: context.l.planPrevWeek,
              onPressed: () => _moveWeek(-1),
              icon: const Icon(Icons.chevron_left_rounded),
            ),
            Expanded(
              child: InkWell(
                borderRadius: BorderRadius.circular(AppRadius.md),
                onTap: _weekOffset == 0 ? null : () => _goToDay(now),
                child: Column(
                  children: [
                    Text(
                      switch (_weekOffset) {
                        0 => context.l.thisWeek,
                        1 => context.l.planNextWeekLabel,
                        -1 => context.l.planLastWeek,
                        _ => context.l.planWeek,
                      },
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.inkMuted,
                      ),
                    ),
                    Text(
                      range,
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                      ),
                    ),
                    if (_weekOffset != 0)
                      Text(
                        context.l.planBackToToday,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: AppColors.inkMuted,
                        ),
                      ),
                  ],
                ),
              ),
            ),
            IconButton(
              tooltip: context.l.planNextWeek,
              onPressed: () => _moveWeek(1),
              icon: const Icon(Icons.chevron_right_rounded),
            ),
            // Lo que se usa poco va al ⋯: la tira de días ya elige el día.
            PopupMenuButton<String>(
              tooltip: context.l.moreOptions,
              icon: Icon(Icons.more_horiz_rounded, color: AppColors.ink),
              color: AppColors.card,
              onSelected: (v) => switch (v) {
                'week' => setState(() => _weekView = !_weekView),
                'save' => _saveWeek(data),
                'ready' => _balancedWeek(data),
                'saved' => _openSavedWeeks(data),
                'month' => _openCalendar(),
                'remake' => _askPlanRange(data),
                _ => _openPlanSettings(data),
              },
              itemBuilder: (_) => [
                // Antes eran una fila de chips encima de los días.
                if (data.entries.isNotEmpty && !_generating)
                  PopupMenuItem(
                    value: 'remake',
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.event_available_rounded),
                      title: Text(context.l.planRemake),
                    ),
                  ),
                PopupMenuItem(
                  value: 'ready',
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.restaurant_menu_rounded),
                    title: Text(context.l.planChipAi),
                  ),
                ),
                PopupMenuItem(
                  value: 'saved',
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.bookmarks_outlined),
                    title: Text(context.l.planChipSaved),
                  ),
                ),
                PopupMenuItem(
                  value: 'month',
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.calendar_month_outlined),
                    title: Text(context.l.planChipMonth),
                  ),
                ),
                const PopupMenuDivider(),
                PopupMenuItem(
                  value: 'week',
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Icon(
                      _weekView
                          ? Icons.view_day_outlined
                          : Icons.view_week_outlined,
                    ),
                    title: Text(
                      _weekView
                          ? context.l.planShowDay
                          : context.l.planShowWeek,
                    ),
                  ),
                ),
                if (data.entries.any((e) => !e.skipped))
                  PopupMenuItem(
                    value: 'save',
                    child: ListTile(
                      contentPadding: EdgeInsets.zero,
                      leading: const Icon(Icons.bookmark_add_outlined),
                      title: Text(context.l.swSaveWeek),
                    ),
                  ),
                PopupMenuItem(
                  value: 'settings',
                  child: ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: const Icon(Icons.tune_rounded),
                    title: Text(context.l.planSettings),
                  ),
                ),
              ],
            ),
          ],
        ),
        const SizedBox(height: 4),
        if (_weekView) ...[
          if (widget.embedded && (data.entries.isEmpty || _generating))
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Align(
                alignment: Alignment.centerRight,
                child: _planActionPill(data),
              ),
            ),
          for (var i = 0; i < 7; i++)
            _weekDayCard(
              data,
              days[i],
              byDate[keyOf(days[i])] ?? const [],
              i,
              isToday: i == todayIndex,
            ),
        ],
        if (!_weekView) ...[
          WeekDayStrip(
            days: days,
            selected: sel,
            today: now,
            mealsPerDay: [
              for (final d in days)
                (byDate[keyOf(d)] ?? const []).where((e) => !e.skipped).length,
            ],
            images: [for (final d in days) _dayPhoto(data, byDate[keyOf(d)])],
            onSelect: (i) => setState(() => _selectedDay = i),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      AppColors.warm && sel == todayIndex
                          ? context.l.today
                          : _dayLabel(date),
                      style: AppTextStyles.headline,
                    ),
                    if (_isBusy(date)) _busyBadge(),
                    if (sel == todayIndex && !AppColors.warm)
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 3,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.wood,
                          borderRadius: BorderRadius.circular(AppRadius.md),
                        ),
                        child: Text(
                          context.l.today,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ?_kcalBadge(data, dayEntries),
                  ],
                ),
              ),
              if (widget.embedded && (data.entries.isEmpty || _generating)) ...[
                const SizedBox(width: 8),
                _planActionPill(data),
              ],
            ],
          ),
          const SizedBox(height: 12),
          ?_kidsNote(data, date),
          for (final ev in agenda)
            if (_isSameDay(ev.date, date))
              PrepEventTile(event: ev, batches: _batchesFor(prepPlan, ev)),
          if (data.entries.isEmpty && !loading)
            Container(
              margin: const EdgeInsets.only(bottom: AppSpacing.md),
              padding: const EdgeInsets.all(AppSpacing.lg),
              decoration: AppTheme.surfaceDecoration(),
              child: Row(
                children: [
                  CatGlow(
                    child: Image.asset(
                      'assets/images/ilust_plan_semana.png',
                      width: 76,
                      height: 76,
                      cacheWidth: 228,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Text(
                      context.l.planNoPlanYet,
                      style: AppTextStyles.bodyMuted,
                    ),
                  ),
                ],
              ),
            ),
          // Un día vacío por delante: rellenarlo (y los vacíos que le siguen)
          // de una vez, sin tocar lo que ya está planificado.
          if (data.entries.isNotEmpty &&
              dayEntries.isEmpty &&
              !_generating &&
              emptyRun > 0)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: OutlinedButton.icon(
                onPressed: () => _generatePlan(data, date, emptyRun),
                icon: const Icon(Icons.event_available_rounded, size: 18),
                label: Text(
                  emptyRun == 1
                      ? context.l.planFillThisDay
                      : context.l.planFillDays(emptyRun),
                ),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.ink,
                  minimumSize: const Size.fromHeight(48),
                  side: BorderSide(color: AppColors.cardEdge),
                ),
              ),
            ),
          // Hoy, las comidas vacías que ya pasaron van en una línea: a las
          // ocho de la tarde no hace falta un «Añadir desayuno» enorme.
          if (AppColors.warm)
            Panel(
              children: [
                for (final t in types)
                  if (!pastEmpty.contains(t)) slot(t),
                if (pastEmpty.isNotEmpty) pastRow(),
              ],
            )
          else ...[
            if (pastEmpty.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: pastRow(),
              ),
            for (final t in types)
              if (!pastEmpty.contains(t)) slot(t),
          ],
        ],
        SizedBox(height: AppColors.warm ? 24 : 12),
        Text(
          context.l.thisWeek,
          style: AppColors.warm
              ? AppTextStyles.headline
              : TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                ),
        ),
        const SizedBox(height: 12),
        _energyCard(),
        const SizedBox(height: 12),
        if (data.isMealPrep) ...[
          _mealPrepCard(data, prepPlan!, agenda),
          const SizedBox(height: 12),
        ],
        // Cocinar todo de una vez es cosa de la cocina en lote.
        if (canCookWeek && !AppColors.warm) ...[
          _cookModeCard(data),
          const SizedBox(height: 12),
        ],
        // Mi congelador: bolsas, piezas para tápers y sesión de preparar.
        if (AppColors.warm && canCookWeek)
          Panel(children: [_cookModeCard(data), const FreezerEntryPanel()])
        else
          const FreezerEntryPanel(),
      ],
    );
  }

  /// Un día en la vista de semana: sus comidas en una línea cada una. Tocar
  /// una comida abre sus acciones (o añade si está vacía); tocar el día lo abre.
  Widget _weekDayCard(
    _PlanData data,
    DateTime date,
    List<MealPlanEntry> dayEntries,
    int index, {
    required bool isToday,
  }) {
    final dishes = _dishesByType(dayEntries);
    final byType = {for (final t in dishes.keys) t: dishes[t]!.first};
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: Container(
        decoration: AppTheme.cardDecoration(radius: AppRadius.lg),
        padding: const EdgeInsets.fromLTRB(14, 4, 6, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            InkWell(
              borderRadius: BorderRadius.circular(AppRadius.md),
              onTap: () => setState(() {
                _selectedDay = index;
                _weekView = false;
              }),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    Text(
                      _dayLabel(date),
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                      ),
                    ),
                    if (_isBusy(date)) ...[
                      const SizedBox(width: 8),
                      _busyBadge(),
                    ],
                    if (isToday) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.warm
                              ? AppColors.ink
                              : AppColors.wood,
                          borderRadius: BorderRadius.circular(AppRadius.md),
                        ),
                        child: Text(
                          context.l.today,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppColors.warm ? AppColors.cream : null,
                          ),
                        ),
                      ),
                    ],
                    const Spacer(),
                    Icon(Icons.chevron_right, color: AppColors.inkMuted),
                  ],
                ),
              ),
            ),
            for (final t in _slotTypes(byType))
              () {
                final e = byType[t];
                final s = mealStyle(t);
                final fg = AppColors.warm ? AppColors.inkMuted : s.fg;
                final title = e == null
                    ? null
                    : [
                        for (final x in dishes[t]!) _dishTitle(data, x),
                      ].join(' + ');
                return InkWell(
                  borderRadius: BorderRadius.circular(AppRadius.sm),
                  onTap: e == null
                      ? () => _addEntryToDay(
                          data,
                          date,
                          dayEntries,
                          presetMealType: t,
                        )
                      : () => _openEntryActions(data, e),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      children: [
                        Icon(s.icon, size: 16, color: fg),
                        const SizedBox(width: 8),
                        SizedBox(
                          width: 76,
                          child: Text(
                            context.l.mealType(t),
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: fg,
                            ),
                          ),
                        ),
                        Expanded(
                          child: Text(
                            title ?? context.l.add,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: title == null
                                  ? FontWeight.w500
                                  : FontWeight.w700,
                              color: title == null || e!.skipped
                                  ? AppColors.inkMuted
                                  : AppColors.ink,
                              decoration: e?.skipped ?? false
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                        ),
                        if (e?.fromFreezer ?? false)
                          Padding(
                            padding: const EdgeInsets.only(left: 4),
                            child: Icon(
                              Icons.ac_unit_rounded,
                              size: 14,
                              color: AppColors.frost,
                            ),
                          ),
                        if (e == null)
                          Icon(
                            Icons.add_rounded,
                            size: 18,
                            color: AppColors.inkMuted,
                          ),
                        const SizedBox(width: 8),
                      ],
                    ),
                  ),
                );
              }(),
            ?_kidsNote(data, date, compact: true),
          ],
        ),
      ),
    );
  }

  /// Construye el plan de cocción (meal prep) a partir de las entradas y las
  /// recetas ya cargadas en [_load]. No hace consultas: reutiliza todo.
  /// Recetas con comidas planificadas esta semana (no "fuera", con receta),
  /// resueltas vía [_PlanData.recipesById] y DEDUPLICADAS por id. Es lo que
  /// alimenta el "Modo cocina" (orquestador de batch cooking). Determinista:
  /// recorre [data.entries] en orden y conserva la primera aparición de cada
  /// receta.
  List<Recipe> _plannedRecipes(_PlanData data) {
    final seen = <String>{};
    final result = <Recipe>[];
    for (final e in data.entries) {
      if (e.skipped) continue;
      final id = e.recipeId;
      if (id == null || !seen.add(id)) continue;
      final recipe = data.recipesById[id];
      if (recipe != null) result.add(recipe);
    }
    return result;
  }

  /// Acceso cozy al "Modo cocina": abre [BatchPrepTimelineScreen] con las
  /// recetas planificadas de la semana para cocinarlas en lote con una línea de
  /// tiempo unificada y temporizadores en vivo. Solo se muestra cuando hay
  /// recetas planificadas (ver [_buildPlan]); la pantalla destino tiene su
  /// propio empty state de todos modos.
  ///
  /// Cuando el Paso 2 (HomeModule.batchCooking) esté en main, además de este
  /// acceso se podrá exponer como pestaña en main_shell.dart gateada por
  /// prefs.isModuleEnabled(HomeModule.batchCooking). En este paso no se toca
  /// main_shell.dart para evitar colisión con el Paso 2.
  Widget _cookModeCard(_PlanData data) {
    void open() {
      // Con plan de cocción se cocina lo del próximo día de tanda, con su
      // reparto en tápers; si no, todo lo planificado de la semana.
      final today = DateUtils.dateOnly(DateTime.now());
      final day = data.isMealPrep
          ? _buildMealPrepPlan(
              data,
            ).cookingDays.where((d) => !d.date.isBefore(today)).firstOrNull
          : null;
      final ids = day?.batches.map((b) => b.recipeId).toSet();
      final recipes = [
        for (final r in _plannedRecipes(data))
          if (ids == null || ids.contains(r.id)) r,
      ];
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => BatchPrepTimelineScreen(
            recipes: recipes,
            batches: day?.batches ?? const [],
            cookDay: day?.date,
          ),
        ),
      );
    }

    if (AppColors.warm) {
      return WarmPlanPanel(
        title: context.l.planCookMode,
        subtitle: context.l.planCookWeek,
        action: context.l.view,
        image: 'assets/images/miau_cocinando.png',
        onTap: open,
      );
    }
    return PressScale(
      onTap: open,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: AppTheme.cardDecoration(radius: AppRadius.lg),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.sageBg,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.outdoor_grill, color: AppColors.woodDark),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l.planCookMode,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 17,
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    context.l.planCookWeek,
                    style: TextStyle(color: AppColors.inkMuted, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Icon(Icons.chevron_right, color: AppColors.inkMuted),
          ],
        ),
      ),
    );
  }

  bool _isBusy(DateTime d) {
    final p = PlanPrefs.current.value;
    return p.busyAware && p.dayLoads[CalendarSync.dayKey(d)] == 2;
  }

  /// Etiqueta "Día cargado": dice por qué ese día toca algo rápido.
  Widget _busyBadge() => AppColors.warm
      ? RowValue(context.l.planBusyDay)
      : Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: AppColors.terracotta.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child: Text(
            context.l.planBusyDay,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.terracottaText,
            ),
          ),
        );

  MealPrepPlan _buildMealPrepPlan(_PlanData data) => prepPlanForWeek(
    entries: [...data.entries, ...data.laterEntries],
    recipesById: data.recipesById,
    weekStart: _weekStart,
    energyLevel: _energyLevel,
    dayLoads: PlanPrefs.current.value.dayLoads,
  );

  DateTime get _today {
    final n = DateTime.now();
    return DateTime(n.year, n.month, n.day);
  }

  /// Tarjeta "Cocina en lote": la agenda de la semana (compra, día de cocina
  /// con nevera/congelador por táper y qué pasar a la nevera cada víspera).
  /// Solo en modo tanda (ver [_buildPlan]).
  Widget _mealPrepCard(
    _PlanData data,
    MealPrepPlan plan,
    List<PrepEvent> agenda,
  ) {
    final cookDays = agenda.where((e) => e.kind == PrepEventKind.cocina);
    final recipes = {
      for (final d in plan.cookingDays)
        if (cookDays.any((e) => _isSameDay(e.date, d.date)))
          for (final b in d.batches) b.recipeId,
    }.length;
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.cardDecoration(radius: AppRadius.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const MiauCharacter(mood: MiauMood.cooking, size: 44),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l.planBatch,
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 17,
                      ),
                    ),
                    if (recipes > 0)
                      Text(
                        context.l.planCookDays(cookDays.length, recipes),
                        style: TextStyle(
                          fontSize: 13,
                          color: AppColors.inkMuted,
                        ),
                      ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (agenda.isEmpty)
            Text(
              context.l.planBatchEmpty,
              style: TextStyle(color: AppColors.inkMuted, fontSize: 13),
            )
          else
            for (final ev in agenda) ...[
              PrepEventTile(
                event: ev,
                showDate: true,
                batches: _batchesFor(plan, ev),
              ),
              if (ev.kind == PrepEventKind.cocina)
                () {
                  final toFreeze = [
                    for (final d in plan.cookingDays)
                      if (_isSameDay(d.date, ev.date))
                        ...d.batches.where((b) => b.freezerServings > 0),
                  ];
                  if (toFreeze.isEmpty) return const SizedBox.shrink();
                  return Padding(
                    padding: const EdgeInsets.only(left: 48, bottom: 12),
                    child: OutlinedButton.icon(
                      onPressed: () => _freezeBatches(data, toFreeze),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.woodDark,
                        side: BorderSide(color: AppColors.wood, width: 1.3),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(AppRadius.md),
                        ),
                      ),
                      icon: const Icon(Icons.ac_unit, size: 16),
                      label: Text(
                        context.l.planCookedToFreezer,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  );
                }(),
            ],
        ],
      ),
    );
  }

  /// Tandas del día de cocina de [ev] (vacío si no es un día de cocina).
  List<PrepBatch> _batchesFor(MealPrepPlan? plan, PrepEvent ev) => [
    if (plan != null && ev.kind == PrepEventKind.cocina)
      for (final d in plan.cookingDays)
        if (_isSameDay(d.date, ev.date)) ...d.batches,
  ];

  /// Pasa a 'Congelados' las tandas indicadas: por cada receta congelable
  /// inserta un plato listo en el congelador con su FOTO y nombre de receta,
  /// las raciones calculadas y el consumo preferente (freezerDays). Deduplica
  /// contra platos ya congelados de la misma receta sumando raciones.
  Future<void> _freezeBatches(_PlanData data, List<PrepBatch> batches) async {
    try {
      final now = DateTime.now();
      // Platos ya congelados de estas recetas (para no duplicar).
      final existing = await _client
          .from('inventory_items')
          .select('id, recipe_id, quantity, servings')
          .eq('home_id', data.homeId!)
          .eq('category', 'Congelador')
          .eq('kind', 'dish');

      var count = 0;
      for (final b in batches) {
        final recipe = data.recipesById[b.recipeId];
        if (recipe == null) continue;
        final days = recipe.freezerDays ?? 90;
        final bestBefore = days > 0
            ? DateTime(now.year, now.month, now.day + days)
            : null;

        // ¿Ya hay un plato congelado de esta receta? Sumamos sus raciones.
        Map<String, dynamic>? found;
        for (final row in (existing as List)) {
          final m = row as Map<String, dynamic>;
          if (m['recipe_id'] == recipe.id) {
            found = m;
            break;
          }
        }

        if (found != null) {
          final prevQty = (found['quantity'] as num?)?.toDouble() ?? 0;
          final prevServ = (found['servings'] as num?)?.toDouble() ?? 0;
          await _client
              .from('inventory_items')
              .update({
                'quantity': prevQty + 1,
                'servings': prevServ + b.freezerServings,
              })
              .eq('id', found['id']);
        } else {
          final inv = InventoryItem(
            id: '',
            homeId: data.homeId!,
            name: recipe.title,
            category: 'Congelador',
            quantity: 1,
            unit: 'comidas',
            kind: 'dish',
            recipeId: recipe.id,
            servings: b.freezerServings.toDouble(),
            frozenOn: now,
            bestBefore: bestBefore,
            imageUrl: recipe.imageUrl,
          );
          await _client.from('inventory_items').insert(inv.toMap());
        }
        count++;
      }

      _reload();
      if (!mounted) return;
      _showMiau(context.l.planFrozen(count));
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(friendlyError(e)),
            backgroundColor: AppColors.expired,
          ),
        );
      }
    }
  }

  Widget _energyCard() {
    final labels = [
      context.l.planEnergyLow,
      context.l.planEnergyNormal,
      context.l.planEnergyHigh,
    ];
    final subtitle = context.l.planEnergyHint;
    if (AppColors.warm) {
      return Panel(
        children: [
          Padding(
            padding: const EdgeInsets.all(14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l.planHowMuchCook,
                  style: AppFonts.sans(fontSize: 17, color: AppColors.ink),
                ),
                const SizedBox(height: 10),
                SegmentedPill(
                  labels: labels,
                  selected: _energyLevel,
                  onChanged: (i) async {
                    await PlanPrefs.save(
                      PlanPrefs.current.value.copyWith(energy: i),
                    );
                    if (mounted) setState(() {});
                  },
                ),
                const SizedBox(height: 10),
                Text(
                  subtitle,
                  style: AppFonts.sans(fontSize: 13, color: AppColors.inkMuted),
                ),
              ],
            ),
          ),
        ],
      );
    }
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.cardDecoration(radius: AppRadius.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l.planHowMuchCook,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 17),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(color: AppColors.inkMuted, fontSize: 13),
          ),
          const SizedBox(height: 10),
          Row(
            children: List.generate(3, (i) {
              final selected = _energyLevel == i;
              return Expanded(
                child: Padding(
                  padding: EdgeInsets.only(right: i < 2 ? 8 : 0),
                  child: ChoiceChip(
                    // Sin el ✓: en un tercio de ancho cortaba "Normal".
                    showCheckmark: false,
                    label: SizedBox(
                      width: double.infinity,
                      child: Text(labels[i], textAlign: TextAlign.center),
                    ),
                    selected: selected,
                    onSelected: (_) async {
                      await PlanPrefs.save(
                        PlanPrefs.current.value.copyWith(energy: i),
                      );
                      if (mounted) setState(() {});
                    },
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  /// Línea de raciones por comida: "4 raciones: tú, Pablo". Si no hay miembros
  /// del hogar cargados, no mostramos nada.
  /// Estilo cálido: «25 min · 210 kcal» y, debajo, quién come.
  Widget _warmDetail(_PlanData data, MealPlanEntry e, Recipe recipe) {
    final target = data.targetKcal ?? 0;
    final who = data.members.isEmpty
        ? null
        : servingsForMeal(data.members, e.mealType, e.date.weekday);
    // Quién come, solo si no come toda la casa.
    final some =
        who != null && who.count > 0 && who.count < data.members.length;
    final n = e.servings ?? who?.count ?? 0;
    final meta = [
      if (recipe.totalTimeMinutes case final m? when m > 0) '$m min',
      if (recipe.calories case final c? when c > 0 && target > 0) '$c kcal',
      if (n > 0)
        some && who.count == n && who.names.isNotEmpty
            ? who.label
            : context.l.planServings(n),
    ].map((m) => m.replaceAll(' ', '\u00a0')).join(' · ');
    if (meta.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 2),
      child: Text(
        meta,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: AppTextStyles.numeric(
          AppFonts.sans(fontSize: 15, color: AppColors.inkMuted),
        ),
      ),
    );
  }

  /// Foto del plato principal de un día, para la tira de la semana.
  Widget? _dayPhoto(_PlanData data, List<MealPlanEntry>? entries) {
    if (!AppColors.warm || entries == null) return null;
    final dishes = _dishesByType([
      for (final e in entries)
        if (!e.skipped) e,
    ]);
    const px = WarmWeekDayStrip.photo;
    for (final t in const ['lunch', 'dinner', 'breakfast', 'snack']) {
      final e = dishes[t]?.first;
      if (e == null) continue;
      if (data.recipesById[e.recipeId] case final r?) {
        return RecipeImage(recipe: r, width: px, height: px, radius: 0);
      }
      if (data.readyById[e.readyMealId] case final m?) {
        return FoodImage(
          name: m.name,
          imageUrl: m.imageUrl,
          size: px,
          radius: 0,
        );
      }
    }
    return null;
  }

  /// Peques ese día: quién come en el comedor y el almuerzo del cole.
  Widget? _kidsNote(_PlanData data, DateTime date, {bool compact = false}) {
    final l = context.l;
    final canteen = [
      for (final e in data.kidSchools.entries)
        if (e.value.eatsAtCanteen(date)) e.key,
    ];
    final snacks = [
      for (final e in data.kidSchools.entries)
        if (e.value.takesSnack(date))
          '${e.key}: ${kidSnackLabel(l, e.value, date).toLowerCase()}',
    ];
    if (canteen.isEmpty && snacks.isEmpty) return null;
    final style = TextStyle(
      fontSize: compact ? 12 : 13,
      color: AppColors.inkMuted,
    );
    Widget row(IconData icon, String text) => Padding(
      padding: const EdgeInsets.only(top: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: compact ? 13 : 15, color: AppColors.inkMuted),
          const SizedBox(width: 6),
          Expanded(child: Text(text, style: style)),
        ],
      ),
    );
    final lines = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (canteen.isNotEmpty)
          row(Icons.restaurant_rounded, l.kidPlanCanteen(canteen.join(', '))),
        if (snacks.isNotEmpty)
          row(
            Icons.backpack_outlined,
            '${l.kidPlanSnack} · ${snacks.join(' · ')}',
          ),
      ],
    );
    if (compact) {
      return Padding(padding: const EdgeInsets.only(top: 4), child: lines);
    }
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 10),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.panelEdge),
      ),
      child: lines,
    );
  }

  Widget _servingsLine(_PlanData data, MealPlanEntry e) {
    // Fuente de verdad: el nº de raciones PERSISTIDO en la entrada (e.servings),
    // que es el mismo que usa la logística de meal prep. Así la etiqueta visible
    // y el número almacenado no divergen. Solo si la entrada no trae raciones
    // (planes antiguos) caemos al cálculo en vivo según quién come en casa.
    final computed = data.members.isEmpty
        ? null
        : servingsForMeal(data.members, e.mealType, e.date.weekday);
    final persisted = e.servings;

    final String text;
    if (persisted != null) {
      if (persisted <= 0) return const SizedBox.shrink();
      // Mostramos el número persistido. Si el cálculo en vivo coincide, lo
      // acompañamos de los nombres ("tú, Pablo") para que quede cozy.
      if (computed != null &&
          computed.count == persisted &&
          computed.names.isNotEmpty) {
        text = computed.label;
      } else {
        text = context.l.planServings(persisted);
      }
    } else {
      // Sin raciones guardadas: fallback al cálculo en vivo.
      if (computed == null || computed.count == 0) {
        return const SizedBox.shrink();
      }
      text = computed.label;
    }

    return Padding(
      padding: const EdgeInsets.only(top: 2),
      child: Row(
        children: [
          Icon(Icons.people_outline, size: 12, color: AppColors.inkMuted),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              text,
              style: TextStyle(fontSize: 13, color: AppColors.inkMuted),
            ),
          ),
        ],
      ),
    );
  }
}

class _FrozenMeal {
  final String recipeId;
  final String itemId;
  _FrozenMeal({required this.recipeId, required this.itemId});
}

class _PlanData {
  final String? homeId;
  final List<String> activeMeals;
  final List<Recipe> recipes;
  final Map<String, Recipe> recipesById;

  /// Preparados del súper del hogar (también los quitados de la lista, para
  /// poder mostrar lo que ya está planificado).
  final Map<String, ReadyMeal> readyById;
  final List<MealPlanEntry> entries;
  final List<MealPlanEntry> laterEntries;
  final List<HouseholdMember> members;

  /// true si algún perfil del hogar cocina en modo 'mealprep' (en lote). Solo
  /// entonces mostramos la sección "Plan de cocción".
  final bool isMealPrep;

  /// Modo "Cada dos días": comidas con sobras al día siguiente.
  final bool isAlternate;
  final DashboardPrefs prefs;

  /// Objetivo de calorías diario de la persona (null si no lo tiene).
  final int? targetKcal;

  /// Semana de cole de los peques (por nombre): comedor y almuerzo.
  final Map<String, KidSchool> kidSchools;

  _PlanData({
    required this.homeId,
    this.kidSchools = const {},
    this.activeMeals = const ['lunch', 'dinner'],
    this.recipes = const [],
    this.recipesById = const {},
    this.readyById = const {},
    this.entries = const [],
    this.laterEntries = const [],
    this.members = const [],
    this.isMealPrep = false,
    this.isAlternate = false,
    this.targetKcal,
    DashboardPrefs? prefs,
  }) : prefs = prefs ?? DashboardPrefs.defaults();
}

/// Bottom sheet para elegir una receta del hogar: buscador por nombre o
/// ingrediente, categorías (arranca en la del hueco, p. ej. "Desayuno") y
/// lista con foto. Devuelve la receta elegida (Navigator.pop) o null.
/// El buscador de recetas del plan, para elegir un plato desde otra
/// pantalla (Invitados). Null si se cancela o se elige un preparado.
Future<Recipe?> pickRecipe(
  BuildContext context, {
  required String title,
  required List<Recipe> recipes,
  String? mealType,
}) async {
  final picked = await showModalBottomSheet<Object>(
    context: context,
    backgroundColor: AppColors.cream,
    isScrollControlled: true,
    useSafeArea: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
    ),
    builder: (ctx) => _RecipePickerSheet(
      title: title,
      recipes: recipes,
      mealType: mealType,
      allowReady: false,
    ),
  );
  return picked is Recipe ? picked : null;
}

class _RecipePickerSheet extends StatefulWidget {
  /// Lo que devuelve la hoja al tocar "Comprado hecho".
  static const boughtReady = 'bought_ready';

  final String title;
  final List<Recipe> recipes;
  final String? mealType;

  /// Ofrece "Comprado hecho" (preparados del súper).
  final bool allowReady;
  const _RecipePickerSheet({
    required this.title,
    required this.recipes,
    this.mealType,
    this.allowReady = true,
  });

  @override
  State<_RecipePickerSheet> createState() => _RecipePickerSheetState();
}

class _RecipePickerSheetState extends State<_RecipePickerSheet> {
  final TextEditingController _searchCtrl = TextEditingController();
  String _query = '';
  late String? _category =
      widget.mealType != null &&
          widget.recipes.any((r) => r.mealTypes.contains(widget.mealType))
      ? widget.mealType
      : null;

  // Colecciones del hogar con alguna receta, para elegir de una de ellas.
  List<RecipeCollection> _collections = const [];
  String? _collectionId;

  @override
  void initState() {
    super.initState();
    _loadCollections();
  }

  Future<void> _loadCollections() async {
    try {
      final ids = {for (final r in widget.recipes) r.id};
      final cols = await RecipeCollectionsService().list();
      if (!mounted) return;
      setState(
        () => _collections = [
          for (final c in cols)
            if (c.recipeIds.any(ids.contains)) c,
        ],
      );
    } catch (_) {
      // Sin conexión se elige sin colecciones.
    }
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final inCollection = _collections
        .where((c) => c.id == _collectionId)
        .firstOrNull
        ?.recipeIds
        .toSet();
    // Favoritas primero dentro de lo encontrado.
    final found = browseRecipes(
      inCollection == null
          ? widget.recipes
          : widget.recipes.where((r) => inCollection.contains(r.id)).toList(),
      query: _query,
      category: _category,
    );
    final visible = [
      ...found.where((r) => r.isFavorite),
      ...found.where((r) => !r.isFavorite),
    ];

    return Padding(
      // Deja espacio para el teclado al buscar.
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.85,
        maxChildSize: 0.95,
        minChildSize: 0.4,
        builder: (context, scrollController) => CustomScrollView(
          controller: scrollController,
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 8, 8),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        widget.title,
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 22,
                          color: AppColors.ink,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: context.l.close,
                      icon: const Icon(Icons.close_rounded),
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: TextField(
                  controller: _searchCtrl,
                  onChanged: (v) => setState(() => _query = v),
                  textInputAction: TextInputAction.search,
                  textAlignVertical: TextAlignVertical.center,
                  decoration: InputDecoration(
                    hintText: context.l.recSearchHint,
                    prefixIcon: Icon(
                      Icons.search_rounded,
                      color: AppColors.inkMuted,
                    ),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            tooltip: context.l.clear,
                            icon: Icon(
                              Icons.close_rounded,
                              color: AppColors.inkMuted,
                            ),
                            onPressed: () => setState(() {
                              _searchCtrl.clear();
                              _query = '';
                            }),
                          ),
                    filled: true,
                    fillColor: AppColors.card,
                    contentPadding: const EdgeInsets.symmetric(vertical: 2),
                    enabledBorder: SoftInputBorder(
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      borderSide: BorderSide(
                        color: AppColors.cardEdge,
                        width: 1,
                      ),
                    ),
                    focusedBorder: SoftInputBorder(
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      borderSide: BorderSide(
                        color: AppColors.terracotta,
                        width: 1.6,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            if (widget.allowReady)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
                  child: ListTile(
                    leading: Icon(
                      Icons.shopping_bag_outlined,
                      color: AppColors.inkMuted,
                    ),
                    title: Text(
                      context.l.planBoughtReady,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                    subtitle: Text(context.l.planBoughtReadyHint),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: () => Navigator.of(
                      context,
                    ).pop(_RecipePickerSheet.boughtReady),
                  ),
                ),
              ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
                child: RecipeCategoryChips(
                  recipes: widget.recipes,
                  selected: _category,
                  onSelected: (c) => setState(() => _category = c),
                ),
              ),
            ),
            if (_collections.isNotEmpty)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final c in _collections)
                        FilterChip(
                          avatar: Icon(
                            Icons.bookmark_rounded,
                            size: 16,
                            color: AppColors.terracotta,
                          ),
                          label: Text(c.name),
                          selected: c.id == _collectionId,
                          showCheckmark: false,
                          // Dentro de una colección se ve entera, sea la
                          // comida que sea.
                          onSelected: (on) => setState(() {
                            _collectionId = on ? c.id : null;
                            if (on) _category = null;
                          }),
                        ),
                    ],
                  ),
                ),
              ),
            if (visible.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Text(
                    context.l.planNoMatch,
                    style: TextStyle(color: AppColors.inkMuted),
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                sliver: SliverList.builder(
                  itemCount: visible.length,
                  itemBuilder: (context, i) => _PickerRecipeTile(
                    recipe: visible[i],
                    onTap: () => Navigator.of(context).pop(visible[i]),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Fila del selector: foto, nombre, tiempo y calorías, y corazón si es
/// favorita.
class _PickerRecipeTile extends StatelessWidget {
  const _PickerRecipeTile({required this.recipe, required this.onTap});

  final Recipe recipe;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final meta = [
      if (recipe.totalTimeMinutes case final int m when m > 0) '$m min',
      if (recipe.calories != null) '${recipe.calories} kcal',
    ].join(' · ');
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Material(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                RecipeImage(recipe: recipe, width: 64, height: 64, radius: 14),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        recipe.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
                          color: AppColors.ink,
                        ),
                      ),
                      if (meta.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          meta,
                          style: TextStyle(
                            fontSize: 13,
                            color: AppColors.inkMuted,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                if (recipe.isFavorite)
                  Padding(
                    padding: const EdgeInsets.only(left: 8, right: 4),
                    child: Icon(
                      Icons.favorite_rounded,
                      size: 18,
                      color: AppColors.favorite,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Datos de un preparado nuevo: si es plato o postre y sus calorías por
/// ración (opcional). Dueño de su controlador para no liberarlo antes de
/// tiempo al cerrar el diálogo.
class _ReadyMealForm extends StatefulWidget {
  const _ReadyMealForm({required this.name, required this.dessert});

  final String name;
  final bool dessert;

  @override
  State<_ReadyMealForm> createState() => _ReadyMealFormState();
}

class _ReadyMealFormState extends State<_ReadyMealForm> {
  final _kcal = TextEditingController();
  late bool _dessert = widget.dessert;

  @override
  void dispose() {
    _kcal.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(widget.name),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SegmentedPill(
            labels: [context.l.planReadyMain, context.l.planReadyDessert],
            selected: _dessert ? 1 : 0,
            onChanged: (i) => setState(() => _dessert = i == 1),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: _kcal,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(labelText: context.l.planReadyKcal),
          ),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: Text(context.l.cancel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop((
            dessert: _dessert,
            kcal: double.tryParse(_kcal.text.trim().replaceAll(',', '.')),
          )),
          child: Text(context.l.save),
        ),
      ],
    );
  }
}

/// Pide el nombre de la semana que se guarda. El controlador vive con el
/// diálogo (si se libera al cerrar, el campo da error al animarse).
class _NameDialog extends StatefulWidget {
  const _NameDialog({required this.initial});
  final String initial;

  @override
  State<_NameDialog> createState() => _NameDialogState();
}

class _NameDialogState extends State<_NameDialog> {
  late final _ctrl = TextEditingController(text: widget.initial);

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    title: Text(context.l.swSaveWeek),
    content: TextField(
      controller: _ctrl,
      autofocus: true,
      maxLength: 60,
      textCapitalization: TextCapitalization.sentences,
      decoration: InputDecoration(hintText: context.l.swNameHint),
      onSubmitted: (v) => Navigator.pop(context, v),
    ),
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: Text(context.l.cancel),
      ),
      FilledButton(
        onPressed: () => Navigator.pop(context, _ctrl.text),
        child: Text(context.l.save),
      ),
    ],
  );
}
