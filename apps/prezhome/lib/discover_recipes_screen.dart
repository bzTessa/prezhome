import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'l10n/l10n.dart';
import 'models/dashboard_prefs.dart';
import 'models/inventory_item.dart';
import 'models/nutrition_profile.dart';
import 'models/recipe.dart';
import 'models/shopping_list_item.dart';
import 'models/supermarket.dart';
import 'services/home_country.dart';
import 'utils/money.dart';
import 'services/recipe_photo_service.dart';
import 'services/food_facts_service.dart';
import 'services/price_memory.dart';
import 'services/recipe_refiner.dart';
import 'theme/app_motion.dart';
import 'theme/app_theme.dart';
import 'utils/approx_price.dart';
import 'utils/pantry_ideas.dart';
import 'utils/shopping_categories.dart';
import 'utils/friendly_error.dart';
import 'widgets/supermarket_badge.dart';
import 'theme/soft_input_border.dart';

/// "Ideas personalizadas" (estilo mise): eliges parámetros y la IA propone
/// recetas. Puedes guardar las que te gusten en tus recetas.
///
/// Con [pantryMode] ("¿Qué cocino con esto?") las ideas se construyen sobre lo
/// que ya hay en la despensa, empezando por lo que caduca antes, y cada idea
/// dice qué falta (con un botón para añadirlo a la compra).
class DiscoverRecipesScreen extends StatefulWidget {
  const DiscoverRecipesScreen({super.key, this.pantryMode = false});

  final bool pantryMode;

  /// Regla pura de precedencia de dieta: si el perfil tiene una dieta marcada y
  /// mapeable a etiqueta en español, esa etiqueta manda sobre el dropdown
  /// local; en caso contrario se usa la dieta local. Extraída como estática
  /// pura para poder testearla sin Supabase ni widgets.
  ///
  /// Coherencia con [profileDietOverrides]: 'omnivora' ("De todo") NO es una
  /// restricción real, así que se trata como "sin override" en AMBAS funciones.
  /// En ese caso resolveDiet usa la dieta local del dropdown (que vuelve a ser
  /// editable) para que el control tenga efecto real y no sea un fantasma.
  static String resolveDiet(String? profileDiet, String localDiet) {
    if (!profileDietOverrides(profileDiet)) return localDiet;
    return NutritionProfile.dietLabels[profileDiet] ?? localDiet;
  }

  /// ¿La dieta del perfil tiene prioridad sobre el dropdown local? True cuando
  /// hay una dieta de perfil mapeable y que suponga una restricción real. Se
  /// usa para avisar en la UI de que el dropdown de dieta queda sin efecto en
  /// ese caso. 'omnivora' ("De todo") devuelve false porque no restringe nada:
  /// así el dropdown sigue editable y se oculta el aviso. Debe permanecer
  /// alineada con [resolveDiet] (ver su documentación).
  static bool profileDietOverrides(String? profileDiet) =>
      profileDiet != null &&
      profileDiet != 'omnivora' &&
      NutritionProfile.dietLabels[profileDiet] != null;

  /// Preferencia de tiempo de cocina legible (español) a partir de la clave del
  /// perfil (rapido/normal/elaborado). null si no hay preferencia o no mapea.
  static String? cookTimeLabel(String? profileCookTime) =>
      profileCookTime != null
      ? NutritionProfile.cookTimeLabels[profileCookTime]
      : null;

  @override
  State<DiscoverRecipesScreen> createState() => _DiscoverRecipesScreenState();
}

class _DiscoverRecipesScreenState extends State<DiscoverRecipesScreen> {
  final SupabaseClient _client = Supabase.instance.client;

  // Coste máximo orientativo por ración (EUR). Opcional.
  final _maxCostController = TextEditingController();

  // Modo "con lo que tengo" y los alimentos de la despensa que se usan.
  late bool _pantryMode = widget.pantryMode;
  List<String> _pantry = [];
  bool _pantryLoaded = false;

  // Hogar y precios aprendidos de los tickets (para el coste por ración).
  String? _homeId;
  Map<String, ProductPrice> _prices = {};
  final Set<int> _addingMissing = {};
  final Set<int> _addedMissing = {};
  String _goal = 'mantener';
  String _diet = 'sin restricción';
  final Set<String> _appliances = {};

