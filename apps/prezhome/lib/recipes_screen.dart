import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'widgets/animations/staggered_entrance.dart';
import 'add_recipe_chooser.dart';
import 'add_recipe_screen.dart';
import 'utils/sentence_case.dart';
import 'widgets/cat_glow.dart';
import 'widgets/plan/add_to_plan_sheet.dart';
import 'discover_recipes_screen.dart';
import 'recipe_detail_screen.dart';
import 'meal_plan_screen.dart';
import 'tabs/comidas_tab.dart';
import 'services/recipe_collections.dart';
import 'utils/recipe_sections.dart';
import 'widgets/recipe_collections_ui.dart';
import 'models/nutrition_profile.dart';
import 'models/inventory_item.dart';
import 'models/recipe.dart';
import 'models/ready_meal.dart';
import 'widgets/food_image.dart';
import 'services/file_local_store.dart';
import 'utils/pantry_ideas.dart';
import 'services/offline_provider.dart';
import 'services/rows_cache.dart';
import 'theme/app_theme.dart';
import 'widgets/empty_state.dart';
import 'widgets/miau_character.dart';
import 'utils/recipe_browse.dart';
import 'widgets/recipe_category_chips.dart';
import 'widgets/recipe_chip.dart';
import 'widgets/panel.dart';
import 'widgets/recipe_image.dart';
import 'widgets/dish_illustration.dart' show platoImageFor;
import 'widgets/skeleton.dart';
import 'widgets/animations/app_transitions.dart';
import 'utils/friendly_error.dart';
import 'utils/shopping_display.dart';
import 'l10n/l10n.dart';
import 'widgets/hide_fab_on_scroll.dart';
import 'theme/soft_input_border.dart';

class RecipesScreen extends StatefulWidget {
  /// Cuando va dentro de una pestaña con su propio AppBar, lo ocultamos.
  final bool embedded;
  const RecipesScreen({super.key, this.embedded = false});

  @override
  State<RecipesScreen> createState() => RecipesScreenState();
}

/// Orden de las secciones del recetario. Cada receta sale UNA sola vez: en
/// "favorites" si es favorita y, si no, en el primer tipo de esta lista que
/// tenga (una receta de comida y cena va a "Comida"). Sin tipo -> "other".
const recipeSectionOrder = [
  'usual',
  'breakfast',
  'lunch',
  'dinner',
  'dessert',
  'snack',
  'drink',
  // Bolsas y piezas de congelador (ver Recipe.freezerPrep).
  'freezer',
  'other',
];

/// Veces que una receta tiene que salir en el plan (últimos meses) para
/// contar como "de las de siempre".
const _usualMin = 2;

/// Agrupa las recetas en secciones (ver [recipeSectionOrder]), como los
/// recetarios: arriba "Las de siempre" (las que más salen en vuestro plan),
/// luego por momento del día. Cada receta va en una sola sección de comida;
/// dentro, favoritas primero, luego las que más coméis y luego las nuevas.
/// [eaten] = veces en el plan por receta. Solo devuelve secciones con recetas.
/// Con menos de [usualFrom] recetas no hay "Las de siempre": se verían las
/// mismas tarjetas dos veces seguidas.
List<MapEntry<String, List<Recipe>>> groupRecipesBySection(
  List<Recipe> recipes, {
  Map<String, int> eaten = const {},
  int usualFrom = 12,
}) {
  final order = {for (var i = 0; i < recipes.length; i++) recipes[i].id: i};
  int byUse(Recipe a, Recipe b) {
    if (a.isFavorite != b.isFavorite) return a.isFavorite ? -1 : 1;
    final e = (eaten[b.id] ?? 0).compareTo(eaten[a.id] ?? 0);
    return e != 0 ? e : order[a.id]!.compareTo(order[b.id]!);
  }

  final groups = {for (final k in recipeSectionOrder) k: <Recipe>[]};
  for (final r in recipes) {
    final key = r.freezerPrep != null
        ? 'freezer'
        : recipeSectionOrder
              .skip(1)
              .firstWhere(r.mealTypes.contains, orElse: () => 'other');
    groups[key]!.add(r);
  }
  for (final g in groups.values) {
    g.sort(byUse);
  }
  groups['usual'] =
      [
        if (recipes.length >= usualFrom)
          for (final r in recipes)
            if ((eaten[r.id] ?? 0) >= _usualMin) r,
      ]..sort((a, b) {
        final e = (eaten[b.id] ?? 0).compareTo(eaten[a.id] ?? 0);
        return e != 0 ? e : byUse(a, b);
      });
  if (groups['usual']!.length > 6) {
    groups['usual'] = groups['usual']!.take(6).toList();
  }
  return [
    for (final e in groups.entries)
      if (e.value.isNotEmpty) e,
  ];
}

class RecipesScreenState extends State<RecipesScreen> {
  final SupabaseClient supabase = Supabase.instance.client;
  late Future<_RecipesData> _future;

  // Secciones abiertas o plegadas a mano (se recuerda en el móvil). Sin
  // entrada, solo la primera sale abierta: el recetario se ve como un índice.
  Map<String, bool> _open = {};

  // Filas compactas (por defecto) o tarjetas con foto grande.
  bool _photos = AppColors.warm;

  // Últimos datos cargados: la página de una sección se actualiza con ellos.
  final ValueNotifier<_RecipesData?> _data = ValueNotifier(null);

  // Texto del buscador (en cliente, sobre nombre, descripción e ingredientes).
  final TextEditingController _searchCtrl = TextEditingController();
  String _query = '';

  // Filtros combinables (ver recipeBrowseCategories), "con lo que tengo" y orden.
  final Set<String> _filters = {};
  bool _onlyReady = false;
  RecipeSort _sort = RecipeSort.recent;

  // Despensa del último fetch: las tarjetas dicen si tienes todo.
  List<String> _pantry = const [];

  // Veces que sale cada receta en el plan (para "Las de siempre").
  Map<String, int> _eaten = const {};

  // Colecciones propias y orden/visibilidad de las secciones del hogar.
  List<RecipeCollection> _collections = const [];
  Map<String, RecipeSectionPref> _sectionPrefs = const {};
  List<Recipe> _all = const [];

  // El orden elegido se recuerda en el móvil.
  static final _settings = FileLocalStore(folderName: 'settings');
  static const _sortKey = 'recipes_sort';
  static const _viewKey = 'recipes_view';
  static const _openKey = 'recipes_open';

  bool _isOpen(String key, int index) => _open[key] ?? index == 0;

  void _setOpen(String key, bool open) {
    HapticFeedback.selectionClick();
    setState(() => _open = {..._open, key: open});
    _settings
        .write(
          _openKey,
          _open.entries.map((e) => '${e.key}=${e.value ? 1 : 0}').join('\n'),
        )
        .catchError((_) {});
  }

  void _setPhotos(bool photos) {
    setState(() => _photos = photos);
    _settings.write(_viewKey, photos ? 'photos' : 'list').catchError((_) {});
  }

  void _setSort(RecipeSort s) {
    setState(() => _sort = s);
    _settings.write(_sortKey, s.name).catchError((_) {});
  }

  void _toggleFilter(String category) {
    setState(() {
      if (!_filters.add(category)) _filters.remove(category);
    });
  }

  @override
  void initState() {
    super.initState();
    _future = _fetch();
    _settings
        .read(_sortKey)
        .then((v) {
          final s = RecipeSort.values.where((e) => e.name == v).firstOrNull;
          if (s != null && mounted) setState(() => _sort = s);
        })
        .catchError((_) {});
    _settings
        .read(_viewKey)
        .then((v) {
          if (v != null && mounted) setState(() => _photos = v == 'photos');
        })
        .catchError((_) {});
    _settings
        .read(_openKey)
        .then((v) {
          if (v == null || v.isEmpty || !mounted) return;
          setState(
            () => _open = {
              for (final line in v.split('\n'))
                if (line.lastIndexOf('=') > 0)
                  line.substring(0, line.lastIndexOf('=')): line.endsWith('=1'),
            },
          );
        })
        .catchError((_) {});
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    _data.dispose();
    super.dispose();
  }

