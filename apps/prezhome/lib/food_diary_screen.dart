import 'utils/calendar_days.dart';
import 'dart:async';

import 'widgets/animations/press_scale.dart';
import 'utils/sentence_case.dart';
import 'utils/usual_foods.dart';
import 'widgets/error_view.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'models/dashboard_prefs.dart';
import 'models/food_log_entry.dart';
import 'models/meal_plan_entry.dart';
import 'models/nutrition_profile.dart';
import 'models/recipe.dart';
import 'nutrition_profile_screen.dart';
import 'photo_meal_screen.dart';
import 'services/plan_diary.dart';
import 'services/plan_prefs.dart';
import 'utils/meal_states.dart';
import 'theme/app_theme.dart';
import 'widgets/big_top.dart';
import 'widgets/miau_character.dart';
import 'widgets/photo_mosaic.dart';
import 'widgets/recipe_image.dart';
import 'widgets/recipe_category_chips.dart';
import 'widgets/weight_card.dart';
import 'widgets/skeleton.dart';
import 'widgets/animations/app_transitions.dart';
import 'l10n/l10n.dart';
import 'widgets/hide_fab_on_scroll.dart';
import 'widgets/cat_glow.dart';
import 'theme/soft_input_border.dart';

/// Diario de consumo personal del día: muestra lo que la persona ha comido
/// un día concreto, el total de kcal frente a su objetivo del perfil, y
/// permite añadir comidas a mano o desde una receta propia y navegar entre
/// días. Es PERSONAL (va por user_id), no por hogar.
class FoodDiaryScreen extends StatefulWidget {
  /// Día que se muestra al abrir la pantalla (por defecto, hoy).
  final DateTime? initialDate;

  /// Cuando va dentro de una pestaña con su propio AppBar, lo ocultamos.
  final bool embedded;
  const FoodDiaryScreen({super.key, this.initialDate, this.embedded = false});

  @override
  State<FoodDiaryScreen> createState() => FoodDiaryScreenState();
}

class FoodDiaryScreenState extends State<FoodDiaryScreen> {
  final SupabaseClient _client = Supabase.instance.client;
  late Future<_DiaryData> _future;

  // Día que se está viendo (a medianoche).
  late DateTime _viewDay;

  // Estilo cálido: se está viendo la semana en vez del día.
  bool _week = false;

  // El gato celebra un momento al apuntar algo de un toque.
  bool _cheer = false;
  Timer? _cheerTimer;