  // Supermercados elegidos para esta generación. Empieza vacío: las recetas
  // sirven para cualquier súper salvo que aquí se elija uno a propósito.
  final Set<String> _supermarkets = {};
  // Los del hogar, tal como se cargaron: van primero en el selector. No se usa
  // la selección viva para no reordenar las tarjetas al tocarlas.
  List<String> _homeSupermarkets = [];
  final _superSearch = TextEditingController();

  // Preferencias de comida del perfil del usuario (FEAT-001/002). Se usan para
  // personalizar la generación: la dieta se envía como etiqueta legible y las
  // alergias/ingredientes no deseados se mandan a la IA para que los evite.
  String? _profileDiet;
  List<String> _profileAllergies = [];
  List<String> _profileDisliked = [];
  String? _profileCookTime;
  List<String> _profileCuisines = [];

  bool _loading = false;
  bool _savedAny = false;
  List<Map<String, dynamic>> _ideas = [];
  final Set<int> _saving = {};
  final Set<int> _savedIdx = {};

  static const _goals = [
    'mantener',
    'perder grasa',
    'ganar músculo',
    'alta proteína',
  ];
  static const _diets = [
    'sin restricción',
    'vegetariana',
    'vegana',
    'rápida',
    'baja en carbohidratos',
  ];
  // Los objetivos y dietas viajan en español a la IA; solo se traduce la
  // etiqueta, por clave de ARB.
  static const _goalKeys = {
    'mantener': 'keep',
    'perder grasa': 'lose',
    'ganar músculo': 'gain',
    'alta proteína': 'protein',
  };
  static const _dietKeys = {
    'sin restricción': 'any',
    'vegetariana': 'veg',
    'vegana': 'vegan',
    'rápida': 'quick',
    'baja en carbohidratos': 'lowcarb',
  };
  static const _applianceOptions = [
    'oven',
    'stovetop',
    'pot',
    'airfryer',
    'microwave',
    'blender',
  ];
  static const Map<String, IconData> _applianceIcons = {
    'oven': Icons.local_fire_department_outlined,
    'stovetop': Icons.outdoor_grill_outlined,
    'pot': Icons.soup_kitchen_outlined,
    'airfryer': Icons.air,
    'microwave': Icons.microwave_outlined,
    'blender': Icons.blender_outlined,
  };

  // Tipo de plato: '' = cualquiera; si no, una clave de Recipe.mealTypeLabels.
  String _mealType = '';
  static const Map<String, IconData> _mealTypeIcons = {
    '': Icons.restaurant_menu_rounded,
    'breakfast': Icons.free_breakfast_outlined,
    'lunch': Icons.lunch_dining_outlined,
    'dinner': Icons.dinner_dining_outlined,
    'snack': Icons.bakery_dining_outlined,
    'dessert': Icons.cake_outlined,
    'drink': Icons.local_drink_outlined,
  };

  // Intolerancias elegidas aquí (claves como en el perfil). Se suman a las
  // alergias del perfil y se mandan como restricción dura.
  final Set<String> _intolerances = {};
  static const _intoleranceOptions = [
    'gluten',
    'lactosa',
    'huevo',
    'frutos secos',
    'marisco',
    'soja',
  ];

  @override
  void initState() {
    super.initState();
    _loadHomeSupermarkets();
  }