  Future<_RecipesData> _fetch() async {
    // Sin conexión, la última copia guardada (la misma que usa el buscador).
    final recipesRes = await RowsCache.fetch(
      'recipes:${OfflineProvider.instance.homeId}',
      () => supabase
          .from('recipes')
          .select('*, recipe_ingredients(name)')
          .order('created_at', ascending: false),
    );
    // Las nuevas de una semana con IA salen aquí cuando se guardan.
    final recipes = (recipesRes as List)
        .map((item) => Recipe.fromMap(item))
        .where((r) => !r.trial)
        .toList();

    // Perfil propio para calcular "raciones que te tocan"
    NutritionProfile? profile;
    final user = supabase.auth.currentUser;
    if (user != null) {
      final p = await RowsCache.fetchOne(
        'recipes_profile:${user.id}',
        () =>
            supabase.from('profiles').select().eq('id', user.id).maybeSingle(),
      ).catchError((_) => null);
      if (p != null) profile = NutritionProfile.fromMap(p);
    }
    // Despensa del hogar: marca las recetas que se pueden hacer ya.
    var pantry = const <String>[];
    if (recipes.isNotEmpty) {
      try {
        final rows = await supabase
            .from('inventory_items')
            .select()
            .eq('home_id', recipes.first.homeId)
            .catchError((_) => OfflineProvider.instance.inventory.readCached());
        pantry = pantryNamesForIdeas(
          (rows as List)
              .map((r) => InventoryItem.fromMap(Map<String, dynamic>.from(r)))
              .toList(),
          max: 1000,
        );
      } catch (_) {
        // Sin despensa, el recetario se enseña igual.
      }
    }
    // Lo que más sale en el plan de los últimos 4 meses.
    final eaten = <String, int>{};
    if (recipes.isNotEmpty) {
      try {
        String day(DateTime d) => d.toIso8601String().split('T').first;
        final now = DateTime.now();
        final rows = await supabase
            .from('meal_plan_entries')
            .select('recipe_id')
            .eq('home_id', recipes.first.homeId)
            .eq('skipped', false)
            .not('recipe_id', 'is', null)
            .gte('plan_date', day(now.subtract(const Duration(days: 120))))
            .lte('plan_date', day(now));
        for (final r in rows as List) {
          final id = r['recipe_id'] as String?;
          if (id != null) eaten[id] = (eaten[id] ?? 0) + 1;
        }
      } catch (_) {
        // Sin conexión, sin "Las de siempre".
      }
    }
    // Tus preparados del súper (los de confianza).
    var readyMeals = const <ReadyMeal>[];
    try {
      final rows = await supabase
          .from('ready_meals')
          .select()
          .eq('trusted', true)
          .order('name', ascending: true);
      readyMeals = [
        for (final r in rows as List)
          ReadyMeal.fromMap(Map<String, dynamic>.from(r)),
      ];
    } catch (_) {}
    // Colecciones propias y orden de las secciones (sin conexión, las de
    // siempre por tipo de comida).
    var collections = const <RecipeCollection>[];
    var sectionPrefs = const <String, RecipeSectionPref>{};
    try {
      final service = RecipeCollectionsService(supabase);
      final results = await Future.wait([service.list(), service.prefs()]);
      collections = results[0] as List<RecipeCollection>;
      sectionPrefs = results[1] as Map<String, RecipeSectionPref>;
    } catch (_) {}
    final data = _RecipesData(
      recipes: recipes,
      profile: profile,
      pantry: pantry,
      eaten: eaten,
      readyMeals: readyMeals,
      collections: collections,
      sectionPrefs: sectionPrefs,
    );
    if (mounted) _data.value = data;
    return data;
  }

  /// Recarga las recetas (p. ej. tras añadir una desde el "+" global).
  void refresh() => _reload();

  void _reload() {
    final future = _fetch();
    setState(() {
      _future = future;
    });
  }

  Future<void> _openAdd() async {
    final added = await AddRecipeChooser.show(context);
    if (added == true) _reload();
  }