  // Orden de los grupos por tipo de comida; null va al final en 'Otras'.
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
    final base = widget.initialDate ?? DateTime.now();
    _viewDay = DateTime(base.year, base.month, base.day);
    _future = _load();
  }

  @override
  void dispose() {
    _cheerTimer?.cancel();
    super.dispose();
  }

  /// Recarga el diario (p. ej. tras apuntar comida desde el "+" global).
  void refresh() => _reload();

  void _reload() {
    final future = _load();
    setState(() {
      _future = future;
    });
  }

  void _changeDay(int delta) =>
      _openDay(DateTime(_viewDay.year, _viewDay.month, _viewDay.day + delta));

  void _openDay(DateTime day, {bool? week}) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    _viewDay = day.isAfter(today) ? today : day;
    _week = week ?? _week;
    final future = _load();
    setState(() {
      _future = future;
    });
  }

  bool get _isToday {
    final now = DateTime.now();
    return _viewDay.year == now.year &&
        _viewDay.month == now.month &&
        _viewDay.day == now.day;
  }

  String get _dayKey => _viewDay.toIso8601String().split('T').first;

  Future<_DiaryData> _load() async {
    final user = _client.auth.currentUser;
    if (user == null) throw 'No autenticado';
    final loadedDay = _viewDay;
    await PlanDiary.sync(_client);

    // Perfil propio para leer el objetivo diario (puede ser null si está
    // incompleto). El perfil es por usuario: id = auth user id.
    int? targetCalories;
    var prefs = DashboardPrefs.defaults();
    final profileRow = await _client
        .from('profiles')
        .select()
        .eq('id', user.id)
        .maybeSingle();
    if (profileRow != null) {
      targetCalories = NutritionProfile.fromMap(profileRow).targetCalories;
      final raw = profileRow['dashboard_prefs'];
      if (raw is Map) {
        prefs = DashboardPrefs.fromJson(Map<String, dynamic>.from(raw));
      }
    }

    // Entradas del día.
    final res = await _client
        .from('food_log_entries')
        .select()
        .eq('user_id', user.id)
        .eq('log_date', _dayKey)
        .order('created_at', ascending: true);
    final entries = (res as List)
        .map((m) => FoodLogEntry.fromMap(Map<String, dynamic>.from(m)))
        .toList();

    final total = entries.fold<double>(0, (a, e) => a + (e.calories ?? 0));

    // Macros del día visible (para el gráfico de reparto).
    final dayProtein = entries.fold<double>(0, (a, e) => a + (e.protein ?? 0));
    final dayCarbs = entries.fold<double>(0, (a, e) => a + (e.carbs ?? 0));
    final dayFat = entries.fold<double>(0, (a, e) => a + (e.fat ?? 0));

    // Evolución de kcal de los últimos 7 días (incluyendo el día visible como
    // último punto). Una sola consulta por rango y agregación por día en Dart.
    final startDay = DateTime(_viewDay.year, _viewDay.month, _viewDay.day - 6);
    final startKey = startDay.toIso8601String().split('T').first;
    final rangeRes = await _client
        .from('food_log_entries')
        .select('log_date, calories')
        .eq('user_id', user.id)
        .gte('log_date', startKey)
        .lte('log_date', _dayKey);
    final rangeRows = (rangeRes as List)
        .map((m) => FoodLogEntry.fromMap(Map<String, dynamic>.from(m)))
        .toList();

    // Agregamos las kcal por clave de fecha (yyyy-MM-dd).
    final kcalByDay = <String, double>{};
    for (final e in rangeRows) {
      final key = e.logDate.toIso8601String().split('T').first;
      kcalByDay[key] = (kcalByDay[key] ?? 0) + (e.calories ?? 0);
    }

    // Rellenamos siempre 7 puntos (días sin datos a 0.0).
    final last7Days = <_DayCalories>[];
    for (int i = 0; i < 7; i++) {
      final day = DateTime(startDay.year, startDay.month, startDay.day + i);
      final key = day.toIso8601String().split('T').first;
      last7Days.add(_DayCalories(day: day, calories: kcalByDay[key] ?? 0.0));
    }

    final extras = AppColors.warm
        ? await _loadExtras(user.id, profileRow, entries)
        : const _WarmExtras();

    return _DiaryData(
      day: _dateOnly(loadedDay),
      extras: extras,
      prefs: prefs,
      entries: entries,
      totalCalories: total,
      targetCalories: targetCalories,
      last7Days: last7Days,
      dayProtein: dayProtein,
      dayCarbs: dayCarbs,
      dayFat: dayFat,
    );
  }

  static DateTime _dateOnly(DateTime d) => DateTime(d.year, d.month, d.day);
  static String _keyOf(DateTime d) => d.toIso8601String().split('T').first;

  /// Lo que solo usa el estilo de fotos grandes: la semana entera, lo de
  /// siempre, lo que falta del plan de hoy y las fotos de las recetas. Si
  /// falla, el diario se ve igual sin ello.
  Future<_WarmExtras> _loadExtras(
    String userId,
    Map<String, dynamic>? profile,
    List<FoodLogEntry> entries,
  ) async {
    final day = _viewDay;
    final monday = DateTime(day.year, day.month, day.day - (day.weekday - 1));
    final sunday = DateTime(monday.year, monday.month, monday.day + 6);
    final now = DateTime.now();
    final homeId = profile?['home_id'] as String?;
    List<FoodLogEntry> parse(List rows) => [
      for (final m in rows) FoodLogEntry.fromMap(Map<String, dynamic>.from(m)),
    ];
    try {
      final (weekRows, recentRows, planRows) = await (
        _client
            .from('food_log_entries')
            .select()
            .eq('user_id', userId)
            .gte('log_date', _keyOf(monday))
            .lte('log_date', _keyOf(sunday)),
        _client
            .from('food_log_entries')
            .select()
            .eq('user_id', userId)
            .gte(
              'log_date',
              _keyOf(DateTime(now.year, now.month, now.day - 60)),
            )
            .order('created_at', ascending: false)
            .limit(300),
        homeId == null || !_isToday
            ? Future.value(const <Map<String, dynamic>>[])
            : _client
                  .from('meal_plan_entries')
                  .select()
                  .eq('home_id', homeId)
                  .eq('plan_date', _keyOf(day)),
      ).wait;
      final week = parse(weekRows);
      final usual = usualFoods(parse(recentRows));
      final me = profile == null ? null : NutritionProfile.fromMap(profile);
      final prefs = PlanPrefs.current.value;
      final minute = now.hour * 60 + now.minute - mealDoneAfter.inMinutes;
      final plan = [for (final m in planRows) MealPlanEntry.fromMap(m)].where(
        (e) =>
            !e.skipped &&
            (me?.eatsAtHome(e.mealType, e.date.weekday) ?? true) &&
            prefs.minutesOf(e.mealType) > minute,
      );

      final ids = {
        for (final e in [...entries, ...week, ...usual]) ?e.recipeId,
        for (final e in plan) ?e.recipeId,
      }.toList();
      final readyIds = {for (final e in plan) ?e.readyMealId}.toList();
      final (recipeRows, readyRows) = await (
        ids.isEmpty
            ? Future.value(const <Map<String, dynamic>>[])
            : _client
                  .from('recipes')
                  .select(
                    'id, title, image_url, calories_per_serving, '
                    'protein_grams, carbs_grams, fat_grams',
                  )
                  .inFilter('id', ids),
        readyIds.isEmpty
            ? Future.value(const <Map<String, dynamic>>[])
            : _client
                  .from('ready_meals')
                  .select('id, name, calories')
                  .inFilter('id', readyIds),
      ).wait;
      final recipes = {for (final r in recipeRows) r['id'] as String: r};
      final ready = {for (final r in readyRows) r['id'] as String: r};
      double? n(Object? v) => (v as num?)?.toDouble();
      final planned = <FoodLogEntry>[];
      for (final e in plan) {
        final r = recipes[e.recipeId];
        final k = ready[e.readyMealId];
        final kcal = n(r?['calories_per_serving'] ?? k?['calories']);
        final name = (r?['title'] ?? k?['name']) as String?;
        if (kcal == null || name == null) continue;
        final logged = entries.any(
          (x) =>
              x.mealType == e.mealType &&
              (e.recipeId != null ? x.recipeId == e.recipeId : x.name == name),
        );
        if (logged) continue;
        planned.add(
          FoodLogEntry(
            userId: userId,
            logDate: day,
            mealType: e.mealType,
            name: name,
            calories: kcal,
            protein: n(r?['protein_grams']),
            carbs: n(r?['carbs_grams']),
            fat: n(r?['fat_grams']),
            source: r == null ? 'manual' : 'receta',
            recipeId: e.recipeId,
          ),
        );
      }
      planned.sort(
        (a, b) => prefs
            .minutesOf(a.mealType!)
            .compareTo(prefs.minutesOf(b.mealType!)),
      );
      return _WarmExtras(
        monday: monday,
        week: week,
        usual: usual,
        planned: planned,
        photos: {
          for (final r in recipeRows)
            if (r['image_url'] case final String url) r['id'] as String: url,
        },
        servingKcal: {
          for (final r in recipeRows)
            if (n(r['calories_per_serving']) case final k? when k > 0)
              r['id'] as String: k,
        },
      );
    } catch (e) {
      debugPrint('FoodDiary._loadExtras error: $e');
      return _WarmExtras(monday: monday);
    }
  }

  /// Etiqueta legible del día: 'Hoy', 'Ayer' o 'd de MES'.
  String _dayLabel() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final diff = calendarDays(today, _viewDay);
    if (diff == 0) return context.l.today;
    if (diff == -1) return context.l.yesterday;
    return DateFormat.MMMMd(
      Localizations.localeOf(context).toString(),
    ).format(_viewDay);
  }

  Future<void> _deleteEntry(String id) async {
    final Map<String, dynamic> row;
    try {
      // Se guarda la fila entera para poder deshacer el borrado.
      row = await _client
          .from('food_log_entries')
          .select()
          .eq('id', id)
          .single();
      await _client.from('food_log_entries').delete().eq('id', id);
    } catch (e) {
      debugPrint('FoodDiary._deleteEntry error: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l.diaDeleteError)));
      return;
    }
    if (!mounted) return;
    _reload();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(context.l.shopRemovedOne(row['name'] as String? ?? '')),
        persist: false,
        action: SnackBarAction(
          label: context.l.undo,
          onPressed: () async {
            try {
              await _client.from('food_log_entries').insert(row);
            } catch (e) {
              debugPrint('FoodDiary undo error: $e');
            }
            if (mounted) _reload();
          },
        ),
      ),
    );
  }

  // --- Añadir comida -------------------------------------------------------

  Future<void> _openAddChooser({String? mealType}) async {
    final choice = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.cream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.edit_outlined, color: AppColors.ink),
                title: Text(context.l.diaManual),
                subtitle: Text(context.l.diaManualHint),
                onTap: () => Navigator.of(context).pop('manual'),
              ),
              ListTile(
                leading: Icon(Icons.menu_book_outlined, color: AppColors.ink),
                title: Text(context.l.diaFromRecipe),
                subtitle: Text(context.l.diaFromRecipeHint),
                onTap: () => Navigator.of(context).pop('receta'),
              ),
              ListTile(
                leading: Icon(
                  Icons.photo_camera_outlined,
                  color: AppColors.ink,
                ),
                title: Text(context.l.diaWithPhoto),
                subtitle: Text(context.l.diaWithPhotoHint),
                onTap: () => Navigator.of(context).pop('foto'),
              ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
    if (choice == 'manual') {
      await _addManual(mealType: mealType);
    } else if (choice == 'receta') {
      await _addFromRecipe(mealType: mealType);
    } else if (choice == 'foto') {
      await _addFromPhoto(mealType: mealType);
    }
  }

  Future<void> _addFromPhoto({String? mealType}) async {
    final changed = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => PhotoMealScreen(logDate: _viewDay, mealType: mealType),
      ),
    );
    if (!mounted) return;
    if (changed == true) _reload();
  }

  Future<void> _addManual({String? mealType}) async {
    final nameController = TextEditingController();
    final kcalController = TextEditingController();
    final proteinController = TextEditingController();
    final carbsController = TextEditingController();
    final fatController = TextEditingController();

    final saved = await showDialog<bool>(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: AppColors.cream,
              title: Text(context.l.diaAddManual),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _dialogField(nameController, context.l.name),
                    const SizedBox(height: 12),
                    _dialogField(
                      kcalController,
                      context.l.diaKcalField,
                      number: true,
                    ),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      initialValue: mealType,
                      isExpanded: true,
                      decoration: _dialogDecoration(
                        context.l.diaMealTypeOptional,
                      ),
                      items: [
                        DropdownMenuItem<String>(
                          value: null,
                          child: Text(context.l.diaNoType),
                        ),
                        ...FoodLogEntry.mealTypeLabels.keys.map(
                          (k) => DropdownMenuItem<String>(
                            value: k,
                            child: Text(context.l.mealType(k)),
                          ),
                        ),
                      ],
                      onChanged: (v) => setDialogState(() => mealType = v),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: _dialogField(
                            proteinController,
                            context.l.diaProteinG,
                            number: true,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _dialogField(
                            carbsController,
                            context.l.diaCarbsG,
                            number: true,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: _dialogField(
                            fatController,
                            context.l.diaFatG,
                            number: true,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(context).pop(false),
                  child: Text(context.l.cancel),
                ),
                ElevatedButton(
                  onPressed: () {
                    final name = nameController.text.trim();
                    final kcal = double.tryParse(
                      kcalController.text.trim().replaceAll(',', '.'),
                    );
                    if (name.isEmpty || kcal == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(context.l.diaNeedNameKcal)),
                      );
                      return;
                    }
                    Navigator.of(context).pop(true);
                  },
                  child: Text(context.l.save),
                ),
              ],
            );
          },
        );
      },
    );

    if (saved != true) return;
    final user = _client.auth.currentUser;
    if (user == null) return;

    final entry = FoodLogEntry(
      userId: user.id,
      logDate: _viewDay,
      mealType: mealType,
      name: nameController.text.trim(),
      calories: double.tryParse(
        kcalController.text.trim().replaceAll(',', '.'),
      ),
      protein: double.tryParse(
        proteinController.text.trim().replaceAll(',', '.'),
      ),
      carbs: double.tryParse(carbsController.text.trim().replaceAll(',', '.')),
      fat: double.tryParse(fatController.text.trim().replaceAll(',', '.')),
      source: 'manual',
    );
    try {
      await _client.from('food_log_entries').insert(entry.toInsertMap());
    } catch (e) {
      debugPrint('FoodDiary._addManual insert error: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l.diaSaveError)));
      return;
    }
    if (!mounted) return;
    _reload();
  }

  Future<void> _addFromRecipe({String? mealType}) async {
    // Cargar las recetas del hogar (mismo patrón de consulta que recipes).
    List<Recipe> recipes;
    try {
      final res = await _client
          .from('recipes')
          .select()
          .order('title', ascending: true);
      recipes = (res as List).map((m) => Recipe.fromMap(m)).toList();
    } catch (e) {
      debugPrint('FoodDiary._addFromRecipe load error: $e');
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(context.l.diaRecipesLoadError)));
      }
      return;
    }

    if (!mounted) return;
    if (recipes.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l.diaNoRecipes)));
      return;
    }

    final recipe = await showModalBottomSheet<Recipe>(
      context: context,
      backgroundColor: AppColors.cream,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
      ),
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 16),
              Text(context.l.planPickRecipe, style: AppTextStyles.sheetTitle),
              const SizedBox(height: 8),
              Flexible(
                child: ListView.builder(
                  shrinkWrap: true,
                  itemCount: recipes.length,
                  itemBuilder: (context, i) {
                    final r = recipes[i];
                    final hasKcal = r.calories != null;
                    return ListTile(
                      title: Text(r.title),
                      subtitle: Text(
                        hasKcal
                            ? context.l.diaKcalPerServing(r.calories!)
                            : context.l.diaNoKcal,
                        style: TextStyle(
                          color: hasKcal
                              ? AppColors.inkMuted
                              : AppColors.expired,
                        ),
                      ),
                      enabled: hasKcal,
                      onTap: hasKcal
                          ? () => Navigator.of(context).pop(r)
                          : null,
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );

    if (recipe == null) return;
    if (!mounted) return;

    // Pedir el número de raciones (por defecto 1). Se valida que sea un
    // número mayor que 0 para no registrar en silencio con un factor erróneo.
    final servingsController = TextEditingController(text: '1');
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.cream,
          title: Text(recipe.title),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                context.l.diaKcalPerServing(recipe.calories!),
                style: TextStyle(color: AppColors.inkMuted),
              ),
              const SizedBox(height: 12),
              _dialogField(
                servingsController,
                context.l.diaServings,
                number: true,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: Text(context.l.cancel),
            ),
            ElevatedButton(
              onPressed: () {
                final servings = double.tryParse(
                  servingsController.text.trim().replaceAll(',', '.'),
                );
                if (servings == null || servings <= 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text(context.l.diaServingsError)),
                  );
                  return;
                }
                Navigator.of(context).pop(true);
              },
              child: Text(context.l.diaLog),
            ),
          ],
        );
      },
    );

    if (confirmed != true) return;
    final user = _client.auth.currentUser;
    if (user == null) return;

    // La validación del diálogo garantiza un número > 0 aquí.
    final factor =
        double.tryParse(servingsController.text.trim().replaceAll(',', '.')) ??
        1.0;
    final baseKcal = (recipe.calories ?? 0).toDouble();

    final entry = FoodLogEntry(
      userId: user.id,
      logDate: _viewDay,
      // El diario no tiene 'drink' como comida: las bebidas van sin grupo.
      mealType:
          mealType ??
          recipe.mealTypes
              .where(FoodLogEntry.mealTypeLabels.containsKey)
              .firstOrNull,
      name: recipe.title,
      calories: baseKcal * factor,
      protein: recipe.protein != null ? recipe.protein! * factor : null,
      carbs: recipe.carbs != null ? recipe.carbs! * factor : null,
      fat: recipe.fat != null ? recipe.fat! * factor : null,
      source: 'receta',
      recipeId: recipe.id,
    );
    try {
      await _client.from('food_log_entries').insert(entry.toInsertMap());
    } catch (e) {
      debugPrint('FoodDiary._addFromRecipe insert error: $e');
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l.diaRecipeLogError)));
      return;
    }
    if (!mounted) return;
    _reload();
  }

  InputDecoration _dialogDecoration(String label) => InputDecoration(
    labelText: label,
    filled: true,
    fillColor: AppColors.card,
    border: SoftInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.md),
      borderSide: BorderSide.none,
    ),
  );

  Widget _dialogField(
    TextEditingController controller,
    String label, {
    bool number = false,
  }) {
    return TextField(
      controller: controller,
      keyboardType: number
          ? const TextInputType.numberWithOptions(decimal: true)
          : TextInputType.text,
      decoration: _dialogDecoration(label),
    );
  }

  // --- UI ------------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    if (AppColors.warm) return _warmBuild(context);
    return HideFabOnScroll(
      child: Scaffold(
        backgroundColor: AppColors.cream,
        appBar: widget.embedded
            ? null
            : AppBar(title: Text(context.l.diaTitle)),
        floatingActionButton: widget.embedded
            ? null
            : HideFabOnScroll.fab(
                FloatingActionButton.extended(
                  heroTag: 'fab-food-diary',
                  onPressed: () => _openAddChooser(),
                  icon: const Icon(Icons.add),
                  label: Text(
                    context.l.diaAddMeal,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
        body: FadeFutureBuilder<_DiaryData>(
          future: _future,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const DiarySkeleton();
            }
            if (snapshot.hasError) {
              return ErrorView(error: snapshot.error);
            }
            final data = snapshot.data!;

            return ListView(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.lg,
                AppSpacing.md,
                AppSpacing.lg,
                widget.embedded ? 48 : 96,
              ),
              children: [
                _dayNavigator(),
                const SizedBox(height: AppSpacing.md),
                _summaryCard(data),
                _askedCard(),
                if (data.last7Days.any((d) => d.calories > 0)) ...[
                  const SizedBox(height: AppSpacing.lg),
                  _caloriesChartCard(data),
                ],
                const SizedBox(height: AppSpacing.lg),
                if (data.entries.isEmpty)
                  _empty()
                else
                  ..._buildGroups(data.entries),
                if (data.prefs.trackCalories) ...[
                  const SizedBox(height: AppSpacing.lg),
                  _askSwitch(data.prefs),
                ],
                const SizedBox(height: AppSpacing.lg),
                WeightCard(onSaved: _reload),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _dayNavigator() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.xs,
        vertical: AppSpacing.xs,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          IconButton(
            tooltip: context.l.previous,
            icon: const Icon(Icons.chevron_left),
            onPressed: () => _changeDay(-1),
          ),
          Text(_dayLabel(), style: AppTextStyles.title),
          IconButton(
            tooltip: context.l.next,
            icon: const Icon(Icons.chevron_right),
            // No dejar avanzar más allá del día de hoy.
            onPressed: _isToday ? null : () => _changeDay(1),
          ),
        ],
      ),
    );
  }

  // --- Estilo «Fotos grandes» ------------------------------------------------

  Widget _warmBuild(BuildContext context) {
    final body = FadeFutureBuilder<_DiaryData>(
      future: _future,
      builder: (context, snapshot) {
        final data = snapshot.data;
        // Al apuntar o borrar algo se sigue viendo el día mientras recarga.
        if (snapshot.connectionState == ConnectionState.waiting &&
            data?.day != _viewDay) {
          return const DiarySkeleton();
        }
        if (snapshot.hasError) return ErrorView(error: snapshot.error);
        return Column(
          children: [
            Expanded(
              child: BigTopScroll(
                key: ValueKey(_week),
                top: _week ? _weekNumber(data!) : _dayNumber(data!),
                children: _week ? _weekSheet(data) : _daySheet(data),
              ),
            ),
            if (!_week) _addBar(),
          ],
        );
      },
    );
    if (widget.embedded) {
      return Scaffold(backgroundColor: BigTop.page, body: body);
    }
    return Scaffold(
      backgroundColor: BigTop.page,
      appBar: AppBar(
        title: Text(context.l.diaTitle),
        titleTextStyle: AppTextStyles.title.copyWith(color: BigTop.ink),
        backgroundColor: BigTop.field,
        foregroundColor: BigTop.ink,
        iconTheme: const IconThemeData(color: BigTop.ink),
        surfaceTintColor: Colors.transparent,
        scrolledUnderElevation: 0,
        systemOverlayStyle: SystemUiOverlayStyle.dark,
      ),
      body: body,
    );
  }

  String get _locale => Localizations.localeOf(context).toString();
  String _kcal(num v) => NumberFormat.decimalPattern(_locale).format(v.round());

  /// El objetivo con punto de miles, como el número grande.
  String _dots(String text, num target) =>
      text.replaceFirst('${target.round()}', _kcal(target));
  double _sum(Iterable<FoodLogEntry> l) =>
      l.fold(0, (a, e) => a + (e.calories ?? 0));

  Widget _dayNumber(_DiaryData data) {
    final total = data.totalCalories;
    final target = (data.targetCalories ?? 0).toDouble();
    final has = target > 0;
    final over = has && total > target;
    return BigTopNumber(
      value: has ? (target - total).abs() : total,
      formatter: _kcal,
      label: !has
          ? context.l.diaKcalLogged
          : over
          ? context.l.diaKcalOver
          : _isToday
          ? context.l.diaKcalLeft
          : context.l.diaKcalLeftPast,
      progress: has ? total / target : null,
      planned: has ? _sum(data.extras.planned) / target : 0,
      caption: has
          ? '${_kcal(total)} ${_dots(context.l.diaOfTarget(target.round()), target)}'
          : null,
      mood: _cheer ? MiauMood.celebrating : MiauMood.greeting,
    );
  }

  List<Widget> _daySheet(_DiaryData data) {
    final x = data.extras;
    final noTarget = (data.targetCalories ?? 0) <= 0;
    final macros = data.dayProtein + data.dayCarbs + data.dayFat;
    final used = {
      for (final e in data.entries) ?e.mealType,
      for (final e in x.planned) ?e.mealType,
    };
    final free = [
      for (final t in const ['breakfast', 'lunch', 'snack', 'dinner'])
        if (!used.contains(t)) t,
    ];
    return [
      _sheetHead(
        title: _isToday ? context.l.diaEatenToday : _dayLabel(),
        onPrevious: () => _changeDay(-1),
        onNext: _isToday ? null : () => _changeDay(1),
        action: context.l.planWeek,
        onAction: () => setState(() => _week = true),
      ),
      if (noTarget) ...[const SizedBox(height: 4), _targetCard()],
      const SizedBox(height: 10),
      if (data.entries.isEmpty)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 20),
          child: Text(context.l.diaEmpty, style: _muted),
        )
      else
        PhotoMosaic(tiles: _tiles(data)),
      for (final e in x.planned) ...[
        const SizedBox(height: 14),
        _plannedRow(e, x),
      ],
      if (free.isNotEmpty) ...[
        const SizedBox(height: 14),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final t in free)
              _chip(
                context.l.mealType(t).sentenceCase,
                () => _openAddChooser(mealType: t),
              ),
          ],
        ),
      ],
      _askedCard(),
      if (x.usual.isNotEmpty) ...[
        const SizedBox(height: 24),
        _heading(context.l.diaUsual),
        const SizedBox(height: 10),
        _usualStrip(x),
      ],
      if (macros > 0) ...[
        const SizedBox(height: 24),
        _macroRow(data.dayProtein, data.dayCarbs, data.dayFat),
      ] else if (data.entries.isNotEmpty) ...[
        const SizedBox(height: 24),
        Text(context.l.diaNoMacros, style: _muted),
      ],
      if (data.prefs.trackCalories) ...[
        const SizedBox(height: 24),
        _askSwitch(data.prefs),
      ],
    ];
  }

  TextStyle get _muted =>
      AppFonts.sans(fontSize: 15, height: 1.35, color: AppColors.inkMuted);

  Widget _heading(String text) => Semantics(
    header: true,
    child: Text(
      text,
      style: AppFonts.serif(fontSize: 20, height: 1.1, color: AppColors.ink),
    ),
  );

  Widget _sheetHead({
    required String title,
    required VoidCallback onPrevious,
    required VoidCallback? onNext,
    required String action,
    required VoidCallback onAction,
  }) {
    Widget arrow(IconData icon, String tip, VoidCallback? f) => IconButton(
      tooltip: tip,
      onPressed: f,
      padding: EdgeInsets.zero,
      constraints: const BoxConstraints.tightFor(width: 40, height: 48),
      icon: Icon(icon),
    );
    return Row(
      children: [
        Expanded(
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                title,
                maxLines: 1,
                style: AppFonts.serif(
                  fontSize: 24,
                  height: 1.1,
                  color: AppColors.ink,
                ),
              ),
            ),
          ),
        ),
        arrow(Icons.chevron_left_rounded, context.l.previous, onPrevious),
        arrow(Icons.chevron_right_rounded, context.l.next, onNext),
        TextButton(
          onPressed: onAction,
          style: TextButton.styleFrom(
            foregroundColor: AppColors.ink,
            padding: const EdgeInsets.symmetric(horizontal: 6),
            minimumSize: const Size(44, 48),
          ),
          child: Text(
            action,
            style: AppFonts.sans(fontSize: 15, fontWeight: FontWeight.w700),
          ),
        ),
      ],
    );
  }

  Widget _targetCard() => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: BigTop.tint,
      borderRadius: BorderRadius.circular(22),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.l.diaNoTarget, style: _muted),
        const SizedBox(height: 10),
        OutlinedButton(
          onPressed: () async {
            await Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const NutritionProfileScreen()),
            );
            if (mounted) _reload();
          },
          child: Text(context.l.diaCompleteProfile),
        ),
      ],
    ),
  );

  String _name(FoodLogEntry e) =>
      e.name.isNotEmpty ? e.name : context.l.diaMeal;

  String _mealLabel(FoodLogEntry e) => e.mealType == null
      ? context.l.diaOthers
      : context.l.mealType(e.mealType!).sentenceCase;

  String? _photo(FoodLogEntry e, _WarmExtras x) => x.photos[e.recipeId];

  List<PhotoTile> _tiles(_DiaryData data) {
    final sorted = [...data.entries]
      ..sort((a, b) => (b.calories ?? 0).compareTo(a.calories ?? 0));
    return [
      for (final e in sorted)
        PhotoTile(
          title: _name(e),
          caption: '${_mealLabel(e)}, ${_kcal(e.calories ?? 0)} kcal',
          short: '${_kcal(e.calories ?? 0)} kcal',
          url: _photo(e, data.extras),
          drawing: recipeCategoryImage(e.mealType ?? ''),
          onTap: () => _openEntry(e, data.extras),
        ),
    ];
  }

  /// Foto pequeña de una comida; sin foto, el dibujo de su tipo.
  Widget _thumb(
    FoodLogEntry e,
    _WarmExtras x, {
    required double width,
    required double height,
    double radius = 16,
  }) {
    final plain = ColoredBox(
      color: AppColors.dark ? AppColors.goldBg : const Color(0xFFFBE3AE),
      child: Padding(
        padding: const EdgeInsets.all(8),
        child: AppColors.sober
            ? Icon(recipeCategoryIcon(e.mealType ?? ''), color: AppColors.ink)
            : CatGlow(
                child: Image.asset(
                  recipeCategoryImage(e.mealType ?? ''),
                  cacheWidth: 200,
                  fit: BoxFit.contain,
                ),
              ),
      ),
    );
    final url = _photo(e, x);
    return ExcludeSemantics(
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: SizedBox(
          width: width,
          height: height,
          child: url == null
              ? plain
              : Image.network(
                  url,
                  fit: BoxFit.cover,
                  cacheWidth: RecipeImage.gridCacheWidth,
                  gaplessPlayback: true,
                  errorBuilder: (_, _, _) => plain,
                ),
        ),
      ),
    );
  }

  /// Lo que queda del plan de hoy, con «Apuntar» por si se come antes.
  Widget _plannedRow(FoodLogEntry e, _WarmExtras x) => Row(
    children: [
      _thumb(e, x, width: 88, height: 76),
      const SizedBox(width: 14),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                '${_mealLabel(e)}, ${PlanPrefs.current.value.timeOf(e.mealType!)}'
                ' · ${_kcal(e.calories ?? 0)} kcal',
                maxLines: 1,
                style: AppTextStyles.numeric(_muted),
              ),
            ),
            Text(
              _name(e),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppFonts.serif(
                fontSize: 19,
                height: 1.15,
                color: AppColors.ink,
              ),
            ),
          ],
        ),
      ),
      TextButton(
        onPressed: () => _quickAdd(e),
        style: TextButton.styleFrom(
          foregroundColor: AppColors.ink,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          minimumSize: const Size(44, 48),
        ),
        child: Text(
          context.l.mealQuickSave,
          style: AppFonts.sans(fontSize: 15, fontWeight: FontWeight.w700),
        ),
      ),
    ],
  );

  Widget _chip(String label, VoidCallback onTap) => Material(
    color: BigTop.tint,
    borderRadius: BorderRadius.circular(22),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 16, 12),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.add_rounded, size: 20, color: AppColors.ink),
            const SizedBox(width: 4),
            Flexible(
              child: Text(
                label,
                style: AppFonts.sans(
                  fontSize: 15,
                  height: 1.3,
                  color: AppColors.ink,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );

  Widget _usualStrip(_WarmExtras x) {
    final k = MediaQuery.textScalerOf(context).scale(13) / 13;
    return SizedBox(
      height: 76 + 42 * k,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: x.usual.length,
        separatorBuilder: (_, _) => const SizedBox(width: 12),
        itemBuilder: (context, i) {
          final e = x.usual[i];
          return PressScale(
            onTap: () => _quickAdd(_forNow(e)),
            child: SizedBox(
              width: 84,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _thumb(e, x, width: 84, height: 72),
                  const SizedBox(height: 4),
                  Text(
                    _name(e),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppFonts.sans(
                      fontSize: 13,
                      height: 1.3,
                      color: AppColors.ink,
                    ),
                  ),
                  Text(
                    '${_kcal(e.calories ?? 0)} kcal',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.numeric(
                      AppFonts.sans(
                        fontSize: 13,
                        height: 1.3,
                        color: AppColors.inkMuted,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  /// Hoy va a la comida que toca por la hora; otro día, a la de siempre.
  FoodLogEntry _forNow(FoodLogEntry e) => FoodLogEntry(
    userId: e.userId,
    logDate: _viewDay,
    mealType: _isToday && e.mealType != 'dessert'
        ? PlanDiary.mealTypeAt(DateTime.now(), prefs: PlanPrefs.current.value)
        : e.mealType,
    name: e.name,
    calories: e.calories,
    protein: e.protein,
    carbs: e.carbs,
    fat: e.fat,
    source: e.source,
    recipeId: e.recipeId,
  );

  bool _adding = false;

  /// Apunta [e] de un toque, con «Deshacer».
  Future<void> _quickAdd(FoodLogEntry e) async {
    if (_adding) return;
    _adding = true;
    final String id;
    try {
      final row = await _client
          .from('food_log_entries')
          .insert(e.toInsertMap())
          .select('id')
          .single();
      id = row['id'] as String;
    } catch (err) {
      debugPrint('FoodDiary._quickAdd error: $err');
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(context.l.diaSaveError)));
      }
      return;
    } finally {
      _adding = false;
    }
    if (!mounted) return;
    HapticFeedback.lightImpact();
    _cheerTimer?.cancel();
    _cheer = true;
    _cheerTimer = Timer(const Duration(seconds: 4), () {
      if (mounted) setState(() => _cheer = false);
    });
    _reload();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(context.l.diaLogged(_name(e))),
          persist: false,
          action: SnackBarAction(
            label: context.l.undo,
            onPressed: () async {
              try {
                await _client.from('food_log_entries').delete().eq('id', id);
              } catch (err) {
                debugPrint('FoodDiary undo quick add error: $err');
              }
              if (mounted) _reload();
            },
          ),
        ),
      );
  }

  Widget _macroRow(double protein, double carbs, double fat) {
    final all = protein + carbs + fat;
    Widget macro(String label, double g) => Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              '${g.round()} g',
              style: AppTextStyles.numeric(
                AppFonts.serif(fontSize: 24, color: AppColors.ink),
              ),
            ),
          ),
          Text(
            '$label, ${(g / all * 100).round()} %',
            style: AppTextStyles.numeric(_muted.copyWith(fontSize: 13)),
          ),
        ],
      ),
    );
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        macro(context.l.diaProtein, protein),
        const SizedBox(width: 8),
        macro(context.l.diaCarbs, carbs),
        const SizedBox(width: 8),
        macro(context.l.diaFat, fat),
      ],
    );
  }

  /// Siempre a mano: apuntar y hacer la foto.
  Widget _addBar() => ColoredBox(
    color: BigTop.page,
    child: SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
        child: Row(
          children: [
            Expanded(
              child: FilledButton.icon(
                onPressed: () => _openAddChooser(),
                style: FilledButton.styleFrom(
                  backgroundColor: BigTop.button,
                  foregroundColor: BigTop.onButton,
                  minimumSize: const Size(0, 56),
                  shape: const StadiumBorder(),
                ),
                icon: const Icon(Icons.add_rounded),
                label: Text(
                  context.l.diaLogMeal,
                  style: AppFonts.sans(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 10),
            IconButton(
              tooltip: context.l.diaWithPhoto,
              onPressed: () => _addFromPhoto(),
              style: IconButton.styleFrom(
                backgroundColor: AppColors.dark ? BigTop.tint : BigTop.field,
                foregroundColor: AppColors.dark ? AppColors.ink : BigTop.ink,
                fixedSize: const Size(56, 56),
                shape: const CircleBorder(),
              ),
              icon: const Icon(Icons.photo_camera_outlined),
            ),
          ],
        ),
      ),
    ),
  );

  // La semana -----------------------------------------------------------------

  Map<String, double> _weekKcal(_DiaryData data) {
    final out = <String, double>{};
    for (final e in data.extras.week) {
      final k = _keyOf(e.logDate);
      out[k] = (out[k] ?? 0) + (e.calories ?? 0);
    }
    return out..removeWhere((_, v) => v <= 0);
  }

  Widget _weekNumber(_DiaryData data) {
    final kcal = _weekKcal(data);
    final mean = kcal.isEmpty
        ? 0.0
        : kcal.values.reduce((a, b) => a + b) / kcal.length;
    final target = data.targetCalories ?? 0;
    return BigTopNumber(
      value: mean,
      formatter: _kcal,
      label: context.l.diaKcalAverage,
      caption: target > 0
          ? _dots(context.l.diaTargetPerDay(target), target)
          : null,
    );
  }

  List<Widget> _weekSheet(_DiaryData data) {
    final monday =
        data.extras.monday ??
        DateTime(
          data.day.year,
          data.day.month,
          data.day.day - data.day.weekday + 1,
        );
    final sunday = DateTime(monday.year, monday.month, monday.day + 6);
    final now = _dateOnly(DateTime.now());
    final current = !sunday.isBefore(now);
    final days = _weekKcal(data).length;
    double mean(double? Function(FoodLogEntry) f) => days == 0
        ? 0
        : data.extras.week.fold(0.0, (a, e) => a + (f(e) ?? 0)) / days;
    final p = mean((e) => e.protein);
    final c = mean((e) => e.carbs);
    final f = mean((e) => e.fat);
    void go(int weeks) => _openDay(
      DateTime(_viewDay.year, _viewDay.month, _viewDay.day + 7 * weeks),
    );
    final short = DateFormat.MMMd(_locale);
    return [
      _sheetHead(
        title: current
            ? context.l.thisWeek
            : '${short.format(monday)} – ${short.format(sunday)}',
        onPrevious: () => go(-1),
        onNext: current ? null : () => go(1),
        action: context.l.planDay,
        onAction: () => setState(() => _week = false),
      ),
      const SizedBox(height: 16),
      _weekBars(data, monday, now),
      if (!_isToday)
        Align(
          alignment: AlignmentDirectional.centerStart,
          child: TextButton(
            onPressed: () => _openDay(now, week: false),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.ink,
              padding: EdgeInsets.zero,
            ),
            child: Text(context.l.planBackToToday),
          ),
        ),
      if (p + c + f > 0) ...[
        const SizedBox(height: 24),
        _heading(context.l.diaMacrosAverage),
        const SizedBox(height: 10),
        _macroRow(p, c, f),
      ],
      const SizedBox(height: 24),
      WeightCard(onSaved: _reload, color: BigTop.tint),
    ];
  }

  Widget _weekBars(_DiaryData data, DateTime monday, DateTime today) {
    final kcal = _weekKcal(data);
    final target = (data.targetCalories ?? 0).toDouble();
    final top = [target, ...kcal.values, 1.0].reduce((a, b) => a > b ? a : b);
    const height = 168.0;
    const photo = 36.0;
    final letter = DateFormat.EEEEE(_locale);
    final full = DateFormat.MMMMEEEEd(_locale);

    Widget bar(int i) {
      final day = DateTime(monday.year, monday.month, monday.day + i);
      final v = kcal[_keyOf(day)] ?? 0;
      final future = day.isAfter(today);
      final best =
          ([
                for (final e in data.extras.week)
                  if (_keyOf(e.logDate) == _keyOf(day) &&
                      _photo(e, data.extras) != null)
                    e,
              ]..sort((a, b) => (b.calories ?? 0).compareTo(a.calories ?? 0)))
              .firstOrNull;
      final isToday = day == today;
      return Expanded(
        child: Semantics(
          button: !future,
          label: '${full.format(day)}, ${_kcal(v)} kcal',
          excludeSemantics: true,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: future ? null : () => _openDay(day, week: false),
            child: Column(
              children: [
                SizedBox(
                  height: height + photo + 4,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      if (best != null) ...[
                        _thumb(
                          best,
                          data.extras,
                          width: photo,
                          height: photo,
                          radius: photo / 2,
                        ),
                        const SizedBox(height: 4),
                      ],
                      Container(
                        width: 30,
                        height: v <= 0
                            ? 4
                            : (height * v / top).clamp(8, height),
                        decoration: BoxDecoration(
                          color: v <= 0
                              ? AppColors.track
                              : isToday
                              ? BigTop.button
                              : AppColors.dark
                              ? const Color(0xFF8A6A2A)
                              : BigTop.field,
                          borderRadius: BorderRadius.circular(v <= 0 ? 2 : 10),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  letter.format(day).toUpperCase(),
                  style: AppFonts.sans(
                    fontSize: 15,
                    fontWeight: isToday ? FontWeight.w700 : FontWeight.w400,
                    color: future ? AppColors.inkMuted : AppColors.ink,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Stack(
      children: [
        if (target > 0)
          Positioned(
            left: 0,
            right: 0,
            top: photo + 4 + height * (1 - target / top),
            child: CustomPaint(
              size: const Size(double.infinity, 2),
              painter: _DashPainter(AppColors.inkMuted),
            ),
          ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [for (var i = 0; i < 7; i++) bar(i)],
        ),
      ],
    );
  }

  /// Detalle de algo comido: foto, macros, raciones y quitarlo.
  Future<void> _openEntry(FoodLogEntry e, _WarmExtras x) async {
    final perServing = x.servingKcal[e.recipeId];
    final kcal = e.calories ?? 0;
    // Lo que no viene de una receta cuenta como una ración tal como está.
    final start = perServing != null && kcal > 0 ? kcal / perServing : 1.0;
    var servings = start;
    final result = await showModalBottomSheet<Object>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: BigTop.page,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) {
          final k = servings / start;
          final facts = [
            '${_kcal(kcal * k)} kcal',
            if (e.protein != null)
              '${ctx.l.diaProtein} ${(e.protein! * k).round()} g',
            if (e.carbs != null)
              '${ctx.l.diaCarbs} ${(e.carbs! * k).round()} g',
            if (e.fat != null) '${ctx.l.diaFat} ${(e.fat! * k).round()} g',
          ];
          Widget step(IconData icon, String tip, double? to) => IconButton(
            tooltip: tip,
            onPressed: to == null ? null : () => setSheet(() => servings = to),
            style: IconButton.styleFrom(
              backgroundColor: BigTop.tint,
              foregroundColor: AppColors.ink,
              fixedSize: const Size(48, 48),
            ),
            icon: Icon(icon),
          );
          // De media en media, sin pasar por cantidades raras.
          final down = ((servings * 2).ceil() - 1) / 2;
          final up = ((servings * 2).floor() + 1) / 2;
          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (_photo(e, x) != null) ...[
                  _thumb(e, x, width: double.infinity, height: 180, radius: 22),
                  const SizedBox(height: 14),
                ],
                Text(
                  _name(e),
                  style: AppFonts.serif(
                    fontSize: 24,
                    height: 1.15,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 4),
                Text(facts.join(' · '), style: AppTextStyles.numeric(_muted)),
                if (e.id != null) ...[
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          ctx.l.diaServings,
                          style: AppFonts.sans(
                            fontSize: 17,
                            color: AppColors.ink,
                          ),
                        ),
                      ),
                      step(
                        Icons.remove_rounded,
                        ctx.l.diaFewer,
                        down < 0.5 ? null : down,
                      ),
                      SizedBox(
                        width: 56,
                        child: Text(
                          NumberFormat('0.##', _locale).format(servings),
                          textAlign: TextAlign.center,
                          style: AppTextStyles.numeric(
                            AppFonts.serif(fontSize: 20, color: AppColors.ink),
                          ),
                        ),
                      ),
                      step(
                        Icons.add_rounded,
                        ctx.l.diaMore,
                        up > 20 ? null : up,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    onPressed: () =>
                        Navigator.of(ctx).pop(servings == start ? null : k),
                    style: FilledButton.styleFrom(
                      backgroundColor: BigTop.button,
                      foregroundColor: BigTop.onButton,
                      minimumSize: const Size(0, 52),
                      shape: const StadiumBorder(),
                    ),
                    child: Text(ctx.l.save),
                  ),
                  const SizedBox(height: 4),
                  TextButton.icon(
                    onPressed: () => Navigator.of(ctx).pop('delete'),
                    icon: const Icon(Icons.delete_outline_rounded),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.expired,
                      minimumSize: const Size(0, 48),
                    ),
                    label: Text(ctx.l.delete),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
    if (!mounted) return;
    if (result == 'delete') await _deleteEntry(e.id!);
    if (result is double) await _scaleEntry(e, result);
  }

  Future<void> _scaleEntry(FoodLogEntry e, double k) async {
    double? by(double? v) => v == null ? null : v * k;
    try {
      await _client
          .from('food_log_entries')
          .update({
            'calories': by(e.calories),
            'protein': by(e.protein),
            'carbs': by(e.carbs),
            'fat': by(e.fat),
          })
          .eq('id', e.id!);
    } catch (err) {
      debugPrint('FoodDiary._scaleEntry error: $err');
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l.diaSaveError)));
      return;
    }
    if (mounted) _reload();
  }

  Widget _addMealPill() {
    return Material(
      color: AppColors.card,
      shape: StadiumBorder(side: BorderSide(color: AppColors.cardEdge)),
      child: InkWell(
        onTap: () => _openAddChooser(),
        customBorder: const StadiumBorder(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.add_rounded, size: 16, color: AppColors.ink),
              const SizedBox(width: 4),
              Text(
                context.l.add,
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: AppColors.ink,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _summaryCard(_DiaryData data) {
    final total = data.totalCalories;
    final target = data.targetCalories;
    final hasTarget = target != null && target > 0;
    final ratio = hasTarget ? (total / target).clamp(0.0, 1.0) : 0.0;
    final over = hasTarget && total > target;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: AppTheme.cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  context.l.diaDayCalories,
                  style: AppTextStyles.title,
                ),
              ),
              if (widget.embedded) _addMealPill(),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${total.round()} kcal',
                      style: AppTextStyles.numeric(
                        AppTextStyles.display.copyWith(fontSize: 28),
                      ),
                    ),
                    if (hasTarget)
                      Text(
                        context.l.diaOfTarget(target),
                        style: AppTextStyles.bodyMuted.copyWith(fontSize: 15),
                      ),
                  ],
                ),
              ),
              if (hasTarget)
                SizedBox(
                  width: 66,
                  height: 66,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      CircularProgressIndicator(
                        value: ratio,
                        strokeWidth: 7,
                        strokeCap: StrokeCap.round,
                        backgroundColor: AppColors.iconTile,
                        color: over ? AppColors.expired : AppColors.terracotta,
                      ),
                      Center(
                        child: Text(
                          '${(ratio * 100).round()}%',
                          style: AppTextStyles.numeric(
                            AppTextStyles.label.copyWith(
                              fontWeight: FontWeight.w700,
                              color: over ? AppColors.expired : AppColors.ink,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          if (hasTarget) ...[
            const SizedBox(height: 14),
            ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: ratio,
                minHeight: 9,
                backgroundColor: AppColors.iconTile,
                color: over ? AppColors.expired : AppColors.terracotta,
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(
              over
                  ? context.l.homeKcalOver((total - target).round())
                  : context.l.homeKcalLeft((target - total).round()),
              style: TextStyle(
                color: over ? AppColors.expired : AppColors.inkMuted,
                fontWeight: FontWeight.w600,
              ),
            ),
          ] else ...[
            const SizedBox(height: AppSpacing.sm),
            Text(context.l.diaNoTarget, style: AppTextStyles.bodyMuted),
            const SizedBox(height: AppSpacing.sm),
            Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton.icon(
                onPressed: () async {
                  await Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => const NutritionProfileScreen(),
                    ),
                  );
                  _reload();
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.ink,
                  side: BorderSide(color: AppColors.cardEdge),
                ),
                icon: const Icon(Icons.person_outline),
                label: Text(context.l.diaCompleteProfile),
              ),
            ),
          ],
          if (data.entries.isNotEmpty) ...[
            Divider(height: 24, color: AppColors.line),
            _macrosSection(data),
          ],
        ],
      ),
    );
  }

  /// Construye los grupos de entradas por tipo de comida, en el orden
  /// breakfast, lunch, dinner, snack, dessert y un grupo final 'Otras' para
  /// las entradas sin tipo.
  List<Widget> _buildGroups(List<FoodLogEntry> entries) {
    final widgets = <Widget>[];

    for (final type in _mealOrder) {
      final group = entries.where((e) => e.mealType == type).toList();
      if (group.isEmpty) continue;
      widgets.add(_groupHeader(context.l.mealType(type)));
      widgets.add(_entryGroupCard(group));
      widgets.add(const SizedBox(height: AppSpacing.md));
    }

    final others = entries.where((e) => e.mealType == null).toList();
    if (others.isNotEmpty) {
      widgets.add(_groupHeader(context.l.diaOthers));
      widgets.add(_entryGroupCard(others));
      widgets.add(const SizedBox(height: AppSpacing.md));
    }

    return widgets;
  }

  Widget _groupHeader(String label) {
    return Padding(
      padding: const EdgeInsets.only(top: AppSpacing.xs, bottom: AppSpacing.sm),
      child: Text(
        label.sentenceCase,
        style: AppTextStyles.label.copyWith(
          fontSize: 13,
          fontWeight: FontWeight.w700,
          color: AppColors.inkMuted,
        ),
      ),
    );
  }

  Widget _entryGroupCard(List<FoodLogEntry> items) {
    return Container(
      decoration: AppTheme.cardDecoration(radius: AppRadius.lg),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) Divider(height: 1, indent: 68, color: AppColors.line),
            _entryRow(items[i]),
          ],
        ],
      ),
    );
  }

  Widget _entryRow(FoodLogEntry e) {
    final macros = <String>[];
    if (e.protein != null) macros.add('P ${e.protein!.round()} g');
    if (e.carbs != null) macros.add('C ${e.carbs!.round()} g');
    if (e.fat != null) macros.add('G ${e.fat!.round()} g');

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.iconTile,
              borderRadius: BorderRadius.circular(AppRadius.md),
            ),
            child: Icon(
              e.source == 'receta'
                  ? Icons.menu_book_outlined
                  : Icons.restaurant_outlined,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  e.name.isNotEmpty ? e.name : context.l.diaMeal,
                  style: AppTextStyles.bodyStrong,
                ),
                Text(
                  '${(e.calories ?? 0).round()} kcal',
                  style: AppTextStyles.numeric(AppTextStyles.labelMuted),
                ),
                if (macros.isNotEmpty)
                  Text(
                    macros.join('  ·  '),
                    style: AppTextStyles.labelMuted.copyWith(fontSize: 13),
                  ),
              ],
            ),
          ),
          IconButton(
            tooltip: context.l.delete,
            icon: Icon(Icons.delete_outline, color: AppColors.expired),
            onPressed: e.id != null ? () => _deleteEntry(e.id!) : null,
          ),
        ],
      ),
    );
  }

  // --- Gráficas ------------------------------------------------------------

  // Iniciales del día de la semana (1=Lun..7=Dom), para el eje X.
  static const _weekdayInitials = ['L', 'M', 'X', 'J', 'V', 'S', 'D'];

  /// Tarjeta con la evolución de kcal de los últimos 7 días en barras, con una
  /// marca horizontal del objetivo diario cuando existe.
  Widget _caloriesChartCard(_DiaryData data) {
    final days = data.last7Days;
    final target = data.targetCalories;
    final hasTarget = target != null && target > 0;

    final targetColor = AppColors.sage;
    final maxDay = days.fold<double>(
      0,
      (a, d) => d.calories > a ? d.calories : a,
    );
    final targetValue = hasTarget ? target.toDouble() : 0.0;
    final maxValue = (maxDay > targetValue ? maxDay : targetValue);
    // Dejamos un poco de aire por encima para que la barra o la línea no toque
    // el borde superior; mínimo razonable para evitar un eje a 0.
    final maxY = maxValue <= 0 ? 100.0 : maxValue * 1.2;

    return Container(
      padding: const EdgeInsets.all(AppSpacing.xl),
      decoration: AppTheme.cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(context.l.diaLast7, style: AppTextStyles.title),
          if (hasTarget) ...[
            const SizedBox(height: AppSpacing.xs),
            Text(
              context.l.diaTargetPerDay(target),
              style: AppTextStyles.bodyMuted.copyWith(fontSize: 13),
            ),
          ],
          const SizedBox(height: AppSpacing.lg),
          SizedBox(
            height: 180,
            child: BarChart(
              BarChartData(
                maxY: maxY,
                minY: 0,
                alignment: BarChartAlignment.spaceAround,
                borderData: FlBorderData(show: false),
                gridData: const FlGridData(show: false),
                barTouchData: BarTouchData(
                  touchTooltipData: BarTouchTooltipData(
                    getTooltipItem: (group, groupIndex, rod, rodIndex) {
                      return BarTooltipItem(
                        '${rod.toY.round()} kcal',
                        TextStyle(
                          color: AppColors.ink,
                          fontWeight: FontWeight.w700,
                        ),
                      );
                    },
                  ),
                ),
                titlesData: FlTitlesData(
                  topTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  leftTitles: const AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      reservedSize: 24,
                      getTitlesWidget: (value, meta) {
                        final i = value.toInt();
                        if (i < 0 || i >= days.length) {
                          return const SizedBox.shrink();
                        }
                        final d = days[i].day;
                        return Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Text(
                            _weekdayInitials[d.weekday - 1],
                            style: TextStyle(
                              color: AppColors.inkMuted,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                extraLinesData: hasTarget
                    ? ExtraLinesData(
                        horizontalLines: [
                          HorizontalLine(
                            y: targetValue,
                            color: targetColor,
                            strokeWidth: 2,
                            dashArray: [6, 4],
                            label: HorizontalLineLabel(
                              show: true,
                              alignment: Alignment.topRight,
                              style: TextStyle(
                                color: targetColor,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                              labelResolver: (_) => context.l.diaTarget,
                            ),
                          ),
                        ],
                      )
                    : const ExtraLinesData(),
                barGroups: [
                  for (int i = 0; i < days.length; i++)
                    BarChartGroupData(
                      x: i,
                      barRods: [
                        BarChartRodData(
                          toY: days[i].calories,
                          color: i == days.length - 1
                              ? AppColors.terracotta
                              : AppColors.sage,
                          width: 18,
                          borderRadius: BorderRadius.circular(AppRadius.sm),
                        ),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Tarjeta con el reparto de macros (proteína/carbos/grasa) del día visible.
  /// Si no hay macros registrados, muestra un mensaje amable en vez de una
  /// tarta vacía.
  Widget _macrosSection(_DiaryData data) {
    final protein = data.dayProtein;
    final carbs = data.dayCarbs;
    final fat = data.dayFat;
    final total = protein + carbs + fat;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.l.diaTodaySplit, style: AppTextStyles.titleSmall),
        const SizedBox(height: AppSpacing.md),
        if (total <= 0)
          Text(context.l.diaNoMacros, style: AppTextStyles.bodyMuted)
        else
          Row(
            children: [
              SizedBox(
                height: 104,
                width: 104,
                child: PieChart(
                  PieChartData(
                    sectionsSpace: 3,
                    centerSpaceRadius: 24,
                    sections: [
                      PieChartSectionData(
                        value: protein,
                        color: AppColors.terracotta,
                        radius: 22,
                        showTitle: false,
                      ),
                      PieChartSectionData(
                        value: carbs,
                        color: AppColors.gold,
                        radius: 22,
                        showTitle: false,
                      ),
                      PieChartSectionData(
                        value: fat,
                        color: AppColors.sage,
                        radius: 22,
                        showTitle: false,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: AppSpacing.xl),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _macroLegend(
                      AppColors.terracotta,
                      context.l.diaProtein,
                      protein,
                      total,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    _macroLegend(
                      AppColors.gold,
                      context.l.diaCarbs,
                      carbs,
                      total,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    _macroLegend(AppColors.sage, context.l.diaFat, fat, total),
                  ],
                ),
              ),
            ],
          ),
      ],
    );
  }

  Widget _macroLegend(Color color, String label, double grams, double total) {
    final pct = total > 0 ? (grams / total * 100).round() : 0;
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(4),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(child: Text(label, style: const TextStyle(fontSize: 15))),
        Text(
          '${grams.round()} g',
          style: AppTextStyles.numeric(
            const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
          ),
        ),
        const SizedBox(width: 6),
        Text('$pct%', style: AppTextStyles.numeric(AppTextStyles.labelMuted)),
      ],
    );
  }

  /// "¿Has comido X?" por cada comida del plan pendiente de respuesta.
  Widget _askedCard() {
    return ValueListenableBuilder<List<FoodLogEntry>>(
      valueListenable: PlanDiary.asked,
      builder: (context, asked, _) {
        if (asked.isEmpty) return const SizedBox.shrink();
        final today = DateTime.now();
        return Container(
          margin: const EdgeInsets.only(top: 16),
          padding: const EdgeInsets.fromLTRB(16, 16, 8, 8),
          decoration: AppColors.warm
              ? BoxDecoration(
                  color: BigTop.tint,
                  borderRadius: BorderRadius.circular(22),
                )
              : AppTheme.cardDecoration(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.l.diaAteThePlan,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              for (final e in asked)
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        context.l.diaAskLine(
                          e.logDate.day == today.day
                              ? context.l.today
                              : context.l.yesterday,
                          context.l.mealType(e.mealType ?? ''),
                          e.name,
                          e.calories?.round() ?? 0,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () => _answer(e, ate: false),
                      child: Text(context.l.no),
                    ),
                    TextButton(
                      onPressed: () => _answer(e, ate: true),
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.ink,
                      ),
                      child: Text(
                        context.l.yes,
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        );
      },
    );
  }

  Future<void> _answer(FoodLogEntry e, {required bool ate}) async {
    try {
      await PlanDiary.answer(_client, e, ate: ate);
    } catch (err) {
      debugPrint('FoodDiary._answer error: $err');
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l.diaAnswerError)));
      return;
    }
    if (ate && mounted) _reload();
  }

  Widget _askSwitch(DashboardPrefs prefs) {
    // En su tarjeta, como el resto de bloques del diario, y no suelta
    // pegada al borde.
    return Material(
      color: AppColors.warm ? BigTop.tint : AppColors.card,
      shape: RoundedRectangleBorder(
        borderRadius: AppColors.warm
            ? BorderRadius.circular(22)
            : AppRadius.lgRadius,
        side: AppColors.warm
            ? BorderSide.none
            : BorderSide(color: AppColors.panelEdge),
      ),
      clipBehavior: Clip.antiAlias,
      child: SwitchListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
        title: Text(
          context.l.diaAskFirst,
          style: AppColors.warm
              ? AppFonts.sans(fontSize: 17, color: AppColors.ink)
              : AppTextStyles.title,
        ),
        subtitle: Text(
          prefs.askMeals ? context.l.diaAskOn : context.l.diaAskOff,
        ),
        value: prefs.askMeals,
        onChanged: (v) async {
          try {
            await _client
                .from('profiles')
                .update({
                  'dashboard_prefs': prefs.copyWith(askMeals: v).toJson(),
                })
                .eq('id', _client.auth.currentUser!.id);
          } catch (e) {
            debugPrint('FoodDiary._askSwitch error: $e');
            if (!mounted) return;
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(context.l.diaSettingError)));
            return;
          }
          if (mounted) _reload();
        },
      ),
    );
  }

  Widget _empty() {
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        children: [
          CatGlow(
            child: Image.asset(
              'assets/images/vacio_diario.png',
              width: 148,
              height: 148,
              cacheWidth: 444,
              fit: BoxFit.contain,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            context.l.diaEmpty,
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.inkMuted),
          ),
        ],
      ),
    );
  }
}

/// Datos que solo pinta el estilo de fotos grandes.
class _WarmExtras {
  const _WarmExtras({
    this.monday,
    this.week = const [],
    this.usual = const [],
    this.planned = const [],
    this.photos = const {},
    this.servingKcal = const {},
  });

  final DateTime? monday;
  final List<FoodLogEntry> week;
  final List<FoodLogEntry> usual;

  /// Comidas del plan de hoy que aún no han llegado.
  final List<FoodLogEntry> planned;

  /// Foto y calorías por ración de cada receta, por id.
  final Map<String, String> photos;
  final Map<String, double> servingKcal;
}

class _DiaryData {
  final DateTime day;
  final _WarmExtras extras;
  final DashboardPrefs prefs;
  final List<FoodLogEntry> entries;
  final double totalCalories;
  final int? targetCalories;

  /// Evolución de kcal de los últimos 7 días (siempre 7 puntos, con 0.0 en los
  /// días sin datos). El último punto es el día visible.
  final List<_DayCalories> last7Days;

  /// Suma de macros del día visible (en gramos), para el gráfico de reparto.
  final double dayProtein;
  final double dayCarbs;
  final double dayFat;

  _DiaryData({
    required this.day,
    required this.extras,
    required this.prefs,
    required this.entries,
    required this.totalCalories,
    required this.targetCalories,
    required this.last7Days,
    required this.dayProtein,
    required this.dayCarbs,
    required this.dayFat,
  });
}

/// Kcal totales de un día concreto, para la gráfica de evolución.
class _DayCalories {
  final DateTime day;
  final double calories;
  _DayCalories({required this.day, required this.calories});
}

/// Línea de puntos del objetivo sobre las barras de la semana.
class _DashPainter extends CustomPainter {
  const _DashPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 1.5;
    for (var x = 0.0; x < size.width; x += 9) {
      canvas.drawLine(Offset(x, 1), Offset(x + 4, 1), paint);
    }
  }

  @override
  bool shouldRepaint(_DashPainter old) => old.color != color;
}
