import 'dart:async';

import 'package:flutter/material.dart';
import 'utils/sentence_case.dart';
import 'widgets/plan/add_to_plan_sheet.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:share_plus/share_plus.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import 'utils/money.dart';

import 'add_recipe_screen.dart';
import 'cook_mode_screen.dart';
import 'models/dashboard_prefs.dart';
import 'models/food_log_entry.dart';
import 'services/home_food_restrictions.dart';
import 'services/plan_diary.dart';
import 'services/plan_prefs.dart';
import 'services/offline_provider.dart';
import 'services/cook_pantry_memory.dart';
import 'services/pantry_usage.dart';
import 'services/product_photo_resolver.dart';
import 'services/recipe_photo_audit.dart';
import 'services/recipe_photo_service.dart';
import 'services/recipe_share.dart';
import 'services/price_memory.dart';
import 'utils/approx_price.dart';
import 'utils/measure_format.dart';
import 'utils/practical_quantity.dart';
import 'models/ingredient.dart';
import 'models/inventory_item.dart';
import 'models/nutrition_profile.dart';
import 'models/recipe.dart';
import 'models/shopping_list_item.dart';
import 'theme/app_section.dart';
import 'theme/app_theme.dart';
import 'widgets/batch_keep_card.dart';
import 'widgets/post_cook_sheet.dart';
import 'widgets/panel.dart';
import 'widgets/segmented_pill.dart';
import 'widgets/recipe_freezer_card.dart';
import 'widgets/recipe_image.dart';
import 'widgets/recipe_warm_header.dart';
import 'utils/friendly_error.dart';
import 'utils/pantry_ideas.dart';
import 'services/cook_session.dart';
import 'utils/recipe_steps.dart';
import 'utils/shopping_categories.dart';
import 'widgets/list_skeleton.dart';
import 'l10n/l10n.dart';
import 'widgets/recipe_collections_ui.dart';
import 'widgets/adapt_recipe_sheet.dart';
import 'services/recipe_adapter.dart';
import 'services/cooked_meals.dart';

class RecipeDetailScreen extends StatefulWidget {
  final Recipe recipe;
  final String? heroTag;

  /// Raciones con las que abrir (las del plan: «3 raciones: tú, Pau, Jordi»).
  /// Sin ellas, las que come el hogar o las de la receta.
  final int? servings;
  const RecipeDetailScreen({
    super.key,
    required this.recipe,
    this.heroTag,
    this.servings,
  });