  /// Alterna favorita de una receta directamente desde la rejilla, con un solo
  /// toque en la estrella. Actualiza is_favorite y recarga la lista.
  Future<void> _toggleFavorite(Recipe recipe) async {
    final newValue = !recipe.isFavorite;
    try {
      await supabase
          .from('recipes')
          .update({'is_favorite': newValue})
          .eq('id', recipe.id);
      _reload();
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(friendlyError(e, context.l.couldNotUpdate)),
          backgroundColor: AppColors.expired,
        ),
      );
    }
  }

  /// Menú rápido (pulsación larga) sobre una tarjeta: favorita, al plan,
  /// editar o eliminar.
  Future<void> _openQuickActions(Recipe recipe) async {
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
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
                child: Text(recipe.title, style: AppTextStyles.sheetTitle),
              ),
              ListTile(
                leading: Icon(
                  recipe.isFavorite
                      ? Icons.star_border_rounded
                      : Icons.star_rounded,
                  color: AppColors.favorite,
                ),
                title: Text(
                  recipe.isFavorite
                      ? context.l.recUnfavorite
                      : context.l.recFavorite,
                ),
                onTap: () => Navigator.of(ctx).pop('favorite'),
              ),
              ListTile(
                leading: Icon(
                  Icons.bookmark_add_outlined,
                  color: AppColors.inkMuted,
                ),
                title: Text(context.l.recSaveIn),
                onTap: () => Navigator.of(ctx).pop('collections'),
              ),
              ListTile(
                leading: const Icon(Icons.calendar_month_outlined),
                title: Text(context.l.apTitle),
                onTap: () => Navigator.of(ctx).pop('plan'),
              ),
              ListTile(
                leading: const Icon(Icons.edit_outlined),
                title: Text(context.l.rdEdit),
                onTap: () => Navigator.of(ctx).pop('edit'),
              ),
              ListTile(
                leading: Icon(Icons.delete_outline, color: AppColors.expired),
                title: Text(context.l.recDelete),
                onTap: () => Navigator.of(ctx).pop('delete'),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
    if (!mounted) return;
    if (action == 'favorite') {
      await _toggleFavorite(recipe);
    } else if (action == 'collections') {
      final changed = await showSaveToCollections(
        context,
        recipe: recipe,
        collections: _collections,
      );
      if (changed) _reload();
    } else if (action == 'plan') {
      await addRecipeToPlan(context, recipe);
    } else if (action == 'edit') {
      final updated = await Navigator.of(context).push<bool>(
        MaterialPageRoute(builder: (_) => AddRecipeScreen(recipe: recipe)),
      );
      if (updated == true) _reload();
    } else if (action == 'delete') {
      await _confirmDelete(recipe);
    }
  }

  /// Confirma y borra una receta desde la rejilla. Limpia también sus comidas
  /// del plan (la FK es SET NULL y quedarían como "Receta" fantasma).
  Future<void> _confirmDelete(Recipe recipe) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.cream,
        title: Text(context.l.recDeleteAsk),
        content: Text(context.l.recRemoveAsk(recipe.title)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(context.l.cancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.expired,
              foregroundColor: AppColors.onTerracotta,
              elevation: 0,
            ),
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(context.l.delete),
          ),
        ],
      ),
    );
    if (confirm != true) return;
    try {
      await supabase
          .from('meal_plan_entries')
          .delete()
          .eq('recipe_id', recipe.id);
      await supabase.from('recipes').delete().eq('id', recipe.id);
      _reload();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l.recDeleted(recipe.title))),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(friendlyError(e, context.l.couldNotDelete)),
          backgroundColor: AppColors.expired,
        ),
      );
    }
  }

  Future<void> _openRecipe(Recipe recipe, {String? heroTag}) async {
    final changed = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => RecipeDetailScreen(recipe: recipe, heroTag: heroTag),
      ),
    );
    if (changed == true) _reload();
  }

  Widget _card(
    Recipe recipe,
    int? perMeal, {
    required String heroTag,
    bool compact = false,
  }) => _RecipeCard(
    recipe: recipe,
    caloriesPerMeal: perMeal,
    // En la tarjeta pequeña no cabe la pastilla de despensa.
    missing: compact ? null : missingAtHome(recipe, _pantry),
    heroTag: heroTag,
    compact: compact,
    onToggleFavorite: () => _toggleFavorite(recipe),
    onLongPress: () => _openQuickActions(recipe),
    onTap: () => _openRecipe(recipe, heroTag: heroTag),
  );

  /// Recetas en cuadrícula visual de 2 columnas con foto protagonista.
  SliverPadding _grid(
    List<Recipe> recipes,
    int? perMeal, {
    required String scopeKey,
    double bottom = 0,
  }) => SliverPadding(
    padding: EdgeInsets.fromLTRB(16, 0, 16, bottom),
    sliver: SliverGrid(
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 14,
        crossAxisSpacing: 12,
        childAspectRatio: AppColors.warm ? 0.88 : 0.74,
      ),
      delegate: SliverChildBuilderDelegate(
        (context, i) => EnterItem(
          child: _card(
            recipes[i],
            perMeal,
            heroTag: 'recipe-photo-$scopeKey-${recipes[i].id}',
          ),
        ),
        childCount: recipes.length,
      ),
    ),
  );

  /// Filas compactas (foto pequeña, nombre, tiempo y favorita).
  Widget _rows(List<Recipe> recipes, {VoidCallback? onSeeAll, int? total}) =>
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: DecoratedBox(
          decoration: AppTheme.surfaceDecoration(radius: AppRadius.lg),
          child: Column(
            children: [
              for (final (i, r) in recipes.indexed) ...[
                if (i > 0)
                  Divider(height: 1, indent: 76, color: AppColors.cardEdge),
                EnterItem(
                  child: _RecipeRow(
                    recipe: r,
                    missing: missingAtHome(r, _pantry),
                    onTap: () => _openRecipe(r),
                    onLongPress: () => _openQuickActions(r),
                    onToggleFavorite: () => _toggleFavorite(r),
                  ),
                ),
              ],
              if (onSeeAll != null) ...[
                Divider(height: 1, color: AppColors.cardEdge),
                _SeeAllButton(count: total ?? recipes.length, onTap: onSeeAll),
              ],
            ],
          ),
        ),
      );

  /// Recetario por secciones, en el orden del hogar: las de siempre, tus
  /// colecciones, las automáticas (temporada, ingrediente, tipo de plato) y
  /// los momentos del día. Cada sección se pliega con un toque (se recuerda);
  /// abierta enseña 3 filas (o 4 fotos) y "Ver las N" abre la sección entera
  /// en su propia página, así la lista no se alarga sin fin.
  List<Widget> _sections(List<Recipe> recipes, int? perMeal) {
    final slivers = <Widget>[];
    final sections = [
      for (final s in _allSections(recipes))
        // Las automáticas y las de tipo de comida vacías no salen; las tuyas
        // sí, con un aviso para llenarlas.
        if (!s.hidden &&
            (s.recipes.isNotEmpty || s.kind == RecipeSectionKind.own))
          s,
    ];
    for (final (i, s) in sections.indexed) {
      final items = s.recipes;
      final open = _isOpen(s.key, i);
      final title = recipeSectionTitle(context, s);
      slivers.add(
        SliverToBoxAdapter(
          child: _SectionHeader(
            icon: _sectionIcon(s),
            title: title,
            count: items.length,
            tag: s.kind == RecipeSectionKind.auto ? context.l.recAutoTag : null,
            open: open,
            preview: items.take(3).toList(),
            onToggle: () => _setOpen(s.key, !open),
            onMenu: () => _openSectionMenu(s),
          ),
        ),
      );
      if (!open) continue;
      if (items.isEmpty) {
        slivers.add(
          SliverToBoxAdapter(
            child: _EmptySectionCard(onAdd: () => _pickRecipesFor(s)),
          ),
        );
        continue;
      }
      final preview = _photos ? 4 : 3;
      final more = items.length > preview;
      void seeAll() => _openSectionPage(s.key, title);
      if (_photos) {
        slivers.add(
          _grid(items.take(preview).toList(), perMeal, scopeKey: s.key),
        );
        if (more) {
          slivers.add(
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
                child: _SeeAllButton(count: items.length, onTap: seeAll),
              ),
            ),
          );
        }
      } else {
        slivers.add(
          SliverToBoxAdapter(
            child: _rows(
              items.take(preview).toList(),
              onSeeAll: more ? seeAll : null,
              total: items.length,
            ),
          ),
        );
      }
    }
    return slivers;
  }

  List<RecipeSection> _sectionsOf(_RecipesData d) => buildRecipeSections(
    recipes: d.recipes,
    mealSections: groupRecipesBySection(d.recipes, eaten: d.eaten),
    collections: d.collections,
    prefs: d.sectionPrefs,
  );

  /// La sección entera en su propia página. Se actualiza sola si cambias
  /// algo (favorita, borrar…) desde ella.
  Future<void> _openSectionPage(String key, String title) async {
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => _RecipeSectionPage(
          title: title,
          data: _data,
          resolve: (d) =>
              _sectionsOf(d).where((s) => s.key == key).firstOrNull?.recipes ??
              const [],
          card: (r, tag) => _card(
            r,
            _data.value?.profile?.caloriesPerMeal,
            heroTag: tag,
            compact: true,
          ),
        ),
      ),
    );
  }

  List<RecipeSection> _allSections(List<Recipe> recipes) => buildRecipeSections(
    recipes: recipes,
    mealSections: groupRecipesBySection(recipes, eaten: _eaten),
    collections: _collections,
    prefs: _sectionPrefs,
  );

  String? get _homeId => _all.firstOrNull?.homeId;

  void _showError(Object e) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(friendlyError(e, context.l.couldNotUpdate)),
        backgroundColor: AppColors.expired,
      ),
    );
  }

  Future<void> _openOrganize() async {
    final homeId = _homeId;
    if (homeId == null) return;
    final changed = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => OrganizeRecipeSectionsScreen(
          sections: _allSections(_all),
          homeId: homeId,
        ),
      ),
    );
    if (changed == true) _reload();
  }

  Future<void> _pickRecipesFor(RecipeSection s) async {
    final c = s.collection;
    if (c == null) return;
    final changed = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => PickRecipesScreen(collection: c, recipes: _all),
      ),
    );
    if (changed == true) _reload();
  }

  /// Guarda el orden de ahora con [key] oculta (sin moverla de sitio).
  Future<void> _hideSection(String key) async {
    final homeId = _homeId;
    if (homeId == null) return;
    try {
      await RecipeCollectionsService(supabase).saveLayout(homeId, [
        for (final s in _allSections(_all))
          (key: s.key, hidden: s.hidden || s.key == key),
      ]);
      _reload();
    } catch (e) {
      _showError(e);
    }
  }

  /// Crea una colección propia con [recipes] y oculta la automática de la
  /// que sale (si la hay), para no ver dos veces lo mismo.
  Future<void> _makeOwn(
    String name,
    List<Recipe> recipes, {
    String? fromAuto,
  }) async {
    final homeId = _homeId;
    if (homeId == null) return;
    final service = RecipeCollectionsService(supabase);
    try {
      await service.create(
        homeId,
        name,
        recipeIds: [for (final r in recipes) r.id],
      );
      if (fromAuto != null) {
        await service.hide(homeId, 'suggest:$fromAuto');
        final prefs = _sectionPrefs.keys.any((k) => !k.startsWith('suggest:'));
        if (prefs) {
          await service.saveLayout(homeId, [
            for (final s in _allSections(_all))
              (key: s.key, hidden: s.hidden || s.key == 'auto:$fromAuto'),
          ]);
        } else {
          await service.hide(homeId, 'auto:$fromAuto');
        }
      }
      _reload();
    } catch (e) {
      _showError(e);
    }
  }

  Future<void> _dismissSuggestion(String key) async {
    final homeId = _homeId;
    if (homeId == null) return;
    setState(
      () => _sectionPrefs = {
        ..._sectionPrefs,
        'suggest:$key': const RecipeSectionPref(position: 0, hidden: true),
      },
    );
    try {
      await RecipeCollectionsService(supabase).hide(homeId, 'suggest:$key');
    } catch (_) {}
  }

  /// "Planificar con estas": pasa a Plan, que pregunta para cuánto tiempo y
  /// da prioridad a estas recetas.
  Future<void> _planWith(RecipeSection s) async {
    final comidas = context.findAncestorStateOfType<ComidasTabState>();
    if (comidas == null) return;
    final name = recipeSectionTitle(context, s);
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.cream,
        title: Text(context.l.recPlanFocusTitle(name)),
        content: Text(context.l.recPlanFocusBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(context.l.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            child: Text(context.l.recPlanFocusGo),
          ),
        ],
      ),
    );
    if (ok != true || !mounted) return;
    MealPlanScreen.planWithFocus.value = (
      name: name,
      ids: {for (final r in s.recipes) r.id},
    );
    comidas.showSubTab(0);
  }

  Future<void> _openSectionMenu(RecipeSection s) async {
    final own = s.kind == RecipeSectionKind.own;
    final canPlan =
        s.recipes.isNotEmpty &&
        (own || s.kind == RecipeSectionKind.auto) &&
        context.findAncestorStateOfType<ComidasTabState>() != null;
    final action = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: AppColors.cream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
      ),
      builder: (ctx) {
        Widget tile(String id, IconData icon, String label, {Color? color}) =>
            ListTile(
              leading: Icon(icon, color: color ?? AppColors.inkMuted),
              title: Text(label, style: TextStyle(color: color)),
              onTap: () => Navigator.of(ctx).pop(id),
            );
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
                child: Text(
                  recipeSectionTitle(context, s),
                  style: AppTextStyles.sheetTitle,
                ),
              ),
              if (own)
                tile(
                  'add',
                  Icons.playlist_add_rounded,
                  context.l.recSecAddRecipes,
                ),
              if (s.kind == RecipeSectionKind.auto)
                tile(
                  'own',
                  Icons.bookmark_add_outlined,
                  context.l.recSecMakeOwn,
                ),
              if (canPlan)
                tile(
                  'plan',
                  Icons.calendar_month_outlined,
                  context.l.recSecPlan,
                ),
              if (own)
                tile('rename', Icons.edit_outlined, context.l.recSecRename),
              tile(
                'organize',
                Icons.swap_vert_rounded,
                context.l.recOrganizeTitle,
              ),
              tile('hide', Icons.visibility_off_outlined, context.l.recSecHide),
              if (own)
                tile(
                  'delete',
                  Icons.delete_outline,
                  context.l.recSecDelete,
                  color: AppColors.expired,
                ),
              const SizedBox(height: 8),
            ],
          ),
        );
      },
    );
    if (!mounted || action == null) return;
    final service = RecipeCollectionsService(supabase);
    switch (action) {
      case 'add':
        await _pickRecipesFor(s);
      case 'own':
        await _makeOwn(
          recipeSectionTitle(context, s),
          s.recipes,
          fromAuto: s.id,
        );
      case 'plan':
        await _planWith(s);
      case 'organize':
        await _openOrganize();
      case 'hide':
        await _hideSection(s.key);
      case 'rename':
        final name = await askSectionName(context, initial: s.collection!.name);
        if (name == null) return;
        try {
          await service.rename(s.collection!.id, name);
          _reload();
        } catch (e) {
          _showError(e);
        }
      case 'delete':
        final ok = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            backgroundColor: AppColors.cream,
            title: Text(context.l.recSecDelete),
            content: Text(context.l.recSecDeleteConfirm(s.collection!.name)),
            actions: [
              TextButton(
                onPressed: () => Navigator.of(ctx).pop(false),
                child: Text(context.l.cancel),
              ),
              FilledButton(
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.expired,
                ),
                onPressed: () => Navigator.of(ctx).pop(true),
                child: Text(context.l.delete),
              ),
            ],
          ),
        );
        if (ok != true) return;
        try {
          await service.delete(s.collection!.id);
          _reload();
        } catch (e) {
          _showError(e);
        }
    }
  }

  /// "Tus preparados": lo que compráis ya hecho, al final del recetario.
  /// Plegada por defecto, como las demás secciones salvo la primera.
  List<Widget> _readyMealsSection(List<ReadyMeal> meals) => [
    SliverToBoxAdapter(
      child: _SectionHeader(
        icon: Icons.storefront_outlined,
        title: context.l.recReadyMeals,
        count: meals.length,
        open: _isOpen('ready_meals', 1),
        onToggle: () => _setOpen('ready_meals', !_isOpen('ready_meals', 1)),
      ),
    ),
    if (_isOpen('ready_meals', 1))
      SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: DecoratedBox(
            decoration: AppTheme.surfaceDecoration(radius: AppRadius.lg),
            child: Column(
              children: [
                for (final (i, m) in meals.indexed) ...[
                  if (i > 0) const Divider(height: 1, indent: 76),
                  ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(AppRadius.md),
                      child: FoodImage(
                        name: m.name,
                        imageUrl: m.imageUrl,
                        size: 44,
                        radius: 12,
                      ),
                    ),
                    title: Text(m.name),
                    subtitle: Text(
                      m.isDessert
                          ? context.l.mealType('dessert')
                          : context.l.kindReady,
                      style: AppTextStyles.labelMuted,
                    ),
                    trailing: const Icon(Icons.more_horiz_rounded),
                    onTap: () => _readyMealActions(m),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
  ];

  Future<void> _readyMealActions(ReadyMeal m) async {
    final id = OfflineProvider.instance.homeId;
    final homeId = id == kDefaultLocalHome ? null : id;
    final action = await showModalBottomSheet<String>(
      context: context,
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
              child: Text(m.name, style: AppTextStyles.sheetTitle),
            ),
            if (homeId != null)
              ListTile(
                leading: const Icon(Icons.calendar_month_outlined),
                title: Text(context.l.apTitle),
                onTap: () => Navigator.of(ctx).pop('plan'),
              ),
            ListTile(
              leading: Icon(
                Icons.remove_circle_outline,
                color: AppColors.expired,
              ),
              title: Text(context.l.recReadyRemove),
              onTap: () => Navigator.of(ctx).pop('remove'),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
    if (!mounted) return;
    if (action == 'plan' && homeId != null) {
      await addToPlan(
        context,
        homeId: homeId,
        title: m.name,
        readyMealId: m.id,
        mealTypes: [m.isDessert ? 'dessert' : 'dinner'],
      );
    } else if (action == 'remove') {
      try {
        await supabase
            .from('ready_meals')
            .update({'trusted': false})
            .eq('id', m.id);
        _reload();
      } catch (e) {
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(friendlyError(e, context.l.couldNotUpdate)),
            backgroundColor: AppColors.expired,
          ),
        );
      }
    }
  }

  static IconData _sectionIcon(RecipeSection? s) => switch (s?.kind) {
    null => Icons.kitchen_rounded,
    RecipeSectionKind.own => Icons.bookmark_rounded,
    RecipeSectionKind.auto => Icons.category_outlined,
    RecipeSectionKind.usual => Icons.repeat_rounded,
    RecipeSectionKind.meal =>
      s!.id == 'other'
          ? Icons.restaurant_rounded
          : s.id == 'freezer'
          ? Icons.ac_unit_rounded
          : mealTypeIcon(s.id),
  };

  void _openPantryIdeas() => Navigator.of(context).push(
    MaterialPageRoute(
      builder: (_) => const DiscoverRecipesScreen(pantryMode: true),
    ),
  );

  /// El resto de categorías (desayuno, cena, rápidas…) en una hoja, con los
  /// mismos círculos de siempre. Se combinan entre sí.
  Future<void> _openMoreFilters(List<Recipe> recipes) => showModalBottomSheet(
    context: context,
    backgroundColor: AppColors.cream,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadius.lg)),
    ),
    builder: (ctx) => StatefulBuilder(
      builder: (ctx, setSheet) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(4, 0, 4, 14),
                child: Text(
                  context.l.recFilterTitle,
                  style: AppTextStyles.sheetTitle,
                ),
              ),
              RecipeCategoryChips(
                recipes: recipes,
                selectedSet: _filters,
                showAll: true,
                onToggle: (k) {
                  _toggleFilter(k);
                  setSheet(() {});
                },
              ),
              const SizedBox(height: 12),
              Align(
                alignment: Alignment.centerRight,
                child: FilledButton(
                  onPressed: () => Navigator.of(ctx).pop(),
                  child: Text(context.l.recFilterDone),
                ),
              ),
            ],
          ),
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    return HideFabOnScroll(
      child: Scaffold(
        backgroundColor: AppColors.cream,
        appBar: widget.embedded
            ? null
            : AppBar(
                title: Text(context.l.recTitle),
                backgroundColor: AppColors.cream,
                elevation: 0,
              ),
        floatingActionButton: widget.embedded
            ? null
            : HideFabOnScroll.fab(
                FloatingActionButton.extended(
                  heroTag: 'fab-recipes',
                  onPressed: _openAdd,
                  icon: const Icon(Icons.add),
                  label: Text(
                    context.l.recNew,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
        body: FadeFutureBuilder<_RecipesData>(
          future: _future,
          builder: (context, snapshot) {
            if (!snapshot.hasData &&
                snapshot.connectionState == ConnectionState.waiting) {
              return const RecipesSkeleton();
            }
            if (snapshot.hasError) {
              return _ErrorState(
                message: friendlyError(snapshot.error, context.l.recLoadError),
                onRetry: _reload,
              );
            }
            final data = snapshot.data!;
            _pantry = data.pantry;
            _eaten = data.eaten;
            _collections = data.collections;
            _sectionPrefs = data.sectionPrefs;
            final allRecipes = data.recipes;
            _all = allRecipes;
            final perMeal = data.profile?.caloriesPerMeal;

            if (allRecipes.isEmpty) {
              return EmptyState(
                image: 'assets/images/vacio_recetas.png',
                title: context.l.recEmptyTitle,
                message: context.l.recEmptyHint,
                actionLabel: context.l.recNew,
                onAction: _openAdd,
                secondaryLabel: context.l.recIdeas,
                onSecondary: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) =>
                        const DiscoverRecipesScreen(pantryMode: true),
                  ),
                ),
              );
            }

            final ready = readyToCook(allRecipes, _pantry);
            final suggestion = collectionSuggestion(
              recipes: allRecipes,
              collections: _collections,
              prefs: _sectionPrefs,
              names: context.l.recAutoName,
            );
            final browsing =
                _query.trim().isNotEmpty || _filters.isNotEmpty || _onlyReady;
            final found = browsing
                ? browseRecipes(
                    allRecipes,
                    query: _query,
                    categories: _filters,
                    onlyReady: _onlyReady,
                    pantry: _pantry,
                    sort: _sort,
                  )
                : const <Recipe>[];

            return CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: _SearchBar(
                    controller: _searchCtrl,
                    onChanged: (v) => setState(() => _query = v),
                    onClear: () => setState(() {
                      _searchCtrl.clear();
                      _query = '';
                    }),
                    // Añadir receta va por el + de abajo, como en toda la app.
                    onAdd: null,
                  ),
                ),
                SliverToBoxAdapter(
                  child: _QuickFilters(
                    recipes: allRecipes,
                    readyCount: ready.length,
                    onlyReady: _onlyReady,
                    filters: _filters,
                    onReady: () {
                      HapticFeedback.selectionClick();
                      if (ready.isEmpty && !_onlyReady) {
                        _openPantryIdeas();
                      } else {
                        setState(() => _onlyReady = !_onlyReady);
                      }
                    },
                    onToggle: _toggleFilter,
                    onMore: () => _openMoreFilters(allRecipes),
                    trailing: browsing
                        ? null
                        : _BookBar(
                            onOrganize: _openOrganize,
                            photos: _photos,
                            onPhotos: _setPhotos,
                          ),
                  ),
                ),
                if (browsing)
                  SliverToBoxAdapter(
                    child: _ResultsBar(
                      count: found.length,
                      sort: _sort,
                      onSort: _setSort,
                      onClear: () => setState(() {
                        _searchCtrl.clear();
                        _query = '';
                        _filters.clear();
                        _onlyReady = false;
                      }),
                    ),
                  ),
                if (browsing && _onlyReady)
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(8, 0, 8, 4),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: TextButton.icon(
                          onPressed: _openPantryIdeas,
                          icon: const Icon(Icons.restaurant_rounded, size: 18),
                          label: Text(context.l.recWhatToCook),
                        ),
                      ),
                    ),
                  ),
                if (!browsing) ...[
                  if (suggestion != null)
                    SliverToBoxAdapter(
                      child: _SuggestionCard(
                        image: () {
                          final first = autoGroupRecipes(
                            allRecipes,
                          )[suggestion]!.first;
                          return platoImageFor(first.title, first.mealTypes);
                        }(),
                        text: context.l.recSuggestText(
                          autoGroupRecipes(allRecipes)[suggestion]!.length,
                          context.l.recAutoName(suggestion),
                        ),
                        onCreate: () => _makeOwn(
                          context.l.recAutoName(suggestion),
                          autoGroupRecipes(allRecipes)[suggestion]!,
                          fromAuto: suggestion,
                        ),
                        onLater: () => _dismissSuggestion(suggestion),
                      ),
                    ),
                  ..._sections(allRecipes, perMeal),
                  if (data.readyMeals.isNotEmpty)
                    ..._readyMealsSection(data.readyMeals),
                  const SliverToBoxAdapter(child: SizedBox(height: 120)),
                ] else if (found.isEmpty)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: _NoSearchResults(query: _query.trim()),
                  )
                else if (_photos)
                  _grid(found, perMeal, scopeKey: 'search', bottom: 120)
                else
                  SliverPadding(
                    padding: const EdgeInsets.only(bottom: 120),
                    sliver: SliverToBoxAdapter(child: _rows(found)),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

/// Encima de los resultados: cuántas recetas hay, cómo ordenarlas y un botón
/// para volver al recetario completo.
class _ResultsBar extends StatelessWidget {
  const _ResultsBar({
    required this.count,
    required this.sort,
    required this.onSort,
    required this.onClear,
  });

  final int count;
  final RecipeSort sort;
  final ValueChanged<RecipeSort> onSort;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    String label(RecipeSort s) => switch (s) {
      RecipeSort.recent => context.l.recSortRecent,
      RecipeSort.az => context.l.recSortAz,
      RecipeSort.fastest => context.l.recSortFastest,
      RecipeSort.lightest => context.l.recSortLightest,
    };
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 8, 8),
      child: Row(
        children: [
          Expanded(
            child: Text(
              context.l.recCount(count),
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
              ),
            ),
          ),
          PopupMenuButton<RecipeSort>(
            tooltip: context.l.recSort,
            initialValue: sort,
            onSelected: onSort,
            color: AppColors.cream,
            itemBuilder: (_) => [
              for (final s in RecipeSort.values)
                PopupMenuItem(value: s, child: Text(label(s))),
            ],
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.swap_vert_rounded, color: AppColors.inkMuted),
                  const SizedBox(width: 4),
                  Text(
                    label(sort),
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppColors.inkMuted,
                    ),
                  ),
                ],
              ),
            ),
          ),
          IconButton(
            onPressed: onClear,
            tooltip: context.l.recClearFilters,
            icon: Icon(Icons.close_rounded, color: AppColors.inkMuted),
          ),
        ],
      ),
    );
  }
}

