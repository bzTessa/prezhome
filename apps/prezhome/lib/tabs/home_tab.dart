import '../utils/calendar_days.dart';
import '../services/cooked_meals.dart';
import '../services/home_members.dart';
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../add_inventory_item_screen.dart';
import '../add_recipe_chooser.dart';
import '../discover_recipes_screen.dart';
import '../economy_screen.dart';
import '../food_diary_screen.dart';
import '../global_search_screen.dart';
import '../household_screen.dart';
import '../peques_screen.dart';
import '../onboarding/members_editor.dart';
import '../inbox_screen.dart';
import '../main_shell.dart';
import '../meal_plan_screen.dart';
import '../profile_wizard_screen.dart';
import '../recipe_detail_screen.dart';
import '../scan_ticket_screen.dart';
import '../shared_expenses_screen.dart';
import '../shopping_list_screen.dart';
import '../models/home_person.dart';
import '../models/kid_school.dart';
import '../services/offline_provider.dart';
import '../services/rows_cache.dart';
import '../services/school_sandwiches.dart';
import '../utils/sentence_case.dart';
import '../widgets/person_avatar.dart';
import '../widgets/kids/kid_school_section.dart';
import '../models/peques_guide.dart';
import '../stats_screen.dart';
import '../models/dashboard_prefs.dart';
import '../models/inventory_item.dart';
import '../models/meal_plan_entry.dart';
import '../models/recipe.dart';
import '../models/nutrition_profile.dart';
import '../models/task.dart';
import '../services/first_steps.dart';
import '../services/home_people.dart';
import '../services/home_food_restrictions.dart';
import '../services/home_screen_widget.dart';
import '../services/week_summary.dart';
import '../services/inbox.dart';
import '../services/pantry_usage.dart';
import '../services/plan_diary.dart';
import '../services/plan_repeats.dart';
import '../services/recipe_photo_audit.dart';
import '../services/batch_keep.dart';
import '../services/taper_sync.dart';
import '../services/thaw_feedback.dart';
import '../services/plan_prefs.dart';
import '../utils/meal_states.dart';
import '../services/shopping_checkout.dart';
import '../services/task_scheduler.dart';
import '../services/person_avatars.dart';
import '../theme/app_motion.dart';
import '../theme/app_section.dart';
import '../theme/app_theme.dart';
import '../widgets/tactile_button.dart';
import '../widgets/streak_card.dart';
import '../widgets/fasting_card.dart';
import '../widgets/skeleton.dart';
import '../widgets/miau_character.dart';
import '../widgets/plan/plan_parts.dart';
import '../widgets/recipe_image.dart';
import '../widgets/dish_illustration.dart';
import '../widgets/panel.dart';
import '../widgets/tasks/rooms.dart' show RoomPicture;
import '../widgets/cat_glow.dart';
import '../widgets/home/first_steps_card.dart';
import '../widgets/home/casa_section.dart';
import '../widgets/home/folded_numbers.dart';
import '../utils/plan_prompt.dart';
import '../widgets/home/warm_today.dart';
import '../widgets/home/not_cooking_sheet.dart';
import '../services/not_cooking.dart';
import '../widgets/home/week_summary_card.dart';
import '../widgets/animations/animated_counter.dart';
import '../widgets/animations/celebrate.dart';
import '../widgets/animations/press_scale.dart';
import '../widgets/animations/staggered_entrance.dart';
import '../utils/day_brief.dart';
import '../utils/task_share.dart' show catchUpDates;
import '../utils/friendly_error.dart';
import '../utils/miau_mood_resolver.dart';
import '../utils/pantry_ideas.dart' show formatEuros, pantryNamesForIdeas;
import '../utils/recipe_browse.dart' show readyToCook;
import '../utils/ticket_date.dart';
import '../l10n/l10n.dart';
import '../away_screen.dart';
import '../models/home_extras.dart';
import '../pets_screen.dart';
import '../services/home_extras.dart';
import '../utils/quick_capture.dart' show CaptureTarget;
import '../widgets/quick_capture_sheet.dart' show saveCapture;
import '../daily_items_screen.dart';
import '../services/daily_items.dart';
import '../widgets/home/daily_today.dart';
import '../utils/freeze_first.dart';

/// Pestaña de Inicio: dashboard con el resumen del día del hogar (comidas de
/// hoy, calorías, tareas y gasto). El plan semanal/mensual vive ahora en la
/// pestaña Comidas > Plan, así que Inicio solo muestra el resumen.
class HomeTab extends StatefulWidget {
  /// Petición de cambiar a la pestaña Despensa (sub-tab Inventario). La inyecta
  /// MainShell para que la tarjeta de caducidades aterrice donde el inventario
  /// vive de verdad, en lugar de abrir una InventoryScreen suelta.
  final VoidCallback? onNavigateToDespensa;

  /// Saltos a las pestañas Compra y Tareas desde los accesos de un vistazo.
  final VoidCallback? onNavigateToShopping;
  final VoidCallback? onNavigateToTasks;

  /// Lleva a Comidas > Plan, el único plan semanal.
  final VoidCallback? onNavigateToPlan;
  const HomeTab({
    super.key,
    this.onNavigateToDespensa,
    this.onNavigateToShopping,
    this.onNavigateToTasks,
    this.onNavigateToPlan,
  });

  @override
  State<HomeTab> createState() => HomeTabState();
}

class HomeTabState extends State<HomeTab> {
  final SupabaseClient _client = Supabase.instance.client;

  // Comidas planificadas para HOY (mismo patrón de consulta que el plan).
  List<_PlanItem> _todayItems = [];

  // Y para mañana: por la noche, Hoy enseña lo de mañana.
  List<_PlanItem> _tomorrowItems = [];

  // ¿La semana que viene ya tiene algo planificado? (null = no se sabe).
  bool? _nextWeekPlanned;

  // Sin plan para hoy: una receta que se puede hacer ya con lo de casa.
  Recipe? _suggestion;
  int _householdSize = 1;

  /// Bebés y niños de casa (sin cuenta): con alguno sale la fila «Peques».
  List<HomePerson> _kids = const [];
  String? _kidsHomeId;

  /// Semana de cole de cada peque (por nombre) y bocadillos congelados,
  /// para las líneas de los peques en "Tu día".
  Map<String, KidSchool> _kidSchools = const {};
  List<InventoryItem> _sandwiches = const [];
  DateTime? _sandwichTakenFor;

  /// Lo que toca esta semana de los apartados de la casa (mascotas,
  /// facturas…), solo si el hogar los tiene encendidos.
  List<HouseDue> _house = const [];
  String? _houseHomeId;
  int _homePeopleCount = 1;

  /// Viaje del modo «nos vamos» (si la casa lo usa y hay uno cerca).
  AwayTrip? _trip;

  /// Lo casero de "Lo de cada día" (kéfir…), con su "Hecho".
  List<DailyToday> _daily = const [];
  String? _dailyHomeId;
  final Set<String> _dailyBusy = {};

  // Resumen de tareas pendientes del hogar (is_done == false).
  List<HomeTask> _pendingTasks = [];

  /// Tareas hechas hoy (puntuales o recurrentes), para tacharlas en Tu día.
  List<HomeTask> _doneTodayTasks = [];

  // Resumen de economía del mes en curso.
  double _monthSpent = 0;
  double _monthBudget = 0;

  // Resumen de calorías de hoy (diario de consumo personal).
  double _todayCalories = 0;
  int? _targetCalories;

  // ¿El perfil nutricional está completo? Si no lo está, invitamos a calcular
  // el objetivo de calorías con el cuestionario guiado.
  bool _profileComplete = true;

  // Resumen de caducidades del inventario de comida del hogar: cuántos
  // alimentos caducan pronto y cuántos ya han caducado.
  int _expired = 0;

  // Nombres de lo que caduca pronto, lo más urgente primero.
  List<String> _expiringNames = [];

  /// Lo que el plan usa después de que caduque: a congelar ya.
  List<String> _freezeFirst = [];

  // Productos pendientes en la lista de la compra (para el acceso de un
  // vistazo).
  int _pendingShopping = 0;

  // Primeros nombres de la lista, para el widget de la Compra.
  List<String> _shoppingNames = const [];

  // Preferencias de personalización del dashboard (orden/visibilidad de
  // tarjetas y accesos rápidos). Por usuario, en profiles.dashboard_prefs.
  DashboardPrefs _prefs = DashboardPrefs.defaults();

  // Hasta la primera carga completa se ven esqueletos, no tarjetas a cero.
  bool _loaded = false;

  static const _mealOrder = [
    'breakfast',
    'lunch',
    'dinner',
    'snack',
    'dessert',
  ];

  @override
  void initState() {
    super.initState();
    _loadDashboard();
  }

  /// Recarga los datos del dashboard. Lo llama MainShell cuando la pestaña
  /// Inicio vuelve a estar en primer plano, para reflejar un plan recién
  /// generado o un cuestionario completado sin recargar toda la app.
  void refreshActiveView() => _loadDashboard();

  /// Carga todas las secciones del dashboard. Cada carga tiene su propio
  /// try/catch, de modo que un fallo en una no impide ver las demás.
  // Clave estable para refrescar la racha en segundo plano sin desmontarla
  // ni hacer saltar las tarjetas de debajo al cambiar a Hoy.
  final GlobalKey<StreakCardState> _streakKey = GlobalKey<StreakCardState>();

  /// Tápers congelados ya comidos de los que preguntar qué tal estaban.
  List<ThawPending> _thawPending = const [];

  Future<void> _loadThawPending() async {
    final list = await ThawFeedback.pending();
    if (mounted) setState(() => _thawPending = list);
  }