  @override
  State<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends State<RecipeDetailScreen> {
  final SupabaseClient _client = Supabase.instance.client;
  final ImagePicker _picker = ImagePicker();
  late Recipe _recipe;

  /// Fotos automáticas ya mostradas en esta pantalla (para "Otra foto").
  final Set<String> _seenPhotoUrls = {};
  late Future<List<Ingredient>> _ingredientsFuture;
  bool _changingPhoto = false; // true mientras se regenera/sube una foto
  RecipeCost? _cost; // coste estimado de la receta (precio real o aproximado)
  List<NutritionProfile> _profiles =
      []; // miembros del hogar con perfil visible

  // Raciones a preparar elegidas en el conversor (null = las de la receta).
  int? _servings;
  bool _changed = false; // para avisar a la lista si hubo cambios al volver

  // Sección visible: 0 ingredientes, 1 pasos, 2 nutrición.
  int _tab = 0;
  // Ingredientes ya preparados y pasos hechos (solo en esta pantalla).
  final Set<int> _checkedIngs = {};
  final Set<int> _doneSteps = {};
  // Nombres de la despensa, para marcar lo que ya hay en casa.
  List<String> _pantry = [];

  /// Ingredientes que faltaban y ya se han mandado a la lista de la compra.
  final Set<String> _inList = {};
  List<String> _shoppingNames = const [];
  bool _addingMissing = false;
  bool _finishingCook = false;

  int get _recipeServings => _recipe.servings < 1 ? 1 : _recipe.servings;

  /// Se abre con las raciones que come tu hogar (si se saben); el conversor
  /// deja volver a las de la receta.
  int get _servingsNow =>
      _servings ??
      _householdServings(_recipe)?.round().clamp(1, 99) ??
      _recipeServings;

  /// Los ingredientes se guardan para las raciones de la receta: se escalan
  /// por raciones elegidas / raciones guardadas (×1 = tal cual se guardó).
  double get _servingsFactor => _servingsNow / _recipeServings;

  /// Raciones que come el hogar en una comida (por perfiles y peso), o null.
  double? _householdServings(Recipe r) {
    final mealGrams = _householdMealGrams(r);
    final perServing = r.gramsPerServing;
    if (mealGrams == null || perServing == null || perServing <= 0) return null;
    return mealGrams / perServing;
  }

  @override
  void initState() {
    super.initState();
    _recipe = widget.recipe;
    if (widget.servings case final n? when n > 0) _servings = n;
    _ingredientsFuture = _fetchIngredients();
    _loadCooking();
    _loadProfile();
    _loadCost();
    _loadPantry();
    _loadShopping();
    _loadRestrictions();
  }

  /// Se salió del modo cocina a medias: el botón ofrece seguir.
  bool _cooking = false;

  Future<void> _loadCooking() async {
    final steps = splitRecipeSteps(_recipe.instructions ?? '');
    if (steps.isEmpty) return;
    final s = await CookSession.load(CookSession.keyOf(_recipe.title, steps));
    final on = s != null && (s.page > 0 || s.timers.isNotEmpty);
    if (mounted && on != _cooking) setState(() => _cooking = on);
  }

  /// Receta nueva de una semana con IA: se queda en tus recetas solo si
  /// quieres.
  Widget _trialCard() => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: AppColors.card,
      borderRadius: BorderRadius.circular(AppRadius.md),
      border: Border.all(color: AppColors.line),
    ),
    child: Row(
      children: [
        Icon(Icons.bookmark_add_outlined, color: AppColors.terracottaText),
        const SizedBox(width: 10),
        Expanded(child: Text(context.l.bwTrialHint)),
        const SizedBox(width: 8),
        FilledButton(onPressed: _keepTrial, child: Text(context.l.bwKeep)),
      ],
    ),
  );

  Future<void> _keepTrial() async {
    try {
      final r = await _client
          .from('recipes')
          .update({'trial': false})
          .eq('id', _recipe.id)
          .select('*, recipe_ingredients(name)')
          .maybeSingle();
      if (r != null && mounted) {
        setState(() => _recipe = Recipe.fromMap(r));
        _changed = true;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(context.l.bwKept)));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(friendlyError(e))));
      }
    }
  }

  bool _batchHome = false;

  /// Guarda dónde va cada parte del plato en la cocina en lote.
  Future<void> _saveKeep(List<RecipeComponent> parts) async {
    HapticFeedback.lightImpact();
    try {
      final r = await _client
          .from('recipes')
          .update({'components': parts.map((c) => c.toMap()).toList()})
          .eq('id', _recipe.id)
          .select()
          .maybeSingle();
      if (r != null && mounted) {
        setState(() => _recipe = Recipe.fromMap(r));
        _changed = true;
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(friendlyError(e))));
      }
    }
  }

  /// Alergia o dieta de casa con la que choca la receta (null si ninguna).
  String? _blocker;

  Future<void> _loadRestrictions() async {
    try {
      final limits = await HomeFoodRestrictions.load(_client);
      if (limits.isEmpty) return;
      final ings = await _ingredientsFuture;
      final b = limits.blockerIn([_recipe.title, for (final i in ings) i.name]);
      if (mounted) setState(() => _blocker = b);
    } catch (_) {
      // Sin aviso si falla.
    }
  }

  Widget _blockerBanner(String b) {
    final isDiet = const {'vegetariana', 'vegana', 'pescetariana'}.contains(b);
    final text = isDiet
        ? context.l.rdDietWarn(b)
        : context.l.rdAllergyWarn(
            const {
                  'gluten',
                  'lactosa',
                  'huevo',
                  'frutos secos',
                  'marisco',
                  'soja',
                  'pescado',
                }.contains(b)
                ? context.l.pwAllergy(b.replaceAll(' ', ''))
                : b,
          );
    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.expiredBg,
        borderRadius: BorderRadius.circular(AppRadius.md),
      ),
      child: Row(
        children: [
          Icon(Icons.warning_amber_rounded, color: AppColors.expired),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                color: AppColors.ink,
                fontWeight: FontWeight.w600,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Calcula el coste estimado de la receta: precio real de los tickets si lo
  /// hay, y aproximado por tipo de alimento si no. Best-effort.
  Future<void> _loadCost() async {
    try {
      final ings = await _ingredientsFuture;
      if (ings.isEmpty) return;
      final prices = await PriceMemory(_client).loadAll(_recipe.homeId);
      final cost = computeRecipeCost(
        ingredients: [
          for (final i in ings)
            (name: i.name, quantity: i.quantity, unit: i.unit),
        ],
        prices: prices,
        servings: _recipe.servings < 1 ? 1 : _recipe.servings,
        approxOf: ApproxPrice.estimate,
      );
      if (mounted) setState(() => _cost = cost);
    } catch (_) {
      // Sin coste si falla; no es crítico.
    }
  }

  Future<void> _loadProfile() async {
    final user = _client.auth.currentUser;
    if (user == null) return;
    // Perfiles del hogar visibles: el propio siempre, y los de los miembros
    // que tengan el perfil compartido (RLS ya filtra: solo devuelve visibles).
    final rows = await _client
        .from('profiles')
        .select()
        .eq('home_id', _recipe.homeId);
    if (mounted) {
      setState(() {
        // Alguien de casa cocina en lote o cada dos días: se enseña qué parte
        // se congela, cuál va a la nevera y cuál se hace al momento.
        _batchHome = (rows as List).any(
          (p) =>
              p['cooking_mode'] == 'mealprep' ||
              p['cooking_mode'] == 'alternate',
        );
        final all = rows.map((p) => NutritionProfile.fromMap(p)).toList();
        _profiles = all.where((p) => p.isComplete).toList();
      });
    }
  }

  Future<List<Ingredient>> _fetchIngredients() async {
    final res = await _client
        .from('recipe_ingredients')
        .select()
        .eq('recipe_id', _recipe.id)
        .order('position', ascending: true);
    return (res as List).map((m) => Ingredient.fromMap(m)).toList();
  }

  Future<void> _edit() async {
    final updated = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => AddRecipeScreen(recipe: _recipe)),
    );
    if (updated == true) {
      _changed = true;
      // Recargar la receta y sus ingredientes tras editar.
      final r = await _client
          .from('recipes')
          .select()
          .eq('id', _recipe.id)
          .maybeSingle();
      if (r != null && mounted) {
        setState(() {
          _recipe = Recipe.fromMap(r);
          _servings = null;
          _ingredientsFuture = _fetchIngredients();
        });
      }
    }
  }

  /// Marca/desmarca la receta como favorita con un solo toque, sin abrir el
  /// formulario de edición. Actualiza is_favorite en la BD y refresca la UI.
  Future<void> _toggleFavorite() async {
    final newValue = !_recipe.isFavorite;
    try {
      await _client
          .from('recipes')
          .update({'is_favorite': newValue})
          .eq('id', _recipe.id);
      if (!mounted) return;
      setState(() {
        _recipe = _recipe.copyWithFavorite(newValue);
        _changed = true;
      });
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

  /// Menú de foto: regenerar automática (Unsplash) o elegir de la galería.
  Future<void> _openPhotoMenu() async {
    final action = await showModalBottomSheet<String>(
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
              padding: EdgeInsets.fromLTRB(20, 4, 20, 4),
              child: Text(context.l.rdPhoto, style: AppTextStyles.sheetTitle),
            ),
            ListTile(
              leading: Icon(Icons.image_search, color: AppColors.inkMuted),
              title: Text(context.l.rdAutoPhoto),
              subtitle: Text(context.l.rdAutoPhotoHint),
              onTap: () => Navigator.of(ctx).pop('regenerate'),
            ),
            ListTile(
              leading: Icon(
                Icons.add_a_photo_outlined,
                color: AppColors.inkMuted,
              ),
              title: Text(context.l.rdAiPhoto),
              subtitle: Text(context.l.rdAiPhotoHint),
              onTap: () => Navigator.of(ctx).pop('ai'),
            ),
            ListTile(
              leading: Icon(
                Icons.photo_library_outlined,
                color: AppColors.inkMuted,
              ),
              title: Text(context.l.rdGallery),
              onTap: () => Navigator.of(ctx).pop('gallery'),
            ),
            if (_recipe.imageUrl != null)
              ListTile(
                leading: Icon(
                  Icons.hide_image_outlined,
                  color: AppColors.inkMuted,
                ),
                title: Text(context.l.rdRemovePhoto),
                subtitle: Text(context.l.rdRemovePhotoHint),
                onTap: () => Navigator.of(ctx).pop('remove'),
              ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
    if (!mounted || action == null) return;
    if (action == 'regenerate') {
      await _regeneratePhoto();
    } else if (action == 'ai') {
      await _generateAiPhoto();
    } else if (action == 'gallery') {
      await _pickPhotoFromGallery();
    } else if (action == 'remove') {
      await _removePhoto();
    }
  }

  /// Vuelve a buscar una foto automática por el nombre de la receta y la
  /// guarda como foto externa (image_url). Degrada con elegancia.
  Future<void> _regeneratePhoto() async {
    setState(() => _changingPhoto = true);
    try {
      // Excluimos las fotos ya vistas: así cada pulsación trae una distinta
      // (antes devolvía siempre el mismo primer resultado).
      final current = _recipe.externalImageUrl;
      if (current != null) _seenPhotoUrls.add(current);
      final ings = await _ingredientsFuture.catchError((_) => <Ingredient>[]);
      final url = await RecipePhotoService(_client).find(
        title: _recipe.title,
        description: _recipe.description,
        ingredients: [for (final i in ings) i.name],
        exclude: _seenPhotoUrls,
      );
      if (url != null) _seenPhotoUrls.add(url);
      if (!mounted) return;
      if (url == null) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(context.l.rdNoBetterPhoto)));
        return;
      }
      // Guardamos como foto externa. Al poner una externa nueva, quitamos la
      // manual (image_path) para que esta sea la que se vea.
      await _client
          .from('recipes')
          .update({'image_url': url, 'image_path': null})
          .eq('id', _recipe.id);
      await _refreshRecipe();
      _changed = true;
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(friendlyError(e, context.l.couldNotChangePhoto)),
            backgroundColor: AppColors.expired,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _changingPhoto = false);
    }
  }

  /// Crea la foto con IA (1 foto del cupo del mes) y la fija como foto externa.
  /// Queda en la caché compartida: otras recetas del mismo plato la reciben
  /// sin gastar nada.
  Future<void> _generateAiPhoto() async {
    setState(() => _changingPhoto = true);
    // Tarda unos segundos: se dice qué está pasando además del indicador.
    final messenger = ScaffoldMessenger.of(context);
    messenger.showSnackBar(
      SnackBar(
        content: Text(context.l.rdAiPhotoWorking),
        duration: const Duration(seconds: 30),
      ),
    );
    try {
      final ings = await _ingredientsFuture.catchError((_) => <Ingredient>[]);
      final url = await RecipePhotoService(_client).generate(
        title: _recipe.title,
        description: _recipe.description,
        ingredients: [for (final i in ings) i.name],
      );
      _seenPhotoUrls.add(url);
      await _client
          .from('recipes')
          .update({'image_url': url, 'image_path': null})
          .eq('id', _recipe.id);
      messenger.hideCurrentSnackBar();
      await _refreshRecipe();
      _changed = true;
    } catch (e) {
      messenger.hideCurrentSnackBar();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(friendlyError(e, context.l.rdAiPhotoError)),
            backgroundColor: AppColors.expired,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _changingPhoto = false);
    }
  }

  /// Quita la foto (automática o subida): la receta vuelve a su dibujo.
  Future<void> _removePhoto() async {
    setState(() => _changingPhoto = true);
    try {
      await _client
          .from('recipes')
          .update({'image_url': null, 'image_path': null})
          .eq('id', _recipe.id);
      final userId = _client.auth.currentUser?.id;
      if (userId != null) {
        unawaited(RecipePhotoAudit.keepWithoutPhoto(userId, _recipe.id));
      }
      await _refreshRecipe();
      _changed = true;
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(friendlyError(e, context.l.couldNotChangePhoto)),
            backgroundColor: AppColors.expired,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _changingPhoto = false);
    }
  }

  /// Elige una foto de la galería, la sube al bucket y la fija como foto manual
  /// (image_path), que tiene prioridad sobre la externa.
  Future<void> _pickPhotoFromGallery() async {
    try {
      final file = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1200,
        imageQuality: 82,
      );
      if (file == null) return;
      setState(() => _changingPhoto = true);
      final bytes = await file.readAsBytes();
      final ext = file.name.toLowerCase().endsWith('.png') ? 'png' : 'jpg';
      final path =
          '${_recipe.homeId}/${DateTime.now().millisecondsSinceEpoch}.$ext';
      await _client.storage
          .from('recipe-images')
          .uploadBinary(
            path,
            bytes,
            fileOptions: FileOptions(
              contentType: ext == 'png' ? 'image/png' : 'image/jpeg',
              upsert: false,
            ),
          );
      await _client
          .from('recipes')
          .update({'image_path': path})
          .eq('id', _recipe.id);
      await _refreshRecipe();
      _changed = true;
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(friendlyError(e, context.l.rdUploadError)),
            backgroundColor: AppColors.expired,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _changingPhoto = false);
    }
  }

  /// Relee la receta de la BD y refresca la UI (tras cambiar la foto).
  Future<void> _refreshRecipe() async {
    final r = await _client
        .from('recipes')
        .select()
        .eq('id', _recipe.id)
        .maybeSingle();
    if (r != null && mounted) {
      setState(() => _recipe = Recipe.fromMap(r));
    }
  }

  /// Comparte un código con el que otra persona guarda la receta en su app.
  Future<void> _share() async {
    final box = context.findRenderObject() as RenderBox?;
    final l = context.l;
    try {
      final code = await RecipeShare(_client).share(_recipe.id);
      await SharePlus.instance.share(
        ShareParams(
          text: l.rdShareText(_recipe.title, code),
          sharePositionOrigin: box == null
              ? null
              : box.localToGlobal(Offset.zero) & box.size,
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(friendlyError(e)),
          backgroundColor: AppColors.expired,
        ),
      );
    }
  }

  Future<void> _delete() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.cream,
        title: Text(context.l.recDeleteAsk),
        content: Text(context.l.recRemoveAsk(_recipe.title)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(context.l.cancel),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.expired,
              foregroundColor: AppColors.onTerracotta,
              elevation: 0,
            ),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(context.l.delete),
          ),
        ],
      ),
    );
    if (confirm != true) return;
    try {
      // Antes de borrar la receta, quitamos sus comidas del plan. La FK de
      // meal_plan_entries es ON DELETE SET NULL, así que sin esto quedarían
      // entradas con recipe_id null que se verían como "Receta" fantasma en
      // el plan y en el Inicio. Las borramos para dejar el plan limpio.
      await _client
          .from('meal_plan_entries')
          .delete()
          .eq('recipe_id', _recipe.id);
      await _client.from('recipes').delete().eq('id', _recipe.id);
      if (mounted) Navigator.of(context).pop(true);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(friendlyError(e, context.l.couldNotDelete)),
            backgroundColor: AppColors.expired,
          ),
        );
      }
    }
  }

  /// Gramos de UNA comida para todo el hogar: suma de los gramos que come cada
  /// miembro (con perfil, que come en casa hoy) según su objetivo para esta
  /// comida. Es la base de "×1 = comida para todos".
  double? _householdMealGrams(Recipe r) {
    final today = DateTime.now().weekday;
    double total = 0;
    var counted = 0;
    for (final p in _profiles) {
      final eatsHome = r.mealTypes.any((t) => p.eatsAtHome(t, today));
      if (!eatsHome) continue;
      final kcal = p.caloriesForMealTypes(r.mealTypes);
      if (kcal == null) continue;
      final g = r.gramsForCalories(kcal);
      if (g == null) continue;
      total += g;
      counted++;
    }
    return counted > 0 ? total : null;
  }

  /// Al terminar de cocinar (desde el modo paso a paso o directamente con
  /// "Ya lo cociné"), descuenta ingredientes de En casa y guarda tápers.
  Future<void> _finishCooking() async {
    if (_finishingCook) return;
    _finishingCook = true;
    try {
      final ings = await _ingredientsFuture;
      // Si es una comida del plan, se da por hecha aquí: el plan no la vuelve
      // a descontar a su hora. Si ya lo hizo, no se descuenta otra vez.
      final planned = await CookedMeals.find(
        _client,
        homeId: _recipe.homeId,
        recipeId: _recipe.id,
      );
      final preview = await PantryUsage.previewCook(
        ingredients: ings,
        recipeId: _recipe.id,
        factor: _servingsFactor,
        client: _client,
        homeId: _recipe.homeId,
      );
      final diaryKcal = await _diaryKcal();
      if (!mounted) return;
      final choice = await showPostCookSheet(
        context,
        recipe: _recipe,
        servingsCooked: _servingsNow,
        rows: preview.rows,
        pantry: preview.pantry,
        diaryKcal: diaryKcal,
        alreadyDeducted: planned?.pantryUsedAt != null,
      );
      if (!mounted || choice == null) return;
      if (planned != null) unawaited(CookedMeals.mark(_client, planned));
      // Lo que se tocó en la lista se recuerda para la próxima vez (también
      // para el descuento automático del plan).
      if (choice.deductPantry) {
        unawaited(
          CookPantryMemory(_client).save(
            _recipe.homeId,
            _recipe.id,
            cookPrefChanges(preview.auto, choice.rows, factor: _servingsFactor),
          ),
        );
      }
      final logged = choice.logToDiary ? await _logToDiary() : null;
      final usesToDeduct = choice.uses;
      if (usesToDeduct.isEmpty &&
          choice.fridgeServings == 0 &&
          choice.freezerServings == 0) {
        if (logged != null) _showDiaryLogged(logged);
        return;
      }
      final result = await PantryUsage.completeCook(
        recipe: _recipe,
        usesToDeduct: usesToDeduct,
        fridgeServings: choice.fridgeServings,
        freezerServings: choice.freezerServings,
        client: _client,
        homeId: _recipe.homeId,
      );
      if (!mounted) return;
      if (!result.hasAnyChange) {
        if (logged != null) _showDiaryLogged(logged);
        return;
      }
      _changed = true;
      HapticFeedback.mediumImpact();
      await _reloadPantry();
      if (!mounted) return;
      final l = context.l;
      final parts = [
        if (result.deductedUses.isNotEmpty)
          l.pcSummaryDeducted(result.deductedUses.length),
        if (choice.fridgeServings > 0) l.pcSummaryFridge(choice.fridgeServings),
        if (choice.freezerServings > 0)
          l.pcSummaryFreezer(choice.freezerServings),
        if (logged != null) l.pcSummaryDiary,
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
                await PantryUsage.undoCompleteCook(result, client: _client);
                if (logged != null) await _unlog(logged);
                await _reloadPantry();
                if (!mounted) return;
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(context.l.pcUndone)));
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
      _finishingCook = false;
    }
  }

  /// Calorías de una ración si quien cocina lleva el diario y la receta las
  /// sabe; si no, null (no se ofrece apuntarlo).
  Future<int?> _diaryKcal() async {
    final kcal = _recipe.calories;
    final uid = _client.auth.currentUser?.id;
    if (kcal == null || kcal <= 0 || uid == null) return null;
    try {
      final row = await _client
          .from('profiles')
          .select('dashboard_prefs')
          .eq('id', uid)
          .maybeSingle();
      final raw = row?['dashboard_prefs'];
      final prefs = raw is Map
          ? DashboardPrefs.fromJson(Map<String, dynamic>.from(raw))
          : DashboardPrefs.defaults();
      return prefs.trackCalories ? kcal : null;
    } catch (_) {
      return null;
    }
  }

  /// Apunta una ración en el diario de hoy, en la comida que toca por la
  /// hora. Devuelve el id de la entrada (para Deshacer) o null si falla.
  Future<String?> _logToDiary() async {
    final uid = _client.auth.currentUser?.id;
    if (uid == null) return null;
    final now = DateTime.now();
    final entry = FoodLogEntry(
      userId: uid,
      logDate: DateTime(now.year, now.month, now.day),
      mealType: PlanDiary.mealTypeAt(
        now,
        allowed: _recipe.mealTypes,
        prefs: PlanPrefs.current.value,
      ),
      name: _recipe.title,
      calories: _recipe.calories?.toDouble(),
      protein: _recipe.protein,
      carbs: _recipe.carbs,
      fat: _recipe.fat,
      source: 'receta',
      recipeId: _recipe.id,
    );
    try {
      final row = await _client
          .from('food_log_entries')
          .insert(entry.toInsertMap())
          .select('id')
          .single();
      return row['id'] as String?;
    } catch (e) {
      debugPrint('Diario tras cocinar: $e');
      return null;
    }
  }

  Future<void> _unlog(String id) async {
    try {
      await _client.from('food_log_entries').delete().eq('id', id);
    } catch (e) {
      debugPrint('Deshacer diario: $e');
    }
  }

  void _showDiaryLogged(String id) {
    if (!mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(context.l.pcSummaryDiary),
          persist: false,
          action: SnackBarAction(
            label: context.l.undo,
            onPressed: () => _unlog(id),
          ),
        ),
      );
  }

  /// Abre el enlace de video de la receta en una app/pestaña externa.
  Future<void> _openVideo() async {
    final url = _recipe.videoUrl?.trim();
    if (url == null || url.isEmpty) return;
    try {
      final ok = await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
      if (!ok && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l.rdVideoError),
            backgroundColor: AppColors.expired,
          ),
        );
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(context.l.rdVideoError),
            backgroundColor: AppColors.expired,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final r = _recipe;
    final steps = r.instructions == null
        ? const <String>[]
        : [
            for (final s in splitRecipeSteps(r.instructions!))
              scaleStepAmounts(s, _servingsFactor),
          ];

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) Navigator.of(context).pop(_changed);
      },
      child: Scaffold(
        backgroundColor: AppColors.cream,
        bottomNavigationBar: _cookBar(r, steps),
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              pinned: true,
              expandedHeight: 330,
              backgroundColor: AppColors.cream,
              surfaceTintColor: Colors.transparent,
              systemOverlayStyle: SystemUiOverlayStyle.light,
              automaticallyImplyLeading: false,
              leading: Padding(
                padding: const EdgeInsets.all(6),
                child: _roundAction(
                  icon: Icons.arrow_back_rounded,
                  tooltip: context.l.back,
                  onTap: () => Navigator.of(context).pop(_changed),
                ),
              ),
              actions: [
                _roundAction(
                  icon: r.isFavorite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  color: r.isFavorite ? AppColors.favorite : AppColors.ink,
                  tooltip: r.isFavorite
                      ? context.l.recUnfavorite
                      : context.l.recFavorite,
                  onTap: _toggleFavorite,
                ),
                const SizedBox(width: 6),
                _roundAction(
                  icon: Icons.bookmark_add_outlined,
                  color: AppColors.ink,
                  tooltip: context.l.recSaveIn,
                  onTap: () async {
                    if (await showSaveToCollections(context, recipe: r)) {
                      _changed = true;
                    }
                  },
                ),
                const SizedBox(width: 6),
                _moreMenu(),
                const SizedBox(width: 10),
              ],
              flexibleSpace: FlexibleSpaceBar(
                collapseMode: CollapseMode.parallax,
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (widget.heroTag != null)
                      Hero(
                        tag: widget.heroTag!,
                        flightShuttleBuilder: recipeHeroFlightShuttle(
                          r,
                          startRadius: AppRadius.lg,
                          endRadius: 0,
                          cacheWidth: RecipeImage.gridCacheWidth,
                        ),
                        child: RecipeImage(
                          recipe: r,
                          height: 360,
                          radius: 0,
                          placeholderCacheWidth: RecipeImage.gridCacheWidth,
                        ),
                      )
                    else
                      RecipeImage(
                        recipe: r,
                        height: 360,
                        radius: 0,
                        placeholderCacheWidth: RecipeImage.gridCacheWidth,
                      ),
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      height: 110,
                      child: IgnorePointer(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.black.withValues(alpha: 0.45),
                                Colors.transparent,
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: -1,
                      height: 28,
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColors.cream,
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(AppRadius.lg),
                          ),
                        ),
                      ),
                    ),
                    if (_changingPhoto)
                      Container(
                        color: Colors.black26,
                        alignment: Alignment.center,
                        child: const CircularProgressIndicator(),
                      ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Container(
                color: AppColors.cream,
                padding: const EdgeInsets.fromLTRB(20, 6, 20, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (r.trial) ...[_trialCard(), const SizedBox(height: 12)],
                    // Foto grande arriba; aquí, sobre la hoja crema: tipo
                    // (comida · aparato · congelable), título y los datos.
                    if (_overline(r) case final o?) ...[
                      Text(
                        o.sentenceCase,
                        style: AppTextStyles.label.copyWith(
                          color: AppColors.warm
                              ? AppColors.inkMuted
                              : SectionColors.of(AppSection.comida).text,
                        ),
                      ),
                      const SizedBox(height: 6),
                    ],
                    Text(
                      r.title,
                      style: AppFonts.serif(
                        fontSize: r.title.length > 28 ? 27 : 31,
                        height: 1.08,
                        color: AppColors.ink,
                      ),
                    ),
                    if (_stats(r) case final st when st.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      RecipeStatsBar(stats: st),
                    ],
                    if (r.description != null &&
                        r.description!.trim().isNotEmpty) ...[
                      const SizedBox(height: 14),
                      Text(
                        r.description!,
                        style: AppTextStyles.bodyMuted.copyWith(height: 1.35),
                      ),
                    ],
                    if (_blocker != null) _blockerBanner(_blocker!),
                    if (r.freezerPrep != null) ...[
                      const SizedBox(height: 16),
                      RecipeFreezerCard(recipe: r),
                    ],
                    if (_batchHome && r.needsCooking && !r.isFreezerKit) ...[
                      const SizedBox(height: 16),
                      FutureBuilder<List<Ingredient>>(
                        future: _ingredientsFuture,
                        builder: (context, snap) => BatchKeepCard(
                          recipe: r,
                          ingredients: [
                            for (final i in snap.data ?? const <Ingredient>[])
                              i.name,
                          ],
                          onSave: _saveKeep,
                        ),
                      ),
                    ],
                    if (r.videoUrl != null &&
                        r.videoUrl!.trim().isNotEmpty) ...[
                      const SizedBox(height: 14),
                      OutlinedButton.icon(
                        onPressed: _openVideo,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.ink,
                          side: BorderSide(color: AppColors.wood),
                        ),
                        icon: const Icon(Icons.play_circle_outline),
                        label: Text(context.l.rdWatchVideo),
                      ),
                    ],
                    const SizedBox(height: 22),
                    _sectionTabs(steps.length),
                    const SizedBox(height: 16),
                    switch (_tab) {
                      0 => _ingredientsTab(r),
                      1 => _stepsTab(steps),
                      _ => _nutritionTab(r),
                    },
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _roundAction({
    required IconData icon,
    required String tooltip,
    required VoidCallback onTap,
    Color? color,
  }) {
    return Tooltip(
      message: tooltip,
      child: DecoratedBox(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: AppElevation.level1,
        ),
        child: Material(
          color: AppColors.card.withValues(alpha: 0.94),
          shape: const CircleBorder(),
          child: InkWell(
            customBorder: const CircleBorder(),
            onTap: onTap,
            child: SizedBox(
              width: 42,
              height: 42,
              child: Icon(icon, color: color ?? AppColors.ink, size: 22),
            ),
          ),
        ),
      ),
    );
  }

  Widget _moreMenu() {
    return DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        boxShadow: AppElevation.level1,
      ),
      child: Material(
        color: AppColors.card.withValues(alpha: 0.94),
        shape: const CircleBorder(),
        child: SizedBox(
          width: 42,
          height: 42,
          child: PopupMenuButton<String>(
            tooltip: context.l.moreOptions,
            icon: Icon(Icons.more_horiz_rounded, color: AppColors.ink),
            padding: EdgeInsets.zero,
            onSelected: (v) {
              switch (v) {
                case 'cooked':
                  unawaited(_finishCooking());
                case 'plan':
                  addRecipeToPlan(context, _recipe);
                case 'photo':
                  if (!_changingPhoto) _openPhotoMenu();
                case 'share':
                  _share();
                case 'adapt':
                  unawaited(_adaptFromMenu());
                case 'edit':
                  _edit();
                case 'delete':
                  _delete();
              }
            },
            itemBuilder: (_) => [
              // En la barra de abajo solo cabe cuando no falta nada.
              if (AppColors.warm)
                PopupMenuItem(
                  value: 'cooked',
                  child: ListTile(
                    leading: const Icon(Icons.check_rounded),
                    title: Text(context.l.rdCookedIt),
                    contentPadding: EdgeInsets.zero,
                  ),
                ),
              PopupMenuItem(
                value: 'plan',
                child: ListTile(
                  leading: const Icon(Icons.calendar_month_outlined),
                  title: Text(context.l.apTitle),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              PopupMenuItem(
                value: 'photo',
                child: ListTile(
                  leading: Icon(Icons.photo_camera_outlined),
                  title: Text(context.l.changePhoto),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              PopupMenuItem(
                value: 'share',
                child: ListTile(
                  leading: Icon(Icons.ios_share_rounded),
                  title: Text(context.l.share),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              PopupMenuItem(
                value: 'adapt',
                child: ListTile(
                  leading: const Icon(Icons.swap_horiz_rounded),
                  title: Text(context.l.adTitle),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              PopupMenuItem(
                value: 'edit',
                child: ListTile(
                  leading: Icon(Icons.edit_outlined),
                  title: Text(context.l.rdEdit),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
              PopupMenuItem(
                value: 'delete',
                child: ListTile(
                  leading: Icon(Icons.delete_outline, color: AppColors.expired),
                  title: Text(context.l.delete),
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// «COMIDA · OLLA · CONGELABLE» sobre el título (lo que se sepa).
  String? _overline(Recipe r) {
    final prep = r.freezerPrep;
    final parts = [
      if (prep != null)
        context.l.frzRole(prep)
      else
        for (final t in r.mealTypes.take(2)) context.l.mealType(t),
      if (r.appliance != 'none') context.l.appliance(r.appliance),
      if (prep == null && r.freezesWell) context.l.rdFreezable,
    ];
    return parts.isEmpty ? null : parts.join(' · ');
  }

  /// Tiempo, kcal y coste por ración (lo que se sepa).
  List<({String value, String label})> _stats(Recipe r) => [
    if (r.totalTimeMinutes case final m? when m > 0)
      (value: '$m min', label: context.l.cmTime.toLowerCase()),
    if (r.calories case final c? when c > 0)
      (value: '$c', label: context.l.rdKcalServing.toLowerCase()),
    if (_cost case final c?)
      (value: money(c.perServing), label: context.l.rdPerServingShort),
  ];

  /// Selector de sección (Ingredientes · Pasos · Nutrición): menos scroll y
  /// cada cosa en su sitio, como en las apps de recetas más usadas.
  Widget _sectionTabs(int stepCount) {
    final labels = [
      context.l.rdIngredients,
      stepCount == 0 ? context.l.rdStepsWord : context.l.rdSteps(stepCount),
      context.l.rdNutrition,
    ];
    if (AppColors.warm) {
      return SegmentedPill(
        labels: labels,
        selected: _tab,
        onChanged: (i) => setState(() => _tab = i),
      );
    }
    return RecipeSectionTabs(
      labels: labels,
      selected: _tab,
      onChanged: (i) => setState(() => _tab = i),
    );
  }

  String _servingsText(int n) => context.l.planServings(n);

  /// Cantidad + nombre listos para leer ("200 g arroz", "Sal (al gusto)").
  ({String prefix, String name}) _ingredientParts(Ingredient ing) {
    final scaledRaw = ing.quantity == null
        ? null
        : ing.quantity! * _servingsFactor;
    final practical = makePractical(ing.name, scaledRaw, ing.unit);
    final pq = practical.quantity;
    final qty = pq == null ? '' : kitchenNumber(pq);
    final rawUnit = practical.unit.trim();
    final unit = rawUnit.isEmpty ? '' : pluralizeUnit(rawUnit, pq ?? 0);
    final isLooseMeasure = qty.isEmpty && unit.isNotEmpty;
    final parts = <String>[if (qty.isNotEmpty) qty, if (unit.isNotEmpty) unit];
    return (
      prefix: isLooseMeasure ? '' : parts.join(' '),
      name: isLooseMeasure ? '${ing.name} ($unit)' : ing.name,
    );
  }

  String _ingredientLine(Ingredient ing) {
    final p = _ingredientParts(ing);
    return p.prefix.isEmpty ? p.name : '${p.prefix} ${p.name}';
  }

  Widget _ingredientsTab(Recipe r) {
    return FutureBuilder<List<Ingredient>>(
      future: _ingredientsFuture,
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const ListSkeleton(rows: 5, leading: false);
        }
        final ings = snap.data ?? [];
        final split = splitByPantry([for (final i in ings) i.name], _pantry);
        final have = split.have.toSet();
        final missing = split.missing.toSet();
        bool? inPantry(Ingredient ing) => _pantry.isEmpty
            ? null
            : have.contains(ing.name.trim())
            ? true
            : missing.contains(ing.name.trim())
            ? false
            : null;
        if (AppColors.warm) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      _pantry.isEmpty || ings.isEmpty
                          ? ''
                          : split.missing.isEmpty
                          ? context.l.rdHaveAll
                          : context.l.rdHaveSome(
                              have.length,
                              have.length + split.missing.length,
                            ),
                      style: AppTextStyles.bodyMuted,
                    ),
                  ),
                  const SizedBox(width: 8),
                  WarmServingsStepper(
                    label: _servingsText(_servingsNow),
                    lessTooltip: context.l.less,
                    moreTooltip: context.l.more,
                    onLess: _servingsNow > 1
                        ? () => setState(() => _servings = _servingsNow - 1)
                        : null,
                    onMore: _servingsNow < 99
                        ? () => setState(() => _servings = _servingsNow + 1)
                        : null,
                  ),
                ],
              ),
              _servingsHints(r),
              const SizedBox(height: 4),
              // Si falta algo, cambiarlo por lo de casa va arriba, a la vista.
              if (ings.isNotEmpty && split.missing.isNotEmpty) ...[
                const SizedBox(height: 6),
                _adaptEntry(ings, split.missing),
                const SizedBox(height: 6),
              ],
              if (ings.isEmpty) ...[
                Text(context.l.rdNoIngredients, style: AppTextStyles.bodyMuted),
                const SizedBox(height: 12),
                Align(
                  alignment: Alignment.centerLeft,
                  child: OutlinedButton.icon(
                    onPressed: _edit,
                    icon: const Icon(Icons.add_rounded, size: 18),
                    label: Text(context.l.rdAddIngredients),
                  ),
                ),
              ] else ...[
                const SizedBox(height: 6),
                Panel(
                  children: [
                    for (var i = 0; i < ings.length; i++)
                      _warmIngredientRow(
                        i,
                        ings[i],
                        inPantry: inPantry(ings[i]),
                      ),
                  ],
                ),
                if (split.missing.isEmpty) ...[
                  const SizedBox(height: 12),
                  _adaptEntry(ings, split.missing),
                ],
              ],
            ],
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _amountCard(r),
            const SizedBox(height: 12),
            if (ings.isEmpty)
              Text(context.l.rdNoIngredients, style: AppTextStyles.bodyMuted)
            else ...[
              if (_pantry.isNotEmpty) ...[
                _pantrySummary(have.length, split.missing),
                const SizedBox(height: 12),
              ],
              _card(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Column(
                  children: [
                    for (var i = 0; i < ings.length; i++)
                      _ingredientRow(
                        i,
                        ings[i],
                        // Básicos que no están: sin etiqueta (se suponen).
                        inPantry: _pantry.isEmpty
                            ? null
                            : have.contains(ings[i].name.trim())
                            ? true
                            : missing.contains(ings[i].name.trim())
                            ? false
                            : null,
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              _adaptEntry(ings, split.missing),
            ],
          ],
        );
      },
    );
  }

  /// "Adaptar receta": lo que falta en casa, una dieta, menos picante...
  Widget _adaptEntry(List<Ingredient> ings, List<String> missing) {
    if (AppColors.warm) {
      return Panel(
        children: [
          PanelRow(
            leading: Icon(Icons.swap_horiz_rounded, color: AppColors.ink),
            title: context.l.adTitle,
            sub: missing.isEmpty
                ? context.l.adEntryHint
                : context.l.adEntryMissing(missing.length),
            onTap: _adapting ? null : () => _adapt(ings, missing),
            trailing: _adapting
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Icon(Icons.chevron_right_rounded, color: AppColors.inkMuted),
          ),
        ],
      );
    }
    return Material(
      type: MaterialType.transparency,
      child: InkWell(
        borderRadius: AppRadius.lgRadius,
        onTap: _adapting ? null : () => _adapt(ings, missing),
        child: Ink(
          padding: const EdgeInsets.fromLTRB(14, 12, 10, 12),
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: AppRadius.lgRadius,
            border: AppElevation.border,
          ),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: AppColors.sageBg,
                  borderRadius: AppRadius.mdRadius,
                ),
                child: Icon(Icons.swap_horiz_rounded, color: AppColors.sage),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(context.l.adTitle, style: AppTextStyles.bodyStrong),
                    const SizedBox(height: 1),
                    Text(
                      missing.isEmpty
                          ? context.l.adEntryHint
                          : context.l.adEntryMissing(missing.length),
                      style: AppTextStyles.bodyMuted.copyWith(fontSize: 13),
                    ),
                  ],
                ),
              ),
              if (_adapting)
                const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              else
                Icon(Icons.chevron_right_rounded, color: AppColors.inkMuted),
            ],
          ),
        ),
      ),
    );
  }

  bool _adapting = false;

  Future<void> _adaptFromMenu() async {
    if (_adapting) return;
    final ings = await _ingredientsFuture;
    if (!mounted) return;
    final missing = _pantry.isEmpty
        ? const <String>[]
        : splitByPantry([for (final i in ings) i.name], _pantry).missing;
    await _adapt(ings, missing);
  }

  Future<void> _adapt(List<Ingredient> ings, List<String> missing) async {
    final ask = await showAdaptRequestSheet(context, missing: missing);
    if (ask == null || !mounted) return;
    setState(() => _adapting = true);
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
              Expanded(child: Text(ctx.l.adWorking)),
            ],
          ),
        ),
      ).whenComplete(() => open = false),
    );
    final adapter = RecipeAdapter(_client);
    try {
      final limits = await HomeFoodRestrictions.load(_client);
      final a = await adapter.request(
        recipe: _recipe,
        ingredients: ings,
        goals: ask.goals,
        missing: ask.missing,
        note: ask.note,
        pantry: _pantry,
        allergies: limits.allergies.toList(),
      );
      if (open) nav.pop();
      if (!mounted) return;
      final choice = await showAdaptResultSheet(
        context,
        a,
        originalTitle: _recipe.title,
      );
      if (choice == null || !mounted) return;
      if (choice == AdaptChoice.replace) {
        final ok = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            title: Text(ctx.l.adReplaceTitle),
            content: Text(ctx.l.adReplaceBody),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text(ctx.l.cancel),
              ),
              FilledButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text(ctx.l.adReplace),
              ),
            ],
          ),
        );
        if (ok != true || !mounted) return;
        final updated = await adapter.replace(_recipe, a);
        if (!mounted) return;
        HapticFeedback.mediumImpact();
        setState(() {
          _recipe = updated;
          _servings = null;
          _changed = true;
          _ingredientsFuture = _fetchIngredients();
        });
        _loadCost();
        _loadRestrictions();
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(context.l.adReplaced)));
      } else {
        final saved = await adapter.saveAsNew(_recipe, a);
        if (!mounted) return;
        HapticFeedback.mediumImpact();
        final messenger = ScaffoldMessenger.of(context);
        await Navigator.of(context).pushReplacement(
          MaterialPageRoute(builder: (_) => RecipeDetailScreen(recipe: saved)),
          result: true,
        );
        messenger.showSnackBar(SnackBar(content: Text(appL10n.adSavedNew)));
      }
    } catch (e) {
      if (open) nav.pop();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(friendlyError(e)),
            backgroundColor: AppColors.expired,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _adapting = false);
    }
  }

  Widget _amountCard(Recipe r) {
    return _card(
      padding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l.diaServings,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.inkMuted,
                      ),
                    ),
                    Text(
                      _servingsText(_servingsNow),
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                tooltip: context.l.less,
                icon: const Icon(Icons.remove_circle_outline_rounded),
                onPressed: _servingsNow > 1
                    ? () => setState(() => _servings = _servingsNow - 1)
                    : null,
              ),
              Text(
                '$_servingsNow',
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                ),
              ),
              IconButton(
                tooltip: context.l.more,
                icon: const Icon(Icons.add_circle_outline_rounded),
                onPressed: _servingsNow < 99
                    ? () => setState(() => _servings = _servingsNow + 1)
                    : null,
              ),
            ],
          ),
          _servingsHints(r),
        ],
      ),
    );
  }

  /// Atajos del conversor: volver a lo guardado o ajustar a lo que come hoy
  /// el hogar (según perfiles y peso por ración).
  Widget _servingsHints(Recipe r) {
    final perMeal = _householdServings(r)?.round();
    return Wrap(
      spacing: 8,
      children: [
        if (_servingsNow != _recipeServings)
          ActionChip(
            label: Text(context.l.rdOriginal(_servingsText(_recipeServings))),
            onPressed: () => setState(() => _servings = _recipeServings),
          ),
        if (perMeal != null && perMeal >= 1 && perMeal != _servingsNow)
          ActionChip(
            label: Text(context.l.rdForHome(_servingsText(perMeal))),
            onPressed: () => setState(() => _servings = perMeal),
          ),
      ],
    );
  }

  /// "Tienes 5 de 8 en casa" + atajo para mandar lo que falta a la compra.
  Widget _pantrySummary(int haveCount, List<String> missing) {
    final total = haveCount + missing.length;
    final toAdd = [
      for (final m in missing)
        if (!_isInList(m)) m,
    ];
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.sageBg,
        borderRadius: BorderRadius.circular(AppRadius.md),
        border: Border.all(color: AppColors.sage.withValues(alpha: 0.22)),
      ),
      child: Row(
        children: [
          Icon(Icons.kitchen_rounded, color: AppColors.sage),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              missing.isEmpty
                  ? context.l.rdHaveAll
                  : context.l.rdHaveSome(haveCount, total),
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: AppColors.ink,
              ),
            ),
          ),
          // Solo lo que falta y aún no está en la lista de la compra.
          if (toAdd.isNotEmpty)
            TextButton.icon(
              onPressed: _addingMissing ? null : () => _addMissing(toAdd),
              icon: const Icon(Icons.add_shopping_cart_rounded, size: 18),
              label: Text(context.l.rdMissing(toAdd.length)),
              style: TextButton.styleFrom(foregroundColor: AppColors.sage),
            ),
        ],
      ),
    );
  }

  Widget _ingredientRow(int i, Ingredient ing, {required bool? inPantry}) {
    final checked = _checkedIngs.contains(i);
    final p = _ingredientParts(ing);
    return InkWell(
      onTap: () {
        HapticFeedback.selectionClick();
        setState(() => checked ? _checkedIngs.remove(i) : _checkedIngs.add(i));
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: checked ? AppColors.sage : Colors.transparent,
                shape: BoxShape.circle,
                border: Border.all(
                  color: checked ? AppColors.sage : AppColors.wood,
                  width: 2,
                ),
              ),
              child: checked
                  ? const Icon(
                      Icons.check_rounded,
                      size: 16,
                      color: AppColors.onTerracotta,
                    )
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text.rich(
                TextSpan(
                  children: [
                    if (p.prefix.isNotEmpty)
                      TextSpan(
                        text: '${p.prefix}  ',
                        style: const TextStyle(fontWeight: FontWeight.w700),
                      ),
                    TextSpan(text: p.name),
                  ],
                ),
                style: TextStyle(
                  fontSize: 17,
                  color: checked ? AppColors.inkMuted : AppColors.ink,
                  decoration: checked ? TextDecoration.lineThrough : null,
                ),
              ),
            ),
            if (inPantry == true)
              _pill(context.l.rdAtHome, AppColors.sageBg, AppColors.sage)
            else if (inPantry == false && _isInList(ing.name))
              _pill(context.l.rdInList, AppColors.line, AppColors.inkMuted)
            else if (inPantry == false)
              // Lo que falta se manda a la compra con un toque.
              InkWell(
                borderRadius: BorderRadius.circular(999),
                onTap: _addingMissing
                    ? null
                    : () => _addMissing([ing.name.trim()]),
                child: _pill(
                  context.l.rdToShopping,
                  AppColors.terracottaBg,
                  AppColors.terracotta,
                  icon: Icons.add_rounded,
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// Fila del panel: «Calabacín 2 uds» y, a la derecha, si
  /// está en casa, en la lista o un toque para mandarlo a la compra.
  Widget _warmIngredientRow(int i, Ingredient ing, {required bool? inPantry}) {
    final checked = _checkedIngs.contains(i);
    final p = _ingredientParts(ing);
    final ink = checked ? AppColors.inkMuted : AppColors.ink;
    final quiet = AppFonts.sans(fontSize: 15, color: AppColors.inkMuted);
    return InkWell(
      onTap: () {
        HapticFeedback.selectionClick();
        setState(() => checked ? _checkedIngs.remove(i) : _checkedIngs.add(i));
      },
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 56),
        child: Padding(
          padding: const EdgeInsets.only(left: 14),
          child: Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Strike(
                    done: checked,
                    text: Text.rich(
                      TextSpan(
                        children: [
                          TextSpan(text: p.name),
                          if (p.prefix.isNotEmpty)
                            TextSpan(
                              text: '  ${p.prefix.replaceAll(' ', '\u00A0')}',
                              style: TextStyle(color: AppColors.inkMuted),
                            ),
                        ],
                      ),
                      style: AppFonts.sans(fontSize: 17, color: ink),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              if (inPantry == true)
                Padding(
                  padding: const EdgeInsets.only(right: 14),
                  child: Row(
                    children: [
                      Icon(
                        Icons.check_rounded,
                        size: 18,
                        color: AppColors.done,
                      ),
                      const SizedBox(width: 4),
                      Text(context.l.rdAtHome, style: quiet),
                    ],
                  ),
                )
              else if (inPantry == false && _isInList(ing.name))
                Padding(
                  padding: const EdgeInsets.only(right: 14),
                  child: Text(context.l.rdInList, style: quiet),
                )
              else if (inPantry == false)
                TextButton(
                  onPressed: _addingMissing
                      ? null
                      : () => _addMissing([ing.name.trim()]),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.terracottaText,
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    textStyle: AppFonts.sans(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  child: Text(context.l.rdToShopping),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _pill(String text, Color bg, Color fg, {IconData? icon}) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(
      color: bg,
      borderRadius: BorderRadius.circular(999),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (icon != null) Icon(icon, size: 14, color: fg),
        Text(
          text,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w700,
            color: fg,
          ),
        ),
      ],
    ),
  );

  Widget _stepsTab(List<String> steps) {
    if (steps.isEmpty) {
      return Text(context.l.rdNoSteps, style: AppTextStyles.bodyMuted);
    }
    if (AppColors.warm) {
      return Panel(
        children: [
          for (var i = 0; i < steps.length; i++) _warmStepRow(i, steps[i]),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [for (var i = 0; i < steps.length; i++) _stepRow(i, steps[i])],
    );
  }

  Widget _warmStepRow(int i, String step) {
    final done = _doneSteps.contains(i);
    final minutes = stepTimerMinutes(step);
    return InkWell(
      onTap: () {
        HapticFeedback.selectionClick();
        setState(() => done ? _doneSteps.remove(i) : _doneSteps.add(i));
      },
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 32,
              child: done
                  ? Align(
                      alignment: Alignment.centerLeft,
                      child: Icon(Icons.check_rounded, color: AppColors.done),
                    )
                  : Text('${i + 1}', style: AppTextStyles.headline),
            ),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    step,
                    style: AppFonts.sans(
                      fontSize: 17,
                      height: 1.45,
                      color: done ? AppColors.inkMuted : AppColors.ink,
                    ),
                  ),
                  if (minutes != null && !done) ...[
                    const SizedBox(height: 4),
                    Text('$minutes min', style: AppTextStyles.bodyMuted),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _stepRow(int i, String step) {
    final done = _doneSteps.contains(i);
    final minutes = stepTimerMinutes(step);
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Material(
        color: done ? AppColors.card.withValues(alpha: 0.5) : AppColors.card,
        borderRadius: BorderRadius.circular(AppRadius.lg),
        child: InkWell(
          borderRadius: BorderRadius.circular(AppRadius.lg),
          onTap: () {
            HapticFeedback.selectionClick();
            setState(() => done ? _doneSteps.remove(i) : _doneSteps.add(i));
          },
          child: Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 30,
                  height: 30,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: done ? AppColors.sage : AppColors.ink,
                    shape: BoxShape.circle,
                  ),
                  child: done
                      ? Icon(
                          Icons.check_rounded,
                          size: 18,
                          color: AppColors.onTerracotta,
                        )
                      : Text(
                          '${i + 1}',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: AppColors.cream,
                          ),
                        ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Strike(
                        done: done,
                        text: Text(
                          step,
                          style: TextStyle(
                            fontSize: 17,
                            height: 1.4,
                            color: done ? AppColors.inkMuted : AppColors.ink,
                          ),
                        ),
                      ),
                      if (minutes != null && !done)
                        Padding(
                          padding: const EdgeInsets.only(top: 6),
                          child: Row(
                            children: [
                              Icon(
                                Icons.timer_outlined,
                                size: 15,
                                color: AppColors.inkMuted,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                '$minutes min',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                  color: AppColors.inkMuted,
                                ),
                              ),
                            ],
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

  Widget _nutritionTab(Recipe r) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _card(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                context.l.rdPerServingTitle,
                style: const TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 17,
                ),
              ),
              const SizedBox(height: 12),
              if (r.calories != null || r.protein != null)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    if (r.calories != null) _macro('${r.calories}', 'kcal'),
                    if (r.protein != null)
                      _macro(
                        '${r.protein!.toStringAsFixed(0)}g',
                        context.l.diaProtein,
                      ),
                    if (r.carbs != null)
                      _macro(
                        '${r.carbs!.toStringAsFixed(0)}g',
                        context.l.diaCarbs,
                      ),
                    if (r.fat != null)
                      _macro('${r.fat!.toStringAsFixed(0)}g', context.l.diaFat),
                  ],
                )
              else
                Text(context.l.rdNoNutrition, style: AppTextStyles.bodyMuted),
              if (r.kcalPer100g != null)
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Text(
                    '${r.kcalPer100g!.toStringAsFixed(0)} kcal / 100 g',
                    style: TextStyle(color: AppColors.inkMuted, fontSize: 13),
                  ),
                ),
              if (_cost != null) ...[
                const SizedBox(height: 12),
                const Divider(height: 1),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Icon(Icons.euro_rounded, size: 18, color: AppColors.sage),
                    const SizedBox(width: 8),
                    Text(
                      context.l.rdPerServing(money(_cost!.perServing)),
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      context.l.rdTotal(money(_cost!.total)),
                      style: TextStyle(fontSize: 13, color: AppColors.inkMuted),
                    ),
                  ],
                ),
                if (_cost!.approx)
                  Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      context.l.rdApproxCost,
                      style: TextStyle(fontSize: 13, color: AppColors.inkMuted),
                    ),
                  ),
              ],
            ],
          ),
        ),
        if (r.kcalPer100g != null) ...[
          const SizedBox(height: 16),
          _autoTaperCard(r),
        ],
      ],
    );
  }

  /// Barra fija de abajo: paso a paso + acceso directo "Ya lo cociné".
  Future<void> _startCook(Recipe r, List<String> steps) async {
    final ings = await _ingredientsFuture;
    if (!mounted) return;
    final done = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        builder: (_) => CookModeScreen(
          title: r.title,
          steps: [for (final s in steps) CookStep.fromText(s)],
          ingredients: [for (final i in ings) _ingredientLine(i)],
          photoFor: (name) => ProductPhotoResolver(
            _client,
          ).photoFor(homeId: r.homeId, name: name),
        ),
      ),
    );
    _loadCooking();
    if (done == true && mounted) await _finishCooking();
  }

  /// Estilo cálido: a la izquierda, mandar lo que falta a la compra (o
  /// «Hecho» si no falta nada); a la derecha, «Cocinar» en tinta.
  Widget _warmCookBar(Recipe r, List<String> steps) {
    final cooks = steps.isNotEmpty && r.needsCooking;
    const pill = RoundedRectangleBorder(borderRadius: AppRadius.mdRadius);
    final text = AppFonts.sans(fontSize: 17, fontWeight: FontWeight.w700);
    return ColoredBox(
      color: AppColors.cream,
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
          child: FutureBuilder<List<Ingredient>>(
            future: _ingredientsFuture,
            builder: (context, snap) {
              final ings = snap.data ?? const <Ingredient>[];
              final toAdd = _pantry.isEmpty
                  ? const <String>[]
                  : [
                      for (final m in splitByPantry([
                        for (final i in ings) i.name,
                      ], _pantry).missing)
                        if (!_isInList(m)) m,
                    ];
              final left = toAdd.isNotEmpty
                  ? OutlinedButton(
                      onPressed: _addingMissing
                          ? null
                          : () => _addMissing(toAdd),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.ink,
                        backgroundColor: AppColors.card,
                        side: BorderSide(color: AppColors.control),
                        shape: pill,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        textStyle: text,
                      ),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(context.l.rdAddNToShop(toAdd.length)),
                      ),
                    )
                  : OutlinedButton.icon(
                      onPressed: _finishCooking,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: AppColors.ink,
                        backgroundColor: AppColors.card,
                        side: BorderSide(color: AppColors.control),
                        shape: pill,
                        textStyle: text,
                      ),
                      icon: const Icon(Icons.check_rounded, size: 20),
                      label: Text(
                        cooks ? context.l.rdCookedShort : context.l.kindDone,
                      ),
                    );
              return Row(
                children: [
                  Expanded(child: SizedBox(height: 52, child: left)),
                  if (cooks) ...[
                    const SizedBox(width: 10),
                    Expanded(
                      child: SizedBox(
                        height: 52,
                        child: FilledButton(
                          onPressed: () => _startCook(r, steps),
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.action,
                            foregroundColor: AppColors.onAction,
                            shape: pill,
                            textStyle: text,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Flexible(
                                child: Text(
                                  _cooking
                                      ? context.l.cmResume
                                      : context.l.rdCook,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _cookBar(Recipe r, List<String> steps) {
    if (AppColors.warm) return _warmCookBar(r, steps);
    return DecoratedBox(
      decoration: BoxDecoration(
        color: AppColors.cream,
        border: Border(top: BorderSide(color: AppColors.line)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
          // Sin pasos, o el café/yogur: un solo botón, sin modo cocina.
          child: steps.isEmpty || !r.needsCooking
              ? SizedBox(
                  height: 56,
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: _finishCooking,
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.action,
                      foregroundColor: AppColors.onAction,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(999),
                      ),
                      textStyle: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    icon: const Icon(Icons.check_circle_outline_rounded),
                    label: Text(
                      r.needsCooking
                          ? context.l.rdCookedIt
                          : context.l.kindDone,
                    ),
                  ),
                )
              : Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        height: 56,
                        child: FilledButton.icon(
                          onPressed: () => _startCook(r, steps),
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.action,
                            foregroundColor: AppColors.onAction,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(999),
                            ),
                            textStyle: const TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          icon: const Icon(Icons.soup_kitchen_rounded),
                          label: Text(
                            context.l.rdStartCooking,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Tooltip(
                      message: context.l.rdCookedIt,
                      child: SizedBox(
                        height: 56,
                        child: OutlinedButton.icon(
                          onPressed: _finishCooking,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.ink,
                            backgroundColor: AppColors.card,
                            side: BorderSide(
                              color: AppColors.cardEdge,
                              width: 1.2,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(999),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            textStyle: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          icon: const Icon(
                            Icons.check_circle_outline_rounded,
                            size: 20,
                          ),
                          label: Text(context.l.rdCookedShort),
                        ),
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }

  /// Refresca la despensa local desde la caché optimista tras cocinar.
  Future<void> _reloadPantry() async {
    try {
      final cached = await OfflineProvider.instance.inventory.readCached();
      final items = cached.map(InventoryItem.fromMap).toList();
      if (mounted) {
        setState(() => _pantry = pantryNamesForIdeas(items, max: 1000));
      }
      return;
    } catch (_) {}
    await _loadPantry();
  }

  /// Despensa del hogar para marcar los ingredientes que ya hay.
  Future<void> _loadPantry() async {
    try {
      final rows = await _client
          .from('inventory_items')
          .select()
          .eq('home_id', _recipe.homeId);
      final items = (rows as List)
          .map((r) => InventoryItem.fromMap(Map<String, dynamic>.from(r)))
          .toList();
      if (mounted)
        setState(() => _pantry = pantryNamesForIdeas(items, max: 1000));
    } catch (_) {
      // Sin despensa no se marca nada.
    }
  }

  /// Lo que ya está en la lista de la compra: esos ingredientes dicen "En la
  /// lista" en vez de ofrecer "+ A la compra" otra vez.
  Future<void> _loadShopping() async {
    try {
      final rows = await _client
          .from('shopping_list_items')
          .select('name')
          .eq('home_id', _recipe.homeId)
          .eq('checked', false);
      final names = [for (final r in rows as List) '${r['name'] ?? ''}'];
      if (mounted) setState(() => _shoppingNames = names);
    } catch (_) {
      // Sin lista, se ofrece añadir como siempre.
    }
  }

  bool _isInList(String ingredient) {
    final name = ingredient.trim();
    return _inList.contains(name) ||
        _shoppingNames.any((s) => pantryNameMatches(name, s));
  }

  /// Manda a la lista de la compra los ingredientes que faltan.
  Future<void> _addMissing(List<String> missing) async {
    setState(() => _addingMissing = true);
    try {
      await _client.from('shopping_list_items').insert([
        for (final name in missing)
          ShoppingListItem(
            homeId: _recipe.homeId,
            name: name,
            category: defaultCategoryFor(name),
          ).toInsertMap(),
      ]);
      if (!mounted) return;
      setState(() => _inList.addAll(missing));
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l.rdAddedMissing(missing.length))),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(friendlyError(e, context.l.couldNotAdd))),
      );
    } finally {
      if (mounted) setState(() => _addingMissing = false);
    }
  }

  /// Muestra, para cada miembro del hogar (con perfil), cuántos gramos y kcal
  /// le corresponden de este plato según su perfil. Si el plato tiene
  /// componentes (pollo + arroz...), desglosa los gramos por componente.
  Widget _autoTaperCard(Recipe r) {
    if (_profiles.isEmpty) {
      return _card(
        child: Text(
          context.l.rdNeedProfile,
          style: TextStyle(color: AppColors.inkMuted),
        ),
      );
    }

    final today = DateTime.now().weekday; // 1=Lun..7=Dom
    final rows = <Widget>[];
    for (final p in _profiles) {
      // Si ese miembro come FUERA hoy en todos los tipos de esta receta, se salta.
      final eatsHome = r.mealTypes.any((t) => p.eatsAtHome(t, today));
      if (!eatsHome) continue;

      final kcal = p.caloriesForMealTypes(r.mealTypes);
      if (kcal == null) continue;
      final grams = r.gramsForCalories(kcal);
      if (grams == null) continue;
      final name = (p.fullName?.trim().isNotEmpty == true)
          ? p.fullName!.trim()
          : context.l.rdMember;

      rows.add(
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Text(
                      name,
                      style: const TextStyle(fontWeight: FontWeight.w700),
                    ),
                  ),
                  Text(
                    '${grams.toStringAsFixed(0)} g · $kcal kcal',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppColors.inkMuted,
                    ),
                  ),
                ],
              ),
              // Desglose por componentes del plato (pollo + arroz...)
              if (r.components.any((c) => c.proportion > 0)) ...[
                const SizedBox(height: 4),
                ...r.components
                    .where((c) => c.proportion > 0)
                    .map(
                      (c) => Padding(
                        padding: const EdgeInsets.only(left: 4, top: 2),
                        child: Text(
                          '· ${c.name}: ${c.gramsFromTotal(grams).toStringAsFixed(0)} g',
                          style: TextStyle(
                            color: AppColors.inkMuted,
                            fontSize: 13,
                          ),
                        ),
                      ),
                    ),
              ],
            ],
          ),
        ),
      );
    }

    if (rows.isEmpty) {
      return _card(
        child: Text(
          context.l.rdAdjustSplit,
          style: TextStyle(color: AppColors.inkMuted),
        ),
      );
    }

    return _card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l.rdByProfile,
            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 17),
          ),
          const SizedBox(height: 4),
          Text(
            context.l.rdByProfileHint,
            style: TextStyle(color: AppColors.inkMuted, fontSize: 13),
          ),
          const Divider(height: 20),
          ...rows,
        ],
      ),
    );
  }

  Widget _macro(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 17,
            color: AppColors.ink,
          ),
        ),
        Text(label, style: TextStyle(color: AppColors.inkMuted, fontSize: 13)),
      ],
    );
  }

  Widget _card({
    required Widget child,
    EdgeInsets padding = const EdgeInsets.all(20),
  }) {
    return Container(
      width: double.infinity,
      padding: padding,
      decoration: AppTheme.surfaceDecoration(),
      child: child,
    );
  }
}