/// Título de una sección del recetario: icono, nombre, etiqueta
/// "Automática" si la agrupa la app, cuántas recetas hay, flecha de plegar y
/// su menú. Se pliega o abre con un toque; plegada es una tarjeta baja con
/// las fotos de sus primeras recetas, como la entrada de un índice.
class _SectionHeader extends StatelessWidget {
  const _SectionHeader({
    required this.icon,
    required this.title,
    required this.count,
    required this.open,
    required this.onToggle,
    this.preview = const [],
    this.tag,
    this.onMenu,
  });

  final IconData icon;
  final String title;
  final int count;
  final bool open;
  final VoidCallback onToggle;
  final List<Recipe> preview;
  final String? tag;
  final VoidCallback? onMenu;

  /// Estilo cálido: el nombre, cuántas hay y la flecha, sin tarjeta.
  Widget _warm(BuildContext context) => Semantics(
    button: true,
    expanded: open,
    label: title,
    child: InkWell(
      onTap: onToggle,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 4, 4),
        child: Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  Flexible(
                    child: Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: AppTextStyles.headline,
                    ),
                  ),
                  const SizedBox(width: 8),
                  RowValue('$count'),
                ],
              ),
            ),
            if (onMenu != null)
              IconButton(
                tooltip: context.l.recSecMenu,
                onPressed: onMenu,
                icon: Icon(Icons.more_horiz_rounded, color: AppColors.inkMuted),
              ),
            SizedBox.square(
              dimension: 40,
              child: AnimatedRotation(
                turns: open ? 0.5 : 0,
                duration: const Duration(milliseconds: 180),
                child: Icon(Icons.expand_more_rounded, color: AppColors.ink),
              ),
            ),
          ],
        ),
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    if (AppColors.warm) return _warm(context);
    final row = Row(
      children: [
        Icon(icon, size: 20, color: AppColors.inkMuted),
        const SizedBox(width: 8),
        Expanded(
          child: Row(
            children: [
              Flexible(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.headline.copyWith(
                    fontSize: open ? 20 : 18,
                  ),
                ),
              ),
              if (tag != null && open) ...[
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 7,
                    vertical: 2,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.sageBg,
                    borderRadius: BorderRadius.circular(AppRadius.sm),
                  ),
                  child: Text(
                    tag!.sentenceCase,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      color: AppColors.sage,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(width: 8),
        if (!open && preview.isNotEmpty) ...[
          _PhotoStack(recipes: preview),
          const SizedBox(width: 10),
        ],
        Text(
          '$count',
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: AppColors.inkMuted,
          ),
        ),
        const SizedBox(width: 2),
        AnimatedRotation(
          turns: open ? 0.5 : 0,
          duration: const Duration(milliseconds: 180),
          child: Icon(
            Icons.expand_more_rounded,
            color: AppColors.inkMuted,
            size: 22,
          ),
        ),
        if (onMenu != null)
          IconButton(
            tooltip: context.l.recSecMenu,
            visualDensity: VisualDensity.compact,
            onPressed: onMenu,
            icon: Icon(Icons.more_horiz_rounded, color: AppColors.inkMuted),
          )
        else
          const SizedBox(width: 8),
      ],
    );
    return Semantics(
      button: true,
      expanded: open,
      label: title,
      child: Padding(
        padding: open
            ? const EdgeInsets.fromLTRB(16, 14, 4, 6)
            : const EdgeInsets.fromLTRB(16, 8, 16, 0),
        child: open
            ? InkWell(
                onTap: onToggle,
                borderRadius: BorderRadius.circular(AppRadius.md),
                child: Padding(
                  padding: const EdgeInsets.only(left: 4),
                  child: row,
                ),
              )
            : Material(
                color: AppColors.card,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  side: BorderSide(color: AppColors.panelEdge),
                ),
                clipBehavior: Clip.antiAlias,
                child: InkWell(
                  onTap: onToggle,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(12, 6, 0, 6),
                    child: row,
                  ),
                ),
              ),
      ),
    );
  }
}