  /// Carga los supermercados del hogar para ponerlos primero en el selector
  /// (sin elegirlos: las recetas no se atan a un súper si no se pide).
  Future<void> _loadHomeSupermarkets() async {
    try {
      final user = _client.auth.currentUser;
      if (user == null) return;
      final profile = await _client
          .from('profiles')
          .select(
            'home_id, diet, allergies, disliked, cook_time_pref, dashboard_prefs',
          )
          .eq('id', user.id)
          .maybeSingle();
      // Guardamos las preferencias del perfil para personalizar la generación.
      // Parseo directo tolerante a null (no usamos NutritionProfile.fromMap
      // porque la consulta no trae el 'id' que ese factory exige).
      if (profile != null && mounted) {
        List<String> asStrings(dynamic raw) =>
            (raw is List) ? raw.map((e) => e.toString()).toList() : <String>[];
        setState(() {
          _profileDiet = profile['diet'] as String?;
          _profileAllergies = asStrings(profile['allergies']);
          _intolerances.addAll(
            _profileAllergies
                .map((a) => a.toLowerCase().trim())
                .where(_intoleranceOptions.contains),
          );
          _profileDisliked = asStrings(profile['disliked']);
          _profileCookTime = profile['cook_time_pref'] as String?;
          final raw = profile['dashboard_prefs'];
          final prefs = DashboardPrefs.fromJson(
            raw is Map ? Map<String, dynamic>.from(raw) : null,
          );
          _profileCuisines = [
            for (final c in prefs.cuisines) ?DashboardPrefs.cuisineLabels[c],
          ];
          // Aparatos de su cuestionario como punto de partida.
          if (_appliances.isEmpty && prefs.appliances != null) {
            _appliances.addAll(
              prefs.appliances!.where(_applianceOptions.contains),
            );
          }
        });
      }
      final homeId = profile?['home_id'] as String?;
      if (homeId == null) return;
      _homeId = homeId;
      _loadPantryAndPrices(homeId);
      final home = await _client
          .from('homes')
          .select('supermarkets')
          .eq('id', homeId)
          .maybeSingle();
      final raw = home?['supermarkets'];
      if (raw is List && mounted) {
        setState(() {
          _homeSupermarkets = raw.map((e) => e.toString()).toList();
        });
      }
    } catch (_) {
      // Sin preselección si falla; no es crítico.
    }
  }

  /// Despensa (para el modo "con lo que tengo") y precios (para el coste).
  /// Best-effort: si falla, sin despensa ni precios reales.
  Future<void> _loadPantryAndPrices(String homeId) async {
    try {
      final rows = await _client
          .from('inventory_items')
          .select()
          .eq('home_id', homeId);
      final items = (rows as List)
          .map((r) => InventoryItem.fromMap(Map<String, dynamic>.from(r)))
          .toList();
      if (mounted) setState(() => _pantry = pantryNamesForIdeas(items));
    } catch (_) {
      // Sin despensa: el modo "con lo que tengo" avisará.
    } finally {
      if (mounted) setState(() => _pantryLoaded = true);
    }
    try {
      final prices = await PriceMemory(_client).loadAll(homeId);
      if (mounted) setState(() => _prices = prices);
    } catch (_) {
      // Sin precios reales: se usan los orientativos.
    }
  }

  @override
  void dispose() {
    _maxCostController.dispose();
    _superSearch.dispose();
    super.dispose();
  }

  /// Títulos a evitar al generar: los de las recetas que el hogar ya tiene +
  /// las ideas ya mostradas en esta pantalla (para que "Generar" otra vez no
  /// repita). Best-effort: si falla la consulta, devuelve solo las de pantalla.
  Future<List<String>> _existingTitles() async {
    final titles = <String>{};
    for (final idea in _ideas) {
      final t = (idea['title'] ?? '').toString().trim();
      if (t.isNotEmpty) titles.add(t);
    }
    try {
      final res = await _client.from('recipes').select('title');
      for (final row in (res as List)) {
        final t = (row['title'] ?? '').toString().trim();
        if (t.isNotEmpty) titles.add(t);
      }
    } catch (_) {
      // Sin títulos de la BD si falla; usamos los de pantalla.
    }
    return titles.toList();
  }

