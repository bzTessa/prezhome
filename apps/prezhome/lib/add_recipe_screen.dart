import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

import 'models/ingredient.dart';
import 'models/recipe.dart';
import 'services/freezer_stock.dart';
import 'services/home_country.dart';
import 'services/recipe_photo_service.dart';
import 'services/food_facts_service.dart';
import 'services/recipe_refiner.dart';
import 'services/link_text.dart';
import 'utils/friendly_error.dart';
import 'utils/nutrition_calc.dart';
import 'theme/app_theme.dart';
import 'widgets/animations/celebrate.dart';
import 'widgets/list_skeleton.dart';
import 'l10n/l10n.dart';
import 'services/share_inbox.dart';
import 'theme/soft_input_border.dart';

class AddRecipeScreen extends StatefulWidget {
  /// Si se pasa una receta, la pantalla funciona en modo EDICIÓN.
  final Recipe? recipe;

  /// Al abrir pide el nombre (o la receta entera) y la completa.
  final bool startWithAI;

  /// Al abrir pide el enlace de un vídeo y lee la receta.
  final bool startWithLink;

  /// Enlace o texto compartido desde otra app: se importa sin preguntar.
  final String? shared;

  const AddRecipeScreen({
    super.key,
    this.recipe,
    this.startWithAI = false,
    this.startWithLink = false,
    this.shared,
  });

  bool get isEditing => recipe != null;

  @override
  State<AddRecipeScreen> createState() => _AddRecipeScreenState();
}

class _AddRecipeScreenState extends State<AddRecipeScreen> {
  final _formKey = GlobalKey<FormState>();
  final SupabaseClient _client = Supabase.instance.client;

  bool get _fromLink => widget.startWithLink || widget.shared != null;

  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _instructionsController = TextEditingController();
  final _servingsController = TextEditingController();
  final _gramsController = TextEditingController();
  final _caloriesController = TextEditingController();
  final _proteinController = TextEditingController();
  final _carbsController = TextEditingController();
  final _fatController = TextEditingController();
  final _prepController = TextEditingController();
  final _cookController = TextEditingController();
  final _videoController = TextEditingController();

  String _appliance = 'none';
  final Set<String> _mealTypes = {}; // selección múltiple
  bool _isFavorite = false;
  bool _freezable = false;

  /// Bolsa para cocinar o pieza para tápers (ver [Recipe.freezerPrep]).
  String? _freezerPrep;

  /// "No hace falta cocinar" tocado a mano; null = lo que suponga la app.
  bool? _noCook;
  bool _isLoading = false;

  // Ingredientes/raciones y kcal tal y como se cargaron (edición o IA): si al
  // guardar cambian los ingredientes y nadie tocó las kcal, se recalculan.
  String? _loadedSig;
  String _loadedKcal = '';
  bool _aiLoading = false;
  bool _loadingInitial = false;

  // Imagen de la receta
  final _picker = ImagePicker();
  Uint8List? _newImageBytes; // imagen recién elegida (aún sin subir)
  String? _newImageExt;
  String?
  _existingImageUrl; // la que ya tenía la receta (en edición), para previsualizar
  // Al editar conservamos POR SEPARADO la foto manual (image_path, bucket) y la
  // externa (image_url, Pexels) que ya tenía la receta, para no perder ninguna
  // al guardar. El getter combinado `imageUrl` solo sirve para previsualizar.
  String? _existingImagePath; // foto manual previa (bucket)
  String? _existingExternalImageUrl; // foto externa previa (Pexels)

  /// Nombre del plato en inglés que da la IA al generar/importar la receta;
  /// afina la búsqueda de la foto automática.
  String? _photoQueryEn;

  final List<_IngredientControllers> _ingredients = [_IngredientControllers()];

  // Componentes del plato (pollo/arroz...) que vienen de la IA o de la receta.
  // Se conservan y guardan; no se editan en el formulario para no complicarlo.
  List<RecipeComponent> _components = const [];
  int? _freezerDays; // días recomendados de congelación (de la IA)

  @override
  void initState() {
    super.initState();
    if (widget.recipe != null) {
      _prefillFromRecipe(widget.recipe!);
    } else {
      _mealTypes.add('lunch');
      if (widget.startWithAI || _fromLink) {
        WidgetsBinding.instance.addPostFrameCallback((_) async {
          final started = _fromLink
              ? await _importFromLink(shared: widget.shared)
              : await _fillWithAI();
          // Si se cancela o no sale, se vuelve a elegir cómo añadirla en vez
          // de quedarse en el formulario vacío.
          if (!started && mounted) Navigator.of(context).pop();
        });
      }
    }
  }

  void _prefillFromRecipe(Recipe r) {
    _titleController.text = r.title;
    _descriptionController.text = r.description ?? '';
    _instructionsController.text = r.instructions ?? '';
    _servingsController.text = r.servings.toString();
    _gramsController.text = r.gramsPerServing == null
        ? ''
        : (r.gramsPerServing! % 1 == 0
              ? r.gramsPerServing!.toStringAsFixed(0)
              : r.gramsPerServing!.toString());
    _caloriesController.text = r.calories?.toString() ?? '';
    _proteinController.text = r.protein?.toStringAsFixed(0) ?? '';
    _carbsController.text = r.carbs?.toStringAsFixed(0) ?? '';
    _fatController.text = r.fat?.toStringAsFixed(0) ?? '';
    _prepController.text = r.prepTimeMinutes?.toString() ?? '';
    _cookController.text = r.cookTimeMinutes?.toString() ?? '';
    _videoController.text = r.videoUrl ?? '';
    _appliance = r.appliance;
    _mealTypes
      ..clear()
      ..addAll(r.mealTypes.isEmpty ? ['lunch'] : r.mealTypes);
    _isFavorite = r.isFavorite;
    _freezable = r.freezable;
    _freezerPrep = r.freezerPrep;
    _noCook = r.noCook;
    _components = r.components;
    _freezerDays = r.freezerDays;
    _existingImageUrl = r.imageUrl;
    _existingImagePath = r.imagePath;
    _existingExternalImageUrl = r.externalImageUrl;
    // Cargar ingredientes existentes de la receta.
    _loadingInitial = true;
    _loadIngredients(r.id);
  }