/// Fotos pequeñas superpuestas de las primeras recetas de una sección.
class _PhotoStack extends StatelessWidget {
  const _PhotoStack({required this.recipes});
  final List<Recipe> recipes;

  @override
  Widget build(BuildContext context) {
    const size = 30.0, step = 20.0;
    return ExcludeSemantics(
      child: SizedBox(
        width: size + step * (recipes.length - 1),
        height: size,
        child: Stack(
          children: [
            for (final (i, r) in recipes.indexed)
              Positioned(
                left: step * i,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(AppRadius.md),
                    border: Border.all(color: AppColors.card, width: 2),
                  ),
                  child: RecipeImage(
                    recipe: r,
                    width: size - 4,
                    height: size - 4,
                    radius: 8,
                    cacheWidth: 96,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Sección propia aún vacía: explica cómo llenarla y lleva a elegir recetas.
class _EmptySectionCard extends StatelessWidget {
  const _EmptySectionCard({required this.onAdd});
  final VoidCallback onAdd;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(context.l.recSecEmpty, style: AppTextStyles.bodyMuted),
            const SizedBox(height: 6),
            TextButton.icon(
              onPressed: onAdd,
              style: TextButton.styleFrom(
                foregroundColor: AppColors.ink,
                padding: EdgeInsets.zero,
                textStyle: const TextStyle(fontWeight: FontWeight.w700),
              ),
              icon: const Icon(Icons.playlist_add_rounded),
              label: Text(context.l.recSecAddRecipes),
            ),
          ],
        ),
      ),
    );
  }
}

/// "Tienes 6 recetas de cuchara: ¿las juntamos?": propone convertir una
/// agrupación automática en una sección propia.
class _SuggestionCard extends StatelessWidget {
  const _SuggestionCard({
    required this.image,
    required this.text,
    required this.onCreate,
    required this.onLater,
  });

  final String image;
  final String text;
  final VoidCallback onCreate;
  final VoidCallback onLater;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.warm ? AppColors.card : AppColors.goldBg,
          borderRadius: BorderRadius.circular(AppRadius.lg),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(AppRadius.md),
              child: Image.asset(
                image,
                width: 56,
                height: 56,
                fit: BoxFit.cover,
                cacheWidth: 168,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(text, style: AppTextStyles.body),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      if (AppColors.warm)
                        OutlinedButton(
                          onPressed: onCreate,
                          child: Text(context.l.recSuggestCreate),
                        )
                      else
                        FilledButton(
                          onPressed: onCreate,
                          style: FilledButton.styleFrom(
                            visualDensity: VisualDensity.compact,
                          ),
                          child: Text(context.l.recSuggestCreate),
                        ),
                      TextButton(
                        onPressed: onLater,
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.inkMuted,
                          visualDensity: VisualDensity.compact,
                        ),
                        child: Text(context.l.recSuggestLater),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// "TU RECETARIO · Lista | Fotos · Organizar": encima de las secciones.
class _BookBar extends StatelessWidget {
  const _BookBar({
    required this.onOrganize,
    required this.photos,
    required this.onPhotos,
  });
  final VoidCallback onOrganize;
  final bool photos;
  final ValueChanged<bool> onPhotos;

  @override
  Widget build(BuildContext context) {
    if (AppColors.warm) {
      return PopupMenuButton<int>(
        tooltip: context.l.moreOptions,
        icon: Icon(Icons.more_vert_rounded, color: AppColors.ink),
        onSelected: (v) => switch (v) {
          0 => onPhotos(true),
          1 => onPhotos(false),
          _ => onOrganize(),
        },
        itemBuilder: (_) => [
          for (final (i, label) in [
            context.l.recViewPhotos,
            context.l.recViewList,
          ].indexed)
            CheckedPopupMenuItem(
              value: i,
              checked: photos == (i == 0),
              child: Text(label),
            ),
          const PopupMenuDivider(),
          PopupMenuItem(
            value: 2,
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.swap_vert_rounded),
              title: Text(context.l.recOrganize),
            ),
          ),
        ],
      );
    }
    Widget option(String label, bool value) {
      final on = photos == value;
      return Semantics(
        button: true,
        selected: on,
        child: GestureDetector(
          onTap: () {
            if (!on) {
              HapticFeedback.selectionClick();
              onPhotos(value);
            }
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            constraints: const BoxConstraints(minHeight: 32),
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: on ? AppColors.card : Colors.transparent,
              borderRadius: BorderRadius.circular(AppRadius.sm),
              boxShadow: on ? AppElevation.level1 : null,
            ),
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: on ? AppColors.ink : AppColors.inkMuted,
              ),
            ),
          ),
        ),
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: AppColors.cardEdge.withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(AppRadius.md),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              option(context.l.recViewList, false),
              option(context.l.recViewPhotos, true),
            ],
          ),
        ),
        PopupMenuButton<int>(
          tooltip: context.l.moreOptions,
          icon: Icon(Icons.more_vert_rounded, color: AppColors.ink),
          onSelected: (_) => onOrganize(),
          itemBuilder: (_) => [
            PopupMenuItem(value: 0, child: Text(context.l.recOrganize)),
          ],
        ),
      ],
    );
  }
}