  Future<void> _generate() async {
    final l = context.l;
    setState(() {
      _loading = true;
      _savedIdx.clear();
      _addedMissing.clear();
    });
    try {
      // Títulos de recetas que ya tiene el hogar, para pedir a la IA que NO
      // los repita (variedad). Best-effort: si falla, se genera igual.
      final avoid = await _existingTitles();

      // Dieta: si el perfil tiene una dieta marcada, enviamos su etiqueta
      // legible en español (NutritionProfile.dietLabels). Si no hay perfil o
      // la clave no está mapeada, usamos el dropdown local como hasta ahora.
      final diet = DiscoverRecipesScreen.resolveDiet(_profileDiet, _diet);

      // Tiempo de cocina del perfil (rapido/normal/elaborado) como etiqueta
      // legible; null si no hay preferencia. Si es null no se envía al body
      // (compatibilidad hacia atrás: comportamiento idéntico al anterior).
      final cookTime = DiscoverRecipesScreen.cookTimeLabel(_profileCookTime);

      final body = <String, dynamic>{
        ...HomeCountry.aiLocale,
        // Enviamos los supermercados elegidos como etiquetas legibles
        // (p. ej. "Mercadona, Lidl"); vacío si no se eligió ninguno.
        'supermarket': Supermarket.labelsFor(_supermarkets.toList()).join(', '),
        'goal': _goal,
        'diet': diet,
        'appliances': _appliances.toList(),
        if (_mealType.isNotEmpty) 'meal_type': Recipe.mealTypeLabels[_mealType],
        'count': 5,
        // Títulos existentes (para no repetir); el prompt los trata como
        // "no repetir", distinto de alergias/disliked.
        'avoid': avoid,
        // Alergias (restricción dura) e ingredientes no deseados (blanda).
        'allergies': {
          ..._profileAllergies,
          for (final k in _intolerances)
            k == 'gluten'
                ? 'gluten (celiaquía: nada de trigo, cebada ni centeno)'
                : k,
        }.toList(),
        'disliked': _profileDisliked,
        'cuisines': _profileCuisines,
      };
      // Tiempo de cocina del perfil (si lo hay): así ajustamos las recetas al
      // ritmo que la usuaria eligió en su cuestionario. Si es null, la clave no
      // se incluye (compatibilidad hacia atrás: comportamiento idéntico).
      if (cookTime != null) {
        body['cook_time'] = cookTime;
      }
      final maxCost = double.tryParse(
        _maxCostController.text.trim().replaceAll(',', '.'),
      );
      if (maxCost != null && maxCost > 0) {
        body['max_cost_per_serving'] = maxCost;
      }
      if (_pantryMode && _pantry.isNotEmpty) {
        body['pantry'] = _pantry;
      }

      final res = await _client.functions.invoke(
        'discover-recipes',
        body: body,
      );
      final data = res.data;
      if (data is Map && data['recipes'] is List) {
        setState(() {
          _ideas = (data['recipes'] as List)
              .map((e) => Map<String, dynamic>.from(e as Map))
              .toList();
        });
      } else {
        final msg = (data is Map && data['error'] != null)
            ? data['error'].toString()
            : l.drNoIdeas;
        throw msg;
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(friendlyError(e)),
            backgroundColor: AppColors.expired,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _saveIdea(int index) async {
    final l = context.l;
    setState(() => _saving.add(index));
    try {
      final user = _client.auth.currentUser;
      if (user == null) throw 'No autenticado';
      final profile = await _client
          .from('profiles')
          .select('home_id')
          .eq('id', user.id)
          .single();
      final homeId = profile['home_id'];
      if (homeId == null) throw l.planNoHome;

      final r = _ideas[index];
      double? d(dynamic v) =>
          v == null ? null : double.tryParse(v.toString().replaceAll(',', '.'));
      int? i(dynamic v) => v == null ? null : int.tryParse(v.toString());

      final types = (r['meal_types'] is List)
          ? (r['meal_types'] as List)
                .map((e) => e.toString())
                .where(Recipe.mealTypeLabels.containsKey)
                .toList()
          : <String>[];
      if (types.isEmpty && _mealType.isNotEmpty) types.add(_mealType);

      final title = (r['title'] ?? l.recipe).toString();
      final servings = i(r['servings']) ?? 1;

      // Refinar la receta con Open Food Facts: cantidades prácticas (formatos
      // de súper reales) y nutrición recalculada sumando ingredientes. Afina
      // por el primer súper elegido. Best-effort: si OFF no sabe, las
      // cantidades igualmente salen más limpias y la nutrición queda la de IA.
      final rawIngredients = (r['ingredients'] is List)
          ? (r['ingredients'] as List)
                .whereType<Map>()
                .map((m) => Map<String, dynamic>.from(m))
                .toList()
          : <Map<String, dynamic>>[];
      // Foto automática (Unsplash/Pexels, revisada por IA) para la idea guardada. Las ideas no traen foto
      // manual, así que siempre lo intentamos. Degrada con elegancia: si falla o
      // viene null, se guarda sin foto (se verá el placeholder cozy).
      final autoImageUrl = await RecipePhotoService(_client).find(
        title: title,
        titleEn: r['photo_query_en']?.toString(),
        description: r['description']?.toString(),
        ingredients: [
          for (final m in rawIngredients) (m['name'] ?? '').toString(),
        ],
      );
      final supermarket = _supermarkets.isNotEmpty ? _supermarkets.first : '';
      final refined = await RecipeRefiner(FoodFactsService(_client)).refine(
        raw: rawIngredients,
        servings: servings,
        supermarket: supermarket,
      );
      final nut = refined.nutrition;

      final recipe = Recipe(
        id: '',
        homeId: homeId,
        title: title,
        description: r['description']?.toString(),
        instructions: r['instructions']?.toString(),
        servings: servings,
        prepTimeMinutes: i(r['prep_minutes']),
        cookTimeMinutes: i(r['cook_minutes']),
        // Si OFF dio una nutrición fiable, la usamos; si no, la de la IA.
        calories: nut?.kcal ?? i(r['calories_per_serving']),
        protein: nut?.protein.toDouble() ?? d(r['protein_grams']),
        carbs: nut?.carbs.toDouble() ?? d(r['carbs_grams']),
        fat: nut?.fat.toDouble() ?? d(r['fat_grams']),
        appliance: Recipe.applianceLabels.containsKey(r['appliance'])
            ? r['appliance'].toString()
            : 'none',
        mealTypes: types.isEmpty ? ['lunch'] : types,
        gramsPerServing: d(r['grams_per_serving']),
        externalImageUrl: autoImageUrl,
        components: (r['components'] is List)
            ? (r['components'] as List)
                  .whereType<Map>()
                  .map(
                    (m) =>
                        RecipeComponent.fromMap(Map<String, dynamic>.from(m)),
                  )
                  .where((c) => c.name.isNotEmpty)
                  .toList()
            : const [],
      );

      final inserted = await _client
          .from('recipes')
          .insert(recipe.toMap())
          .select('id')
          .single();
      final recipeId = inserted['id'] as String;

      if (refined.ingredients.isNotEmpty) {
        var pos = 0;
        final rows = refined.ingredients
            .map(
              (ing) => {
                'recipe_id': recipeId,
                'home_id': homeId,
                'name': ing.name,
                'quantity': ing.quantity,
                'unit': ing.unit,
                'position': pos++,
              },
            )
            .toList();
        await _client.from('recipe_ingredients').insert(rows);
      }

      setState(() {
        _savedIdx.add(index);
        _savedAny = true;
      });
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(l.drSaved)));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(friendlyError(e, l.nutSaveError)),
            backgroundColor: AppColors.expired,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _saving.remove(index));
    }
  }

