import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'models/dashboard_prefs.dart';
import 'models/nutrition_profile.dart';
import 'models/recipe.dart';
import 'theme/app_theme.dart';
import 'widgets/animations/press_scale.dart';
import 'widgets/miau_character.dart';
import 'utils/friendly_error.dart';
import 'l10n/l10n.dart';
import 'theme/soft_input_border.dart';

/// Cuestionario guiado paso a paso para crear el perfil nutricional la primera
/// vez. Recoge sexo, fecha de nacimiento, altura, peso, nivel de actividad y
/// objetivo en pantallas separadas y termina mostrando el objetivo de calorias
/// y macros calculados, guardando el perfil en Supabase.
///
/// El formulario clasico (NutritionProfileScreen) se conserva intacto para
/// editar ajustes mas adelante; este wizard es para la primera configuracion
/// y el onboarding.
///
/// API: si se pasa [onFinished], se invoca tras guardar con exito (la pantalla
/// que lo lanza decide a donde navegar). Si no se pasa, por defecto hace
/// Navigator.pop(context, true) para indicar que se completo el cuestionario.
class ProfileWizardScreen extends StatefulWidget {
  /// Callback opcional que se llama tras guardar el perfil con exito. Pensado
  /// para que el flujo de onboarding (FEAT-002) decida la navegacion siguiente
  /// (p. ej. ir a MainShell). Si es null, el wizard hace Navigator.pop(true).
  final VoidCallback? onFinished;

  const ProfileWizardScreen({super.key, this.onFinished});

  @override
  State<ProfileWizardScreen> createState() => _ProfileWizardScreenState();
}

class _ProfileWizardScreenState extends State<ProfileWizardScreen> {
  final SupabaseClient _client = Supabase.instance.client;
  final PageController _controller = PageController();

  final TextEditingController _heightController = TextEditingController();
  final TextEditingController _weightController = TextEditingController();
  final TextEditingController _dislikedController = TextEditingController();

  // Numero total de pasos:
  // 0 bienvenida (¿calorías?), 1 sexo, 2 fecha, 3 altura, 4 peso,
  // 5 actividad, 6 objetivo, 7 dieta, 8 alergias, 9 ingredientes a evitar,
  // 10 tiempo de cocina, 11 cocinas, 12 aparatos, 13 estilo de cocina,
  // 14 modulos, 15 resultado. Sin calorías se salta del 0 al 7.
  static const int _totalPages = 16;
  static const int _resultPage = 15;
  static const int _dietPage = 7;

  int _page = 0;

  String? _sex;
  DateTime? _birthDate;
  String _activity = 'moderate';
  String _goal = 'maintain';

  // Preferencias alimentarias (opcionales).
  String? _diet;
  final Set<String> _allergies = {};
  String? _cookTimePref;

  // Preferencias del dashboard: fuente de verdad para no pisar las tarjetas,
  // ocultas y accesos rápidos que la usuaria configuró en Inicio. Se carga en
  // _loadExisting y se fusiona (copyWith) al guardar.
  DashboardPrefs _dashboardPrefs = DashboardPrefs.defaults();

  // Estado de trabajo de los dos pasos nuevos (módulos activados y estilo de
  // cocina), precargado desde _dashboardPrefs.
  final Set<HomeModule> _enabledModules = {
    ...DashboardPrefs.defaults().enabledModules,
  };
  CookingStyle _cookingStyle = CookingStyle.defaultStyle;

  bool _trackCalories = true;
  final Set<String> _cuisines = {};
  final Set<String> _appliances = {..._optionalAppliances.keys};

  /// Aparatos por los que se pregunta (lo básico se da por hecho).
  static Map<String, String> get _optionalAppliances => {
    for (final e in Recipe.applianceLabels.entries)
      if (!DashboardPrefs.basicAppliances.contains(e.key)) e.key: e.value,
  };

  bool _saving = false;

  /// Alergias e intolerancias mas comunes que se ofrecen en el paso de
  /// alergias. En espanol y con tono cercano.
  static const List<String> _commonAllergies = [
    'frutos secos',
    'lactosa',
    'gluten',
    'huevo',
    'marisco',
    'soja',
    'pescado',
  ];

  @override
  void initState() {
    super.initState();
    _loadExisting();
  }