/// Fila de filtros rápidos bajo el buscador: "Con lo que tengo", Favoritas
/// y "Más" (el resto de categorías en una hoja). Botones pequeños en fila,
/// sin deslizar, para que la parte de arriba ocupe poco.
class _QuickFilters extends StatelessWidget {
  const _QuickFilters({
    required this.recipes,
    required this.readyCount,
    required this.onlyReady,
    required this.filters,
    required this.onReady,
    required this.onToggle,
    required this.onMore,
    this.trailing,
  });

  /// Lista/Fotos y Organizar, en la misma fila que los filtros.
  final Widget? trailing;
  final List<Recipe> recipes;
  final int readyCount;
  final bool onlyReady;
  final Set<String> filters;
  final VoidCallback onReady;
  final ValueChanged<String> onToggle;
  final VoidCallback onMore;

  @override
  Widget build(BuildContext context) {
    final hasFavorites = recipes.any((r) => r.isFavorite);
    final others = filters.where((f) => f != 'favorites').toList();
    return Padding(
      padding: EdgeInsets.fromLTRB(16, 6, trailing == null ? 16 : 4, 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _FilterPill(
                  image: 'assets/images/cat_comida.png',
                  label: context.l.recFilterReady,
                  count: readyCount > 0 ? readyCount : null,
                  selected: onlyReady,
                  green: true,
                  onTap: onReady,
                ),
                if (hasFavorites || filters.contains('favorites'))
                  _FilterPill(
                    image: recipeCategoryImage('favorites'),
                    icon: AppColors.warm
                        ? filters.contains('favorites')
                              ? Icons.favorite_rounded
                              : Icons.favorite_border_rounded
                        : null,
                    label: context.l.recFavorites,
                    selected: filters.contains('favorites'),
                    onTap: () {
                      HapticFeedback.selectionClick();
                      onToggle('favorites');
                    },
                  ),
                for (final f in others)
                  _FilterPill(
                    image: recipeCategoryImage(f),
                    label: recipeCategoryLabel(context, f),
                    selected: true,
                    onTap: () {
                      HapticFeedback.selectionClick();
                      onToggle(f);
                    },
                  ),
                _FilterPill(
                  label: context.l.recMore,
                  icon: Icons.tune_rounded,
                  selected: false,
                  onTap: onMore,
                ),
              ],
            ),
          ),
          ?trailing,
        ],
      ),
    );
  }
}

class _FilterPill extends StatelessWidget {
  const _FilterPill({
    required this.label,
    required this.selected,
    required this.onTap,
    this.image,
    this.count,
    this.icon,
    this.green = false,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final String? image;
  final int? count;

  /// Solo icono (con [label] para lectores de pantalla y tooltip).
  final IconData? icon;
  final bool green;

  /// Estilo cálido: botón blanco liso; elegido, en tinta.
  Widget _warm(BuildContext context) {
    final fg = selected ? AppColors.cream : AppColors.ink;
    final button = Semantics(
      button: true,
      selected: selected,
      label: count == null ? label : '$label, $count',
      excludeSemantics: true,
      child: Material(
        color: selected ? AppColors.ink : AppColors.card,
        shape: RoundedRectangleBorder(
          borderRadius: AppRadius.mdRadius,
          side: BorderSide(color: selected ? AppColors.ink : AppColors.control),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 44, minWidth: 48),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 13),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null)
                    Icon(icon, size: 22, color: fg)
                  else
                    Text(label, style: AppFonts.sans(fontSize: 15, color: fg)),
                  if (selected && icon == null) ...[
                    const SizedBox(width: 6),
                    Icon(Icons.close_rounded, size: 18, color: fg),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
    return icon == null ? button : Tooltip(message: label, child: button);
  }

  @override
  Widget build(BuildContext context) {
    if (AppColors.warm) return _warm(context);
    final fg = selected
        ? AppColors.onTerracotta
        : green
        ? AppColors.sage
        : AppColors.ink;
    final bg = selected
        ? (green ? AppColors.sage : AppColors.ink)
        : green
        ? AppColors.sageBg
        : AppColors.card;
    final pill = Semantics(
      button: true,
      selected: selected,
      label: count == null ? label : '$label, $count',
      excludeSemantics: true,
      child: Material(
        color: bg,
        shape: StadiumBorder(
          side: BorderSide(
            color: selected
                ? bg
                : green
                ? AppColors.sage.withValues(alpha: 0.3)
                : AppColors.cardEdge,
          ),
        ),
        child: InkWell(
          onTap: onTap,
          customBorder: const StadiumBorder(),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 40),
            child: Padding(
              padding: icon != null
                  ? const EdgeInsets.symmetric(horizontal: 10)
                  : EdgeInsets.fromLTRB(image == null ? 14 : 4, 4, 11, 4),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) Icon(icon, size: 20, color: fg),
                  if (image != null) ...[
                    Container(
                      width: 26,
                      height: 26,
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        color: AppColors.cream,
                        shape: BoxShape.circle,
                      ),
                      child: Image.asset(image!, cacheWidth: 84),
                    ),
                    const SizedBox(width: 7),
                  ],
                  if (icon == null)
                    Text(
                      label,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: fg,
                      ),
                    ),
                  if (count != null) ...[
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 6,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: selected
                            ? AppColors.onTerracotta
                            : AppColors.sage,
                        borderRadius: AppRadius.pillRadius,
                      ),
                      child: Text(
                        '$count',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          color: selected
                              ? AppColors.sage
                              : AppColors.onTerracotta,
                        ),
                      ),
                    ),
                  ],
                  if (selected && image != null && !green) ...[
                    const SizedBox(width: 4),
                    Icon(Icons.close_rounded, size: 16, color: fg),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
    return icon == null ? pill : Tooltip(message: label, child: pill);
  }
}

/// "Ver las N ›" al pie de una sección: abre la sección entera.
class _SeeAllButton extends StatelessWidget {
  const _SeeAllButton({required this.count, required this.onTap});
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: const BorderRadius.vertical(
        bottom: Radius.circular(AppRadius.lg),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              context.l.recSeeAll(count),
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 15,
                color: AppColors.ink,
              ),
            ),
            Icon(Icons.chevron_right_rounded, size: 20, color: AppColors.ink),
          ],
        ),
      ),
    );
  }
}