  /// Título de sección con icono, para que el formulario se lea por partes.
  Widget _section(IconData icon, String title, Widget child, {String? hint}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
      decoration: AppTheme.cardDecoration(radius: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.peachBg,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, size: 18, color: AppColors.woodDark),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 15,
                  ),
                ),
              ),
            ],
          ),
          if (hint != null) ...[
            const SizedBox(height: 6),
            Text(
              hint,
              style: TextStyle(fontSize: 13, color: AppColors.inkMuted),
            ),
          ],
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }

  /// Chips de una sola opción (o varias si [multi]) con icono opcional.
  Widget _choiceChips<T>({
    required Map<T, String> options,
    required bool Function(T) isSelected,
    required void Function(T) onTap,
    Map<T, IconData> icons = const {},
    bool enabled = true,
  }) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final e in options.entries)
          ChoiceChip(
            label: Text(e.value),
            avatar: icons[e.key] == null ? null : Icon(icons[e.key], size: 18),
            selected: isSelected(e.key),
            onSelected: enabled ? (_) => setState(() => onTap(e.key)) : null,
          ),
      ],
    );
  }

  /// Buscador de supermercados: los del hogar y los más usados primero. Sin
  /// texto muestra los primeros [_superPreview] (y los elegidos); al escribir,
  /// todos los que encajan.
  static const _superPreview = 8;

  Widget _supermarketPicker() {
    final query = _superSearch.text;
    final ordered = [
      for (final k in _homeSupermarkets)
        ...Supermarket.forCountry(
          HomeCountry.current.value.code,
        ).where((s) => s.key == k),
      ...Supermarket.forCountry(
        HomeCountry.current.value.code,
      ).where((s) => !_homeSupermarkets.contains(s.key)),
    ];
    final visible = query.trim().isEmpty
        ? [
            for (final (i, s) in ordered.indexed)
              if (i < _superPreview || _supermarkets.contains(s.key)) s,
          ]
        : ordered.where((s) => s.matches(query)).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: _superSearch,
          onChanged: (_) => setState(() {}),
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
            hintText: context.l.drSearchSuper,
            prefixIcon: Icon(Icons.search_rounded, color: AppColors.woodDark),
            suffixIcon: query.isEmpty
                ? null
                : IconButton(
                    icon: Icon(Icons.close_rounded, color: AppColors.woodDark),
                    tooltip: context.l.clear,
                    onPressed: () => setState(_superSearch.clear),
                  ),
            isDense: true,
            filled: true,
            fillColor: AppColors.paper,
            border: SoftInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: AppColors.line),
            ),
            enabledBorder: SoftInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: BorderSide(color: AppColors.line),
            ),
          ),
        ),
        const SizedBox(height: 12),
        if (visible.isEmpty)
          Text(
            context.l.drNoSuper,
            style: TextStyle(fontSize: 13, color: AppColors.inkMuted),
          )
        else
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [for (final s in visible) _supermarketTile(s)],
          ),
      ],
    );
  }

  Widget _supermarketTile(Supermarket s) {
    final sel = _supermarkets.contains(s.key);
    return Semantics(
      selected: sel,
      button: true,
      label: s.label,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () => setState(() {
          if (!_supermarkets.remove(s.key)) _supermarkets.add(s.key);
        }),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          width: 84,
          padding: const EdgeInsets.symmetric(vertical: 10),
          decoration: BoxDecoration(
            color: sel ? AppColors.terracottaBg : AppColors.card,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: sel ? AppColors.terracotta : AppColors.cardEdge,
              width: sel ? 1.8 : 1,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  SupermarketBadge(supermarket: s, size: 42),
                  if (sel)
                    Positioned(
                      right: -4,
                      bottom: -4,
                      child: Icon(
                        Icons.check_circle,
                        size: 18,
                        color: AppColors.sage,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 6),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: Text(
                  s.label.split(' /').first,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final dietLocked = DiscoverRecipesScreen.profileDietOverrides(_profileDiet);
    return PopScope(
      canPop: true,
      onPopInvokedWithResult: (didPop, _) {},
      child: Scaffold(
        backgroundColor: AppColors.cream,
        appBar: AppBar(
          title: Text(
            _pantryMode ? context.l.drTitlePantry : context.l.drTitle,
          ),
          leading: IconButton(
            tooltip: context.l.back,
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.of(context).pop(_savedAny),
          ),
        ),
        body: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          children: [
            AnimatedContainer(
              duration: AppMotion.reduceMotionOf(context)
                  ? Duration.zero
                  : AppMotion.normal,
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: _pantryMode ? AppColors.sageBg : AppColors.peachBg,
                borderRadius: BorderRadius.circular(AppRadius.lg),
                border: Border.all(color: AppColors.cardEdge),
              ),
              child: Center(
                child: AnimatedSwitcher(
                  duration: AppMotion.reduceMotionOf(context)
                      ? Duration.zero
                      : AppMotion.normal,
                  child: Image.asset(
                    _pantryMode
                        ? 'assets/images/zona_nevera.png'
                        : 'assets/images/miau_cocinando.png',
                    key: ValueKey(_pantryMode),
                    width: 72,
                    height: 72,
                    cacheWidth: 216,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            SegmentedButton<bool>(
              segments: [
                ButtonSegment(
                  value: false,
                  label: Text(context.l.drNewIdeas),
                  icon: const Icon(Icons.lightbulb_outline_rounded),
                ),
                ButtonSegment(
                  value: true,
                  label: Text(context.l.drWithPantry),
                  icon: const Icon(Icons.kitchen_outlined),
                ),
              ],
              selected: {_pantryMode},
              showSelectedIcon: false,
              onSelectionChanged: (v) => setState(() => _pantryMode = v.first),
            ),
            if (_pantryMode)
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 10, 4, 0),
                child: Text(
                  !_pantryLoaded
                      ? context.l.drPantryLoading
                      : _pantry.isEmpty
                      ? context.l.drPantryEmpty
                      : context.l.drPantryUse(_pantry.length),
                  style: TextStyle(fontSize: 13, color: AppColors.inkMuted),
                ),
              ),
            const SizedBox(height: 16),
            _section(
              Icons.restaurant_menu_rounded,
              context.l.drCraving,
              _choiceChips<String>(
                options: {
                  '': context.l.drAnyType,
                  for (final k in Recipe.mealTypeLabels.keys)
                    k: context.l.mealType(k),
                },
                icons: _mealTypeIcons,
                isSelected: (k) => _mealType == k,
                onTap: (k) => _mealType = k,
              ),
            ),
            _section(
              Icons.storefront_rounded,
              context.l.drSupers,
              _supermarketPicker(),
              hint: context.l.drSupersHint,
            ),
            _section(
              Icons.flag_outlined,
              context.l.drGoalTitle,
              _choiceChips<String>(
                options: {
                  for (final g in _goals) g: context.l.drGoal(_goalKeys[g]!),
                },
                isSelected: (k) => _goal == k,
                onTap: (k) => _goal = k,
              ),
            ),
            _section(
              Icons.eco_outlined,
              context.l.drDietTitle,
              _choiceChips<String>(
                options: {
                  for (final d in _diets) d: context.l.drDiet(_dietKeys[d]!),
                },
                isSelected: (k) => _diet == k,
                onTap: (k) => _diet = k,
                enabled: !dietLocked,
              ),
              hint: dietLocked
                  ? context.l.drDietLocked(context.l.pwDiet(_profileDiet!))
                  : null,
            ),
            _section(
              Icons.health_and_safety_outlined,
              context.l.drAllergyTitle,
              _choiceChips<String>(
                options: {
                  for (final k in _intoleranceOptions)
                    k: context.l.drFreeOf(k.replaceAll(' ', '')),
                },
                isSelected: _intolerances.contains,
                onTap: (k) {
                  if (!_intolerances.remove(k)) _intolerances.add(k);
                },
              ),
              hint: context.l.drAllergyHint,
            ),
            _section(
              Icons.blender_outlined,
              context.l.drAppliances,
              _choiceChips<String>(
                options: {
                  for (final k in _applianceOptions) k: context.l.appliance(k),
                },
                icons: _applianceIcons,
                isSelected: _appliances.contains,
                onTap: (k) {
                  if (!_appliances.remove(k)) _appliances.add(k);
                },
              ),
            ),
            _section(
              Icons.euro_rounded,
              context.l.drMaxCost,
              TextField(
                controller: _maxCostController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  hintText: context.l.drMaxCostHint,
                  suffixText: currencySymbol(),
                ),
              ),
            ),
            const SizedBox(height: 4),
            FilledButton.icon(
              onPressed: _loading ? null : _generate,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.terracotta,
                foregroundColor: AppColors.onTerracotta,
                minimumSize: const Size.fromHeight(52),
                shape: const StadiumBorder(),
              ),
              icon: _loading
                  ? SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColors.onTerracotta,
                      ),
                    )
                  : const Icon(Icons.search_rounded),
              label: Text(
                _loading ? context.l.drSearching : context.l.drSeeIdeas,
              ),
            ),
            const SizedBox(height: 20),
            ..._ideas.asMap().entries.map((e) => _ideaCard(e.key, e.value)),
          ],
        ),
      ),
    );
  }

  /// Ingredientes de una idea tal como los devuelve la IA.
  List<CostIngredient> _ideaIngredients(Map<String, dynamic> r) {
    final raw = r['ingredients'];
    if (raw is! List) return const [];
    return [
      for (final m in raw.whereType<Map>())
        if ((m['name'] ?? '').toString().trim().isNotEmpty)
          (
            name: m['name'].toString().trim(),
            quantity: double.tryParse(
              (m['quantity'] ?? '').toString().replaceAll(',', '.'),
            ),
            unit: m['unit']?.toString(),
          ),
    ];
  }

  /// Coste por ración con precios de tus tickets o, si no, orientativos.
  double? _ideaCostPerServing(Map<String, dynamic> r) {
    final ings = _ideaIngredients(r);
    if (ings.isEmpty) return null;
    final servings = int.tryParse((r['servings'] ?? '').toString()) ?? 1;
    final cost = computeRecipeCost(
      ingredients: ings,
      prices: _prices,
      servings: servings,
      approxOf: ApproxPrice.estimate,
    );
    return cost.total > 0 ? cost.perServing : null;
  }

  /// Añade a la lista de la compra (lista principal) lo que falta.
  Future<void> _addMissingToShopping(int index, List<String> missing) async {
    final homeId = _homeId;
    if (homeId == null || missing.isEmpty) return;
    setState(() => _addingMissing.add(index));
    try {
      await _client.from('shopping_list_items').insert([
        for (final name in missing)
          ShoppingListItem(
            homeId: homeId,
            name: name,
            category: defaultCategoryFor(name),
          ).toInsertMap(),
      ]);
      if (!mounted) return;
      setState(() => _addedMissing.add(index));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l.drAddedToShop(missing.length))),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l.drAddFail)));
    } finally {
      if (mounted) setState(() => _addingMissing.remove(index));
    }
  }

  Widget _infoLine(IconData icon, String label, String text, Color color) {
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 16, color: color),
          const SizedBox(width: 6),
          Expanded(
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '$label ',
                    style: TextStyle(fontWeight: FontWeight.w700, color: color),
                  ),
                  TextSpan(text: text),
                ],
              ),
              style: TextStyle(fontSize: 13, color: AppColors.ink),
            ),
          ),
        ],
      ),
    );
  }

  Widget _ideaCard(int index, Map<String, dynamic> r) {
    final saved = _savedIdx.contains(index);
    final saving = _saving.contains(index);
    final kcal = r['calories_per_serving'];
    final protein = r['protein_grams'];
    final costPerServing = _ideaCostPerServing(r);
    final split = _pantryMode && _pantry.isNotEmpty
        ? splitByPantry([for (final i in _ideaIngredients(r)) i.name], _pantry)
        : null;
    final adding = _addingMissing.contains(index);
    final added = _addedMissing.contains(index);

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: AppTheme.cardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            (r['title'] ?? context.l.recipe).toString(),
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
          ),
          if (r['description'] != null) ...[
            const SizedBox(height: 4),
            Text(
              r['description'].toString(),
              style: TextStyle(color: AppColors.inkMuted, fontSize: 14),
            ),
          ],
          const SizedBox(height: 10),
          Row(
            children: [
              if (kcal != null)
                Text(
                  '$kcal kcal',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppColors.woodDark,
                  ),
                ),
              if (protein != null) ...[
                const SizedBox(width: 12),
                Text(
                  context.l.drProteinShort('$protein'),
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    color: AppColors.inkMuted,
                  ),
                ),
              ],
              const Spacer(),
              if (costPerServing != null)
                Tooltip(
                  message: context.l.drCostTip,
                  child: Text(
                    context.l.drPerServing(formatEuros(costPerServing)),
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppColors.sage,
                    ),
                  ),
                ),
            ],
          ),
          if (split != null) ...[
            if (split.have.isNotEmpty)
              _infoLine(
                Icons.check_circle_outline,
                context.l.drHave,
                split.have.join(', '),
                AppColors.sage,
              ),
            if (split.missing.isNotEmpty)
              _infoLine(
                Icons.shopping_basket_outlined,
                context.l.drMissing,
                split.missing.join(', '),
                AppColors.terracotta,
              ),
            if (split.missing.isNotEmpty)
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: adding || added
                      ? null
                      : () => _addMissingToShopping(index, split.missing),
                  icon: Icon(
                    added ? Icons.check : Icons.add_shopping_cart,
                    size: 18,
                  ),
                  label: Text(
                    added ? context.l.drAddedShort : context.l.drAddMissing,
                  ),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.woodDark,
                  ),
                ),
              ),
          ],
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: saved
                ? OutlinedButton.icon(
                    onPressed: null,
                    icon: const Icon(Icons.check),
                    label: Text(context.l.drSavedShort),
                    style: OutlinedButton.styleFrom(
                      minimumSize: const Size.fromHeight(44),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  )
                : FilledButton(
                    onPressed: saving ? null : () => _saveIdea(index),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.terracotta,
                      foregroundColor: AppColors.onTerracotta,
                      minimumSize: const Size.fromHeight(44),
                      shape: const StadiumBorder(),
                    ),
                    child: saving
                        ? SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: AppColors.onTerracotta,
                            ),
                          )
                        : Text(context.l.drSaveToRecipes),
                  ),
          ),
        ],
      ),
    );
  }
}