  Future<void> _rateThaw(ThawPending p) async {
    final good = await showModalBottomSheet<bool>(
      context: context,
      backgroundColor: AppColors.cream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                ctx.l.thawRateTitle(p.name),
                style: AppTextStyles.sheetTitle,
              ),
              const SizedBox(height: 4),
              Text(ctx.l.thawRateHint, style: AppTextStyles.bodyMuted),
              const SizedBox(height: 18),
              TactileButton(
                label: ctx.l.thawRateGood,
                onPressed: () => Navigator.of(ctx).pop(true),
              ),
              const SizedBox(height: 8),
              OutlinedButton(
                onPressed: () => Navigator.of(ctx).pop(false),
                child: Text(ctx.l.thawRateBad),
              ),
            ],
          ),
        ),
      ),
    );
    if (good == null) return;
    HapticFeedback.lightImpact();
    setState(
      () => _thawPending = [
        for (final x in _thawPending)
          if (x.recipeId != p.recipeId) x,
      ],
    );
    try {
      await ThawFeedback.answer(_client, p.recipeId, good: good);
      if (!mounted || good) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l.thawRateSaved(p.name))));
    } catch (e) {
      debugPrint('HomeTab._rateThaw error: $e');
    }
  }

  Future<void> _loadDashboard() async {
    _profileFuture = null; // perfil fresco en cada recarga
    unawaited(_streakKey.currentState?.refresh());
    await Future.wait([
      _loadPrefs(),
      Inbox(_client).refreshCount(),
      _loadTodayPlan(),
      _loadTasksSummary(),
      _loadEconomySummary(),
      _loadCaloriesSummary(),
      _loadExpirySummary(),
      _loadPendingShopping(),
      _loadWeekSummary(),
      _loadThawPending(),
      _loadHouse(),
      _loadDaily(),
    ]);
    if (mounted && !_loaded) setState(() => _loaded = true);
  }

  /// Resumen de la semana (domingo y lunes).
  WeekSummary? _week;

  Future<void> _loadWeekSummary() async {
    try {
      final homeId = (await _profile())?['home_id'] as String?;
      if (homeId == null) return;
      final w = await WeekSummary.load(_client, homeId);
      if (mounted) setState(() => _week = w);
    } catch (_) {}
  }

  void _dismissWeek() {
    final w = _week;
    if (w == null) return;
    unawaited(WeekSummary.dismiss(w.weekStart));
    setState(() => _week = null);
  }

  // Todas las tarjetas leen la misma fila de perfil: una sola petición en vez
  // de una por tarjeta.
  Future<Map<String, dynamic>?>? _profileFuture;

  /// Inicial del nombre, para el botón de Mi hogar y Ajustes.
  String? _initial;
  String _firstName = '';
  String? _myAvatar;

  // Sin conexión, Hoy enseña la última copia (perfil, plan y tareas) en vez
  // de un día vacío.
  Future<Map<String, dynamic>?> _profile() =>
      _profileFuture ??= RowsCache.fetchOne(
        'home_profile:${_client.auth.currentUser!.id}',
        () => _client
            .from('profiles')
            .select()
            .eq('id', _client.auth.currentUser!.id)
            .maybeSingle(),
      );

  /// Carga las preferencias del dashboard del usuario (orden/visibilidad de
  /// tarjetas y accesos rápidos). Si no hay, usa las por defecto.
  Future<void> _loadPrefs() async {
    try {
      final user = _client.auth.currentUser;
      if (user == null) return;
      final row = await _profile();
      final name = (row?['full_name'] as String?)?.trim() ?? '';
      final nextInitial = name.isNotEmpty
          ? name.characters.first.toUpperCase()
          : _initial;
      final raw = row?['dashboard_prefs'];
      final prefs = raw is Map
          ? DashboardPrefs.fromJson(Map<String, dynamic>.from(raw))
          : DashboardPrefs.defaults();
      final first = name.split(RegExp(r'\s+')).first;
      final avatar = row?['avatar'] as String?;
      if (mounted &&
          (nextInitial != _initial ||
              prefs != _prefs ||
              first != _firstName ||
              avatar != _myAvatar)) {
        setState(() {
          _initial = nextInitial;
          _prefs = prefs;
          _firstName = first;
          _myAvatar = avatar;
        });
      }
    } catch (e) {
      debugPrint('HomeTab._loadPrefs error: $e');
    }
  }

  /// Guarda las preferencias del dashboard en el perfil del usuario.
  Future<void> _savePrefs(DashboardPrefs prefs) async {
    setState(() => _prefs = prefs);
    try {
      final user = _client.auth.currentUser;
      if (user == null) return;
      await _client
          .from('profiles')
          .update({'dashboard_prefs': prefs.toJson()})
          .eq('id', user.id);
    } catch (e) {
      debugPrint('HomeTab._savePrefs error: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(friendlyError(e, context.l.couldNotSave)),
          backgroundColor: AppColors.expired,
        ),
      );
    }
  }

  Future<void> _loadTodayPlan() async {
    try {
      final user = _client.auth.currentUser;
      if (user == null) return;
      final profile = await _profile();
      final homeId = profile?['home_id'] as String?;
      if (homeId == null) return;

      final now = DateTime.now();
      String key(DateTime d) => d.toIso8601String().split('T').first;
      final todayKey = key(now);
      final tomorrowKey = key(DateTime(now.year, now.month, now.day + 1));
      final res = await RowsCache.fetch(
        'home_today_plan:$homeId:$todayKey',
        () => _client
            .from('meal_plan_entries')
            .select(
              'id, home_id, plan_date, meal_type, recipe_id, ready_meal_id, servings, inventory_item_id, skipped, from_freezer, position, pantry_used_at, recipes(*), ready_meals(name)',
            )
            .eq('home_id', homeId)
            .inFilter('plan_date', [todayKey, tomorrowKey]),
      );

      // Tápers de la cocina en lote para hoy y mañana: esa comida ya está
      // hecha (solo falta lo que se hace al momento) y, si estaba congelada,
      // hay que sacarla la víspera.
      final tapers = <String, Set<String>>{};
      final frozenTapers = <String, Set<String>>{};
      try {
        final rows = await _client
            .from('inventory_items')
            .select('recipe_id, best_before, frozen_on')
            .eq('home_id', homeId)
            .eq('kind', 'dish')
            .inFilter('best_before', [todayKey, tomorrowKey]);
        for (final r in rows as List) {
          final id = r['recipe_id'] as String?;
          final day = (r['best_before'] as String?)?.split('T').first;
          if (id == null || day == null) continue;
          tapers.putIfAbsent(day, () => {}).add(id);
          if (r['frozen_on'] != null) {
            frozenTapers.putIfAbsent(day, () => {}).add(id);
          }
        }
      } catch (_) {
        // Sin tápers se enseña el plan como siempre.
      }

      // Lo que ya se cocinó con la receta (aquí o, antes de su hora, en
      // otro móvil del hogar).
      final cookedHere = await CookedMeals.load();
      final items = <_PlanItem>[];
      final tomorrow = <_PlanItem>[];
      final position = <_PlanItem, int>{}; // plato principal antes que postre
      for (final row in (res as List)) {
        final e = MealPlanEntry.fromMap(row);
        final rec = row['recipes'];
        Recipe? recipe;
        if (rec is Map<String, dynamic>) {
          try {
            recipe = Recipe.fromMap(rec);
          } catch (_) {}
        }
        final ready = row['ready_meals'];
        final title =
            (rec is Map ? rec['title'] : null) as String? ??
            (ready is Map ? ready['name'] : null) as String?;
        final item = _PlanItem(
          mealType: e.mealType,
          title: title ?? appL10n.recipe,
          skipped: e.skipped,
          fromFreezer: e.fromFreezer,
          recipe: recipe,
          ready: e.readyMealId != null,
          entry: e,
          cooked:
              cookedHere.contains(e.id) ||
              (e.pantryUsedAt?.isBefore(
                    planMealTime(e, PlanPrefs.current.value),
                  ) ??
                  false),
          fromTaper:
              e.recipeId != null &&
              (tapers[row['plan_date']]?.contains(e.recipeId) ?? false),
          frozenTaper:
              e.recipeId != null &&
              (frozenTapers[row['plan_date']]?.contains(e.recipeId) ?? false),
        );
        (row['plan_date'] == tomorrowKey ? tomorrow : items).add(item);
        position[item] = e.position;
      }
      int byOrder(_PlanItem a, _PlanItem b) {
        final byMeal = _mealOrder
            .indexOf(a.mealType)
            .compareTo(_mealOrder.indexOf(b.mealType));
        return byMeal != 0 ? byMeal : position[a]!.compareTo(position[b]!);
      }

      items.sort(byOrder);
      tomorrow.sort(byOrder);

      // Desde el viernes, ¿hay algo en la semana que viene?
      bool? nextWeek;
      if (now.weekday >= DateTime.friday) {
        final monday = DateTime(now.year, now.month, now.day + 8 - now.weekday);
        final next = await _client
            .from('meal_plan_entries')
            .select('id')
            .eq('home_id', homeId)
            .gte('plan_date', key(monday))
            .lt('plan_date', key(monday.add(const Duration(days: 7))))
            .limit(1);
        nextWeek = (next as List).isNotEmpty;
      }
      if (mounted) {
        setState(() {
          _todayItems = items;
          _tomorrowItems = tomorrow;
          _nextWeekPlanned = nextWeek;
        });
      }
      // Los peques salen siempre, haya plan o no.
      unawaited(_loadKids(homeId));
      if (items.isEmpty) unawaited(_loadSuggestion(homeId));
    } catch (e) {
      // No rompemos la UI (el resumen se ve sin plan), pero dejamos traza del
      // error para no confundir un fallo de carga con un dia sin plan.
      debugPrint('HomeTab._loadTodayPlan error: $e');
    }
  }

  /// Una receta para hoy que se puede hacer ya con lo que hay en casa, del
  /// tipo de comida que toca y sin nada que alguien no pueda comer. Las
  /// favoritas primero; si no, la que menos ingredientes pide.
  /// Bebés y niños de casa, para la fila «Peques».
  Future<void> _loadKids(String homeId) async {
    final svc = HomePeople(_client);
    final people = await svc.loadPeople(homeId);
    final kids = PequesGuide.kidsOf(people, DateTime.now());
    final schools = kids.isEmpty
        ? const <String, KidSchool>{}
        : await svc.schools(homeId);
    var sandwiches = const <InventoryItem>[];
    if (schools.values.any((s) => s.snack.isNotEmpty)) {
      try {
        sandwiches = SchoolSandwiches.inFreezer([
          for (final row
              in await OfflineProvider.instance.inventory.readCached())
            InventoryItem.fromMap(row),
        ]);
      } catch (_) {}
    }
    final takenFor = await SchoolSandwiches.takenFor();
    if (!mounted) return;
    setState(() {
      _sandwichTakenFor = takenFor;
      _kids = kids;
      _kidsHomeId = homeId;
      _kidSchools = {
        for (final k in kids)
          if (schools[k.id] case final s? when !s.isEmpty) k.name: s,
      };
      _sandwiches = sandwiches;
    });
  }

  String _snackLabel(KidSchool s, DateTime day) =>
      kidSnackLabel(context.l, s, day);

  /// Saca del congelador un bocadillo por peque, con deshacer.
  Future<void> _takeSandwiches(int n) async {
    final messenger = ScaffoldMessenger.of(context);
    final l = context.l;
    final before = await SchoolSandwiches.take(_sandwiches, n);
    final prev = _sandwichTakenFor;
    await SchoolSandwiches.setTakenFor(DateTime.now());
    unawaited(HapticFeedback.lightImpact());
    final home = _kidsHomeId;
    if (home != null) await _loadKids(home);
    messenger.showSnackBar(
      SnackBar(
        content: Text(l.kidSandwichTaken),
        persist: false,
        action: SnackBarAction(
          label: l.undo,
          onPressed: () async {
            await SchoolSandwiches.restore(before);
            await SchoolSandwiches.setTakenFor(prev);
            if (home != null && mounted) await _loadKids(home);
          },
        ),
      ),
    );
  }

  Future<void> _loadSuggestion(String homeId) async {
    try {
      final recRes = await _client
          .from('recipes')
          .select('*, recipe_ingredients(name)')
          .eq('home_id', homeId);
      final recipes = [for (final m in recRes as List) Recipe.fromMap(m)];
      if (recipes.isEmpty) return;
      final invRes = await _client
          .from('inventory_items')
          .select()
          .eq('home_id', homeId);
      final pantry = pantryNamesForIdeas([
        for (final r in invRes as List)
          InventoryItem.fromMap(Map<String, dynamic>.from(r)),
      ], max: 1000);
      final limits = await HomeFoodRestrictions.load(_client);
      final meal = _suggestionMeal;
      final ready =
          limits
              .safeRecipes(readyToCook(recipes, pantry))
              .where((r) => r.mealTypes.isEmpty || r.mealTypes.contains(meal))
              .toList()
            ..sort((a, b) {
              if (a.isFavorite != b.isFavorite) return a.isFavorite ? -1 : 1;
              return a.ingredientNames.length.compareTo(
                b.ingredientNames.length,
              );
            });
      final people = await homeMemberRows(_client, homeId);
      final today = DateTime.now();
      final kids = await HomePeople(_client).loadPeople(homeId);
      final size =
          (people as List).length +
          kids.fold<double>(0, (t, p) => t + p.portionOn(today));
      if (!mounted) return;
      setState(() {
        _suggestion = ready.isEmpty ? null : ready.first;
        _householdSize = size.ceil().clamp(1, 12);
      });
    } catch (e) {
      debugPrint('HomeTab._loadSuggestion error: $e');
    }
  }

  /// Comida o cena según la hora, para la propuesta de un toque.
  String get _suggestionMeal => DateTime.now().hour < 16 ? 'lunch' : 'dinner';

  /// Pone la receta propuesta en el plan de hoy.
  Future<void> _acceptSuggestion(Recipe r) async {
    final meal = _suggestionMeal;
    try {
      await _client
          .from('meal_plan_entries')
          .insert(
            MealPlanEntry(
              homeId: r.homeId,
              date: DateTime.now(),
              mealType: meal,
              recipeId: r.id,
              servings: _householdSize,
            ).toMap(),
          );
      HapticFeedback.selectionClick();
      setState(() => _suggestion = null);
      await _loadTodayPlan();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(friendlyError(e))));
    }
  }

  /// Por la noche (una hora después de la cena, y nunca antes de las 19:00)
  /// lo que importa es mañana.
  bool get _evening {
    final now = DateTime.now();
    final minutes = now.hour * 60 + now.minute;
    final dinner = PlanPrefs.current.value.minutesOf('dinner');
    final from = (dinner + 60).clamp(19 * 60, 22 * 60);
    return minutes >= from;
  }

  /// "Ponerme al día" (igual que en Tareas): las que se repiten saltan a su
  /// próxima vez y las puntuales pasan a hoy, sin puntos. Se puede deshacer.
  Future<void> _catchUp(List<HomeTask> overdue) async {
    String key(DateTime d) => d.toIso8601String().split('T').first;
    final dates = catchUpDates(overdue, DateTime.now());
    try {
      for (final t in overdue) {
        final d = dates[t.id];
        if (d == null) continue;
        await _client
            .from('tasks')
            .update({'due_date': key(d), 'next_due': key(d)})
            .eq('id', t.id);
      }
      HapticFeedback.selectionClick();
      await _loadTasksSummary();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l.tskCaughtUp),
          action: SnackBarAction(
            label: context.l.undo,
            onPressed: () async {
              for (final t in overdue) {
                final old = t.nextDue ?? t.dueDate;
                await _client
                    .from('tasks')
                    .update({
                      'due_date': t.dueDate == null ? null : key(t.dueDate!),
                      'next_due': old == null ? null : key(old),
                    })
                    .eq('id', t.id);
              }
              await _loadTasksSummary();
            },
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(friendlyError(e))));
    }
  }

  /// Desde el viernes, si la semana que viene está vacía, se prepara de un
  /// toque (el plan aprende de lo que gustó).
  void _prepareNextWeek() {
    final now = DateTime.now();
    MealPlanScreen.generateWeek.value = DateTime(
      now.year,
      now.month,
      now.day + 8 - now.weekday,
    );
    _openMealPlan();
  }

  /// Carga las tareas pendientes del hogar (mismo patrón de consulta que
  /// lib/tasks_screen.dart) y las guarda ordenadas por su proxima aparicion
  /// (next_due ?? due_date) ascendente; las que no tienen fecha van al final.
  Future<void> _loadTasksSummary() async {
    try {
      final user = _client.auth.currentUser;
      if (user == null) return;
      final profile = await _profile();
      final homeId = profile?['home_id'] as String?;
      if (homeId == null) return;
      // De quién es cada tarea, con su dibujo.
      unawaited(
        PersonAvatars.load(_client, homeId).then((_) {
          if (mounted) setState(() {});
        }),
      );

      final tasksRes = await RowsCache.fetch(
        'home_tasks:$homeId',
        () => _client
            .from('tasks')
            .select()
            .eq('home_id', homeId)
            .eq('is_done', false),
      );
      // Lo que tocaba durante un viaje no sale como atrasado.
      final trip = await HomeExtras(_client).lastTrip(homeId);
      final pending = pauseTasksForTrip(
        tasksRes as List,
        trip,
      ).map(HomeTask.fromMap).toList();

      // Ordenar por la proxima aparicion real (next_due o, por
      // compatibilidad, due_date), igual que _todayTasks/_taskWhen; las tareas
      // sin fecha van al final. Esto alinea el orden con el resto del flujo:
      // las filas backfilled por 0030 (con next_due adelantado y due_date
      // antiguo) se ordenan por cuando toca de verdad, no por la fecha vieja.
      pending.sort((a, b) {
        final da = a.nextDue ?? a.dueDate;
        final db = b.nextDue ?? b.dueDate;
        if (da == null && db == null) return 0;
        if (da == null) return 1;
        if (db == null) return -1;
        return da.compareTo(db);
      });

      final now = DateTime.now();
      final midnight = DateTime(now.year, now.month, now.day).toUtc();
      final doneRes = await _client
          .from('tasks')
          .select()
          .eq('home_id', homeId)
          .gte('last_completed_at', midnight.toIso8601String())
          .catchError((_) => <dynamic>[]);
      final doneToday = (doneRes as List)
          .map((m) => HomeTask.fromMap(m))
          .toList();

      if (mounted) {
        setState(() {
          _pendingTasks = pending;
          _doneTodayTasks = doneToday;
        });
      }
    } catch (e) {
      // No rompemos la UI (la tarjeta se ve vacía), pero dejamos traza del
      // error para no confundir un fallo de carga con un hogar sin tareas.
      debugPrint('HomeTab._loadTasksSummary error: $e');
    }
  }

  /// Tareas pendientes cuya proxima fecha (next_due o, por compatibilidad,
  /// due_date) es HOY o ya pasada, mas las que no tienen fecha (toca cuando se
  /// pueda). Son las que la usuaria puede marcar directamente desde el
  /// Dashboard.
  List<HomeTask> get _todayTasks {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    return _pendingTasks.where((t) {
      final due = t.nextDue ?? t.dueDate;
      if (due == null) return true; // sin fecha: siempre a mano
      final d = DateTime(due.year, due.month, due.day);
      return !d.isAfter(today); // hoy o atrasada
    }).toList();
  }

  /// Completa una tarea directamente desde el Dashboard reutilizando la misma
  /// logica (puntos + reprogramacion) que la pantalla de Tareas, y refresca el
  /// resumen sin reiniciar la app.
  Future<void> _completeTaskFromDashboard(HomeTask task) async {
    try {
      HapticFeedback.lightImpact();
      final scheduler = TaskScheduler(_client);
      await scheduler.complete(task);
      // Por turnos, igual que desde Tareas: la próxima vez le toca a otra.
      final me = _client.auth.currentUser?.id;
      if (me != null) {
        try {
          await scheduler.rotateAfter(task, me);
        } catch (_) {}
      }
      if (isShoppingTask(task.title)) {
        await ShoppingCheckout().markAllBoughtForCurrentUser();
      }
      if (mounted) {
        // Micro-celebración reutilizable (respeta reduce-motion: no hace nada
        // visible aparatoso) además del SnackBar de puntos existente.
        Celebrate.show(context);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(context.l.homePointsSnack(task.points))),
        );
      }
      await _loadTasksSummary();
    } catch (e) {
      debugPrint('HomeTab._completeTaskFromDashboard error: $e');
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

  /// Calcula el gasto del mes en curso y el presupuesto, con la MISMA
  /// lógica de rango de mes y suma de tickets que lib/economy_screen.dart.
  Future<void> _loadEconomySummary() async {
    try {
      final user = _client.auth.currentUser;
      if (user == null) return;
      final profile = await _profile();
      final homeId = profile?['home_id'] as String?;
      if (homeId == null) return;

      final now = DateTime.now();
      final monthStart = DateTime(now.year, now.month, 1);
      final monthEnd = DateTime(now.year, now.month + 1, 1);

      final (budgetRow, ticketsRes) = await (
        _client
            .from('budgets')
            .select('monthly_amount')
            .eq('home_id', homeId)
            .maybeSingle(),
        _client
            .from('tickets')
            .select('total_amount')
            .eq('home_id', homeId)
            .or(ticketRangeFilter(monthStart, monthEnd)),
      ).wait;
      final budget = (budgetRow?['monthly_amount'] as num?)?.toDouble() ?? 0;
      final spent = (ticketsRes as List).fold<double>(
        0,
        (a, t) => a + ((t['total_amount'] as num?)?.toDouble() ?? 0),
      );

      if (mounted) {
        setState(() {
          _monthBudget = budget;
          _monthSpent = spent;
        });
      }
    } catch (e) {
      // No rompemos la UI (la tarjeta se ve a 0), pero dejamos traza del
      // error para no confundir un fallo de carga con un mes sin gastos.
      debugPrint('HomeTab._loadEconomySummary error: $e');
    }
  }

  /// Suma las calorías del diario de consumo personal de HOY y lee el objetivo
  /// diario del perfil. Es personal (va por user_id), a diferencia del resto
  /// de resúmenes del dashboard que son por hogar.
  Future<void> _loadCaloriesSummary() async {
    try {
      final user = _client.auth.currentUser;
      if (user == null) return;
      await PlanDiary.sync(_client);
      // Lo usado en las comidas del plan sale también de la despensa.
      // Al acabar, se recuentan las caducidades: si no, "Tu día" se queda con
      // la cuenta de antes de descontar (p. ej. 8 caducados cuando ya son 7).
      unawaited(
        Future.wait([
          PantryUsage.syncPlan(_client),
          TaperSync.sync(_client),
          DailyItems(_client).syncConsumption(),
        ]).then((_) {
          if (mounted) _loadExpirySummary();
        }, onError: (_) {}),
      );
      // Fotos automáticas antiguas que no son del plato: se cambian o se quitan.
      unawaited(RecipePhotoAudit.run(_client));

      final profileRow = await _profile();
      // Las comidas que se repiten, puestas en el plan de las 2 próximas semanas.
      if (profileRow?['home_id'] case final String homeId) {
        final now = DateTime.now();
        unawaited(
          PlanRepeats.fill(
            _client,
            homeId,
            DateTime(now.year, now.month, now.day + 15),
          ),
        );
      }
      final profile = profileRow != null
          ? NutritionProfile.fromMap(profileRow)
          : null;
      final target = profile?.targetCalories;
      final complete = profile?.isComplete ?? false;

      final todayKey = DateTime.now().toIso8601String().split('T').first;
      final res = await _client
          .from('food_log_entries')
          .select('calories')
          .eq('user_id', user.id)
          .eq('log_date', todayKey);
      final total = (res as List).fold<double>(
        0,
        (a, e) => a + ((e['calories'] as num?)?.toDouble() ?? 0),
      );

      if (mounted) {
        setState(() {
          _targetCalories = target;
          _todayCalories = total;
          _profileComplete = complete;
        });
      }
    } catch (e) {
      // No rompemos la UI (la tarjeta se ve a 0), pero dejamos traza del
      // error para no confundir un fallo de carga con un día sin comidas.
      debugPrint('HomeTab._loadCaloriesSummary error: $e');
    }
  }

  /// Cuenta los alimentos del inventario del hogar que caducan pronto y los que
  /// ya han caducado, usando la misma semántica de [InventoryItem.expiryStatus]
  /// que la pantalla de Despensa. Solo cuenta comida (itemType == 'comida'),
  /// no productos de hogar/limpieza.
  Future<void> _loadExpirySummary() async {
    try {
      final user = _client.auth.currentUser;
      if (user == null) return;
      final profile = await _profile();
      final homeId = profile?['home_id'] as String?;
      if (homeId == null) return;

      // RLS ya filtra por hogar; filtramos también por home_id por claridad.
      final res = await _client
          .from('inventory_items')
          .select()
          .eq('home_id', homeId);
      final items = (res as List)
          .map((m) => InventoryItem.fromMap(m as Map<String, dynamic>))
          .where((it) => it.itemType == 'comida');

      final soon = <InventoryItem>[];
      var expired = 0;
      for (final it in items) {
        switch (it.expiryStatus) {
          case ExpiryStatus.pronto:
            soon.add(it);
          case ExpiryStatus.caducado:
            expired++;
          case ExpiryStatus.fresco:
          case ExpiryStatus.sinFecha:
            break;
        }
      }
      soon.sort(
        (a, b) => (a.daysUntilExpiry ?? 0).compareTo(b.daysUntilExpiry ?? 0),
      );

      // ¿Hay algo que el plan cocina después de que caduque? (pescado que
      // dura dos días y está puesto para el jueves).
      final freeze = await _loadFreezeFirst(homeId, items);

      if (mounted) {
        setState(() {
          _freezeFirst = freeze;
          _expiringNames = [
            for (final it in soon)
              if (!freeze.contains(it.name)) it.name,
          ];
          _expired = expired;
        });
      }
    } catch (e) {
      // No rompemos la UI (la tarjeta muestra el estado tranquilizador), pero
      // dejamos traza del error para no confundir un fallo de carga con una
      // despensa sin caducidades.
      debugPrint('HomeTab._loadExpirySummary error: $e');
    }
  }

  /// Ingredientes del plan de hoy a una semana, cruzados con lo que caduca.
  Future<List<String>> _loadFreezeFirst(
    String homeId,
    Iterable<InventoryItem> items,
  ) async {
    final now = DateTime.now();
    final week = now.add(const Duration(days: 7));
    final pending = [
      for (final it in items)
        if (it.category != 'Congelador' &&
            it.expirationDate != null &&
            it.expirationDate!.isBefore(week))
          it,
    ];
    if (pending.isEmpty) return const [];
    try {
      String key(DateTime d) => d.toIso8601String().split('T').first;
      final res = await _client
          .from('meal_plan_entries')
          .select(
            'plan_date, skipped, from_freezer, recipes(recipe_ingredients(name))',
          )
          .eq('home_id', homeId)
          .gte('plan_date', key(now))
          .lte('plan_date', key(week));
      final planned = <DateTime, List<String>>{};
      for (final m in res as List) {
        if (m['skipped'] == true || m['from_freezer'] == true) continue;
        final date = DateTime.tryParse('${m['plan_date']}');
        final ings = (m['recipes'] as Map?)?['recipe_ingredients'] as List?;
        if (date == null || ings == null) continue;
        (planned[date] ??= []).addAll([
          for (final i in ings) '${(i as Map)['name'] ?? ''}',
        ]);
      }
      return freezeBeforePlan(pending, planned, today: now);
    } catch (e) {
      debugPrint('HomeTab._loadFreezeFirst error: $e');
      return const [];
    }
  }

  /// Cuenta lo pendiente en la lista de la compra para el acceso rápido.
  Future<void> _loadPendingShopping() async {
    try {
      final user = _client.auth.currentUser;
      if (user == null) return;
      final profile = await _profile();
      final homeId = profile?['home_id'] as String?;
      if (homeId == null) return;
      final shopRes = await _client
          .from('shopping_list_items')
          .select('id, name')
          .eq('home_id', homeId)
          .eq('checked', false)
          // La lista principal, la que abre Compra: si no, sumaba también las
          // otras listas y no cuadraba con lo que se ve allí.
          .isFilter('list_id', null);
      final nextPending = (shopRes as List).length;
      _shoppingNames = [
        for (final r in shopRes.take(6))
          if ((r['name'] as String?)?.trim() case final n? when n.isNotEmpty) n,
      ];
      if (mounted && nextPending != _pendingShopping) {
        setState(() => _pendingShopping = nextPending);
      }
    } catch (e) {
      debugPrint('HomeTab._loadPendingShopping error: $e');
    }
  }

  String _greeting() {
    final h = DateTime.now().hour;
    final base = context.l.homeGreeting(
      h >= 6 && h < 14
          ? 'morning'
          : h >= 14 && h < 21
          ? 'afternoon'
          : 'night',
    );
    return _firstName.isEmpty ? base : '$base, $_firstName';
  }

  /// "Jueves, 30 de octubre" en el idioma de la app.
  /// Pasa al widget de la pantalla de inicio la comida que toca y lo
  /// pendiente.
  void _syncHomeWidget() {
    if (!mounted) return;
    final m = _prefs.activeCards.contains(DashboardCard.meals)
        ? _nextMeal()
        : null;
    final meal = m == null ? null : context.l.mealType(m.mealType);
    unawaited(
      HomeScreenWidget.updateShopping(
        title: context.l.shopListTitle,
        count: context.l.wToBuy(_pendingShopping),
        items: _shoppingNames,
      ),
    );
    unawaited(
      HomeScreenWidget.updateCapture(
        add: '+ ${context.l.wtAdd}',
        scan: context.l.shopScanTicket,
      ),
    );
    unawaited(
      HomeScreenWidget.update(
        date: _todayLabel().sentenceCase,
        mealTag: m == null
            ? null
            : [
                _showingTomorrow
                    ? context.l.homeTomorrowTag(meal!)
                    : context.l.homeTodayTag(meal!),
                PlanPrefs.current.value.timeOf(m.mealType),
              ].join(' · '),
        meal: m?.title ?? context.l.warmNothingPlanned,
        line1: _pendingShopping > 0 ? context.l.wToBuy(_pendingShopping) : null,
        line2: _expiringNames.isNotEmpty
            ? '${context.l.warmUseUp}: ${_expiringNames.take(2).join(', ')}'
            : _prefs.isModuleEnabled(HomeModule.tasks) &&
                  _pendingTasks.isNotEmpty
            ? context.l.wTasks(_pendingTasks.length)
            : null,
      ),
    );
  }

  String _todayLabel() => DateFormat.MMMMEEEEd(
    Localizations.localeOf(context).toString(),
  ).format(DateTime.now());

  @override
  Widget build(BuildContext context) {
    // Las tareas van dentro de "Tu día"; aquí quedan solo las cifras.
    final numbers = _prefs.activeCards
        .where(
          (c) => c == DashboardCard.calories || c == DashboardCard.spending,
        )
        .toList();
    // Cocina cálida: compra y caducidades van en sus fichas, no en Tu día.
    final warm = AppColors.warm;
    final allLines = !_loaded
        ? const <DayLine>[]
        : [
            for (final l in _dayLines())
              if (!warm || !_tileKinds.contains(l.kind)) l,
          ];
    final warmMeal =
        warm && _loaded && _prefs.activeCards.contains(DashboardCard.meals)
        ? _nextMeal()
        : null;
    if (_loaded) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _syncHomeWidget());
    }
    final candidateNext = _nextLine(allLines);
    // En el estilo cálido todo lo de hoy va en la misma lista.
    final next = warm ? null : candidateNext;
    final prompt = _planPrompt();
    final restLines = [
      for (final l in allLines)
        if (!identical(l, next)) l,
    ];
    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          color: AppColors.terracotta,
          onRefresh: _loadDashboard,
          child: ListView(
            padding: EdgeInsets.fromLTRB(
              warm ? AppSpacing.lg : AppSpacing.xl,
              warm ? AppSpacing.sm : AppSpacing.lg,
              warm ? AppSpacing.lg : AppSpacing.xl,
              AppSpacing.xxxl * 2,
            ),
            children: [
              StaggeredEntrance(index: 0, child: _header()),
              SizedBox(height: AppColors.warm ? AppSpacing.md : AppSpacing.xl),

              if (!_loaded)
                const HomeSkeleton()
              else ...[
                FirstStepsCard(onOpen: _openFirstStep),
                if (warmMeal != null) ...[
                  StaggeredEntrance(index: 1, child: _warmMealHero(warmMeal)),
                  const SizedBox(height: AppSpacing.md),
                ],
                // Sin plan, lo primero es decidir qué se come.
                if (warm &&
                    _prefs.activeCards.contains(DashboardCard.meals) &&
                    _todayItems.isEmpty &&
                    warmMeal == null) ...[
                  StaggeredEntrance(index: 1, child: _todayMealHero()),
                  const SizedBox(height: AppSpacing.md),
                ],
                if (warm) ...[
                  StaggeredEntrance(
                    index: 1,
                    child: _warmToday(allLines, excludeMeal: warmMeal),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                ],
                if ((_house.isNotEmpty || _trip != null) && !warm) ...[
                  StaggeredEntrance(
                    index: 1,
                    child: WarmTiles(
                      tiles: [
                        if (_trip != null) _tripTile(),
                        if (_house.isNotEmpty) _houseTile(),
                      ],
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
                if (_daily.isNotEmpty && !warm) ...[
                  StaggeredEntrance(index: 1, child: _dailyCard()),
                  const SizedBox(height: AppSpacing.md),
                ],
                if (_week != null) ...[
                  StaggeredEntrance(
                    index: 1,
                    child: WeekSummaryCard(
                      summary: _week!,
                      onDismiss: _dismissWeek,
                    ),
                  ),
                  SizedBox(height: warm ? AppSpacing.md : AppSpacing.lg),
                ],
                if (next != null) ...[
                  StaggeredEntrance(index: 1, child: _nextUpCard(next)),
                  SizedBox(height: warm ? AppSpacing.md : AppSpacing.lg),
                ],
                // Lo grande de Hoy: Tu día (comidas, tareas, caducidades y
                // compra). Tocar lleva a su pestaña.
                // "Al día" solo si de verdad no queda nada: en Cocina cálida
                // la compra, lo caducado y las tareas van en las fichas.
                if (!warm &&
                    (restLines.isNotEmpty ||
                        next == null ||
                        _todayItems.isNotEmpty ||
                        _doneTodayTasks.isNotEmpty)) ...[
                  StaggeredEntrance(index: 1, child: _dayCard(restLines)),
                  const SizedBox(height: AppSpacing.lg),
                ],
                // Lo apuntado con el "+" sin ordenar todavía.
                ValueListenableBuilder<int>(
                  valueListenable: Inbox.count,
                  builder: (_, n, _) => n == 0
                      ? const SizedBox.shrink()
                      : Padding(
                          padding: EdgeInsets.only(
                            bottom: warm ? AppSpacing.md : AppSpacing.lg,
                          ),
                          child: _inboxCard(n),
                        ),
                ),
                ValueListenableBuilder(
                  valueListenable: PlanPrefs.current,
                  builder: (_, p, _) => p.fastHours == null
                      ? const SizedBox.shrink()
                      : Padding(
                          padding: EdgeInsets.only(
                            bottom: warm ? AppSpacing.md : AppSpacing.lg,
                          ),
                          child: const FastingCard(),
                        ),
                ),

                // Con plan, las comidas van en Tu día; sin plan, la tarjeta
                // para planificar.
                if (_prefs.activeCards.contains(DashboardCard.meals)) ...[
                  if (_todayItems.isEmpty && warmMeal == null && !warm) ...[
                    StaggeredEntrance(index: 1, child: _todayMealHero()),
                    SizedBox(height: warm ? AppSpacing.md : AppSpacing.lg),
                  ],
                  if (prompt == PlanPrompt.nextWeek && !warm) ...[
                    StaggeredEntrance(index: 2, child: _nextWeekCard()),
                    const SizedBox(height: AppSpacing.lg),
                  ],
                ],

                // Racha, calorías y gasto, plegados al final: Hoy enseña
                // primero lo de hoy.
                StaggeredEntrance(
                  index: 3,
                  child: FoldedNumbers(
                    children: [
                      StreakCard(
                        key: _streakKey,
                        warmExtra: warm ? _warmNumberRows(numbers) : const [],
                      ),
                      if (_prefs.activeCards.contains(DashboardCard.calories) &&
                          (!_profileComplete ||
                              _targetCalories == null ||
                              _targetCalories! <= 0)) ...[
                        const SizedBox(height: AppSpacing.md),
                        _calorieGoalPrompt(),
                      ],
                      if (numbers.isNotEmpty && !warm) ...[
                        const SizedBox(height: AppSpacing.md),
                        _numbersCard(numbers),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),

                if (_shortcuts.isNotEmpty) ...[
                  if (!warm) const SizedBox(height: AppSpacing.sm),
                  StaggeredEntrance(index: 5, child: _quickAccessRow()),
                  SizedBox(height: warm ? AppSpacing.md : AppSpacing.lg),
                ],
              ],
            ],
          ),
        ),
      ),
    );
  }

  // Las atrasadas van en la ficha de Tareas (Tareas ya tiene su aviso para
  // ponerse al día): así no salen dos veces.
  static const _tileKinds = {
    DayLineKind.shopping,
    DayLineKind.expiring,
    DayLineKind.expired,
    DayLineKind.overdue,
  };

  Future<void> _openSearch() async {
    await Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const GlobalSearchScreen()));
    if (mounted) _loadDashboard();
  }

  Future<void> _openRecipe(Recipe r, {int? servings, String? heroTag}) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) =>
            RecipeDetailScreen(recipe: r, servings: servings, heroTag: heroTag),
      ),
    );
    if (mounted) _loadDashboard();
  }

  /// "Hoy no me apetece cocinar": lo que hay ya hecho en lugar de la receta,
  /// que pasa al siguiente hueco libre de la semana.
  Future<void> _notCooking(_PlanItem m) async {
    final entry = m.entry;
    if (entry == null) return;
    final choice = await showNotCookingSheet(
      context,
      NotCooking.load(
        _client,
        homeId: entry.homeId,
        currentRecipeId: entry.recipeId,
      ),
    );
    if (choice == null || !mounted) return;
    final l = context.l;
    final messenger = ScaffoldMessenger.of(context);
    try {
      final moved = await NotCooking.swap(
        _client,
        entry: entry,
        dish: choice.dish,
        ready: choice.ready,
        recipe: choice.recipe,
        out: choice.out,
      );
      if (!mounted) return;
      final day = moved == null
          ? null
          : DateFormat.EEEE(
              Localizations.localeOf(context).toString(),
            ).format(moved);
      messenger.showSnackBar(
        SnackBar(
          content: Text(
            day == null ? l.ncDoneNoMove : l.ncDoneMoved(m.title, day),
          ),
        ),
      );
      await _loadDashboard();
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(
          content: Text(friendlyError(e, l.couldNotSave)),
          backgroundColor: AppColors.expired,
        ),
      );
    }
  }

  /// Cocina cálida: la comida que toca, en grande y en terracota.
  Widget _warmMealHero(_PlanItem m) {
    final meal = context.l.mealType(m.mealType);
    final r = m.recipe;
    final mins = r == null
        ? 0
        : (r.prepTimeMinutes ?? 0) + (r.cookTimeMinutes ?? 0);
    // Ya hecha: se mira la receta, no se vuelve a cocinar.
    final cooks = m.cooks && !m.cooked;
    final heroTag = r == null ? null : 'hoy-${r.id}';
    return WarmMealHero(
      heroTag: heroTag,
      tag: [
        _showingTomorrow ? context.l.homeTomorrowTag(meal) : meal,
        PlanPrefs.current.value.timeOf(m.mealType),
      ].join(', ').sentenceCase,
      title: m.title,
      subtitle: [
        if (m.cooked)
          context.l.homeCookedDone
        else if (m.ready)
          context.l.kindReady
        else if (m.fromTaper) ...[
          context.l.kindFromTaper,
          // Lo que se hace al momento: "Haz Arroz (15 min)".
          for (final p in r?.keepPlan.fresh ?? const <KeepPart>[])
            context.l.homeMakeFresh(
              '${p.name[0].toLowerCase()}${p.name.substring(1)}',
              p.freshMinutes,
            ),
        ] else if (m.fromFreezer)
          context.l.kindFromFreezer
        else if (r != null && !cooks)
          context.l.kindNoCook
        else if (mins > 0)
          context.l.warmMinutes(mins),
        // Las del plan (las de casa), no las de la receta.
        if (r != null && cooks)
          context.l.warmServings(m.entry?.servings ?? r.servings),
      ].join(' · '),
      recipe: r,
      mealType: m.mealType,
      // La comida de mañana no se cocina ahora: se mira la receta.
      actionLabel: cooks && !_showingTomorrow
          ? context.l.warmCookNow
          : r != null
          ? context.l.kindSeeRecipe
          : context.l.warmSeePlan,
      onNotCooking: cooks && !_showingTomorrow && m.entry?.id != null
          ? () => _notCooking(m)
          : null,
      onOpen: r != null
          ? () => _openRecipe(r, servings: m.entry?.servings, heroTag: heroTag)
          : _openMealPlan,
    );
  }

  /// Cocina cálida: compra, lo que caduca, tareas y mañana, de un vistazo.
  /// La invitación a planificar que toca (solo una a la vez).
  PlanPrompt _planPrompt() => planPromptFor(
    todayPlanned: _todayItems.isNotEmpty,
    tomorrowPlanned: _tomorrowItems.any((i) => !i.skipped),
    nextWeekPlanned: _nextWeekPlanned,
  );

  List<WarmTileData> _warmTiles() {
    final prompt = _planPrompt();
    final tomorrow = _tomorrowItems.where((i) => !i.skipped).firstOrNull;
    final overdue =
        _dayLines()
            .where((l) => l.kind == DayLineKind.overdue)
            .firstOrNull
            ?.count ??
        0;
    return [
      // A cero no hay nada que hacer: la fila sobra.
      if (_pendingShopping > 0)
        WarmTileData(
          label: context.l.warmToBuy,
          value: '$_pendingShopping',
          icon: Icons.shopping_basket_outlined,
          image: 'assets/images/vacio_compra.png',
          onTap: widget.onNavigateToShopping,
        ),
      if (_expiringNames.length + _expired > 0)
        WarmTileData(
          label: context.l.warmUseUp,
          value: '${_expiringNames.length + _expired}',
          icon: Icons.hourglass_bottom_rounded,
          // La cifra suma lo caducado: que el texto lo diga también.
          sub: _expiringNames.isEmpty
              ? context.l.homeExpiredLine(_expired)
              : [
                  _expiringNames.take(3).join(', '),
                  if (_expired > 0) context.l.homeExpiredShort(_expired),
                ].join(' · '),
          image: 'assets/images/zona_nevera.png',
          alert: _expired > 0,
          onTap: widget.onNavigateToDespensa,
        ),
      // Las de hoy ya están arriba, una a una: aquí solo si hay atrasadas.
      if (_prefs.isModuleEnabled(HomeModule.tasks) && overdue > 0)
        WarmTileData(
          label: context.l.warmTasks,
          value: '${_pendingTasks.length}',
          icon: Icons.check_circle_outline_rounded,
          image: 'assets/images/vacio_tareas.png',
          sub: context.l.warmOverdue(overdue),
          alert: true,
          onTap: widget.onNavigateToTasks,
        ),
      // Una sola invitación a planificar: sin plan hoy ya está la tarjeta
      // grande «¿Qué comemos hoy?», así que Mañana espera.
      if (prompt != PlanPrompt.today)
        WarmTileData(
          label: context.l.homeTomorrow,
          value: tomorrow?.title ?? context.l.warmNothingPlanned,
          icon: Icons.wb_twilight_rounded,
          number: false,
          image: 'assets/images/ilust_plan_semana.png',
          onTap: _openMealPlan,
        ),
      // Lo casero de cada día, con su "Hecho".
      for (final d in _daily)
        dailyTile(
          context,
          d,
          busy: _dailyBusy.contains(d.item.id),
          onDone: () => _markDaily(d),
          onOpen: _openDaily,
        ),
      if (_kids.isNotEmpty)
        WarmTileData(
          label: context.l.pqTitle,
          value: _kids.length == 1
              ? '${_kids.first.name} · '
                    '${personAgeLabel(context, _kids.first, DateTime.now())}'
              : context.l.listAnd(
                  _kids.take(_kids.length - 1).map((k) => k.name).join(', '),
                  _kids.last.name,
                ),
          number: false,
          icon: Icons.child_care_rounded,
          image: 'assets/images/peq_fila.png',
          onTap: _openPeques,
        ),
      if (_trip != null) _tripTile(),
      if (_house.isNotEmpty) _houseTile(),
      if (prompt == PlanPrompt.nextWeek &&
          _prefs.activeCards.contains(DashboardCard.meals))
        WarmTileData(
          label: context.l.homeNextWeekEmpty,
          value: context.l.homeNextWeekGo,
          number: false,
          icon: Icons.event_note_rounded,
          image: 'assets/images/ilust_tanda.png',
          onTap: _prepareNextWeek,
        ),
    ];
  }

  /// Cocina cálida: lo de hoy en una sola lista (comidas, tareas, compra, lo
  /// que caduca…), con cómo va el día y el gato sentado encima.
  Widget _warmToday(List<DayLine> lines, {_PlanItem? excludeMeal}) {
    final meals = [
      for (final m in _todayMeals())
        if (excludeMeal == null ||
            m.item.mealType != excludeMeal.mealType ||
            m.item.title != excludeMeal.title)
          m,
    ];
    final mealsDone = meals.where((m) => m.done).length;
    final done = mealsDone + _doneTodayTasks.length;
    final tasks = lines.where((l) => l.kind == DayLineKind.task).length;
    final total = done + (meals.length - mealsDone) + tasks;
    final cat = !AppColors.sober;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            ConstrainedBox(
              constraints: BoxConstraints(minHeight: cat ? 104 : 0),
              child: Padding(
                padding: EdgeInsets.only(
                  top: AppSpacing.sm,
                  right: cat ? 150 : 0,
                  bottom: AppSpacing.lg,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Semantics(
                      header: true,
                      child: Text(
                        context.l.homeForToday,
                        style: AppTextStyles.headline,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      total > 0 && done < total
                          ? context.l.homeDoneOf(done, total)
                          : context.l.homeAllDone,
                      style: AppTextStyles.bodyMuted.copyWith(height: 1.3),
                    ),
                    if (total > 0) ...[
                      const SizedBox(height: 10),
                      _dayProgress(done / total),
                    ],
                  ],
                ),
              ),
            ),
            Panel(
              children: [
                for (final m in meals) _warmMealRow(m),
                for (final l in lines) _warmLine(l),
                for (final t in _warmTiles()) WarmTileRow(t),
                for (final t in _doneTodayTasks) _warmTaskRow(t, done: true),
              ],
            ),
          ],
        ),
        if (cat)
          Positioned(
            right: 20,
            top: 0,
            child: MiauCharacter(
              mood: _homeCatMood(),
              size: 112,
              interactive: true,
              float: false,
            ),
          ),
      ],
    );
  }

  Widget _dayProgress(double v) => TweenAnimationBuilder<double>(
    tween: Tween(end: v.clamp(0.0, 1.0)),
    duration: AppMotion.effectiveDuration(
      const Duration(milliseconds: 500),
      reduceMotion: AppMotion.reduceMotionOf(context),
    ),
    curve: Curves.easeOutCubic,
    builder: (context, x, _) => ClipRRect(
      borderRadius: AppRadius.pillRadius,
      child: LinearProgressIndicator(
        value: x,
        minHeight: 6,
        backgroundColor: AppColors.track,
        color: AppColors.done,
      ),
    ),
  );

  Widget _warmMealRow(
    ({_PlanItem item, String? time, bool done, bool next}) m,
  ) {
    final it = m.item;
    final r = it.recipe;
    return PanelRow(
      onTap: _openMealPlan,
      title: it.title,
      done: m.done,
      leading: ExcludeSemantics(
        child: ClipRRect(
          borderRadius: AppRadius.smRadius,
          child: SizedBox.square(
            dimension: 44,
            child: r != null
                ? RecipeImage(
                    recipe: r,
                    width: 44,
                    height: 44,
                    radius: 0,
                    cacheWidth: RecipeImage.thumbCacheWidth,
                  )
                : DishIllustration(title: it.title, mealTypes: [it.mealType]),
          ),
        ),
      ),
      trailing: m.next && !m.done
          ? RowValue(
              it.cooks ? context.l.planCookNow : context.l.kindNow,
              action: true,
            )
          : RowValue(m.time ?? context.l.mealType(it.mealType)),
    );
  }

  /// Tarea con el dibujo de su habitación, de quién es y su círculo.
  Widget _warmTaskRow(HomeTask t, {bool done = false}) {
    final when = done ? null : _taskWhen(t);
    final who = PersonAvatars.keyFor(t.assignedTo);
    return PanelRow(
      title: t.title,
      done: done,
      // "Hoy" sobra bajo el título "Para hoy"; la hora o el atraso no.
      sub: when != context.l.homeToday ? when : null,
      onTap: widget.onNavigateToTasks,
      leading: ExcludeSemantics(
        child: RoomPicture(zone: t.zone ?? 'other', size: 44),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (who != null) ...[
            PersonAvatar(name: '', avatarKey: who, size: 32),
            const SizedBox(width: 6),
          ],
          RoundCheck(
            done: done,
            label: t.title,
            onTap: done ? null : () => _completeTaskFromDashboard(t),
          ),
        ],
      ),
    );
  }

  /// Cocina cálida: calorías y gasto como filas bajo la racha.
  List<WarmTileData> _warmNumberRows(List<DashboardCard> cards) {
    String line(String value, double? target, String Function(double) f) =>
        target != null && target > 0
        ? '$value ${context.l.homeOf(f(target))}'
        : value;
    return [
      for (final c in cards)
        if (c == DashboardCard.calories)
          WarmTileData(
            label: context.l.homeCaloriesToday,
            value: line(
              context.l.homeKcal(_todayCalories.round()),
              _targetCalories?.toDouble(),
              (v) => context.l.homeKcal(v.round()),
            ),
            number: false,
            icon: Icons.local_fire_department_outlined,
            image: 'assets/images/vacio_diario.png',
            onTap: () async {
              await Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const FoodDiaryScreen()),
              );
              _loadCaloriesSummary();
            },
          )
        else
          WarmTileData(
            label: context.l.homeMonthSpend,
            value: line(formatEuros(_monthSpent), _monthBudget, formatEuros),
            number: false,
            icon: Icons.euro_rounded,
            image: 'assets/images/ilust_ahorro.png',
            onTap: _openStats,
          ),
    ];
  }

  MiauMood _homeCatMood() => resolveHomeCatMood(
    hour: DateTime.now().hour,
    expiredCount: _expired,
    pendingTasks: _pendingTasks.length,
    doneTodayTasks: _doneTodayTasks.length,
    hasMealsToday: _todayItems.isNotEmpty,
    pendingShopping: _pendingShopping,
  );

  /// Cabecera: gato reactivo al hogar, fecha, saludo y acceso a Mi hogar y
  /// Ajustes.
  Widget _header() {
    if (AppColors.warm) return _warmHeader();
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        MiauCharacter(mood: _homeCatMood(), size: 54, interactive: true),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _todayLabel().sentenceCase,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.inkMuted,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                _greeting(),
                style: AppTextStyles.display.copyWith(height: 1.1),
              ),
            ],
          ),
        ),
        // Una sola entrada a Mi hogar y Ajustes: tu inicial (la casa se
        // confundía con la pestaña Hoy).
        _roundButton(
          icon: Icons.search_rounded,
          tooltip: context.l.gsTitle,
          onTap: _openSearch,
        ),
        const SizedBox(width: AppSpacing.sm),
        _roundButton(
          icon: Icons.person_rounded,
          label: _initial,
          tooltip: '${context.l.homeYourHome} · ${context.l.settingsTitle}',
          filled: true,
          onTap: _openMeMenu,
        ),
      ],
    );
  }

  /// Cocina cálida: el día de la semana como título, igual que el nombre de
  /// las demás pestañas, con la lupa y tu dibujo.
  Widget _warmHeader() {
    final day = DateFormat.EEEE(
      Localizations.localeOf(context).toString(),
    ).format(DateTime.now()).sentenceCase;
    return Row(
      children: [
        Expanded(
          child: Semantics(
            header: true,
            // El nombre y la fecha entera, para el lector de pantalla.
            label: '${_greeting()}. ${_todayLabel().sentenceCase}',
            excludeSemantics: true,
            child: Text(
              day,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.display,
            ),
          ),
        ),
        IconButton(
          tooltip: context.l.gsTitle,
          onPressed: _openSearch,
          icon: Icon(Icons.search_rounded, size: 26, color: AppColors.ink),
        ),
        const SizedBox(width: AppSpacing.xs),
        _roundButton(
          icon: Icons.person_rounded,
          label: _initial,
          tooltip: '${context.l.homeYourHome} · ${context.l.settingsTitle}',
          filled: true,
          onTap: _openMeMenu,
          // El dibujo que eligió al empezar, como en Mi hogar y Casa.
          child: _myAvatar != null && _myAvatar!.isNotEmpty
              ? PersonAvatar(name: _firstName, avatarKey: _myAvatar, size: 44)
              : null,
        ),
      ],
    );
  }

  Widget _roundButton({
    required IconData icon,
    required String tooltip,
    required VoidCallback onTap,
    String? label,
    bool filled = false,
    Widget? child,
  }) {
    if (child != null) {
      return Tooltip(
        message: tooltip,
        child: Semantics(
          button: true,
          label: tooltip,
          child: GestureDetector(onTap: onTap, child: child),
        ),
      );
    }
    return Tooltip(
      message: tooltip,
      child: Material(
        color: filled ? AppColors.terracottaBg : AppColors.card,
        shape: CircleBorder(
          side: BorderSide(
            color: filled
                ? AppColors.terracotta.withValues(alpha: 0.25)
                : AppColors.cardEdge,
          ),
        ),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(
            width: 46,
            height: 46,
            child: Center(
              child: label != null
                  ? Text(
                      label,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: filled
                            ? AppColors.terracottaText
                            : AppColors.ink,
                      ),
                    )
                  : Icon(
                      icon,
                      size: 22,
                      color: filled ? AppColors.terracottaText : AppColors.ink,
                    ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _openStats() async {
    await Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const StatsScreen()));
    if (mounted) _loadDashboard();
  }

  /// Ajustes de la app; desde ahí también se personaliza Hoy.
  Future<void> _openSettings() async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => HouseholdScreen(
          settingsOnly: true,
          onCustomizeHome: _openCustomize,
        ),
      ),
    );
    if (mounted) _loadDashboard();
  }

  /// Accesos rápidos a Gastos, Datos, Cuentas, Mi hogar y Ajustes desde tu
  /// inicial.
  Future<void> _openMeMenu() async {
    final homeId = _houseHomeId;
    final pick = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.receipt_long_outlined),
                title: Text(context.l.hhExpenses),
                subtitle: Text(context.l.hhExpensesSub),
                onTap: () => Navigator.pop(ctx, 'expenses'),
              ),
              ListTile(
                leading: const Icon(Icons.bar_chart_rounded),
                title: Text(context.l.hhYourData),
                subtitle: Text(context.l.hhYourDataSub),
                onTap: () => Navigator.pop(ctx, 'stats'),
              ),
              if (_homePeopleCount > 1 && homeId != null)
                ListTile(
                  leading: const Icon(Icons.handshake_outlined),
                  title: Text(context.l.sxTile),
                  subtitle: Text(context.l.sxTileSub),
                  onTap: () => Navigator.pop(ctx, 'shared'),
                ),
              const Divider(height: 1),
              ListTile(
                leading: const Icon(Icons.home_outlined),
                title: Text(context.l.homeYourHome),
                onTap: () => Navigator.pop(ctx, 'home'),
              ),
              ListTile(
                leading: const Icon(Icons.settings_outlined),
                title: Text(context.l.settingsTitle),
                onTap: () => Navigator.pop(ctx, 'settings'),
              ),
              const SizedBox(height: AppSpacing.sm),
            ],
          ),
        ),
      ),
    );
    if (!mounted) return;
    if (pick == 'expenses') {
      await Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => EconomyScreen(
            showPoints: _prefs.isModuleEnabled(HomeModule.points),
          ),
        ),
      );
      if (mounted) _loadDashboard();
    } else if (pick == 'stats') {
      await _openStats();
    } else if (pick == 'shared' && homeId != null) {
      await Navigator.of(context).push(
        MaterialPageRoute(builder: (_) => SharedExpensesScreen(homeId: homeId)),
      );
      if (mounted) _loadDashboard();
    } else if (pick == 'home') {
      await _openHousehold();
    } else if (pick == 'settings') {
      await _openSettings();
    }
  }

  Future<void> _loadHouse() async {
    try {
      final homeId = (await _profile())?['home_id'] as String?;
      if (homeId == null) return;
      final svc = HomeExtras(_client);
      final due = await svc.due(homeId);
      final trip = HomeExtras.current.value.contains(HomeExtra.trips)
          ? await svc.trip(homeId)
          : null;
      var peopleCount = 1;
      try {
        final members = await _client
            .from('home_members')
            .select('user_id')
            .eq('home_id', homeId);
        final guests = await HomePeople(_client).loadPeople(homeId);
        peopleCount = (members as List).length + guests.length;
      } catch (_) {}
      if (!mounted) return;
      setState(() {
        _trip = trip != null && trip.daysToGo(DateTime.now()) <= 7
            ? trip
            : null;
        _house = due;
        _houseHomeId = homeId;
        _homePeopleCount = peopleCount;
      });
    } catch (e) {
      debugPrint('HomeTab._loadHouse error: $e');
    }
  }

  String _houseText(HouseDue d) => houseDueText(context, d);

  String _houseWhen(HouseDue d) => houseDueWhen(context, d);

  IconData _houseIcon(HouseDue d) => houseDueIcon(d);

  WarmTileData _houseTile() {
    final first = _house.first;
    final late = _house.any((d) => d.overdue(DateTime.now()));
    // La cifra es cuántas cosas tocan; la línea, la más cercana y cuándo.
    return WarmTileData(
      label: context.l.xtTodayLabel,
      value: '${_house.length}',
      sub: '${_houseText(first)}: ${_houseWhen(first).toLowerCase()}',
      icon: _houseIcon(first),
      image: switch (first.kind) {
        'renewal' => 'assets/images/casa_facturas.png',
        'care' || 'food' => 'assets/images/casa_mascotas.png',
        'guests' => 'assets/images/casa_invitados.png',
        'car' => 'assets/images/casa_coche.png',
        'document' => 'assets/images/casa_papeles.png',
        _ => null,
      },
      alert: late,
      onTap: _openHouse,
    );
  }

  /// «Nos vamos»: cuántos días faltan (o hasta cuándo se está fuera) y
  /// cómo va la lista para cerrar la casa.
  WarmTileData _tripTile() {
    final t = _trip!;
    final l = context.l;
    final go = t.daysToGo(DateTime.now());
    final pets = HomeExtras.current.value.contains(HomeExtra.pets);
    final total =
        awayChecklistKeys.where((k) => k != 'pets' || pets).length +
        t.custom.length;
    return WarmTileData(
      label: go > 1
          ? l.awLeaveIn(go)
          : go == 1
          ? l.awLeaveTomorrow
          : go == 0
          ? l.awLeaveToday
          : l.awAwayUntil(shortDate(context, t.until)),
      value: go < 0
          ? l.awPaused
          : l.awChecklistCount(t.done.length.clamp(0, total), total),
      number: false,
      icon: Icons.luggage_outlined,
      onTap: () async {
        final homeId = _houseHomeId;
        if (homeId == null) return;
        await Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => AwayScreen(homeId: homeId)),
        );
        if (mounted) await _loadHouse();
      },
    );
  }

  Future<void> _openHouseScreen(HouseDue d) async {
    final homeId = _houseHomeId;
    if (homeId == null) return;
    await Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => houseDueScreen(homeId, d)));
    if (mounted) await _loadHouse();
  }

  /// Con una sola cosa, abre su pantalla; con varias, la lista con su
  /// acción de un toque ("Hecho", "A la compra").
  Future<void> _openHouse() async {
    if (_house.length == 1) return _openHouseScreen(_house.first);
    final homeId = _houseHomeId;
    if (homeId == null) return;
    final svc = HomeExtras(_client);
    await showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) {
          final l = ctx.l;
          return SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(8, 4, 8, 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
                    child: Text(
                      l.xtTodayLabel,
                      style: AppTextStyles.sheetTitle,
                    ),
                  ),
                  for (final d in _house)
                    ListTile(
                      leading: Icon(
                        _houseIcon(d),
                        color: d.overdue(DateTime.now())
                            ? AppColors.expired
                            : AppColors.inkMuted,
                      ),
                      title: Text(
                        _houseText(d),
                        style: AppTextStyles.titleSmall,
                      ),
                      subtitle: Text(
                        _houseWhen(d),
                        style: AppTextStyles.labelMuted,
                      ),
                      trailing: switch (d.kind) {
                        'care' => TextButton(
                          onPressed: () async {
                            HapticFeedback.mediumImpact();
                            await svc.markCareDone(d.care!, DateTime.now());
                            await _loadHouse();
                            setSheet(() {});
                            if (ctx.mounted && _house.isEmpty) {
                              Navigator.pop(ctx);
                            }
                          },
                          child: Text(l.careDone),
                        ),
                        'car' => TextButton(
                          onPressed: () async {
                            HapticFeedback.mediumImpact();
                            await svc.markCarCareDone(
                              d.carCare!,
                              DateTime.now(),
                            );
                            await _loadHouse();
                            setSheet(() {});
                            if (ctx.mounted && _house.isEmpty) {
                              Navigator.pop(ctx);
                            }
                          },
                          child: Text(l.careDone),
                        ),
                        'food' => TextButton(
                          onPressed: () async {
                            final user = _client.auth.currentUser;
                            if (user == null) return;
                            HapticFeedback.lightImpact();
                            await saveCapture(
                              _client,
                              target: CaptureTarget.shopping,
                              items: [d.title],
                              homeId: homeId,
                              userId: user.id,
                            );
                            await svc.foodBought(d.pet!, DateTime.now());
                            await _loadHouse();
                            unawaited(_loadPendingShopping());
                            setSheet(() {});
                            if (ctx.mounted && _house.isEmpty) {
                              Navigator.pop(ctx);
                            }
                          },
                          child: Text(l.petToShopping),
                        ),
                        _ => const Icon(Icons.chevron_right_rounded),
                      },
                      onTap: () {
                        Navigator.pop(ctx);
                        _openHouseScreen(d);
                      },
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
    if (mounted) await _loadHouse();
  }

  Future<void> _loadDaily() async {
    try {
      final homeId = (await _profile())?['home_id'] as String?;
      if (homeId == null) return;
      final all = await DailyItems(_client).today(homeId);
      if (!mounted) return;
      setState(() {
        _dailyHomeId = homeId;
        _daily = [
          for (final d in all)
            if (d.item.homemade) d,
        ];
      });
    } catch (e) {
      debugPrint('HomeTab._loadDaily error: $e');
    }
  }

  Future<void> _openDaily() async {
    final homeId = _dailyHomeId;
    if (homeId == null) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => DailyItemsScreen(homeId: homeId)),
    );
    if (mounted) await _loadDaily();
  }

  /// "Hecho": gasta una tanda de En casa, deja lo hecho en la Nevera y
  /// avisa de todo con Deshacer.
  Future<void> _markDaily(DailyToday d) async {
    final id = d.item.id;
    if (id == null || _dailyBusy.contains(id)) return;
    HapticFeedback.mediumImpact();
    setState(() => _dailyBusy.add(id));
    final svc = DailyItems(_client);
    try {
      final r = await svc.markMade(d.item);
      await _loadDaily();
      unawaited(_loadExpirySummary());
      if (!mounted) return;
      final l = context.l;
      final parts = [
        l.dlyMadeSnack(d.item.name),
        if (r.deducted.isNotEmpty)
          l.dlyUsed(
            r.deducted
                .map((u) => '${u.item.name} ${dailyQty(u.used, u.unitOut)}')
                .join(', '),
          ),
        if (r.addedId != null)
          l.dlyToFridge(dailyQty(d.item.batchQty, d.item.unit)),
      ];
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(parts.join(' · ')),
            duration: const Duration(seconds: 6),
            persist: false,
            action: SnackBarAction(
              label: l.undo,
              onPressed: () async {
                await svc.undoMade(r);
                await _loadDaily();
                unawaited(_loadExpirySummary());
              },
            ),
          ),
        );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(friendlyError(e, context.l.couldNotSave)),
          backgroundColor: AppColors.expired,
        ),
      );
    } finally {
      if (mounted) setState(() => _dailyBusy.remove(id));
    }
  }

  Widget _dailyCard() => DailyTodayCard(
    items: _daily,
    busy: _dailyBusy,
    onDone: _markDaily,
    onOpen: _openDaily,
  );

  void _openPeques() {
    final homeId = _kidsHomeId;
    if (homeId == null || _kids.isEmpty) return;
    Navigator.of(context)
        .push(
          MaterialPageRoute(
            builder: (_) => PequesScreen(homeId: homeId, kids: _kids),
          ),
        )
        .then((_) {
          // Puede haber cambiado su semana de cole o los bocadillos.
          if (mounted) unawaited(_loadKids(homeId));
        });
  }

  void _openFirstStep(FirstStep step) => switch (step) {
    FirstStep.plan => widget.onNavigateToPlan?.call(),
    FirstStep.list => widget.onNavigateToShopping?.call(),
    FirstStep.pantry => widget.onNavigateToDespensa?.call(),
    FirstStep.tasks => widget.onNavigateToTasks?.call(),
    FirstStep.invite => _openHousehold(),
  };

  Future<void> _openHousehold() async {
    await Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const HouseholdScreen()));
    if (mounted) _loadDashboard();
  }

  /// El plan semanal vive solo en Comidas > Plan: no se abre otra copia.
  void _openMealPlan() => widget.onNavigateToPlan?.call();

  /// La comida que toca ahora según la hora (desayuno por la mañana, comida a
  /// mediodía…). Si ya pasó todo, la última del día.
  _PlanItem? _nextMeal() {
    // Lo que no se cocina (café, yogur, fruta…) no va en grande: ya sale en
    // Tu día. Si solo queda eso, no hay tarjeta grande.
    bool big(_PlanItem i) =>
        !i.skipped && (i.recipe == null || i.cooks || i.ready);
    if (_showingTomorrow) return _tomorrowItems.where(big).firstOrNull;
    final active = _todayItems.where(big).toList();
    if (active.isEmpty) return null;
    final h = DateTime.now().hour;
    final now = h < 11
        ? 'breakfast'
        : h < 16
        ? 'lunch'
        : h < 19
        ? 'snack'
        : 'dinner';
    const order = ['breakfast', 'lunch', 'snack', 'dinner', 'dessert'];
    final from = order.indexOf(now);
    // Lo ya cocinado no se vuelve a ofrecer: pasa a la siguiente comida.
    for (final it in active) {
      if (!it.cooked && order.indexOf(it.mealType) >= from) return it;
    }
    return active.last;
  }

  /// Tarjeta grande "Hoy comemos": foto de la receta que toca y, debajo, el
  /// resto de comidas del día. Sin plan, invita a planificar o a cocinar con
  /// lo que hay en casa.
  /// Por la noche, con algo planificado para mañana, la tarjeta es de mañana.
  bool get _showingTomorrow =>
      _evening && _tomorrowItems.any((i) => !i.skipped);

  Widget _todayMealHero() {
    final next = _nextMeal();
    if (next == null) return _emptyMealHero();
    final style = mealStyle(next.mealType);
    final tomorrow = _showingTomorrow;
    final others = (tomorrow ? _tomorrowItems : _todayItems)
        .where((i) => !identical(i, next))
        .toList();
    return Container(
      // El relleno deja ver el borde por encima de la foto.
      padding: const EdgeInsets.all(1.5),
      decoration: AppTheme.surfaceDecoration(radius: AppRadius.lg),
      child: Material(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.lg - 1.5),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: _openMealPlan,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Stack(
                children: [
                  if (next.recipe != null)
                    RecipeImage(recipe: next.recipe!, height: 190, radius: 0)
                  else
                    Container(
                      height: 190,
                      color: style.bg,
                      child: Icon(style.icon, size: 64, color: style.fg),
                    ),
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withValues(alpha: 0.62),
                          ],
                          stops: const [0.35, 1],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: AppSpacing.lg,
                    top: AppSpacing.lg,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.card,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(style.icon, size: 14, color: style.fg),
                          const SizedBox(width: 4),
                          Text(
                            (tomorrow
                                    ? context.l.homeTomorrowTag(
                                        context.l.mealType(next.mealType),
                                      )
                                    : context.l.homeTodayTag(
                                        context.l.mealType(next.mealType),
                                      ))
                                .sentenceCase,
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w700,
                              color: style.fg,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: AppSpacing.lg,
                    right: AppSpacing.lg,
                    bottom: AppSpacing.lg,
                    child: Text(
                      next.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.headline.copyWith(
                        color: AppColors.onTerracotta,
                      ),
                    ),
                  ),
                ],
              ),
              if (others.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    AppSpacing.lg,
                    AppSpacing.md,
                    AppSpacing.lg,
                    AppSpacing.md,
                  ),
                  child: Column(
                    children: [for (final o in others) _otherMealRow(o)],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _otherMealRow(_PlanItem it) {
    final s = mealStyle(it.mealType);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(color: s.bg, shape: BoxShape.circle),
            child: Icon(s.icon, size: 16, color: s.fg),
          ),
          const SizedBox(width: AppSpacing.sm),
          SizedBox(
            width: 74,
            child: Text(
              context.l.mealType(it.mealType),
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppColors.inkMuted,
              ),
            ),
          ),
          Expanded(
            child: Text(
              it.skipped ? context.l.homeEatingOut : it.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: it.skipped ? AppColors.inkMuted : AppColors.ink,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// "Puedes hacer X: tienes todo en casa" y un botón para ponerla.
  Widget _suggestionRow(Recipe r) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadius.sm),
            child: SizedBox(
              width: 56,
              height: 56,
              child: RecipeImage(recipe: r, height: 56, radius: 0),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  r.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.titleSmall,
                ),
                const SizedBox(height: 2),
                Text(
                  context.l.homeYouHaveAll,
                  style: TextStyle(fontSize: 13, color: AppColors.inkMuted),
                ),
                const SizedBox(height: 6),
                FilledButton(
                  onPressed: () => _acceptSuggestion(r),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.action,
                    foregroundColor: AppColors.onAction,
                    visualDensity: VisualDensity.compact,
                  ),
                  child: Text(context.l.homePutFor(_suggestionMeal)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Desde el viernes, si la semana que viene está vacía.
  /// Cocina cálida: sin plan para hoy, una tarjeta de papel como las de
  /// arriba con el dibujo a la derecha y dos botones del mismo ancho.
  Widget _warmEmptyMeal() {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 16, 20),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        border: Border.all(color: AppColors.panelEdge),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l.homeWhatToEat,
                      style: AppTextStyles.sheetTitle.copyWith(fontSize: 22),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      context.l.homeNothingPlanned,
                      style: TextStyle(
                        fontSize: 13,
                        height: 1.3,
                        color: AppColors.inkMuted,
                      ),
                    ),
                  ],
                ),
              ),
              if (!AppColors.sober) ...[
                const SizedBox(width: AppSpacing.sm),
                ExcludeSemantics(
                  child: CatGlow(
                    child: Image.asset(
                      'assets/images/miau_cocinando.png',
                      height: 72,
                      cacheWidth: 216,
                    ),
                  ),
                ),
              ],
            ],
          ),
          if (_suggestion case final r?) ...[
            const SizedBox(height: AppSpacing.md),
            _suggestionRow(r),
          ],
          const SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: FilledButton(
                  onPressed: _openMealPlan,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.action,
                    foregroundColor: AppColors.onAction,
                    minimumSize: const Size(0, 46),
                  ),
                  child: Text(context.l.homePlan, maxLines: 1),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) =>
                          const DiscoverRecipesScreen(pantryMode: true),
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.ink,
                    side: BorderSide(color: AppColors.cardEdge, width: 1.5),
                    minimumSize: const Size(0, 46),
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                  ),
                  child: Text(
                    context.l.homeWithWhatIHave,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _nextWeekCard() {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: AppTheme.surfaceDecoration(
        radius: AppRadius.lg,
        color: AppColors.sageBg,
      ),
      child: Row(
        children: [
          Icon(Icons.event_note_rounded, size: 32, color: AppColors.sage),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(context.l.homeNextWeekEmpty, style: AppTextStyles.title),
                const SizedBox(height: 2),
                Text(context.l.homeNextWeekSub, style: AppTextStyles.bodyMuted),
                const SizedBox(height: AppSpacing.sm),
                FilledButton.icon(
                  onPressed: _prepareNextWeek,
                  icon: const Icon(Icons.calendar_today_rounded, size: 18),
                  label: Text(context.l.homeNextWeekGo),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.action,
                    foregroundColor: AppColors.onAction,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _emptyMealHero() {
    if (AppColors.warm) return _warmEmptyMeal();
    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: AppTheme.surfaceDecoration(
        radius: AppRadius.lg,
        color: AppColors.peachBg,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  context.l.homeWhatToEat,
                  style: AppTextStyles.headline,
                ),
              ),
              const MiauCharacter(
                mood: MiauMood.greeting,
                size: 56,
                interactive: true,
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(context.l.homeNothingPlanned, style: AppTextStyles.bodyMuted),
          if (_suggestion case final r?) ...[
            const SizedBox(height: AppSpacing.lg),
            _suggestionRow(r),
          ],
          const SizedBox(height: AppSpacing.lg),
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              FilledButton.icon(
                onPressed: _openMealPlan,
                icon: const Icon(Icons.calendar_month_rounded, size: 18),
                label: Text(context.l.homePlan),
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.action,
                  foregroundColor: AppColors.onAction,
                ),
              ),
              OutlinedButton.icon(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) =>
                        const DiscoverRecipesScreen(pantryMode: true),
                  ),
                ),
                icon: const Icon(Icons.kitchen_rounded, size: 18),
                label: Text(context.l.homeWithWhatIHave),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.ink,
                  side: BorderSide(color: AppColors.ink),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Bandeja: cuántos apuntes quedan por ordenar. Tocar abre la bandeja.
  Widget _inboxCard(int n) {
    return Material(
      color: AppColors.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadius.md),
        side: BorderSide(color: AppColors.panelEdge),
      ),
      child: ListTile(
        leading: Icon(Icons.inbox_outlined, color: AppColors.terracotta),
        title: Text(
          context.l.inboxPending(n),
          style: const TextStyle(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(context.l.inboxPendingSub),
        trailing: Icon(Icons.chevron_right, color: AppColors.inkMuted),
        onTap: () async {
          await Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => InboxScreen(
                allowTasks: _prefs.isModuleEnabled(HomeModule.tasks),
              ),
            ),
          );
          if (mounted) unawaited(Inbox(_client).refreshCount());
        },
      ),
    );
  }

  /// "Tu día": lo que toca hoy, ya decidido y en orden (descongelar, lo que
  /// caduca, hasta tres tareas, la compra). Cada línea se resuelve de un
  /// toque. Sin nada pendiente, la casa está al día.
  /// Líneas de "Tu día" por urgencia (ver [buildDayBrief]).
  List<DayLine> _dayLines() {
    final tasksOn =
        _prefs.isModuleEnabled(HomeModule.tasks) &&
        _prefs.activeCards.contains(DashboardCard.tasks);
    return buildDayBrief(
      today: DateTime.now(),
      // Por la noche, lo de hoy ya no se puede descongelar: lo de mañana sí.
      defrost: _evening
          ? const []
          : [
              for (final i in _todayItems)
                if ((i.fromFreezer && !i.fromTaper) && !i.skipped) i.title,
            ],
      // Los tápers congelados de la tanda también se sacan la víspera.
      defrostTomorrow: _evening
          ? [
              for (final i in _tomorrowItems)
                if ((i.fromFreezer || i.frozenTaper) && !i.skipped)
                  i.recipe?.keepPlan.fresh.isNotEmpty ?? false
                      ? i.recipe!.keepPlan.ahead.map((p) => p.name).join(' y ')
                      : i.title,
            ]
          : const [],
      freezeFirst: _freezeFirst,
      expiring: _expiringNames,
      expired: _expired,
      tasks: tasksOn ? _todayTasks : const [],
      shopping: _pendingShopping,
      thawRating: [for (final p in _thawPending) p.name],
      kids: _kidSchools.isEmpty
          ? const []
          : kidDayLines(
              now: DateTime.now(),
              kids: _kidSchools,
              frozen: SchoolSandwiches.count(_sandwiches),
              evening: _evening,
              snackLabel: _snackLabel,
              takenFor: _sandwichTakenFor,
            ),
    );
  }

  /// Cuántas veces se ha pulsado "Más tarde": pasa a la siguiente línea.
  int _nextSkips = 0;

  /// La línea que va arriba como "Lo siguiente" (null si no hay nada).
  DayLine? _nextLine(List<DayLine> lines) {
    final candidates = lines
        .where((l) => l.kind != DayLineKind.moreTasks)
        .toList();
    if (candidates.isEmpty) return null;
    return candidates[_nextSkips % candidates.length];
  }

  Widget _dayCard(List<DayLine> lines, {_PlanItem? excludeMeal}) {
    if (lines.isEmpty && _todayItems.isEmpty && _doneTodayTasks.isEmpty) {
      return Semantics(
        label: '${context.l.homeAllDone}. ${context.l.homeAllDoneSub}',
        excludeSemantics: true,
        child: Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: AppTheme.surfaceDecoration(
            elevation: 0,
            color: AppColors.sageBg,
          ),
          child: Row(
            children: [
              const MiauCharacter(
                mood: MiauMood.celebrating,
                size: 64,
                float: false,
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(context.l.homeAllDone, style: AppTextStyles.title),
                    const SizedBox(height: 2),
                    Text(
                      context.l.homeAllDoneSub,
                      style: AppTextStyles.bodyMuted,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }
    final meals = [
      for (final m in _todayMeals())
        if (excludeMeal == null ||
            m.item.mealType != excludeMeal.mealType ||
            m.item.title != excludeMeal.title)
          m,
    ];
    final mealsDone = meals.where((m) => m.done).length;
    final done = mealsDone + _doneTodayTasks.length;
    // Solo lo que se ve y se puede marcar en la tarjeta: las tareas que no
    // caben ("+N más") o atrasadas van en su propia línea y no cuentan.
    final shownTasks = lines.where((l) => l.kind == DayLineKind.task).length;
    final total = done + (meals.length - mealsDone) + shownTasks;
    return Container(
      padding: const EdgeInsets.fromLTRB(
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.lg,
        AppSpacing.sm,
      ),
      decoration: AppTheme.surfaceDecoration(radius: AppRadius.lg),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: _cardLabel(
                  icon: Icons.wb_sunny_outlined,
                  color: AppColors.gold,
                  text: context.l.homeYourDay,
                ),
              ),
              if (total > 0)
                Text(
                  context.l.homeDoneOf(done, total),
                  style: AppTextStyles.labelMuted,
                ),
            ],
          ),
          if (total > 0) ...[
            const SizedBox(height: AppSpacing.sm),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: (done / total).clamp(0.0, 1.0),
                minHeight: 5,
                backgroundColor: AppColors.iconTile,
                color: AppColors.sage,
              ),
            ),
            const SizedBox(height: 6),
          ] else
            const SizedBox(height: AppSpacing.xs),
          // Como en el concepto: las comidas de hoy con su hora, tachadas
          // cuando ya pasaron, y lo hecho hoy también tachado.
          for (final m in meals) _mealDayRow(m),
          for (final t in _doneTodayTasks) _doneTaskRow(t),
          for (final line in lines) _dayLine(line),
        ],
      ),
    );
  }

  /// Comidas de hoy con su hora y si ya pasaron (una hora después).
  List<({_PlanItem item, String? time, bool done, bool next})> _todayMeals() {
    final prefs = PlanPrefs.current.value;
    final items = [
      for (final i in _todayItems)
        if (!i.skipped) i,
    ];
    // Un plato por comida para el estado; los demás heredan el de su comida.
    final states = mealSlotStates(
      [
        for (final type in {for (final i in items) i.mealType})
          (type: type, time: prefs.timeOf(type), filled: true),
      ],
      DateTime.now(),
      cooked: {
        for (final i in items)
          if (i.cooked) i.mealType,
      },
    );
    return [
      for (final i in items)
        (
          item: i,
          time: prefs.timeOf(i.mealType),
          done: states[i.mealType] == MealSlotState.done,
          next: states[i.mealType] == MealSlotState.next,
        ),
    ];
  }

  Widget _mealDayRow(({_PlanItem item, String? time, bool done, bool next}) m) {
    final comida = SectionColors.of(AppSection.comida);
    return InkWell(
      onTap: _openMealPlan,
      borderRadius: AppRadius.smRadius,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 44),
        child: Row(
          children: [
            _dayCheck(done: m.done, highlight: m.next, ringColor: comida.color),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Text(
                '${context.l.mealType(m.item.mealType)}: ${m.item.title}',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: AppTextStyles.titleSmall.copyWith(
                  decoration: m.done ? TextDecoration.lineThrough : null,
                  color: m.done ? AppColors.inkMuted : null,
                ),
              ),
            ),
            if (m.next && !m.done) ...[
              const SizedBox(width: AppSpacing.sm),
              Text(
                m.item.cooks ? context.l.planCookNow : context.l.kindNow,
                style: AppTextStyles.labelMuted.copyWith(
                  color: comida.text,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ] else if (m.time case final t?) ...[
              const SizedBox(width: AppSpacing.sm),
              Text(t, style: AppTextStyles.labelMuted),
            ],
          ],
        ),
      ),
    );
  }

  Widget _doneTaskRow(HomeTask t) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 44),
      child: Row(
        children: [
          _dayCheck(done: true),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(
              t.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.titleSmall.copyWith(
                decoration: TextDecoration.lineThrough,
                color: AppColors.inkMuted,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Círculo de "Tu día": vacío, hecho (verde con ✓) o con el color de su
  /// sección (Comida verde / Casa ciruela).
  Widget _dayCheck({
    required bool done,
    bool highlight = false,
    Color? ringColor,
  }) {
    final ring = ringColor ?? AppColors.terracotta;
    return Container(
      width: 26,
      height: 26,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: done ? AppColors.done : Colors.transparent,
        border: done
            ? null
            : Border.all(
                color: highlight ? ring : ring.withValues(alpha: 0.72),
                width: 2,
              ),
      ),
      child: done
          ? Icon(Icons.check_rounded, size: 18, color: AppColors.cream)
          : null,
    );
  }

  /// "Lo siguiente": lo más urgente del día, en grande y con su acción.
  /// "Más tarde" pasa a la siguiente cosa sin cambiar nada.
  Widget _nextUpCard(DayLine line) {
    final (
      IconData icon,
      String title,
      String? sub,
      VoidCallback? open,
    ) = switch (line.kind) {
      DayLineKind.task => (
        Icons.check_circle_outline_rounded,
        line.task!.title,
        [
          ?_taskWhen(line.task!),
          context.l.homePoints(line.task!.points),
        ].join(' · '),
        widget.onNavigateToTasks,
      ),
      DayLineKind.defrost => (
        Icons.ac_unit_rounded,
        context.l.homeDefrost(line.names.join(', ')),
        null,
        _openMealPlan,
      ),
      DayLineKind.defrostTomorrow => (
        Icons.ac_unit_rounded,
        context.l.homeDefrostTomorrow(line.names.join(', ')),
        context.l.homeDefrostTomorrowSub,
        _openMealPlan,
      ),
      DayLineKind.overdue => (
        Icons.event_repeat_rounded,
        context.l.homeOverdue(line.count),
        context.l.homeOverdueSub,
        () => _catchUp(line.tasks),
      ),
      DayLineKind.freezeFirst => (
        Icons.ac_unit_rounded,
        context.l.homeFreezeFirst(line.count, line.names.join(', ')),
        context.l.homeFreezeFirstSub,
        widget.onNavigateToDespensa,
      ),
      DayLineKind.expiring => (
        Icons.hourglass_bottom_rounded,
        context.l.homeExpiringLine(line.names.join(', ')),
        null,
        widget.onNavigateToDespensa,
      ),
      DayLineKind.expired => (
        Icons.delete_outline_rounded,
        context.l.homeExpiredLine(line.count),
        null,
        widget.onNavigateToDespensa,
      ),
      DayLineKind.shopping => (
        Icons.shopping_cart_outlined,
        context.l.homeShoppingLine(line.count),
        null,
        widget.onNavigateToShopping,
      ),
      DayLineKind.moreTasks => (
        Icons.more_horiz_rounded,
        context.l.homeMoreTasks(line.count),
        null,
        widget.onNavigateToTasks,
      ),
      DayLineKind.thawRating => (
        Icons.ac_unit_rounded,
        context.l.thawRateLine(line.names.first),
        null,
        _thawPending.isEmpty ? null : () => _rateThaw(_thawPending.first),
      ),
      DayLineKind.sandwich => (
        Icons.ac_unit_rounded,
        context.l.kidSandwichToday(_names(line.names)),
        context.l.remSandwichBody,
        () => _takeSandwiches(line.count),
      ),
      DayLineKind.sandwichTomorrow => (
        Icons.ac_unit_rounded,
        context.l.kidSandwichTomorrow(_names(line.names)),
        null,
        _openPeques,
      ),
      DayLineKind.kidSnack => (
        Icons.backpack_outlined,
        context.l.kidSnackToday(line.names[0], line.names[1]),
        null,
        _openPeques,
      ),
      DayLineKind.activity => (
        Icons.directions_run_rounded,
        _activityText(line),
        line.names[3].isEmpty
            ? null
            : context.l.kidActivityBringLine(line.names[3]),
        _openPeques,
      ),
    };
    final onBrand = AppColors.onTerracotta;
    final isTask = line.kind == DayLineKind.task;
    final isSandwich = line.kind == DayLineKind.sandwich;
    final doIt = isTask ? () => _completeTaskFromDashboard(line.task!) : open;
    final doLabel = isTask || isSandwich
        ? context.l.homeNextDone
        : line.kind == DayLineKind.overdue
        ? context.l.tskCatchUp
        : context.l.homeNextOpen;
    // Una franja, no una tarjeta grande: lo grande de Hoy es Tu día.
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.terracotta, AppColors.terracottaPressed],
        ),
        borderRadius: BorderRadius.circular(AppRadius.lg),
        boxShadow: [
          BoxShadow(
            color: AppColors.terracotta.withValues(alpha: 0.24),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: open,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 8, 12),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: onBrand.withValues(alpha: 0.18),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(icon, size: 22, color: onBrand),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 17,
                          height: 1.2,
                          fontWeight: FontWeight.w700,
                          color: onBrand,
                        ),
                      ),
                      if (sub != null && sub.isNotEmpty)
                        Text(
                          sub,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 13,
                            color: onBrand.withValues(alpha: 0.85),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 4),
                IconButton(
                  tooltip: context.l.homeNextLater,
                  onPressed: () => setState(() => _nextSkips++),
                  icon: Icon(
                    Icons.close_rounded,
                    color: onBrand.withValues(alpha: 0.8),
                  ),
                ),
                IconButton.filled(
                  tooltip: doLabel,
                  onPressed: doIt,
                  style: IconButton.styleFrom(
                    backgroundColor: onBrand,
                    foregroundColor: AppColors.terracotta,
                  ),
                  icon: Icon(
                    isTask || isSandwich
                        ? Icons.check_rounded
                        : line.kind == DayLineKind.overdue
                        ? Icons.event_available_rounded
                        : Icons.arrow_forward_rounded,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _dayLine(DayLine line) {
    String names() => line.count > line.names.length
        ? '${line.names.join(', ')} +${line.count - line.names.length}'
        : line.names.join(', ');
    return switch (line.kind) {
      DayLineKind.task => _todayTaskRow(line.task!),
      DayLineKind.defrost => _dayAction(
        icon: Icons.ac_unit_rounded,
        color: AppColors.frost,
        text: context.l.homeDefrost(line.names.join(', ')),
        onTap: _openMealPlan,
      ),
      DayLineKind.defrostTomorrow => _dayAction(
        icon: Icons.ac_unit_rounded,
        color: AppColors.frost,
        text: context.l.homeDefrostTomorrow(line.names.join(', ')),
        onTap: _openMealPlan,
      ),
      DayLineKind.overdue => _dayAction(
        icon: Icons.event_repeat_rounded,
        color: AppColors.soon,
        text: '${context.l.homeOverdue(line.count)} · ${context.l.tskCatchUp}',
        onTap: () => _catchUp(line.tasks),
      ),
      DayLineKind.freezeFirst => _dayAction(
        icon: Icons.ac_unit_rounded,
        color: AppColors.frost,
        text: context.l.homeFreezeFirst(line.count, line.names.join(', ')),
        onTap: widget.onNavigateToDespensa,
      ),
      DayLineKind.expiring => _dayAction(
        icon: Icons.hourglass_bottom_rounded,
        color: AppColors.soon,
        text: context.l.homeExpiringLine(names()),
        onTap: widget.onNavigateToDespensa,
      ),
      DayLineKind.expired => _dayAction(
        icon: Icons.delete_outline_rounded,
        color: AppColors.expired,
        text: context.l.homeExpiredLine(line.count),
        onTap: widget.onNavigateToDespensa,
      ),
      DayLineKind.moreTasks => _dayAction(
        icon: Icons.more_horiz_rounded,
        color: AppColors.sage,
        text: context.l.homeMoreTasks(line.count),
        onTap: widget.onNavigateToTasks,
      ),
      DayLineKind.shopping => _dayAction(
        icon: Icons.shopping_cart_outlined,
        color: AppColors.frost,
        text: context.l.homeShoppingLine(line.count),
        onTap: widget.onNavigateToShopping,
      ),
      DayLineKind.thawRating => _dayAction(
        icon: Icons.ac_unit_rounded,
        color: AppColors.frost,
        text: context.l.thawRateLine(line.names.first),
        onTap: _thawPending.isEmpty
            ? null
            : () => _rateThaw(_thawPending.first),
      ),
      DayLineKind.sandwich => _dayAction(
        icon: Icons.ac_unit_rounded,
        color: AppColors.frost,
        text: context.l.kidSandwichToday(_names(line.names)),
        onTap: () => _takeSandwiches(line.count),
      ),
      DayLineKind.sandwichTomorrow => _dayAction(
        icon: Icons.ac_unit_rounded,
        color: AppColors.frost,
        text: context.l.kidSandwichTomorrow(_names(line.names)),
        onTap: _openPeques,
      ),
      DayLineKind.kidSnack => _dayAction(
        icon: Icons.backpack_outlined,
        color: AppColors.sage,
        text: context.l.kidSnackToday(line.names[0], line.names[1]),
        onTap: _openPeques,
      ),
      DayLineKind.activity => _dayAction(
        icon: Icons.directions_run_rounded,
        color: AppColors.lilac,
        text: [
          _activityText(line),
          if (line.names[3].isNotEmpty)
            context.l.kidActivityBringLine(line.names[3]),
        ].join(' · '),
        onTap: _openPeques,
      ),
    };
  }

  /// "Leo y Marta".
  String _names(List<String> names) => names.length < 2
      ? names.join()
      : context.l.listAnd(names.take(names.length - 1).join(', '), names.last);

  String _activityText(DayLine line) => line.names[2].isEmpty
      ? context.l.kidActivityLineNoTime(line.names[0], line.names[1])
      : context.l.kidActivityLine(line.names[0], line.names[1], line.names[2]);

  Widget _warmLine(DayLine line) =>
      line.kind == DayLineKind.task ? _warmTaskRow(line.task!) : _dayLine(line);

  /// Línea de "Tu día" que lleva a donde se resuelve.
  Widget _dayAction({
    required IconData icon,
    required Color color,
    required String text,
    VoidCallback? onTap,
  }) {
    if (AppColors.warm) {
      return PanelRow(
        title: text,
        onTap: onTap,
        leading: Icon(icon, size: 24, color: color),
        trailing: Icon(
          Icons.chevron_right_rounded,
          size: 22,
          color: AppColors.inkMuted,
        ),
      );
    }
    return Semantics(
      button: onTap != null,
      child: InkWell(
        onTap: onTap,
        borderRadius: AppRadius.smRadius,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 44),
          child: Row(
            children: [
              Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.13),
                  borderRadius: BorderRadius.circular(AppRadius.md),
                ),
                child: Icon(icon, size: 18, color: color),
              ),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Text(
                  text,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.titleSmall,
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: AppColors.inkMuted),
            ],
          ),
        ),
      ),
    );
  }

  /// Atajos que no repiten nada: la compra y el plan ya son pestañas de la
  /// barra, y añadir a la despensa ya está en el botón + (Apuntar).
  List<QuickAction> get _shortcuts => [
    for (final q in _prefs.quick)
      if (q != QuickAction.shopping &&
          q != QuickAction.mealPlan &&
          q != QuickAction.addInventory &&
          // Sin seguimiento de calorías no hay diario al que ir.
          !(q == QuickAction.diary && !_prefs.trackCalories))
        q,
  ];

  /// Atajos elegidos por el usuario como pastillas compactas (icono +
  /// texto) que caben en una o dos líneas, con feedback táctil (PressScale).
  Widget _quickAccessRow() {
    // En el estilo cálido, los atajos son filas de la misma lista de papel,
    // con su dibujo, en vez de pastillas sueltas al final.
    if (AppColors.warm) {
      return WarmTiles(
        tiles: [
          for (final q in _shortcuts)
            WarmTileData(
              label: context.l.quickAction(q.id),
              value: '',
              number: false,
              icon: q.icon,
              image: switch (q) {
                QuickAction.scanTicket => 'assets/images/ilust_ticket.png',
                QuickAction.addRecipe => 'assets/images/vacio_recetas.png',
                QuickAction.diary => 'assets/images/vacio_diario.png',
                _ => null,
              },
              onTap: () => _runQuickAction(q),
            ),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _cardLabel(
          icon: Icons.bolt_rounded,
          color: AppColors.gold,
          text: context.l.homeShortcuts,
        ),
        const SizedBox(height: AppSpacing.sm),
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: [for (final q in _shortcuts) _quickAccessButton(q)],
        ),
      ],
    );
  }

  Widget _quickAccessButton(QuickAction action) {
    return PressScale(
      onTap: () => _runQuickAction(action),
      child: Container(
        padding: const EdgeInsets.fromLTRB(12, 10, 16, 10),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(999),
          border: AppElevation.border,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(action.icon, size: 18, color: AppColors.terracottaText),
            const SizedBox(width: 6),
            Text(
              context.l.quickAction(action.id),
              style: AppTextStyles.label.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Ejecuta la navegación de un acceso rápido y refresca al volver.
  Future<void> _runQuickAction(QuickAction action) async {
    switch (action) {
      case QuickAction.addInventory:
        await Navigator.of(context).push(
          MaterialPageRoute(builder: (_) => const AddInventoryItemScreen()),
        );
        break;
      case QuickAction.scanTicket:
        await Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => const ScanTicketScreen()));
        break;
      case QuickAction.shopping:
        final goShopping = widget.onNavigateToShopping;
        if (goShopping != null) {
          goShopping();
          return;
        }
        await Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => const ShoppingListScreen()));
        break;
      case QuickAction.addRecipe:
        if (!mounted) return;
        await AddRecipeChooser.show(context);
        break;
      case QuickAction.mealPlan:
        _openMealPlan();
        break;
      case QuickAction.diary:
        await Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => const FoodDiaryScreen()));
        break;
    }
    if (mounted) _loadDashboard();
  }

  /// Abre el editor de personalización del dashboard y guarda al volver.
  Future<void> _openCustomize() async {
    final result = await Navigator.of(context).push<DashboardPrefs>(
      MaterialPageRoute(
        builder: (_) => _CustomizeDashboardScreen(initial: _prefs),
      ),
    );
    if (result != null) await _savePrefs(result);
  }

  /// Cabecera pequeña común a las tarjetas: icono de color, etiqueta en
  /// versalitas y, si se puede ir a la pantalla completa, "Ver todo".
  Widget _cardLabel({
    required IconData icon,
    required Color color,
    required String text,
    VoidCallback? onMore,
  }) {
    return Row(
      children: [
        Icon(icon, size: 18, color: color),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Text(
            text.sentenceCase,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.inkMuted,
            ),
          ),
        ),
        if (onMore != null)
          InkWell(
            onTap: onMore,
            borderRadius: AppRadius.smRadius,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
              child: Text(
                context.l.homeSeeAll,
                style: AppTextStyles.label.copyWith(
                  color: AppColors.terracottaText,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
      ],
    );
  }

  /// Fila de una tarea de hoy con boton circular para marcarla hecha, con el
  /// mismo aspecto que _TaskCard de la pantalla de Tareas.
  Widget _todayTaskRow(HomeTask t) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 44),
      child: Row(
        children: [
          PressScale(
            onTap: () => _completeTaskFromDashboard(t),
            child: Container(
              width: 26,
              height: 26,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.transparent,
                border: Border.all(
                  color: SectionColors.of(
                    AppSection.casa,
                  ).color.withValues(alpha: 0.72),
                  width: 2,
                ),
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(
              t.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.titleSmall,
            ),
          ),
          // "Hoy" sobra bajo el título "Para hoy"; la hora o el atraso no.
          if (_taskWhen(t) case final label?
              when label != context.l.homeToday) ...[
            const SizedBox(width: AppSpacing.sm),
            Text(label, style: AppTextStyles.labelMuted),
          ],
          const SizedBox(width: AppSpacing.sm),
          Text(
            context.l.homePoints(t.points),
            style: AppTextStyles.label.copyWith(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: AppColors.inkMuted,
            ),
          ),
        ],
      ),
    );
  }

  /// Texto breve de cuándo toca una tarea: 'Hoy', 'Mañana' o 'dd/mm'.
  /// Devuelve null si la tarea no tiene fecha.
  String? _taskWhen(HomeTask t) {
    final due = t.nextDue ?? t.dueDate;
    if (due == null) return null;
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(due.year, due.month, due.day);
    final diff = calendarDays(today, day);
    String label;
    if (diff == 0) {
      label = context.l.homeToday;
    } else if (diff == 1) {
      label = context.l.homeTomorrow;
    } else {
      label =
          '${due.day.toString().padLeft(2, '0')}/'
          '${due.month.toString().padLeft(2, '0')}';
    }
    final time = t.dueTime;
    return time != null ? '$label $time' : label;
  }

  /// Aviso amable para calcular el objetivo de calorías con el cuestionario
  /// guiado. Aparece mientras el perfil no está completo. Al pulsarlo abre el
  /// ProfileWizardScreen y, al volver, refresca el resumen de calorías y avisa
  /// al shell por si el wizard cambió los módulos activados (p. ej. desactivar
  /// Tareas debe ocultar su pestaña sin esperar a un reinicio).
  Widget _calorieGoalPrompt() {
    return InkWell(
      borderRadius: AppRadius.lgRadius,
      onTap: () async {
        await Navigator.of(
          context,
        ).push(MaterialPageRoute(builder: (_) => const ProfileWizardScreen()));
        _loadCaloriesSummary(); // refrescar al volver del cuestionario
        // El wizard puede cambiar los módulos: que el shell recargue prefs y
        // reconstruya la barra de navegación.
        MainShell.reloadModules();
      },
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: AppTheme.surfaceDecoration(
          radius: AppRadius.lg,
          elevation: 2,
        ),
        child: Row(
          children: [
            const MiauCharacter(mood: MiauMood.curious, size: 56),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(context.l.homeCaloriesTitle, style: AppTextStyles.title),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    context.l.homeCaloriesHint,
                    style: AppTextStyles.bodyMuted,
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              color: AppColors.inkMuted.withValues(alpha: 0.5),
            ),
          ],
        ),
      ),
    );
  }

  /// Cifras del día en Bento de 2 columnas (cuando están ambas) o en una
  /// tarjeta compacta si solo hay una: calorías y gasto.
  Widget _numbersCard(List<DashboardCard> cards) {
    Widget bentoFor(DashboardCard c) {
      if (c == DashboardCard.calories) {
        return _bentoNumberCard(
          icon: Icons.local_fire_department_outlined,
          iconBg: AppColors.terracottaBg,
          color: AppColors.terracotta,
          label: context.l.homeCaloriesToday,
          value: _todayCalories,
          format: (v) => context.l.homeKcal(v.round()),
          target: _targetCalories?.toDouble(),
          onTap: () async {
            await Navigator.of(
              context,
            ).push(MaterialPageRoute(builder: (_) => const FoodDiaryScreen()));
            _loadCaloriesSummary(); // refrescar al volver del diario
          },
        );
      }
      return _bentoNumberCard(
        icon: Icons.savings_outlined,
        iconBg: AppColors.goldBg,
        color: AppColors.gold,
        label: context.l.homeMonthSpend,
        value: _monthSpent,
        format: formatEuros,
        target: _monthBudget,
        onTap: _openStats,
      );
    }

    if (cards.length == 2) {
      return IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(child: bentoFor(cards[0])),
            const SizedBox(width: AppSpacing.md),
            Expanded(child: bentoFor(cards[1])),
          ],
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.sm,
      ),
      decoration: AppTheme.surfaceDecoration(
        radius: AppRadius.lg,
        elevation: 1,
      ),
      child: Column(
        children: [
          for (final (i, c) in cards.indexed) ...[
            if (i > 0) Divider(height: 1, color: AppColors.line),
            if (c == DashboardCard.calories)
              _numberRow(
                icon: Icons.local_fire_department_outlined,
                color: AppColors.terracotta,
                label: context.l.homeCaloriesToday,
                value: _todayCalories,
                format: (v) => context.l.homeKcal(v.round()),
                target: _targetCalories?.toDouble(),
                onTap: () async {
                  await Navigator.of(context).push(
                    MaterialPageRoute(builder: (_) => const FoodDiaryScreen()),
                  );
                  _loadCaloriesSummary();
                },
              )
            else
              _numberRow(
                icon: Icons.savings_outlined,
                color: AppColors.gold,
                label: context.l.homeMonthSpend,
                value: _monthSpent,
                format: formatEuros,
                target: _monthBudget,
                onTap: _openStats,
              ),
          ],
        ],
      ),
    );
  }

  Widget _bentoNumberCard({
    required IconData icon,
    required Color iconBg,
    required Color color,
    required String label,
    required double value,
    required String Function(double) format,
    required double? target,
    required VoidCallback onTap,
  }) {
    final hasTarget = target != null && target > 0;
    final over = hasTarget && value > target;
    return Container(
      decoration: AppTheme.surfaceDecoration(radius: AppRadius.lg),
      child: Material(
        color: AppColors.card,
        borderRadius: AppRadius.lgRadius,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 34,
                      height: 34,
                      decoration: BoxDecoration(
                        color: iconBg,
                        borderRadius: BorderRadius.circular(AppRadius.md),
                      ),
                      child: Icon(icon, size: 18, color: color),
                    ),
                    const Spacer(),
                    Icon(
                      Icons.chevron_right_rounded,
                      size: 18,
                      color: AppColors.inkMuted,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.labelMuted.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                AnimatedCounter(
                  value: value,
                  formatter: format,
                  style: AppTextStyles.numeric(
                    AppTextStyles.headline.copyWith(fontSize: 22),
                  ),
                ),
                if (hasTarget) ...[
                  const SizedBox(height: 2),
                  Text(
                    context.l.homeOf(format(target)),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.numeric(AppTextStyles.labelMuted),
                  ),
                  const Spacer(),
                  const SizedBox(height: AppSpacing.sm),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: (value / target).clamp(0.0, 1.0),
                      minHeight: 6,
                      backgroundColor: AppColors.iconTile,
                      color: over ? AppColors.expired : color,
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

  /// Fila de cifra: etiqueta, "valor de objetivo" y barra fina de progreso
  /// (roja si se pasa). Sin objetivo o presupuesto, solo la cifra.
  Widget _numberRow({
    required IconData icon,
    required Color color,
    required String label,
    required double value,
    required String Function(double) format,
    required double? target,
    required VoidCallback onTap,
  }) {
    final hasTarget = target != null && target > 0;
    final over = hasTarget && value > target;
    return InkWell(
      onTap: onTap,
      borderRadius: AppRadius.smRadius,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
        child: Column(
          children: [
            Row(
              children: [
                Icon(icon, size: 18, color: color),
                const SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.label.copyWith(
                      color: AppColors.inkMuted,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                AnimatedCounter(
                  value: value,
                  formatter: format,
                  style: AppTextStyles.titleSmall,
                ),
                if (hasTarget) ...[
                  const SizedBox(width: 4),
                  Text(
                    context.l.homeOf(format(target)),
                    style: AppTextStyles.labelMuted,
                  ),
                ],
                Icon(
                  Icons.chevron_right_rounded,
                  size: 20,
                  color: AppColors.inkMuted,
                ),
              ],
            ),
            if (hasTarget) ...[
              const SizedBox(height: AppSpacing.sm),
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadius.sm),
                child: LinearProgressIndicator(
                  value: (value / target).clamp(0.0, 1.0),
                  minHeight: 6,
                  backgroundColor: AppColors.line,
                  color: over ? AppColors.expired : color,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// Comida planificada (tipo + título de receta + si se salta) usada por el
/// resumen de comidas de hoy del dashboard.
class _PlanItem {
  final String mealType;
  final String title;
  final bool skipped;
  final bool fromFreezer;
  final Recipe? recipe;

  /// Preparado del súper (comprado hecho).
  final bool ready;

  /// Fila del plan, para cambiarla ("Hoy no me apetece").
  final MealPlanEntry? entry;
  _PlanItem({
    required this.mealType,
    required this.title,
    required this.skipped,
    this.fromFreezer = false,
    this.recipe,
    this.ready = false,
    this.entry,
    this.fromTaper = false,
    this.frozenTaper = false,
    this.cooked = false,
  });

  /// Ya se cocinó con la receta (y se descontó de En casa).
  final bool cooked;

  /// Hay un táper de la cocina en lote para esta comida.
  final bool fromTaper;

  /// Ese táper estaba en el congelador.
  final bool frozenTaper;

  /// Hay que ponerse a cocinar: ni preparado, ni del congelador, ni táper,
  /// ni café.
  bool get cooks =>
      !ready && !fromFreezer && !fromTaper && (recipe?.needsCooking ?? false);
}

/// Pantalla para PERSONALIZAR el Inicio: reordenar y mostrar/ocultar tarjetas
/// (arrastrando) y elegir los accesos rápidos. Devuelve las nuevas
/// preferencias con Navigator.pop al guardar.
class _CustomizeDashboardScreen extends StatefulWidget {
  final DashboardPrefs initial;
  const _CustomizeDashboardScreen({required this.initial});

  @override
  State<_CustomizeDashboardScreen> createState() =>
      _CustomizeDashboardScreenState();
}

class _CustomizeDashboardScreenState extends State<_CustomizeDashboardScreen> {
  late List<DashboardCard> _order;
  late Set<DashboardCard> _hidden;
  late List<QuickAction> _quick;

  @override
  void initState() {
    super.initState();
    _order = [...widget.initial.order];
    _hidden = {...widget.initial.hidden};
    _quick = [...widget.initial.quick];
  }

  void _save() {
    // Conservar módulos y estilo de cocina del perfil; este editor solo
    // cambia orden/ocultas/accesos rápidos.
    Navigator.of(context).pop(
      widget.initial.copyWith(order: _order, hidden: _hidden, quick: _quick),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: Text(context.l.homeCustomize),
        actions: [
          TextButton(
            onPressed: _save,
            child: Text(
              context.l.save,
              style: TextStyle(
                color: AppColors.terracottaText,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 32),
        children: [
          _sectionLabel(context.l.homeCardsSection),
          const SizedBox(height: 8),
          // Reordenable; cada fila tiene un switch para mostrar/ocultar.
          ReorderableListView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            buildDefaultDragHandles: true,
            onReorder: (oldIndex, newIndex) {
              setState(() {
                if (newIndex > oldIndex) newIndex -= 1;
                final item = _order.removeAt(oldIndex);
                _order.insert(newIndex, item);
              });
            },
            children: [
              for (final card in _order)
                Container(
                  key: ValueKey(card.id),
                  margin: const EdgeInsets.only(bottom: 10),
                  decoration: AppTheme.cardDecoration(radius: AppRadius.md),
                  child: SwitchListTile(
                    value: !_hidden.contains(card),
                    // Deja sitio al asa de arrastre, que se pinta encima a la derecha.
                    contentPadding: const EdgeInsets.only(left: 16, right: 44),
                    secondary: Icon(card.icon, color: AppColors.inkMuted),
                    title: Text(
                      context.l.dashCard(card.id),
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    onChanged: (visible) => setState(() {
                      if (visible) {
                        _hidden.remove(card);
                      } else {
                        _hidden.add(card);
                      }
                    }),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 20),
          _sectionLabel(context.l.homeQuickSection),
          const SizedBox(height: 4),
          Text(context.l.homeQuickHint, style: AppTextStyles.bodyMuted),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: QuickAction.values.map((q) {
              final sel = _quick.contains(q);
              return FilterChip(
                label: Text(context.l.quickAction(q.id)),
                avatar: Icon(
                  q.icon,
                  size: 18,
                  color: sel ? AppColors.ink : AppColors.inkMuted,
                ),
                selected: sel,
                onSelected: (v) => setState(() {
                  if (v) {
                    _quick.add(q);
                  } else {
                    _quick.remove(q);
                  }
                }),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(String text) => Text(
    text.sentenceCase,
    style: TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.w700,
      color: AppColors.ink.withValues(alpha: 0.6),
    ),
  );
}
