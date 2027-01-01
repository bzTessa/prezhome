import 'utils/sentence_case.dart';
import 'widgets/error_view.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'models/dashboard_prefs.dart';
import 'models/food_log_entry.dart';
import 'models/nutrition_profile.dart';
import 'models/recipe.dart';
import 'nutrition_profile_screen.dart';
import 'photo_meal_screen.dart';
import 'services/plan_diary.dart';
import 'theme/app_theme.dart';
import 'widgets/animations/animated_counter.dart';
import 'widgets/panel.dart';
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

  /// Recarga el diario (p. ej. tras apuntar comida desde el "+" global).
  void refresh() => _reload();

  void _reload() {
    final future = _load();
    setState(() {
      _future = future;
    });
  }

  void _changeDay(int delta) {
    _viewDay = DateTime(_viewDay.year, _viewDay.month, _viewDay.day + delta);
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

    return _DiaryData(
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

  /// Etiqueta legible del día: 'Hoy', 'Ayer' o 'd de MES'.
  String _dayLabel() {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final diff = _viewDay.difference(today).inDays;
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

  Future<void> _openAddChooser() async {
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
      await _addManual();
    } else if (choice == 'receta') {
      await _addFromRecipe();
    } else if (choice == 'foto') {
      await _addFromPhoto();
    }
  }

  Future<void> _addFromPhoto() async {
    final changed = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => PhotoMealScreen(logDate: _viewDay)),
    );
    if (!mounted) return;
    if (changed == true) _reload();
  }

  Future<void> _addManual() async {
    final nameController = TextEditingController();
    final kcalController = TextEditingController();
    final proteinController = TextEditingController();
    final carbsController = TextEditingController();
    final fatController = TextEditingController();
    String? mealType;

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

  Future<void> _addFromRecipe() async {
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
      mealType: recipe.mealTypes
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
                  onPressed: _openAddChooser,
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
                if (AppColors.warm) ...[
                  _warmSummary(data),
                  const SizedBox(height: AppSpacing.lg),
                  if (data.entries.isEmpty)
                    _empty()
                  else
                    Panel(
                      children: [
                        for (final e in _byMeal(data.entries)) _warmEntry(e),
                      ],
                    ),
                  if (widget.embedded) ...[
                    const SizedBox(height: AppSpacing.lg),
                    FilledButton(
                      onPressed: _openAddChooser,
                      child: Text(context.l.diaAddMeal),
                    ),
                  ],
                ] else
                  _summaryCard(data),
                _askedCard(),
                if (data.last7Days.any((d) => d.calories > 0)) ...[
                  const SizedBox(height: AppSpacing.lg),
                  _caloriesChartCard(data),
                ],
                if (!AppColors.warm) ...[
                  const SizedBox(height: AppSpacing.lg),
                  if (data.entries.isEmpty)
                    _empty()
                  else
                    ..._buildGroups(data.entries),
                ],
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

  /// Estilo cálido: las calorías en un aro grande y los macros en cifras,
  /// sin tarjeta.
  Widget _warmSummary(_DiaryData data) {
    final total = data.totalCalories;
    final target = data.targetCalories ?? 0;
    final over = target > 0 && total > target;
    final macros = data.dayProtein + data.dayCarbs + data.dayFat;
    final muted = AppFonts.sans(fontSize: 15, color: AppColors.inkMuted);
    Widget macro(String label, double g) => Expanded(
      child: Column(
        children: [
          Text(
            '${g.round()} g',
            style: AppTextStyles.numeric(
              AppTextStyles.headline.copyWith(color: AppColors.ink),
            ),
          ),
          Text(
            '$label · ${(g / macros * 100).round()} %',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.numeric(muted.copyWith(fontSize: 13)),
          ),
        ],
      ),
    );
    return Column(
      children: [
        SizedBox.square(
          dimension: 184,
          child: Stack(
            fit: StackFit.expand,
            children: [
              TweenAnimationBuilder<double>(
                tween: Tween(
                  end: target > 0 ? (total / target).clamp(0.0, 1.0) : 0,
                ),
                duration: MediaQuery.disableAnimationsOf(context)
                    ? Duration.zero
                    : const Duration(milliseconds: 600),
                curve: Curves.easeOutCubic,
                builder: (context, v, _) => CircularProgressIndicator(
                  value: v,
                  strokeWidth: 18,
                  strokeAlign: BorderSide.strokeAlignInside,
                  strokeCap: StrokeCap.round,
                  backgroundColor: AppColors.track,
                  color: over ? AppColors.expired : AppColors.gold,
                ),
              ),
              Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedCounter(
                      value: total,
                      formatter: (v) => NumberFormat.decimalPattern(
                        _locale,
                      ).format(v.round()),
                      style: AppTextStyles.numeric(
                        AppTextStyles.display.copyWith(
                          fontSize: 44,
                          height: 1.1,
                          color: over ? AppColors.expired : AppColors.ink,
                        ),
                      ),
                      duration: const Duration(milliseconds: 600),
                    ),
                    Text(
                      target > 0 ? context.l.diaOfTarget(target) : 'kcal',
                      style: AppTextStyles.numeric(muted),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        if (target > 0)
          Text(
            over
                ? context.l.homeKcalOver((total - target).round())
                : context.l.homeKcalLeft((target - total).round()),
            style: AppTextStyles.numeric(
              AppFonts.sans(
                fontSize: 17,
                color: over ? AppColors.expired : AppColors.ink,
              ),
            ),
          )
        else ...[
          Text(
            context.l.diaNoTarget,
            textAlign: TextAlign.center,
            style: muted,
          ),
          const SizedBox(height: AppSpacing.sm),
          OutlinedButton(
            onPressed: () async {
              await Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => const NutritionProfileScreen(),
                ),
              );
              _reload();
            },
            child: Text(context.l.diaCompleteProfile),
          ),
        ],
        if (data.entries.isNotEmpty) ...[
          const SizedBox(height: AppSpacing.lg),
          if (macros <= 0)
            Text(
              context.l.diaNoMacros,
              textAlign: TextAlign.center,
              style: muted,
            )
          else
            Row(
              children: [
                macro(context.l.diaProtein, data.dayProtein),
                macro(context.l.diaCarbs, data.dayCarbs),
                macro(context.l.diaFat, data.dayFat),
              ],
            ),
        ],
      ],
    );
  }

  String get _locale => Localizations.localeOf(context).toString();

  /// Lo comido en el orden del día; lo que no tiene comida, al final.
  List<FoodLogEntry> _byMeal(List<FoodLogEntry> entries) => [
    for (final t in _mealOrder) ...entries.where((e) => e.mealType == t),
    ...entries.where((e) => !_mealOrder.contains(e.mealType)),
  ];

  Widget _warmEntry(FoodLogEntry e) {
    final type = e.mealType;
    return PanelRow(
      title: e.name.isNotEmpty ? e.name : context.l.diaMeal,
      sub: type == null
          ? context.l.diaOthers
          : context.l.mealType(type).sentenceCase,
      leading: AppColors.sober
          ? Icon(recipeCategoryIcon(type ?? ''), color: AppColors.inkMuted)
          : ExcludeSemantics(
              child: CatGlow(
                child: Image.asset(
                  recipeCategoryImage(type ?? ''),
                  width: 44,
                  height: 44,
                  cacheWidth: 132,
                  fit: BoxFit.contain,
                ),
              ),
            ),
      trailing: RowValue('${(e.calories ?? 0).round()} kcal'),
      onTap: () => _openEntry(e),
    );
  }

  /// Detalle de algo comido: sus macros y quitarlo del diario.
  Future<void> _openEntry(FoodLogEntry e) async {
    final facts = [
      '${(e.calories ?? 0).round()} kcal',
      if (e.protein != null) '${context.l.diaProtein} ${e.protein!.round()} g',
      if (e.carbs != null) '${context.l.diaCarbs} ${e.carbs!.round()} g',
      if (e.fat != null) '${context.l.diaFat} ${e.fat!.round()} g',
    ];
    final remove = await showModalBottomSheet<bool>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                e.name.isNotEmpty ? e.name : ctx.l.diaMeal,
                style: AppTextStyles.sheetTitle,
              ),
              const SizedBox(height: 6),
              Text(facts.join(' · '), style: AppTextStyles.bodyMuted),
              if (e.id != null) ...[
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: () => Navigator.of(ctx).pop(true),
                  icon: const Icon(Icons.delete_outline_rounded),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: AppColors.expired,
                  ),
                  label: Text(ctx.l.delete),
                ),
              ],
            ],
          ),
        ),
      ),
    );
    if (remove == true && mounted) await _deleteEntry(e.id!);
  }

  Widget _addMealPill() {
    return Material(
      color: AppColors.card,
      shape: StadiumBorder(side: BorderSide(color: AppColors.cardEdge)),
      child: InkWell(
        onTap: _openAddChooser,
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

    final targetColor = AppColors.warm ? AppColors.inkMuted : AppColors.sage;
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
                              : AppColors.warm
                              ? AppColors.gold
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
          decoration: AppTheme.cardDecoration(),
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
      color: AppColors.card,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadius.lgRadius,
        side: BorderSide(color: AppColors.panelEdge),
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

class _DiaryData {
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