/// Receta en una fila: foto pequeña, nombre, tiempo y kcal, aviso de
/// despensa y favorita. Pulsación larga = menú rápido.
class _RecipeRow extends StatelessWidget {
  const _RecipeRow({
    required this.recipe,
    required this.onTap,
    required this.onLongPress,
    required this.onToggleFavorite,
    this.missing,
  });

  final Recipe recipe;
  final int? missing;
  final VoidCallback onTap;
  final VoidCallback onLongPress;
  final VoidCallback onToggleFavorite;

  @override
  Widget build(BuildContext context) {
    final meta = [
      if (recipe.totalTimeMinutes != null) '${recipe.totalTimeMinutes} min',
      if (recipe.calories != null) '${recipe.calories} kcal',
    ].join(' · ');
    return Semantics(
      button: true,
      label: recipe.title,
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(10, 8, 4, 8),
          child: Row(
            children: [
              RecipeImage(
                recipe: recipe,
                width: 54,
                height: 54,
                radius: AppRadius.sm,
                cacheWidth: 162,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      shoppingCleanName(recipe.title),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: AppColors.warm
                          ? AppFonts.sans(
                              fontSize: 17,
                              height: 1.2,
                              color: AppColors.ink,
                            )
                          : AppTextStyles.titleSmall.copyWith(
                              fontSize: 15,
                              height: 1.2,
                            ),
                    ),
                    if (meta.isNotEmpty || missing == 0 || recipe.freezesWell)
                      Padding(
                        padding: const EdgeInsets.only(top: 3),
                        child: Row(
                          children: [
                            if (meta.isNotEmpty)
                              Flexible(
                                child: Text(
                                  meta,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: AppTextStyles.numeric(
                                    AppTextStyles.labelMuted,
                                  ),
                                ),
                              ),
                            if (missing == 0) ...[
                              const SizedBox(width: 8),
                              Icon(
                                Icons.check_circle_rounded,
                                size: 14,
                                color: AppColors.sage,
                              ),
                              const SizedBox(width: 3),
                              Text(
                                context.l.recHaveAll,
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.sage,
                                ),
                              ),
                            ],
                            if (recipe.freezesWell) ...[
                              const SizedBox(width: 8),
                              Tooltip(
                                message: context.l.rdFreezable,
                                child: Icon(
                                  Icons.ac_unit_rounded,
                                  size: 14,
                                  color: AppColors.frost,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              IconButton(
                tooltip: recipe.isFavorite
                    ? context.l.recUnfavorite
                    : context.l.recFavorite,
                onPressed: onToggleFavorite,
                icon: Icon(
                  recipe.isFavorite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  size: 22,
                  color: recipe.isFavorite
                      ? AppColors.terracotta
                      : AppColors.inkMuted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Una sección del recetario entera, en su propia página: cuadrícula de 3
/// columnas y orden. Se actualiza sola cuando el recetario se recarga.
class _RecipeSectionPage extends StatefulWidget {
  const _RecipeSectionPage({
    required this.title,
    required this.data,
    required this.resolve,
    required this.card,
  });

  final String title;
  final ValueListenable<_RecipesData?> data;
  final List<Recipe> Function(_RecipesData) resolve;
  final Widget Function(Recipe recipe, String heroTag) card;

  @override
  State<_RecipeSectionPage> createState() => _RecipeSectionPageState();
}

class _RecipeSectionPageState extends State<_RecipeSectionPage> {
  // null = el orden del recetario (favoritas y las que más hacéis primero).
  RecipeSort? _sort;

  @override
  Widget build(BuildContext context) {
    String label(RecipeSort? s) => switch (s) {
      null => context.l.recSortUsual,
      RecipeSort.recent => context.l.recSortRecent,
      RecipeSort.az => context.l.recSortAz,
      RecipeSort.fastest => context.l.recSortFastest,
      RecipeSort.lightest => context.l.recSortLightest,
    };
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        backgroundColor: AppColors.cream,
        elevation: 0,
        title: Text(widget.title),
      ),
      body: ValueListenableBuilder<_RecipesData?>(
        valueListenable: widget.data,
        builder: (context, data, _) {
          final base = data == null ? const <Recipe>[] : widget.resolve(data);
          // Más nuevas = orden de carga (created_at desc).
          final order = {
            for (final (i, r) in (data?.recipes ?? const <Recipe>[]).indexed)
              r.id: i,
          };
          final recipes = switch (_sort) {
            null => base,
            RecipeSort.recent => [
              ...base,
            ]..sort((a, b) => (order[a.id] ?? 0).compareTo(order[b.id] ?? 0)),
            final s => browseRecipes(base, sort: s),
          };
          return CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 0, 8, 4),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          context.l.recCount(recipes.length),
                          style: AppTextStyles.labelMuted,
                        ),
                      ),
                      PopupMenuButton<RecipeSort?>(
                        tooltip: context.l.recSort,
                        initialValue: _sort,
                        onSelected: (s) => setState(() => _sort = s),
                        color: AppColors.cream,
                        itemBuilder: (_) => [
                          for (final s in <RecipeSort?>[
                            null,
                            ...RecipeSort.values,
                          ])
                            PopupMenuItem(value: s, child: Text(label(s))),
                        ],
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 10,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.swap_vert_rounded,
                                color: AppColors.inkMuted,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                label(_sort),
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.inkMuted,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(14, 4, 14, 32),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 0.64,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, i) => widget.card(
                      recipes[i],
                      'recipe-photo-section-${recipes[i].id}',
                    ),
                    childCount: recipes.length,
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _RecipesData {
  final List<String> pantry;
  final List<Recipe> recipes;
  final NutritionProfile? profile;
  final Map<String, int> eaten;
  final List<ReadyMeal> readyMeals;
  final List<RecipeCollection> collections;
  final Map<String, RecipeSectionPref> sectionPrefs;
  _RecipesData({
    required this.recipes,
    this.profile,
    this.pantry = const [],
    this.eaten = const {},
    this.readyMeals = const [],
    this.collections = const [],
    this.sectionPrefs = const {},
  });
}

/// Tarjeta editorial de receta en cuadrícula de 2 columnas: foto protagonista
/// arriba con insignia de despensa y botón flotante de favorita, y título +
/// metadatos limpios debajo.
class _RecipeCard extends StatelessWidget {
  final Recipe recipe;
  final int? caloriesPerMeal;
  final String? heroTag;
  final VoidCallback? onTap;
  final VoidCallback? onToggleFavorite;
  final VoidCallback? onLongPress;

  /// Ingredientes que faltan en casa (null = no se sabe).
  final int? missing;

  /// Más pequeña, para la cuadrícula de 3 de una sección entera.
  final bool compact;

  const _RecipeCard({
    required this.recipe,
    this.compact = false,
    this.caloriesPerMeal,
    this.missing,
    this.heroTag,
    this.onTap,
    this.onToggleFavorite,
    this.onLongPress,
  });

  @override
  Widget build(BuildContext context) {
    final meta = [
      if (recipe.totalTimeMinutes != null) '${recipe.totalTimeMinutes} min',
      if (recipe.calories != null && !compact) '${recipe.calories} kcal',
    ].join(' · ');

    final photo = RecipeImage(
      recipe: recipe,
      height: double.infinity,
      radius: 0,
      cacheWidth: RecipeImage.gridCacheWidth,
    );
    final picture = heroTag == null
        ? photo
        : Hero(
            tag: heroTag!,
            flightShuttleBuilder: recipeHeroFlightShuttle(
              recipe,
              startRadius: AppColors.warm ? AppRadius.md : AppRadius.lg,
              endRadius: 0,
              cacheWidth: RecipeImage.gridCacheWidth,
            ),
            child: photo,
          );
    if (AppColors.warm) return _warm(context, picture);

    return Semantics(
      button: true,
      label: recipe.title,
      child: Container(
        decoration: AppTheme.surfaceDecoration(radius: AppRadius.lg),
        child: Material(
          color: AppColors.card,
          borderRadius: AppRadius.lgRadius,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: onTap,
            onLongPress: onLongPress,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      picture,
                      if ((missing != null && missing! <= 1) ||
                          recipe.freezesWell)
                        Positioned(
                          top: 8,
                          left: 8,
                          right: 48,
                          child: Wrap(
                            spacing: 4,
                            runSpacing: 4,
                            children: [
                              if (missing != null && missing! <= 1)
                                _HomeStockPill(missing: missing!),
                              if (recipe.freezesWell)
                                Tooltip(
                                  message: context.l.rdFreezable,
                                  child: Container(
                                    width: 24,
                                    height: 24,
                                    decoration: BoxDecoration(
                                      color: AppColors.card.withValues(
                                        alpha: 0.92,
                                      ),
                                      shape: BoxShape.circle,
                                    ),
                                    child: Icon(
                                      Icons.ac_unit_rounded,
                                      size: 13,
                                      color: AppColors.frost,
                                    ),
                                  ),
                                ),
                            ],
                          ),
                        ),
                      Positioned(
                        top: 8,
                        right: 8,
                        child: Tooltip(
                          message: recipe.isFavorite
                              ? context.l.recUnfavorite
                              : context.l.recFavorite,
                          child: DecoratedBox(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              boxShadow: AppElevation.level1,
                            ),
                            child: Material(
                              color: AppColors.card.withValues(alpha: 0.92),
                              shape: const CircleBorder(),
                              child: InkWell(
                                customBorder: const CircleBorder(),
                                onTap: onToggleFavorite,
                                child: SizedBox(
                                  width: compact ? 30 : 34,
                                  height: compact ? 30 : 34,
                                  child: Icon(
                                    recipe.isFavorite
                                        ? Icons.favorite_rounded
                                        : Icons.favorite_border_rounded,
                                    color: recipe.isFavorite
                                        ? AppColors.terracotta
                                        : AppColors.ink,
                                    size: compact ? 16 : 18,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: compact
                      ? const EdgeInsets.fromLTRB(9, 8, 9, 9)
                      : const EdgeInsets.fromLTRB(12, 10, 12, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        // Sin marcas en el título (Hacendado…).
                        shoppingCleanName(recipe.title),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: AppTextStyles.titleSmall.copyWith(
                          fontSize: compact ? 13 : 14.5,
                          height: 1.2,
                        ),
                      ),
                      if (meta.isNotEmpty) ...[
                        SizedBox(height: compact ? 4 : 6),
                        Row(
                          children: [
                            Icon(
                              Icons.schedule_rounded,
                              size: 13,
                              color: AppColors.inkMuted,
                            ),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                meta,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppTextStyles.numeric(
                                  AppTextStyles.labelMuted,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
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

  /// Estilo cálido: la foto manda, con el tiempo y el corazón encima y el
  /// nombre debajo, sin tarjeta alrededor.
  Widget _warm(BuildContext context, Widget picture) {
    final minutes = recipe.totalTimeMinutes;
    final have = missing != null && missing! <= 1;
    Widget chip(List<Widget> children) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: AppRadius.smRadius,
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: children),
    );
    final small = AppTextStyles.numeric(
      AppFonts.sans(fontSize: 13, color: AppColors.ink),
    );
    return Semantics(
      button: true,
      label: recipe.title,
      child: InkWell(
        onTap: onTap,
        onLongPress: onLongPress,
        borderRadius: AppRadius.mdRadius,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: AppRadius.mdRadius,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    picture,
                    Positioned(
                      top: 6,
                      left: 6,
                      right: 50,
                      child: Wrap(
                        spacing: 4,
                        runSpacing: 4,
                        children: [
                          if (minutes != null)
                            chip([Text('$minutes min', style: small)]),
                          if (have)
                            chip([
                              Text(
                                missing == 0
                                    ? context.l.recHaveAll
                                    : context.l.recMissingOne,
                                style: small,
                              ),
                            ]),
                          if (recipe.freezesWell && !compact)
                            Tooltip(
                              message: context.l.rdFreezable,
                              child: chip([
                                Icon(
                                  Icons.ac_unit_rounded,
                                  size: 17,
                                  color: AppColors.frost,
                                ),
                              ]),
                            ),
                        ],
                      ),
                    ),
                    Positioned(
                      top: 0,
                      right: 0,
                      child: Tooltip(
                        message: recipe.isFavorite
                            ? context.l.recUnfavorite
                            : context.l.recFavorite,
                        child: InkResponse(
                          onTap: onToggleFavorite,
                          radius: 24,
                          child: Padding(
                            padding: const EdgeInsets.all(6),
                            child: Container(
                              width: compact ? 32 : 36,
                              height: compact ? 32 : 36,
                              decoration: BoxDecoration(
                                color: AppColors.card,
                                borderRadius: AppRadius.smRadius,
                              ),
                              child: Icon(
                                recipe.isFavorite
                                    ? Icons.favorite_rounded
                                    : Icons.favorite_border_rounded,
                                color: recipe.isFavorite
                                    ? AppColors.terracotta
                                    : AppColors.ink,
                                size: 20,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              shoppingCleanName(recipe.title),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppFonts.sans(
                fontSize: compact ? 13 : 15,
                height: 1.25,
                color: AppColors.ink,
              ),
            ),
            if (recipe.calories != null && !compact)
              Text(
                '${recipe.calories} kcal',
                style: AppTextStyles.numeric(
                  AppFonts.sans(fontSize: 13, color: AppColors.inkMuted),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// Estado de error con botón de reintento, en la paleta cozy.
class _ErrorState extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorState({required this.message, required this.onRetry});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const MiauCharacter(mood: MiauMood.worried, size: 110),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: AppColors.ink.withValues(alpha: 0.75),
              ),
            ),
            const SizedBox(height: 20),
            OutlinedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(context.l.retry),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.ink,
                side: BorderSide(color: AppColors.cardEdge, width: 1.4),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Buscador de recetas: campo de texto cozy con icono de lupa, botón de
/// limpiar y acceso compacto a nueva receta cuando la vista va embebida.
class _SearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;
  final VoidCallback? onAdd;

  const _SearchBar({
    required this.controller,
    required this.onChanged,
    required this.onClear,
    this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    final field = DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.md),
        boxShadow: AppElevation.level1,
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        textInputAction: TextInputAction.search,
        style: TextStyle(color: AppColors.ink, fontSize: 15),
        textAlignVertical: TextAlignVertical.center,
        decoration: InputDecoration(
          hintText: context.l.recSearchHint,
          hintStyle: TextStyle(color: AppColors.ink.withValues(alpha: 0.45)),
          prefixIcon: Icon(Icons.search_rounded, color: AppColors.inkMuted),
          suffixIcon: controller.text.isEmpty
              ? null
              : IconButton(
                  icon: Icon(Icons.close_rounded, color: AppColors.inkMuted),
                  onPressed: onClear,
                  tooltip: context.l.clear,
                ),
          filled: true,
          fillColor: AppColors.card,
          contentPadding: const EdgeInsets.symmetric(vertical: 2),
          enabledBorder: SoftInputBorder(
            borderRadius: BorderRadius.circular(AppRadius.md),
            borderSide: BorderSide(color: AppColors.cardEdge, width: 1),
          ),
          focusedBorder: SoftInputBorder(
            borderRadius: BorderRadius.circular(AppRadius.md),
            borderSide: BorderSide(color: AppColors.terracotta, width: 1.6),
          ),
        ),
      ),
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Row(
        children: [
          Expanded(child: field),
          if (onAdd != null) ...[
            const SizedBox(width: 10),
            Tooltip(
              message: context.l.recNew,
              child: Material(
                color: AppColors.card,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  side: BorderSide(color: AppColors.panelEdge),
                ),
                child: InkWell(
                  onTap: () {
                    HapticFeedback.lightImpact();
                    onAdd!();
                  },
                  borderRadius: BorderRadius.circular(AppRadius.md),
                  child: SizedBox(
                    width: 48,
                    height: 48,
                    child: Icon(
                      Icons.add_rounded,
                      color: AppColors.ink,
                      size: 24,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Estado cuando el buscador no encuentra ninguna receta con ese texto.
class _NoSearchResults extends StatelessWidget {
  final String query;
  const _NoSearchResults({required this.query});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CatGlow(
              child: Image.asset(
                'assets/images/vacio_busqueda.png',
                width: 120,
                height: 120,
                cacheWidth: 360,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              query.isEmpty
                  ? context.l.recNoFilter
                  : context.l.recNoMatch(query),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: AppColors.ink.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Pastilla "Tienes todo" o "Falta 1" según la despensa.
class _HomeStockPill extends StatelessWidget {
  const _HomeStockPill({required this.missing});

  final int missing;

  @override
  Widget build(BuildContext context) {
    final all = missing == 0;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: all ? AppColors.sage : AppColors.card.withValues(alpha: 0.92),
        borderRadius: AppRadius.pillRadius,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            all ? Icons.check_rounded : Icons.shopping_basket_outlined,
            size: 12,
            color: all ? AppColors.onTerracotta : AppColors.terracottaText,
          ),
          const SizedBox(width: 4),
          Text(
            all ? context.l.recHaveAll : context.l.recMissingOne,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: all ? AppColors.onTerracotta : AppColors.terracottaText,
            ),
          ),
        ],
      ),
    );
  }
}