  /// Carga el perfil actual de Supabase para precargar los campos que el
  /// usuario ya tenga configurados (mejor UX) y, sobre todo, para no perder el
  /// resto de datos del perfil: al guardar solo enviamos los campos del wizard.
  Future<void> _loadExisting() async {
    final user = _client.auth.currentUser;
    if (user == null) return;
    try {
      final data = await _client
          .from('profiles')
          .select(
            'sex, birth_date, height_cm, weight_kg, activity_level, goal, '
            'diet, allergies, disliked, cook_time_pref, dashboard_prefs',
          )
          .eq('id', user.id)
          .maybeSingle();
      if (data == null || !mounted) return;
      final p = NutritionProfile.fromMap({'id': user.id, ...data});
      // Preferencias del dashboard: igual que HomeTab._loadPrefs, tolerante.
      final rawPrefs = data['dashboard_prefs'];
      final prefs = rawPrefs is Map
          ? DashboardPrefs.fromJson(Map<String, dynamic>.from(rawPrefs))
          : DashboardPrefs.defaults();
      setState(() {
        _sex = p.sex;
        _birthDate = p.birthDate;
        if (p.heightCm != null) {
          _heightController.text = p.heightCm!.toStringAsFixed(0);
        }
        if (p.weightKg != null) {
          _weightController.text = p.weightKg!.toStringAsFixed(1);
        }
        _activity = p.activityLevel;
        _goal = p.goal;
        _diet = p.diet;
        _allergies
          ..clear()
          ..addAll(p.allergies);
        _dislikedController.text = p.disliked.join(', ');
        _cookTimePref = p.cookTimePref;
        _dashboardPrefs = prefs;
        _enabledModules
          ..clear()
          ..addAll(prefs.enabledModules);
        _cookingStyle = prefs.cookingStyle;
        _trackCalories = prefs.trackCalories;
        _cuisines
          ..clear()
          ..addAll(prefs.cuisines);
        if (prefs.appliances != null) {
          _appliances
            ..clear()
            ..addAll(prefs.appliances!);
        }
      });
    } catch (_) {
      // Si falla la precarga, el wizard sigue funcionando con los valores por
      // defecto; el guardado parcial no pisa el resto del perfil igualmente.
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _heightController.dispose();
    _weightController.dispose();
    _dislikedController.dispose();
    super.dispose();
  }

  /// Perfil reconstruido desde los campos del wizard, para calcular y guardar.
  NutritionProfile _buildProfile() {
    final user = _client.auth.currentUser;
    return NutritionProfile(
      id: user?.id ?? '',
      sex: _sex,
      birthDate: _birthDate,
      heightCm: double.tryParse(
        _heightController.text.trim().replaceAll(',', '.'),
      ),
      weightKg: double.tryParse(
        _weightController.text.trim().replaceAll(',', '.'),
      ),
      activityLevel: _activity,
      goal: _goal,
    );
  }

  double? get _height =>
      double.tryParse(_heightController.text.trim().replaceAll(',', '.'));

  double? get _weight =>
      double.tryParse(_weightController.text.trim().replaceAll(',', '.'));

  /// Edad calculada a partir de la fecha de nacimiento elegida.
  int? get _age {
    if (_birthDate == null) return null;
    final now = DateTime.now();
    var years = now.year - _birthDate!.year;
    if (now.month < _birthDate!.month ||
        (now.month == _birthDate!.month && now.day < _birthDate!.day)) {
      years--;
    }
    return years;
  }

  /// ¿El paso actual tiene el dato obligatorio relleno?
  bool get _currentStepValid {
    switch (_page) {
      case 1:
        return _sex != null;
      case 2:
        return _birthDate != null;
      case 3:
        return _height != null && _height! > 0;
      case 4:
        return _weight != null && _weight! > 0;
      default:
        // Bienvenida, actividad, objetivo y resultado siempre validos.
        return true;
    }
  }

  String get _missingDataMessage {
    switch (_page) {
      case 1:
        return context.l.pwPickOption;
      case 2:
        return context.l.pwPickBirth;
      case 3:
        return context.l.pwBadHeight;
      case 4:
        return context.l.pwBadWeight;
      default:
        return context.l.pwCompleteStep;
    }
  }

  Future<void> _pickBirthDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _birthDate ?? DateTime(now.year - 30),
      firstDate: DateTime(now.year - 100),
      lastDate: now,
      helpText: context.l.nutBirthDate,
    );
    if (picked != null) {
      setState(() {
        _birthDate = picked;
      });
    }
  }

  void _goBack() {
    if (_page == 0) return;
    _goTo(_page == _dietPage && !_trackCalories ? 0 : _page - 1);
  }

  void _goTo(int page) => _controller.animateToPage(
    page,
    duration: const Duration(milliseconds: 300),
    curve: Curves.easeOut,
  );

  void _goNext() {
    if (!_currentStepValid) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(_missingDataMessage)));
      return;
    }
    if (_page >= _resultPage) return;
    _goTo(_page == 0 && !_trackCalories ? _dietPage : _page + 1);
  }

  /// Convierte el texto libre de ingredientes a evitar (separado por comas) en
  /// una lista limpia, descartando espacios y entradas vacias.
  List<String> _parseDisliked() {
    return _dislikedController.text
        .split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
  }

  Future<void> _save() async {
    setState(() {
      _saving = true;
    });
    try {
      final user = _client.auth.currentUser;
      if (user == null) throw 'No autenticado';
      // Fusionar módulos y estilo de cocina sobre las preferencias cargadas,
      // SIN pisar las tarjetas/ocultas/accesos que la usuaria configuró en
      // Inicio (cards/hidden/quick siguen igual gracias a copyWith).
      final mergedPrefs = _dashboardPrefs.copyWith(
        enabledModules: {..._enabledModules},
        cookingStyle: _cookingStyle,
        cuisines: {..._cuisines},
        appliances: {..._appliances},
        trackCalories: _trackCalories,
        // Sin calorías, fuera su tarjeta de Inicio.
        hidden: _trackCalories
            ? (_dashboardPrefs.hidden.toSet()..remove(DashboardCard.calories))
            : {..._dashboardPrefs.hidden, DashboardCard.calories},
      );
      // Update PARCIAL: solo los campos que recoge el wizard. Asi no
      // sobreescribimos otros datos del perfil (nombre, reparto de comidas,
      // etc.) que el usuario pudiera tener ya configurados.
      await _client
          .from('profiles')
          .update({
            // Sin calorías no se ha preguntado por el cuerpo: no se toca.
            if (_trackCalories) ...{
              'sex': _sex,
              'birth_date': _birthDate?.toIso8601String().split('T').first,
              'height_cm': _height,
              'weight_kg': _weight,
              'activity_level': _activity,
              'goal': _goal,
            },
            'diet': _diet,
            'allergies': _allergies.toList(),
            'disliked': _parseDisliked(),
            'cook_time_pref': _cookTimePref,
            'dashboard_prefs': mergedPrefs.toJson(),
          })
          .eq('id', user.id);
      if (!mounted) return;
      if (widget.onFinished != null) {
        widget.onFinished!();
      } else {
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(friendlyError(e, context.l.nutSaveError)),
            backgroundColor: AppColors.expired,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _saving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final isResult = _page == _resultPage;
    final isLastDataStep = _page == _resultPage - 1;

    final String primaryLabel = isResult
        ? context.l.pwStart
        : (isLastDataStep
              ? (_trackCalories ? context.l.pwSeeGoal : context.l.pwFinish)
              : context.l.next);

    return Scaffold(
      backgroundColor: AppColors.cream,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: Column(
              children: [
                // Barra de progreso superior.
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 16, 24, 8),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: (_page + 1) / _totalPages,
                      minHeight: 8,
                      backgroundColor: AppColors.iconTile,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        AppColors.terracotta,
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: PageView(
                    controller: _controller,
                    physics: const NeverScrollableScrollPhysics(),
                    onPageChanged: (i) => setState(() {
                      _page = i;
                    }),
                    children: [
                      _buildWelcomeStep(),
                      _buildSexStep(),
                      _buildBirthDateStep(),
                      _buildHeightStep(),
                      _buildWeightStep(),
                      _buildActivityStep(),
                      _buildGoalStep(),
                      _buildDietStep(),
                      _buildAllergiesStep(),
                      _buildDislikedStep(),
                      _buildCookTimeStep(),
                      _buildCuisinesStep(),
                      _buildAppliancesStep(),
                      _buildCookingStyleStep(),
                      _buildModulesStep(),
                      _buildResultStep(),
                    ],
                  ),
                ),
                // Botones inferiores: Atras (desde el paso 2) + principal.
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
                  child: Row(
                    children: [
                      if (_page >= 1 && !isResult) ...[
                        Expanded(
                          child: OutlinedButton(
                            onPressed: _saving ? null : _goBack,
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.ink,
                              minimumSize: const Size.fromHeight(52),
                              side: BorderSide(color: AppColors.cardEdge),
                              shape: const StadiumBorder(),
                            ),
                            child: Text(context.l.back),
                          ),
                        ),
                        const SizedBox(width: 12),
                      ],
                      Expanded(
                        flex: 2,
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.terracotta,
                            foregroundColor: AppColors.onTerracotta,
                            minimumSize: const Size.fromHeight(52),
                            shape: const StadiumBorder(),
                          ),
                          onPressed: _saving
                              ? null
                              : (isResult ? _save : _goNext),
                          child: _saving
                              ? SizedBox(
                                  height: 24,
                                  width: 24,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2.5,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                      AppColors.onTerracotta,
                                    ),
                                  ),
                                )
                              : Text(primaryLabel),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- Pasos del wizard ---

  Widget _stepScroll({required List<Widget> children}) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: children,
      ),
    );
  }

  Widget _stepHeader(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 24,
            letterSpacing: -0.4,
            fontWeight: FontWeight.bold,
            color: AppColors.ink,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          style: TextStyle(
            fontSize: 15,
            height: 1.4,
            color: AppColors.inkMuted,
          ),
        ),
        const SizedBox(height: 24),
      ],
    );
  }

  Widget _buildWelcomeStep() {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          children: [
            const MiauCharacter(mood: MiauMood.greeting, size: 150),
            const SizedBox(height: 32),
            Text(
              context.l.pwIntroTitle,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 26,
                letterSpacing: -0.4,
                fontWeight: FontWeight.bold,
                color: AppColors.ink,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              context.l.pwIntroSub,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
                color: AppColors.inkMuted,
              ),
            ),
            const SizedBox(height: 28),
            _OptionCard(
              title: context.l.pwTrackKcal,
              subtitle: context.l.pwTrackKcalSub,
              icon: Icons.local_fire_department_outlined,
              selected: _trackCalories,
              onTap: () => setState(() => _trackCalories = true),
            ),
            const SizedBox(height: 12),
            _OptionCard(
              title: context.l.pwOnlyHome,
              subtitle: context.l.pwOnlyHomeSub,
              icon: Icons.home_outlined,
              selected: !_trackCalories,
              onTap: () => setState(() => _trackCalories = false),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSexStep() {
    return _stepScroll(
      children: [
        _stepHeader(context.l.pwSex, context.l.pwSexSub),
        _OptionCard(
          title: context.l.nutFemale,
          icon: Icons.female,
          selected: _sex == 'female',
          onTap: () => setState(() {
            _sex = 'female';
          }),
        ),
        const SizedBox(height: 12),
        _OptionCard(
          title: context.l.nutMale,
          icon: Icons.male,
          selected: _sex == 'male',
          onTap: () => setState(() {
            _sex = 'male';
          }),
        ),
      ],
    );
  }

  Widget _buildBirthDateStep() {
    final hasDate = _birthDate != null;
    final dateText = hasDate
        ? DateFormat.yMd().format(_birthDate!)
        : context.l.pwPickDate;
    return _stepScroll(
      children: [
        _stepHeader(context.l.pwBirthTitle, context.l.pwBirthSub),
        InkWell(
          onTap: _pickBirthDate,
          borderRadius: BorderRadius.circular(24),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
            decoration: AppTheme.cardDecoration(radius: 20),
            child: Row(
              children: [
                Icon(Icons.cake_outlined, color: AppColors.woodDark),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    dateText,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: hasDate ? FontWeight.bold : FontWeight.normal,
                      color: hasDate ? AppColors.ink : AppColors.inkMuted,
                    ),
                  ),
                ),
                Icon(Icons.edit_calendar_outlined, color: AppColors.wood),
              ],
            ),
          ),
        ),
        if (_age != null) ...[
          const SizedBox(height: 16),
          Center(
            child: Text(
              context.l.pwAgeYears(_age!),
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.woodDark,
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildHeightStep() {
    return _stepScroll(
      children: [
        _stepHeader(context.l.pwHeightTitle, context.l.pwHeightSub),
        TextField(
          controller: _heightController,
          keyboardType: TextInputType.number,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 28,
            letterSpacing: -0.6,
            fontWeight: FontWeight.bold,
            color: AppColors.ink,
          ),
          decoration: _numberDecoration('cm'),
          onChanged: (_) => setState(() {}),
        ),
      ],
    );
  }

  Widget _buildWeightStep() {
    return _stepScroll(
      children: [
        _stepHeader(context.l.pwWeightTitle, context.l.pwWeightSub),
        TextField(
          controller: _weightController,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 28,
            letterSpacing: -0.6,
            fontWeight: FontWeight.bold,
            color: AppColors.ink,
          ),
          decoration: _numberDecoration('kg'),
          onChanged: (_) => setState(() {}),
        ),
      ],
    );
  }

  Widget _buildActivityStep() {
    return _stepScroll(
      children: [
        _stepHeader(context.l.pwActivityTitle, context.l.pwActivitySub),
        ...NutritionProfile.activityLabels.entries.map(
          (e) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _OptionCard(
              title: context.l.nutActivity(e.key),
              selected: _activity == e.key,
              onTap: () => setState(() {
                _activity = e.key;
              }),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGoalStep() {
    return _stepScroll(
      children: [
        _stepHeader(context.l.pwGoalTitle, context.l.pwGoalSub),
        ...NutritionProfile.goalLabels.entries.map(
          (e) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _OptionCard(
              title: context.l.nutGoal(e.key),
              subtitle: context.l.pwGoalDesc(e.key),
              selected: _goal == e.key,
              onTap: () => setState(() {
                _goal = e.key;
              }),
            ),
          ),
        ),
      ],
    );
  }

  /// Iconos para cada tipo de dieta (todos existen en Flutter 3.47.6).
  static const Map<String, IconData> _dietIcons = {
    'omnivora': Icons.restaurant_menu,
    'vegetariana': Icons.eco,
    'vegana': Icons.spa,
    'pescetariana': Icons.set_meal,
    'baja_carbo': Icons.local_fire_department,
    'sin_gluten': Icons.grass,
  };

  Widget _buildDietStep() {
    return _stepScroll(
      children: [
        _stepHeader(context.l.pwDietTitle, context.l.pwDietSub),
        ...NutritionProfile.dietLabels.entries.map(
          (e) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _OptionCard(
              title: context.l.pwDiet(e.key),
              icon: _dietIcons[e.key],
              selected: _diet == e.key,
              onTap: () => setState(() {
                _diet = e.key;
              }),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAllergiesStep() {
    return _stepScroll(
      children: [
        _stepHeader(context.l.pwAllergiesTitle, context.l.pwOptional),
        _chips({
          for (final a in _commonAllergies)
            a: context.l.pwAllergy(a.replaceAll(' ', '')),
        }, _allergies),
      ],
    );
  }

  /// Chips de selección múltiple: [options] es clave → texto.
  Widget _chips(Map<String, String> options, Set<String> selected) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final MapEntry(:key, :value) in options.entries)
          FilterChip(
            label: Text(value),
            selected: selected.contains(key),
            onSelected: (on) =>
                setState(() => on ? selected.add(key) : selected.remove(key)),
          ),
      ],
    );
  }

  Widget _buildCuisinesStep() {
    return _stepScroll(
      children: [
        _stepHeader(context.l.pwCuisinesTitle, context.l.pwCuisinesSub),
        _chips({
          for (final k in DashboardPrefs.cuisineLabels.keys)
            k: context.l.pwCuisine(k),
        }, _cuisines),
      ],
    );
  }

  Widget _buildAppliancesStep() {
    return _stepScroll(
      children: [
        _stepHeader(context.l.pwAppliancesTitle, context.l.pwAppliancesSub),
        _chips({
          for (final k in _optionalAppliances.keys) k: context.l.appliance(k),
        }, _appliances),
      ],
    );
  }

  Widget _buildDislikedStep() {
    return _stepScroll(
      children: [
        _stepHeader(context.l.pwDislikedTitle, context.l.pwDislikedSub),
        TextField(
          controller: _dislikedController,
          textCapitalization: TextCapitalization.sentences,
          minLines: 2,
          maxLines: 4,
          style: TextStyle(fontSize: 16, color: AppColors.ink),
          decoration: _textDecoration(context.l.pwDislikedHint),
        ),
      ],
    );
  }

  Widget _buildCookTimeStep() {
    return _stepScroll(
      children: [
        _stepHeader(context.l.pwCookTimeTitle, context.l.pwCookTimeSub),
        ...NutritionProfile.cookTimeLabels.entries.map(
          (e) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _OptionCard(
              title: context.l.pwCookTime(e.key),
              subtitle: context.l.pwCookTimeDesc(e.key),
              selected: _cookTimePref == e.key,
              onTap: () => setState(() {
                _cookTimePref = e.key;
              }),
            ),
          ),
        ),
      ],
    );
  }

  /// Paso de estilo/ritmo de cocina: selector VISUAL con tarjetas
  /// seleccionables (icono + título + subtítulo), nunca un desplegable.
  Widget _buildCookingStyleStep() {
    return _stepScroll(
      children: [
        _stepHeader(context.l.pwCookStyleTitle, context.l.pwChangeAnytime),
        ...CookingStyle.values.map(
          (style) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: PressScale(
              onTap: () => setState(() {
                _cookingStyle = style;
              }),
              child: _SelectCard(
                title: context.l.cookStyle(style.id),
                subtitle: context.l.cookStyleSub(style.id),
                icon: style.icon,
                selected: _cookingStyle == style,
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// Paso de módulos del hogar: controles on/off para activar o desactivar
  /// Modo Puntos, Tareas y Batch Cooking.
  Widget _buildModulesStep() {
    return _stepScroll(
      children: [
        _stepHeader(context.l.pwModulesTitle, context.l.pwModulesSub),
        ...HomeModule.values.map(
          (module) => Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _ModuleToggleCard(
              title: context.l.homeModule(module.name),
              subtitle: context.l.homeModuleDesc(module.name),
              icon: module.icon,
              value: _enabledModules.contains(module),
              onChanged: (on) => setState(() {
                if (on) {
                  _enabledModules.add(module);
                } else {
                  _enabledModules.remove(module);
                }
              }),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildResultStep() {
    if (!_trackCalories) {
      return Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const MiauCharacter(mood: MiauMood.celebrating, size: 150),
            const SizedBox(height: 24),
            Text(
              context.l.pwAllSet,
              style: TextStyle(
                fontSize: 24,
                letterSpacing: -0.4,
                fontWeight: FontWeight.bold,
                color: AppColors.ink,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              context.l.pwAllSetSub,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                height: 1.5,
                color: AppColors.inkMuted,
              ),
            ),
          ],
        ),
      );
    }
    final profile = _buildProfile();
    final kcal = profile.targetCalories;
    final macros = profile.targetMacros;

    return _stepScroll(
      children: [
        const Center(
          child: MiauCharacter(mood: MiauMood.celebrating, size: 150),
        ),
        const SizedBox(height: 20),
        Center(
          child: Text(
            context.l.pwDailyGoal,
            style: TextStyle(
              fontSize: 24,
              letterSpacing: -0.4,
              fontWeight: FontWeight.bold,
              color: AppColors.ink,
            ),
          ),
        ),
        const SizedBox(height: 20),
        Container(
          padding: const EdgeInsets.all(24),
          decoration: AppTheme.cardDecoration(),
          child: Column(
            children: [
              Text(
                kcal != null ? '$kcal' : '--',
                style: TextStyle(
                  fontSize: 56,
                  letterSpacing: -0.6,
                  fontWeight: FontWeight.bold,
                  color: AppColors.woodDark,
                ),
              ),
              Text(
                context.l.pwKcalDay,
                style: TextStyle(fontSize: 16, color: AppColors.woodDark),
              ),
              if (macros != null) ...[
                const SizedBox(height: 20),
                const Divider(),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _MacroStat(
                      label: context.l.diaProtein,
                      value: '${macros.protein} g',
                    ),
                    _MacroStat(
                      label: context.l.diaCarbs,
                      value: '${macros.carbs} g',
                    ),
                    _MacroStat(
                      label: context.l.diaFat,
                      value: '${macros.fat} g',
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          context.l.pwEstimate,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            color: AppColors.inkMuted,
            height: 1.4,
          ),
        ),
      ],
    );
  }

  /// Decoracion simple de texto (sin sufijo) para campos libres como los
  /// ingredientes a evitar, coherente con la estetica Cozy.
  InputDecoration _textDecoration(String hint) => InputDecoration(
    filled: true,
    fillColor: AppColors.card,
    hintText: hint,
    hintStyle: TextStyle(fontSize: 15, color: AppColors.inkMuted),
    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
    border: SoftInputBorder(
      borderRadius: BorderRadius.circular(24),
      borderSide: BorderSide.none,
    ),
  );

  InputDecoration _numberDecoration(String suffix) => InputDecoration(
    filled: true,
    fillColor: AppColors.card,
    suffixText: suffix,
    suffixStyle: TextStyle(
      fontSize: 18,
      fontWeight: FontWeight.bold,
      color: AppColors.woodDark,
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
    border: SoftInputBorder(
      borderRadius: BorderRadius.circular(24),
      borderSide: BorderSide.none,
    ),
  );
}

/// Tarjeta seleccionable Cozy para las opciones del wizard (sexo, actividad,
/// objetivo).
class _OptionCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final IconData? icon;
  final bool selected;
  final VoidCallback onTap;

  const _OptionCard({
    required this.title,
    required this.selected,
    required this.onTap,
    this.subtitle,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: selected
            ? BoxDecoration(
                color: AppColors.terracottaBg,
                borderRadius: AppRadius.mdRadius,
                border: Border.all(color: AppColors.terracotta, width: 1.8),
              )
            : AppTheme.cardDecoration(radius: AppRadius.md),
        child: Row(
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                color: selected ? AppColors.terracotta : AppColors.inkMuted,
              ),
              const SizedBox(width: 14),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.ink,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      subtitle!,
                      style: TextStyle(
                        fontSize: 13,
                        color: selected ? AppColors.ink : AppColors.inkMuted,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            if (selected) Icon(Icons.check_circle, color: AppColors.terracotta),
          ],
        ),
      ),
    );
  }
}

/// Tarjeta seleccionable visual para los pasos nuevos (estilo de cocina).
/// Sigue el patrón de [_OptionCard] pero con radio 16 (AppRadius.md) según el
/// sistema de diseño para piezas nuevas. El tap lo gestiona el envoltorio.
class _SelectCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool selected;

  const _SelectCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: selected
          ? BoxDecoration(
              color: AppColors.terracottaBg,
              borderRadius: AppRadius.mdRadius,
              border: Border.all(color: AppColors.terracotta, width: 1.8),
            )
          : AppTheme.cardDecoration(radius: AppRadius.md),
      child: Row(
        children: [
          Icon(
            icon,
            color: selected ? AppColors.terracotta : AppColors.inkMuted,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.ink,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 13,
                    color: selected ? AppColors.ink : AppColors.inkMuted,
                  ),
                ),
              ],
            ),
          ),
          if (selected) Icon(Icons.check_circle, color: AppColors.terracotta),
        ],
      ),
    );
  }
}

/// Tarjeta con un interruptor on/off para activar o desactivar un módulo del
/// hogar. Radio 16 (AppRadius.md) y tokens de color del sistema de diseño.
class _ModuleToggleCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _ModuleToggleCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: AppRadius.mdRadius,
        border: Border.all(
          color: value ? AppColors.terracotta : AppColors.cardEdge,
          width: value ? 1.8 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.softShadow,
            blurRadius: 8,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: SwitchListTile(
        value: value,
        onChanged: onChanged,
        activeThumbColor: AppColors.card,
        activeTrackColor: AppColors.terracotta,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        shape: const RoundedRectangleBorder(borderRadius: AppRadius.mdRadius),
        secondary: Icon(
          icon,
          color: value ? AppColors.terracotta : AppColors.inkMuted,
        ),
        title: Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.ink,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(fontSize: 13, color: AppColors.inkMuted),
        ),
      ),
    );
  }
}

/// Columna con un valor de macro y su etiqueta, para la tarjeta de resultado.
class _MacroStat extends StatelessWidget {
  final String label;
  final String value;

  const _MacroStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.ink,
          ),
        ),
        const SizedBox(height: 2),
        Text(label, style: TextStyle(fontSize: 13, color: AppColors.inkMuted)),
      ],
    );
  }
}