  Future<void> _loadIngredients(String recipeId) async {
    try {
      final res = await _client
          .from('recipe_ingredients')
          .select()
          .eq('recipe_id', recipeId)
          .order('position');
      final list = (res as List).map((m) => Ingredient.fromMap(m)).toList();
      if (list.isNotEmpty) {
        for (final ing in _ingredients) {
          ing.dispose();
        }
        _ingredients
          ..clear()
          ..addAll(
            list.map((ing) {
              final c = _IngredientControllers();
              c.name.text = ing.name;
              c.quantity.text = ing.quantity == null
                  ? ''
                  : (ing.quantity! % 1 == 0
                        ? ing.quantity!.toStringAsFixed(0)
                        : ing.quantity!.toString());
              c.unit.text = ing.unit ?? '';
              return c;
            }),
          );
      }
    } catch (_) {
      // Si falla, se queda con una fila vacía.
    } finally {
      _snapshotNutrition();
      if (mounted) setState(() => _loadingInitial = false);
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    _instructionsController.dispose();
    _servingsController.dispose();
    _gramsController.dispose();
    _caloriesController.dispose();
    _proteinController.dispose();
    _carbsController.dispose();
    _fatController.dispose();
    _prepController.dispose();
    _cookController.dispose();
    _videoController.dispose();
    for (final ing in _ingredients) {
      ing.dispose();
    }
    super.dispose();
  }

  double? _parseD(TextEditingController c) {
    final t = c.text.trim().replaceAll(',', '.');
    if (t.isEmpty) return null;
    return double.tryParse(t);
  }

  int? _parseI(TextEditingController c) {
    final t = c.text.trim();
    if (t.isEmpty) return null;
    return int.tryParse(t);
  }

  /// Comprueba de forma laxa si el texto parece un enlace http/https. Solo se
  /// usa para avisar suavemente; nunca para impedir guardar la receta.
  bool _looksLikeUrl(String text) {
    final uri = Uri.tryParse(text);
    return uri != null &&
        (uri.scheme == 'http' || uri.scheme == 'https') &&
        uri.host.isNotEmpty;
  }

  /// Devuelve true si la receta quedó rellenada.
  Future<bool> _fillWithAI() async {
    final query = await showDialog<String>(
      context: context,
      builder: (context) {
        final controller = TextEditingController();
        return AlertDialog(
          scrollable: true,
          backgroundColor: AppColors.cream,
          title: Text(context.l.arWriteName),
          content: TextField(
            controller: controller,
            autofocus: true,
            maxLines: 6,
            minLines: 1,
            decoration: InputDecoration(
              hintText: context.l.arWriteNameHint,
              filled: true,
              fillColor: AppColors.card,
              border: SoftInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(context.l.cancel),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.wood,
                foregroundColor: AppColors.ink,
                elevation: 0,
              ),
              onPressed: () =>
                  Navigator.of(context).pop(controller.text.trim()),
              child: Text(context.l.arGenerate),
            ),
          ],
        );
      },
    );

    if (query == null || query.isEmpty) return false;

    setState(() => _aiLoading = true);
    try {
      // Sin súper: la receta sirve para cualquiera (si el texto pegado nombra
      // uno, la IA lo respeta).
      final res = await _client.functions.invoke(
        'generate-recipe',
        body: {'query': query, ...HomeCountry.aiLocale},
      );

      final data = res.data;
      if (data is Map && data['recipe'] is Map) {
        await _applyAIRecipeRefined(
          Map<String, dynamic>.from(data['recipe'] as Map),
        );
        if (mounted) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(context.l.arFilled)));
        }
        return true;
      } else {
        final msg = (data is Map && data['error'] != null)
            ? data['error'].toString()
            : appL10n.errRecipeComplete;
        throw msg;
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(friendlyError(e, context.l.arFillError)),
            backgroundColor: AppColors.expired,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _aiLoading = false);
    }
    return false;
  }

  /// Importa una receta desde el enlace de un vídeo (TikTok, Instagram,
  /// YouTube) o una web, desde el texto pegado o desde una captura/foto. Llama
  /// a la edge function import-recipe-link y rellena el formulario conservando
  /// portada y enlace final. Devuelve true si la receta quedó rellenada.
  Future<bool> _importFromLink({
    String? link,
    String? note,
    String? shared,
  }) async {
    final choice = shared != null
        ? _ImportDialogResult(text: (firstUrl(shared) ?? shared).trim())
        : await showDialog<_ImportDialogResult>(
            context: context,
            builder: (ctx) {
              final controller = TextEditingController();
              final post = link == null ? null : Uri.tryParse(link);
              final insta =
                  post != null &&
                  RegExp(
                    r'(^|\.)(instagram\.com|instagr\.am)$',
                  ).hasMatch(post.host);
              return _PasteOnReturn(
                // Al volver de Instagram con la descripción copiada, se pega.
                enabled: insta,
                onText: (t) => controller.text = t,
                child: AlertDialog(
                  scrollable: true,
                  backgroundColor: AppColors.cream,
                  title: Text(
                    link == null ? context.l.arImport : context.l.arPasteRecipe,
                  ),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        insta
                            ? context.l.arInstaHint
                            : note ?? context.l.arImportHint,
                        style: const TextStyle(fontSize: 13),
                      ),
                      if (insta) ...[
                        const SizedBox(height: 10),
                        FilledButton.icon(
                          onPressed: () => launchUrl(
                            post,
                            mode: LaunchMode.externalApplication,
                          ),
                          style: FilledButton.styleFrom(
                            backgroundColor: AppColors.terracotta,
                            foregroundColor: AppColors.onTerracotta,
                          ),
                          icon: const Icon(Icons.open_in_new_rounded, size: 18),
                          label: Text(context.l.arOpenPost),
                        ),
                      ],
                      const SizedBox(height: 12),
                      TextField(
                        controller: controller,
                        autofocus: true,
                        minLines: 1,
                        maxLines: 6,
                        keyboardType: TextInputType.multiline,
                        decoration: InputDecoration(
                          hintText: link == null
                              ? context.l.arLinkOrText
                              : context.l.arRecipeText,
                          suffixIcon: IconButton(
                            tooltip: context.l.paste,
                            icon: const Icon(Icons.content_paste_rounded),
                            onPressed: () async {
                              final clip = await Clipboard.getData(
                                Clipboard.kTextPlain,
                              );
                              final text = clip?.text?.trim() ?? '';
                              if (text.isNotEmpty) controller.text = text;
                            },
                          ),
                          filled: true,
                          fillColor: AppColors.card,
                          border: SoftInputBorder(
                            borderRadius: BorderRadius.circular(16),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      OutlinedButton.icon(
                        onPressed: () => Navigator.of(
                          ctx,
                        ).pop(const _ImportDialogResult(pickPhoto: true)),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.terracottaText,
                          side: BorderSide(color: AppColors.cardEdge),
                        ),
                        icon: const Icon(
                          Icons.photo_library_outlined,
                          size: 18,
                        ),
                        label: Text(context.l.arImportFromPhoto),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        context.l.arImportPhotoHint,
                        style: TextStyle(
                          fontSize: 11.5,
                          color: AppColors.inkMuted,
                        ),
                      ),
                    ],
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(ctx).pop(),
                      child: Text(context.l.cancel),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.wood,
                        foregroundColor: AppColors.ink,
                        elevation: 0,
                      ),
                      onPressed: () => Navigator.of(
                        ctx,
                      ).pop(_ImportDialogResult(text: controller.text.trim())),
                      child: Text(context.l.arImportBtn),
                    ),
                  ],
                ),
              );
            },
          );

    if (choice == null || !mounted) return false;

    String? imageBase64;
    String? imageMime;
    if (choice.pickPhoto) {
      final file = await _picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1200,
        imageQuality: 80,
      );
      if (file == null || !mounted) return false;
      final bytes = await file.readAsBytes();
      if (!mounted) return false;
      imageBase64 = base64Encode(bytes);
      final lower = file.name.toLowerCase();
      imageMime = lower.endsWith('.png')
          ? 'image/png'
          : lower.endsWith('.webp')
          ? 'image/webp'
          : 'image/jpeg';
    }

    final input = (choice.text ?? '').trim();
    if (!choice.pickPhoto && input.isEmpty) return false;
    final isUrl = !choice.pickPhoto && link == null && _looksLikeUrl(input);
    final url = link ?? (isUrl ? input : null);
    if (!choice.pickPhoto && !isUrl && input.length < 15) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l.arNeedLink)));
      return false;
    }

    String? needText;
    setState(() => _aiLoading = true);
    try {
      // Primero leemos enlace/texto/portada desde el móvil; si el servidor
      // recibió captura, la analizamos directamente.
      final preview = isUrl ? await fetchLinkPreview(input) : null;
      final text = choice.pickPhoto ? null : (isUrl ? preview?.text : input);
      final res = await _client.functions.invoke(
        'import-recipe-link',
        body: {
          'url': ?url,
          'text': ?text,
          'image_base64': ?imageBase64,
          'image_mime': ?imageMime,
          ...HomeCountry.aiLocale,
        },
      );
      final data = res.data;
      if (data is Map && data['recipe'] is Map) {
        final recipeMap = Map<String, dynamic>.from(data['recipe'] as Map);
        await _applyAIRecipeRefined(recipeMap);
        final coverCandidate =
            preview?.imageUrl ?? recipeMap['source_image_url']?.toString();
        final coverUri = coverCandidate != null
            ? Uri.tryParse(coverCandidate.trim())
            : null;
        final validCover =
            coverUri != null &&
                (coverUri.scheme == 'http' || coverUri.scheme == 'https') &&
                coverUri.host.isNotEmpty
            ? coverCandidate!.trim()
            : null;
        final resolvedUrl = preview?.resolvedUrl?.trim();
        final resolvedUri = resolvedUrl != null
            ? Uri.tryParse(resolvedUrl)
            : null;
        final finalVideoUrl =
            (resolvedUri != null &&
                (resolvedUri.scheme == 'http' ||
                    resolvedUri.scheme == 'https') &&
                resolvedUri.host.isNotEmpty)
            ? resolvedUrl!
            : url;
        if (mounted) {
          setState(() {
            if (validCover != null && _newImageBytes == null) {
              _existingExternalImageUrl = validCover;
              _existingImageUrl = validCover;
            }
            // Conservamos el enlace resuelto o el original como fuente.
            if (finalVideoUrl != null) _videoController.text = finalVideoUrl;
          });
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(context.l.arImported)));
        }
        return true;
      } else {
        final msg = (data is Map && data['error'] != null)
            ? data['error'].toString()
            : appL10n.errRecipeImport;
        throw msg;
      }
    } catch (e) {
      final d = e is FunctionException ? e.details : null;
      if ((isUrl || choice.pickPhoto) && d is Map && d['need_text'] == true) {
        needText = d['error']?.toString();
      } else if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(friendlyError(e, context.l.arImportError)),
            backgroundColor: AppColors.expired,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _aiLoading = false);
    }
    // El enlace o la imagen no se pudo leer: pedimos texto u otra captura.
    if (needText != null && mounted) {
      return _importFromLink(link: url, note: needText);
    }
    return false;
  }

  /// Refina una receta recién recibida de la IA con Open Food Facts (cantidades
  /// prácticas con formatos de súper reales + nutrición sumando ingredientes) y
  /// luego rellena el formulario. Best-effort: si OFF no responde, cae a la
  /// receta tal cual la dio la IA (nunca bloquea el rellenado).
  Future<void> _applyAIRecipeRefined(Map<String, dynamic> r) async {
    _photoQueryEn = r['photo_query_en']?.toString();
    try {
      final servings = int.tryParse((r['servings'] ?? '').toString()) ?? 1;
      final rawIngredients = (r['ingredients'] is List)
          ? (r['ingredients'] as List)
                .whereType<Map>()
                .map((m) => Map<String, dynamic>.from(m))
                .toList()
          : <Map<String, dynamic>>[];
      if (rawIngredients.isNotEmpty) {
        final refined = await RecipeRefiner(
          FoodFactsService(_client),
        ).refine(raw: rawIngredients, servings: servings);
        // Sustituimos los ingredientes por los prácticos.
        r['ingredients'] = refined.ingredients
            .map(
              (ing) => {
                'name': ing.name,
                'quantity': ing.quantity,
                'unit': ing.unit,
              },
            )
            .toList();
        // Si OFF dio nutrición fiable, pisamos la estimación de la IA.
        final nut = refined.nutrition;
        if (nut != null) {
          r['calories_per_serving'] = nut.kcal;
          r['protein_grams'] = nut.protein;
          r['carbs_grams'] = nut.carbs;
          r['fat_grams'] = nut.fat;
        }
      }
    } catch (_) {
      // Si algo falla, seguimos con la receta original.
    }
    if (mounted) _applyAIRecipe(r);
  }

  void _applyAIRecipe(Map<String, dynamic> r) {
    String s(dynamic v) => v == null ? '' : v.toString();

    setState(() {
      _titleController.text = s(r['title']);
      _descriptionController.text = s(r['description']);
      if (r['instructions'] != null) {
        _instructionsController.text = s(r['instructions']);
      }
      if (r['servings'] != null) _servingsController.text = s(r['servings']);
      if (r['grams_per_serving'] != null) {
        _gramsController.text = s(r['grams_per_serving']);
      }
      if (r['calories_per_serving'] != null) {
        _caloriesController.text = s(r['calories_per_serving']);
      }
      if (r['protein_grams'] != null) {
        _proteinController.text = s(r['protein_grams']);
      }
      if (r['carbs_grams'] != null) _carbsController.text = s(r['carbs_grams']);
      if (r['fat_grams'] != null) _fatController.text = s(r['fat_grams']);
      if (r['prep_minutes'] != null)
        _prepController.text = s(r['prep_minutes']);
      if (r['cook_minutes'] != null)
        _cookController.text = s(r['cook_minutes']);

      final appliance = s(r['appliance']);
      if (Recipe.applianceLabels.containsKey(appliance)) _appliance = appliance;

      // Tipos de comida (array). Fallback al singular por compatibilidad.
      final rawTypes = r['meal_types'];
      final types = <String>{};
      if (rawTypes is List) {
        for (final t in rawTypes) {
          final key = t.toString();
          if (Recipe.mealTypeLabels.containsKey(key)) types.add(key);
        }
      }
      if (types.isEmpty &&
          Recipe.mealTypeLabels.containsKey(s(r['meal_type']))) {
        types.add(s(r['meal_type']));
      }
      if (types.isNotEmpty) {
        _mealTypes
          ..clear()
          ..addAll(types);
      }

      if (r['freezable'] is bool) _freezable = r['freezable'] as bool;

      final ings = r['ingredients'];
      if (ings is List && ings.isNotEmpty) {
        for (final ing in _ingredients) {
          ing.dispose();
        }
        _ingredients
          ..clear()
          ..addAll(
            ings.map((raw) {
              final m = raw is Map ? raw : <String, dynamic>{};
              final c = _IngredientControllers();
              c.name.text = s(m['name']);
              if (m['quantity'] != null) c.quantity.text = s(m['quantity']);
              c.unit.text = s(m['unit']);
              return c;
            }),
          );
        if (_ingredients.isEmpty) _ingredients.add(_IngredientControllers());
      }

      if (r['freezer_days'] != null) {
        _freezerDays = int.tryParse(r['freezer_days'].toString());
      }
      // Componentes del plato (pollo + arroz...) generados por la IA
      final comps = r['components'];
      if (comps is List) {
        _components = comps
            .whereType<Map>()
            .map((m) => RecipeComponent.fromMap(Map<String, dynamic>.from(m)))
            .where((c) => c.name.isNotEmpty)
            .toList();
      }
    });
    _snapshotNutrition();
  }

  String _nutritionSig() => [
    _servingsController.text.trim(),
    for (final i in _ingredients)
      '${i.quantity.text.trim()}|${i.unit.text.trim()}|${i.name.text.trim()}',
  ].join('\n');

  void _snapshotNutrition() {
    _loadedSig = _nutritionSig();
    _loadedKcal = _caloriesController.text.trim();
  }

  /// Si cambiaron ingredientes o raciones (o no hay kcal) y la persona no
  /// escribió las kcal a mano, las recalcula sumando los ingredientes con
  /// Open Food Facts. Best-effort: si no hay datos fiables, deja las que había.
  Future<bool> _recalcNutritionIfNeeded(int servings) async {
    final kcalText = _caloriesController.text.trim();
    final typedByHand = kcalText != _loadedKcal;
    final changed = _nutritionSig() != _loadedSig || kcalText.isEmpty;
    if (typedByHand || !changed) return false;
    try {
      final facts = FoodFactsService(_client);
      final ings = <NutriIngredient>[];
      for (final i in _ingredients) {
        final name = i.name.text.trim();
        if (name.isEmpty) continue;
        final f = await facts.lookup(name);
        ings.add(
          NutriIngredient(
            quantity: _parseD(i.quantity),
            unit: i.unit.text.trim(),
            per100g: f.found && f.kcal100 != null
                ? Per100g(
                    kcal: f.kcal100!,
                    protein: f.protein100 ?? 0,
                    carbs: f.carbs100 ?? 0,
                    fat: f.fat100 ?? 0,
                  )
                : null,
          ),
        );
      }
      final n = computeRecipeNutrition(ings, servings);
      if (!n.isReliable) return false;
      _caloriesController.text = '${n.kcal}';
      _proteinController.text = '${n.protein}';
      _carbsController.text = '${n.carbs}';
      _fatController.text = '${n.fat}';
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> _pickImage() async {
    final file = await _picker.pickImage(
      source: ImageSource.gallery,
      maxWidth: 1200,
      imageQuality: 82,
    );
    if (file == null) return;
    final bytes = await file.readAsBytes();
    setState(() {
      _newImageBytes = bytes;
      _newImageExt = file.name.contains('.')
          ? file.name.split('.').last.toLowerCase()
          : 'jpg';
    });
  }

  /// Devuelve el detalle real de un error de subida al Storage para poder
  /// diagnosticar fallos como el 403 "new row violates row-level security
  /// policy". Un `e.toString()` de StorageException suele quedarse corto, asi
  /// que extraemos message, statusCode y, si existe, el campo error/cuerpo.
  String _describeUploadError(Object e) {
    if (e is StorageException) {
      final parts = <String>[];
      if (e.message.isNotEmpty) parts.add(e.message);
      if (e.statusCode != null) parts.add('status ${e.statusCode}');
      if (e.error != null && e.error!.isNotEmpty) parts.add('error ${e.error}');
      if (parts.isEmpty) return e.toString();
      return parts.join(' · ');
    }
    return e.toString();
  }

  /// Sube la imagen elegida al bucket y devuelve su ruta (o null si no hay).
  Future<String?> _uploadImageIfAny(String homeId) async {
    if (_newImageBytes == null) return null;
    final ext = (_newImageExt == 'png') ? 'png' : 'jpg';
    final path = '$homeId/${DateTime.now().millisecondsSinceEpoch}.$ext';
    await _client.storage
        .from('recipe-images')
        .uploadBinary(
          path,
          _newImageBytes!,
          fileOptions: FileOptions(
            contentType: ext == 'png' ? 'image/png' : 'image/jpeg',
            upsert: false,
          ),
        );
    return path;
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    if (_mealTypes.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l.arPickMealType)));
      return;
    }
    // Aviso suave si el enlace de video no parece una URL. No bloquea: la
    // receta se guarda igual con el texto tal cual lo escribió la persona.
    final videoText = _videoController.text.trim();
    if (videoText.isNotEmpty && !_looksLikeUrl(videoText)) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(context.l.arVideoNotUrl)));
    }
    setState(() => _isLoading = true);
    try {
      final user = _client.auth.currentUser;
      if (user == null) throw 'No hay usuario autenticado';

      final profile = await _client
          .from('profiles')
          .select('home_id')
          .eq('id', user.id)
          .single();
      final homeId = profile['home_id'];
      if (homeId == null) throw 'El usuario no está asignado a ningún hogar.';

      // Subir imagen nueva si se eligió. Si falla (p. ej. incidencia de
      // Storage), no bloqueamos: guardamos la receta sin foto y avisamos.
      String? uploadedPath;
      bool imageFailed = false;
      String? imageError;
      try {
        uploadedPath = await _uploadImageIfAny(homeId);
      } catch (e) {
        imageFailed = true;
        imageError = _describeUploadError(e);
        // Traza completa en consola para diagnosticar el 403 de Storage.
        debugPrint('AddRecipeScreen._uploadImageIfAny error: $e');
      }

      // Foto automática (Pexels) SOLO al CREAR una receta nueva sin foto manual.
      // Política de edición: NUNCA re-buscamos foto al editar; conservamos la
      // que hubiera (manual o Pexels). Así una edición (cambiar título, marcar
      // favorita, ajustar raciones...) nunca pierde ni reemplaza la foto.
      // La foto manual (uploadedPath -> image_path) tiene prioridad. Degrada
      // con elegancia: si falla o viene null, se guarda sin foto (placeholder).
      String? autoImageUrl;
      final title = _titleController.text.trim();
      final needsAutoPhoto =
          !widget.isEditing &&
          _newImageBytes == null &&
          uploadedPath == null &&
          _existingExternalImageUrl == null &&
          title.isNotEmpty;
      if (needsAutoPhoto) {
        // No bloquea el alta: si no hay foto, se guarda sin ella.
        autoImageUrl = await RecipePhotoService(_client).find(
          title: title,
          titleEn: _photoQueryEn,
          description: _descriptionController.text,
          ingredients: [for (final i in _ingredients) i.name.text],
        );
      }

      // Raciones: las que se escriban; si no, se deducen del peso total.
      final servings =
          _parseI(_servingsController) ??
          estimateServings([
            for (final i in _ingredients)
              (quantity: _parseD(i.quantity), unit: i.unit.text.trim()),
          ], gramsPerServing: _parseD(_gramsController)) ??
          1;
      _servingsController.text = '$servings';
      final nutritionUpdated = await _recalcNutritionIfNeeded(servings);

      final recipe = Recipe(
        id: widget.recipe?.id ?? '',
        homeId: homeId,
        title: _titleController.text.trim(),
        description: _descriptionController.text.trim().isEmpty
            ? null
            : _descriptionController.text.trim(),
        instructions: _instructionsController.text.trim().isEmpty
            ? null
            : _instructionsController.text.trim(),
        servings: servings,
        gramsPerServing: _parseD(_gramsController),
        prepTimeMinutes: _parseI(_prepController),
        cookTimeMinutes: _parseI(_cookController),
        calories: _parseI(_caloriesController),
        protein: _parseD(_proteinController),
        carbs: _parseD(_carbsController),
        fat: _parseD(_fatController),
        appliance: _appliance,
        mealTypes: _mealTypes.toList(),
        isFavorite: _isFavorite,
        freezable: _freezable,
        noCook: _noCook,
        freezerPrep: _freezerPrep,
        // Al crear: la foto recién obtenida de Pexels (o null). Al editar:
        // conservamos la externa previa para que toMap no la pise con null.
        externalImageUrl: autoImageUrl ?? _existingExternalImageUrl,
        imagePath: _existingImagePath,
        videoUrl: _videoController.text.trim().isEmpty
            ? null
            : _videoController.text.trim(),
        components: _components,
        freezerDays: _freezerDays,
      );

      final recipeMap = recipe.toMap();
      // Quitado a mano: toMap solo lo escribe si lo hay.
      if (_freezerPrep == null && widget.recipe?.freezerPrep != null) {
        recipeMap['freezer_prep'] = null;
      }
      // Guardar la ruta de la imagen: la nueva si se subió, si no la que había.
      if (uploadedPath != null) {
        recipeMap['image_path'] = uploadedPath;
      }

      String recipeId;
      if (widget.isEditing) {
        // Actualizar receta existente
        recipeId = widget.recipe!.id;
        await _client.from('recipes').update(recipeMap).eq('id', recipeId);
        // Reemplazar ingredientes: borrar los antiguos y volver a insertar.
        await _client
            .from('recipe_ingredients')
            .delete()
            .eq('recipe_id', recipeId);
      } else {
        final inserted = await _client
            .from('recipes')
            .insert(recipeMap)
            .select('id')
            .single();
        recipeId = inserted['id'] as String;
      }

      final ingredientRows = <Map<String, dynamic>>[];
      var pos = 0;
      for (final ing in _ingredients) {
        final name = ing.name.text.trim();
        if (name.isEmpty) continue;
        ingredientRows.add(
          Ingredient(
            name: name,
            quantity: _parseD(ing.quantity),
            unit: ing.unit.text.trim().isEmpty ? null : ing.unit.text.trim(),
            position: pos++,
          ).toInsertMap(recipeId: recipeId, homeId: homeId),
        );
      }
      if (ingredientRows.isNotEmpty) {
        await _client.from('recipe_ingredients').insert(ingredientRows);
      }

      if (mounted) {
        if (nutritionUpdated) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(context.l.arRecalculated)));
        }
        if (imageFailed) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(context.l.arPhotoFailed(imageError ?? ''))),
          );
        }
        if (!widget.isEditing && AppColors.warm) {
          Celebrate.show(
            context,
            size: 200,
            image: 'assets/images/fin_receta.png',
          );
        }
        Navigator.of(context).pop(true);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(friendlyError(e, context.l.arSaveError)),
            backgroundColor: AppColors.expired,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  InputDecoration _dec(String label) => InputDecoration(labelText: label);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cream,
      appBar: AppBar(
        title: Text(
          widget.isEditing ? context.l.rdEdit : context.l.recNew,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: AppColors.cream,
        elevation: 0,
      ),
      body: _loadingInitial
          ? const ListSkeleton(rows: 6, leading: false)
          : _aiLoading
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircularProgressIndicator(),
                  const SizedBox(height: 16),
                  Text(
                    _fromLink
                        ? context.l.arReadingVideo
                        : context.l.arCompleting,
                    style: TextStyle(color: AppColors.inkMuted),
                  ),
                ],
              ),
            )
          : Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(24),
                children: [
                  // Selector de imagen de la receta
                  Semantics(
                    button: true,
                    label: context.l.changePhoto,
                    child: GestureDetector(
                      onTap: _pickImage,
                      child: Container(
                        height: 160,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          color: AppColors.card,
                          image: _newImageBytes != null
                              ? DecorationImage(
                                  image: MemoryImage(_newImageBytes!),
                                  fit: BoxFit.cover,
                                )
                              : (_existingImageUrl != null
                                    ? DecorationImage(
                                        image: NetworkImage(_existingImageUrl!),
                                        fit: BoxFit.cover,
                                      )
                                    : null),
                        ),
                        child:
                            (_newImageBytes == null &&
                                _existingImageUrl == null)
                            ? Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.add_a_photo_outlined,
                                    size: 36,
                                    color: AppColors.inkMuted,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    context.l.arAddPhoto,
                                    style: TextStyle(color: AppColors.inkMuted),
                                  ),
                                ],
                              )
                            : Align(
                                alignment: Alignment.topRight,
                                child: Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: CircleAvatar(
                                    backgroundColor: AppColors.inkMuted,
                                    radius: 16,
                                    child: IconButton(
                                      tooltip: context.l.edit,
                                      padding: EdgeInsets.zero,
                                      icon: Icon(
                                        Icons.edit,
                                        size: 16,
                                        color: AppColors.onTerracotta,
                                      ),
                                      onPressed: _pickImage,
                                    ),
                                  ),
                                ),
                              ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _titleController,
                    decoration: _dec(context.l.arTitleField),
                    validator: (v) => (v == null || v.trim().isEmpty)
                        ? context.l.arTitleRequired
                        : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _descriptionController,
                    decoration: _dec(context.l.arDescription),
                    maxLines: 2,
                  ),
                  const SizedBox(height: 16),
                  // Enlace de video opcional (Instagram, TikTok, YouTube...).
                  // Si el texto no parece una URL mostramos un aviso suave en
                  // _save, pero NO bloqueamos el guardado (ver _save).
                  TextFormField(
                    controller: _videoController,
                    keyboardType: TextInputType.url,
                    decoration: _dec(context.l.arVideoLink),
                  ),
                  const SizedBox(height: 20),

                  // --- Tipos de comida (selección múltiple) ---
                  _SectionTitle(context.l.arMealTypes),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    children: Recipe.mealTypeLabels.entries.map((e) {
                      final selected = _mealTypes.contains(e.key);
                      return FilterChip(
                        label: Text(context.l.mealType(e.key)),
                        selected: selected,
                        onSelected: (v) => setState(() {
                          if (v) {
                            _mealTypes.add(e.key);
                          } else {
                            _mealTypes.remove(e.key);
                          }
                        }),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _servingsController,
                          keyboardType: TextInputType.number,
                          decoration: _dec(context.l.diaServings).copyWith(
                            hintText: context.l.arAuto,
                            helperText: context.l.arServingsHelper,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: _gramsController,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: _dec(context.l.arGramsServing),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // --- Macros ---
                  _SectionTitle(context.l.arNutritionTitle),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _caloriesController,
                    keyboardType: TextInputType.number,
                    decoration: _dec(context.l.diaKcalField),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _proteinController,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: _dec(context.l.diaProteinG),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: _carbsController,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: _dec(context.l.diaCarbsG),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: _fatController,
                          keyboardType: const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          decoration: _dec(context.l.diaFatG),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // --- Tiempos y aparato ---
                  _SectionTitle(context.l.arCooking),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextFormField(
                          controller: _prepController,
                          keyboardType: TextInputType.number,
                          decoration: _dec(context.l.arPrepMin),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextFormField(
                          controller: _cookController,
                          keyboardType: TextInputType.number,
                          decoration: _dec(context.l.arCookMin),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    initialValue: _appliance,
                    decoration: _dec(context.l.arAppliance),
                    items: Recipe.applianceLabels.entries
                        .map(
                          (e) => DropdownMenuItem(
                            value: e.key,
                            child: Text(context.l.appliance(e.key)),
                          ),
                        )
                        .toList(),
                    onChanged: (v) => setState(() => _appliance = v!),
                  ),
                  const SizedBox(height: 8),
                  SwitchListTile(
                    title: Text(context.l.arFreezable),
                    value: _freezable,
                    activeThumbColor: AppColors.wood,
                    contentPadding: EdgeInsets.zero,
                    onChanged: (v) => setState(() {
                      _freezable = v;
                      if (!v) _freezerPrep = null;
                    }),
                  ),
                  if (_freezable) ...[
                    DropdownButtonFormField<String?>(
                      initialValue: _freezerPrep,
                      decoration: _dec(context.l.frzEditorLabel).copyWith(
                        helperText: context.l.frzEditorHint,
                        helperMaxLines: 3,
                      ),
                      items: [
                        DropdownMenuItem<String?>(
                          value: null,
                          child: Text(context.l.frzEditorNone),
                        ),
                        for (final role in kFreezerRoles)
                          DropdownMenuItem<String?>(
                            value: role,
                            child: Text(context.l.frzRole(role)),
                          ),
                      ],
                      onChanged: (v) => setState(() => _freezerPrep = v),
                    ),
                    const SizedBox(height: 8),
                  ],
                  SwitchListTile(
                    title: Text(context.l.kindNoCookSwitch),
                    subtitle: Text(context.l.kindNoCookSwitchSub),
                    value:
                        _noCook ??
                        !Recipe.guessNeedsCooking(
                          title: _titleController.text,
                          mealTypes: _mealTypes.toList(),
                          minutes:
                              (_parseI(_prepController) ?? 0) +
                              (_parseI(_cookController) ?? 0),
                          appliance: _appliance,
                        ),
                    activeThumbColor: AppColors.wood,
                    contentPadding: EdgeInsets.zero,
                    onChanged: (v) => setState(() => _noCook = v),
                  ),
                  SwitchListTile(
                    title: Text(context.l.recFavorite),
                    value: _isFavorite,
                    activeThumbColor: AppColors.wood,
                    contentPadding: EdgeInsets.zero,
                    onChanged: (v) => setState(() => _isFavorite = v),
                  ),
                  const SizedBox(height: 16),

                  // --- Ingredientes ---
                  _SectionTitle(context.l.rdIngredients),
                  const SizedBox(height: 12),
                  ..._buildIngredientRows(),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: TextButton.icon(
                      onPressed: () => setState(
                        () => _ingredients.add(_IngredientControllers()),
                      ),
                      icon: Icon(Icons.add, color: AppColors.ink),
                      label: Text(
                        context.l.arAddIngredient,
                        style: TextStyle(
                          color: AppColors.ink,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // --- Pasos / instrucciones ---
                  _SectionTitle(context.l.arStepsTitle),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _instructionsController,
                    decoration: _dec(context.l.arStepsHint),
                    maxLines: 8,
                    minLines: 4,
                  ),
                  const SizedBox(height: 24),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.wood,
                      foregroundColor: AppColors.ink,
                      minimumSize: const Size.fromHeight(52),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 0,
                    ),
                    onPressed: _isLoading ? null : _save,
                    child: _isLoading
                        ? const CircularProgressIndicator()
                        : Text(
                            widget.isEditing
                                ? context.l.arSaveChanges
                                : context.l.arSaveRecipe,
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),
                  ),
                ],
              ),
            ),
    );
  }

  // Sugerencias de medidas caseras para el campo Unidad. Es solo una ayuda:
  // la usuaria puede escribir cualquier texto libre.
  static const List<String> _householdUnits = [
    'taza',
    'cucharada',
    'cucharadita',
    'unidad',
    'puñado',
    'loncha',
    'rodaja',
    'diente',
    'vaso',
    'lata',
    'bote',
    'pizca',
    'chorro',
    'rebanada',
    'al gusto',
    'g',
    'ml',
  ];

  List<Widget> _buildIngredientRows() {
    final rows = <Widget>[];
    for (var i = 0; i < _ingredients.length; i++) {
      final ing = _ingredients[i];
      rows.add(
        Padding(
          padding: const EdgeInsets.only(bottom: 16),
          // Nombre a lo ancho y cantidad + unidad debajo: en una sola fila
          // los tres campos no caben en un móvil y se cortan.
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: ing.name,
                      decoration: _dec(context.l.arIngredient),
                    ),
                  ),
                  IconButton(
                    tooltip: context.l.remove,
                    icon: Icon(Icons.close, color: AppColors.expired),
                    onPressed: _ingredients.length == 1
                        ? null
                        : () => setState(() {
                            _ingredients.removeAt(i);
                            ing.dispose();
                          }),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: TextField(
                      controller: ing.quantity,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: _dec(context.l.quantity),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 3,
                    child: RawAutocomplete<String>(
                      textEditingController: ing.unit,
                      focusNode: ing.unitFocus,
                      optionsBuilder: (TextEditingValue value) {
                        final q = value.text.trim().toLowerCase();
                        if (q.isEmpty) return _householdUnits;
                        return _householdUnits.where(
                          (u) => u.toLowerCase().contains(q),
                        );
                      },
                      fieldViewBuilder:
                          (context, controller, focusNode, onFieldSubmitted) {
                            return TextField(
                              controller: controller,
                              focusNode: focusNode,
                              decoration: _dec(
                                context.l.unit,
                              ).copyWith(hintText: 'g, taza, cda...'),
                              onSubmitted: (_) => onFieldSubmitted(),
                            );
                          },
                      optionsViewBuilder: (context, onSelected, options) {
                        final opts = options.toList();
                        return Align(
                          alignment: Alignment.topLeft,
                          child: Material(
                            elevation: 4,
                            borderRadius: BorderRadius.circular(12),
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxHeight: 220),
                              child: ListView.builder(
                                padding: EdgeInsets.zero,
                                shrinkWrap: true,
                                itemCount: opts.length,
                                itemBuilder: (context, index) {
                                  final opt = opts[index];
                                  return ListTile(
                                    dense: true,
                                    title: Text(opt),
                                    onTap: () => onSelected(opt),
                                  );
                                },
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    }
    return rows;
  }
}

/// Mientras está abierto, al volver a la app lee el portapapeles y, si trae
/// texto de receta (no un enlace), lo pasa a [onText].
class _PasteOnReturn extends StatefulWidget {
  const _PasteOnReturn({
    required this.child,
    required this.onText,
    this.enabled = true,
  });

  final Widget child;
  final ValueChanged<String> onText;
  final bool enabled;

  @override
  State<_PasteOnReturn> createState() => _PasteOnReturnState();
}

class _PasteOnReturnState extends State<_PasteOnReturn> {
  AppLifecycleListener? _listener;

  @override
  void initState() {
    super.initState();
    if (widget.enabled) _listener = AppLifecycleListener(onResume: _check);
  }

  Future<void> _check() async {
    final clip = await Clipboard.getData(Clipboard.kTextPlain);
    final text = clip?.text?.trim() ?? '';
    if (!mounted || text.length < 40 || text.startsWith('http')) return;
    widget.onText(text);
  }

  @override
  void dispose() {
    _listener?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

class _ImportDialogResult {
  const _ImportDialogResult({this.text, this.pickPhoto = false});

  final String? text;
  final bool pickPhoto;
}

class _IngredientControllers {
  final quantity = TextEditingController();
  final unit = TextEditingController();
  final name = TextEditingController();
  // Foco propio del campo Unidad para el Autocomplete de medidas caseras.
  final unitFocus = FocusNode();

  void dispose() {
    quantity.dispose();
    unit.dispose();
    name.dispose();
    unitFocus.dispose();
  }
}

class _SectionTitle extends StatelessWidget {
  final String text;
  const _SectionTitle(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: AppColors.ink,
      ),
    );
  }
}
