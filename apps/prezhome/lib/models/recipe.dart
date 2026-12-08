import 'package:flutter/material.dart';

import '../services/batch_keep.dart';

class Recipe {
  final String id;
  final String homeId;
  final String title;
  final String? description;
  final String? instructions; // pasos de preparación
  final int servings;
  final int? prepTimeMinutes; // tiempo de preparación
  final int? cookTimeMinutes; // tiempo de cocción
  final int? calories;
  final double? protein;
  final double? carbs;
  final double? fat;
  final String
  appliance; // none | oven | stovetop | pot | airfryer | microwave | blender
  final List<String> mealTypes; // breakfast/lunch/dinner/snack/dessert/drink
  final bool isFavorite;
  final bool freezable;
  final double? gramsPerServing; // peso de una ración ya preparada

  /// URL externa de la foto (banco de imágenes Pexels), tal cual se guarda en
  /// la columna `image_url`. Es una URL http(s) COMPLETA a un recurso externo,
  /// distinta de la foto manual (ver [imageUrl] y la derivación de image_path).
  final String? externalImageUrl;

  /// Ruta de la foto manual dentro del bucket público recipe-images
  /// (columna `image_path`). Se conserva para poder derivar la URL pública.
  final String? imagePath;

  final String? videoUrl; // enlace de video opcional (Instagram, TikTok...)
  final List<RecipeComponent> components; // partes del plato (pollo, arroz...)
  final int? freezerDays; // días recomendados de congelación (estimado por IA)
  // Nombres de ingredientes, solo si la consulta trae recipe_ingredients(name):
  // sirven para buscar recetas por ingrediente.
  final List<String> ingredientNames;

  /// "No hace falta cocinar" elegido a mano en la receta; null = lo decide
  /// [needsCooking] por el nombre, el tipo y el tiempo.
  final bool? noCook;

  /// Receta nueva de una "semana equilibrada" de la IA que aún no se ha
  /// quedado: no sale en Recetas ni en el plan automático hasta guardarla.
  final bool trial;

  /// Receta pensada para el congelador: 'kit' (bolsa que se llena en crudo y
  /// se cocina otro día), 'wrapped' (envuelta una a una, como los burritos)
  /// o una pieza para combinar: 'base', 'protein',
  /// 'sauce', 'veg' o 'chopped' (verdura troceada). Null = receta normal.
  final String? freezerPrep;

  Recipe({
    required this.id,
    required this.homeId,
    required this.title,
    this.description,
    this.instructions,
    required this.servings,
    this.prepTimeMinutes,
    this.cookTimeMinutes,
    this.calories,
    this.protein,
    this.carbs,
    this.fat,
    this.appliance = 'none',
    this.mealTypes = const [],
    this.isFavorite = false,
    this.freezable = false,
    this.gramsPerServing,
    this.externalImageUrl,
    this.imagePath,
    this.videoUrl,
    this.components = const [],
    this.freezerDays,
    this.ingredientNames = const [],
    this.noCook,
    this.trial = false,
    this.freezerPrep,
  });

  factory Recipe.fromMap(Map<String, dynamic> map) {
    // meal_types (array) es lo nuevo; si viene vacío, caemos al meal_type (single).
    final rawTypes = map['meal_types'];
    List<String> types = [];
    if (rawTypes is List) {
      types = rawTypes.map((e) => e.toString()).toList();
    }
    if (types.isEmpty && map['meal_type'] != null) {
      types = [map['meal_type'].toString()];
    }

    return Recipe(
      id: map['id'],
      homeId: map['home_id'],
      title: map['title'],
      description: map['description'],
      instructions: map['instructions'],
      servings: map['servings'] ?? 1,
      prepTimeMinutes: map['prep_minutes'] ?? map['prep_time_minutes'],
      cookTimeMinutes: map['cook_minutes'],
      calories: map['calories_per_serving'],
      protein: (map['protein_grams'] as num?)?.toDouble(),
      carbs: (map['carbs_grams'] as num?)?.toDouble(),
      fat: (map['fat_grams'] as num?)?.toDouble(),
      appliance: map['appliance'] ?? 'none',
      mealTypes: types,
      isFavorite: map['is_favorite'] ?? false,
      trial: map['trial'] == true,
      freezable: map['freezable'] ?? false,
      gramsPerServing: (map['grams_per_serving'] as num?)?.toDouble(),
      externalImageUrl: _nonEmptyString(map['image_url']),
      imagePath: _nonEmptyString(map['image_path']),
      videoUrl: map['video_url'] as String?,
      components: _componentsFrom(map['components']),
      // 0 no es una duración: sin dato, se usa la ventana por defecto.
      freezerDays: switch (map['freezer_days']) {
        final num d when d > 0 => d.toInt(),
        _ => null,
      },
      ingredientNames: [
        if (map['recipe_ingredients'] case final List rows)
          for (final row in rows)
            if (row is Map && row['name'] != null) row['name'].toString(),
      ],
      noCook: map['no_cook'] as bool?,
      freezerPrep: switch (map['freezer_prep']) {
        final String v when v.isNotEmpty => v,
        _ => null,
      },
    );
  }

  static List<RecipeComponent> _componentsFrom(dynamic raw) {
    if (raw is List) {
      return raw
          .whereType<Map>()
          .map((m) => RecipeComponent.fromMap(Map<String, dynamic>.from(m)))
          .where((c) => c.name.isNotEmpty)
          .toList();
    }
    return const [];
  }

  // Devuelve el valor como String si no es null ni vacío; si no, null.
  static String? _nonEmptyString(dynamic value) {
    if (value == null) return null;
    final s = value.toString();
    return s.isEmpty ? null : s;
  }

  // URL pública del bucket recipe-images a partir de la ruta guardada.
  static const String _supabaseUrl = 'https://ubrihtnnkbwcbchvvlno.supabase.co';
  static String? _imageUrlFrom(String? path) {
    if (path == null || path.isEmpty) return null;
    return '$_supabaseUrl/storage/v1/object/public/recipe-images/$path';
  }

  /// URL de la foto a mostrar. La foto MANUAL (image_path, bucket) tiene
  /// prioridad sobre la de Pexels (externalImageUrl); si no hay ninguna,
  /// devuelve null y el widget muestra el placeholder cozy.
  String? get imageUrl =>
      _imageUrlFrom(imagePath) ?? _nonEmptyString(externalImageUrl);

  /// Lo que se prepara sin fuego en un par de minutos: café, yogur, fruta,
  /// tostadas… No va al modo cocina ni a la cocina en lote.
  static const _noCookWords = [
    'café',
    'cafe ',
    'capuchino',
    'cappuccino',
    'cortado',
    'té ',
    'te verde',
    'te negro',
    'infusión',
    'infusion',
    'manzanilla',
    'zumo',
    'batido',
    'smoothie',
    'yogur',
    'kéfir',
    'kefir',
    'skyr',
    'cuajada',
    'cereales',
    'muesli',
    'granola',
    'fruta',
    'tostada',
    'colacao',
    'cola cao',
    'leche con',
    'vaso de leche',
    'cacao',
  ];

  static String _fold(String s) => s
      .toLowerCase()
      .replaceAll('á', 'a')
      .replaceAll('é', 'e')
      .replaceAll('í', 'i')
      .replaceAll('ó', 'o')
      .replaceAll('ú', 'u');

  /// Hay que cocinarla (fuego, horno, pasos). Lo marcado a mano manda; si no,
  /// las bebidas, lo que empieza por café/yogur/fruta… y lo de 5 minutos sin
  /// aparato no se cocinan.
  bool get needsCooking => noCook != null
      ? !noCook!
      : guessNeedsCooking(
          title: title,
          mealTypes: mealTypes,
          minutes: (prepTimeMinutes ?? 0) + (cookTimeMinutes ?? 0),
          appliance: appliance,
        );

  /// Lo que la app supone sin que nadie lo marque (también en el editor).
  static bool guessNeedsCooking({
    required String title,
    List<String> mealTypes = const [],
    int minutes = 0,
    String appliance = 'none',
  }) {
    if (mealTypes.isNotEmpty && mealTypes.every((t) => t == 'drink')) {
      return false;
    }
    final t = '${_fold(title.trim())} ';
    if (_noCookWords.any((w) => t.startsWith(_fold(w)))) return false;
    if (minutes > 0 && minutes <= 5 && appliance == 'none') return false;
    return true;
  }

  /// Cómo se cocina en lote: qué parte se congela, cuál va a la nevera y
  /// cuál se hace al momento. Lo elegido a mano en las partes manda.
  KeepPlan get keepPlan => keepPlanWith(ingredientNames);

  /// [keepPlan] con los ingredientes que tenga a mano quien llama.
  KeepPlan keepPlanWith(List<String> ingredients) => keepPlanFor(
    title: title,
    stored: [for (final c in components) (name: c.name, keep: c.keep)],
    ingredients: ingredients,
    freezable: freezable,
    freezerDays: freezerDays,
  );

  /// Se congela bien lo que se cocina en la tanda.
  bool get freezesWell => keepPlan.freezes;

  Map<String, dynamic> toMap() {
    return {
      'home_id': homeId,
      'title': title,
      'description': description,
      'instructions': instructions,
      'servings': servings,
      'prep_minutes': prepTimeMinutes,
      'cook_minutes': cookTimeMinutes,
      'calories_per_serving': calories,
      'protein_grams': protein,
      'carbs_grams': carbs,
      'fat_grams': fat,
      'appliance': appliance,
      'meal_types': mealTypes,
      // Mantener meal_type (singular) sincronizado por compatibilidad.
      'meal_type': mealTypes.isNotEmpty ? mealTypes.first : 'lunch',
      'is_favorite': isFavorite,
      'freezable': freezable,
      'no_cook': noCook,
      'grams_per_serving': gramsPerServing,
      // Solo escribimos image_url cuando es una URL externa real (Pexels), no
      // la derivada del bucket, para no duplicar la foto manual (image_path).
      'image_url': _nonEmptyString(externalImageUrl),
      'video_url': videoUrl,
      'components': components.isEmpty
          ? null
          : components.map((c) => c.toMap()).toList(),
      'freezer_days': freezerDays,
      // Solo se escribe si es de prueba: así los guardados normales no
      // dependen de la columna.
      if (trial) 'trial': true,
      // Igual: solo si es de congelador (el editor manda null al quitarlo).
      if (freezerPrep != null) 'freezer_prep': freezerPrep,
    };
  }

  int? get totalTimeMinutes {
    if (prepTimeMinutes == null && cookTimeMinutes == null) return null;
    return (prepTimeMinutes ?? 0) + (cookTimeMinutes ?? 0);
  }

  /// Copia de la receta cambiando solo el flag de favorita. Útil para
  /// actualizar la UI tras un toggle rápido sin volver a leer de la BD.
  Recipe copyWithFavorite(bool value) {
    return Recipe(
      id: id,
      homeId: homeId,
      title: title,
      description: description,
      instructions: instructions,
      servings: servings,
      prepTimeMinutes: prepTimeMinutes,
      cookTimeMinutes: cookTimeMinutes,
      calories: calories,
      protein: protein,
      carbs: carbs,
      fat: fat,
      appliance: appliance,
      mealTypes: mealTypes,
      isFavorite: value,
      freezable: freezable,
      gramsPerServing: gramsPerServing,
      externalImageUrl: externalImageUrl,
      imagePath: imagePath,
      videoUrl: videoUrl,
      components: components,
      freezerDays: freezerDays,
      ingredientNames: ingredientNames,
      noCook: noCook,
      trial: trial,
      freezerPrep: freezerPrep,
    );
  }

  /// Bolsa para el congelador: se llena hoy y se cocina otro día.
  bool get isFreezerKit => freezerPrep == 'kit';

  /// Comida entera envuelta una a una (burritos): se calienta sin descongelar.
  bool get isFreezerWrapped => freezerPrep == 'wrapped';

  /// Pieza para combinar (arroz, pollo desmigado, salsa...): no es una comida
  /// por sí sola, así que el plan automático no la pone.
  bool get isFreezerPiece =>
      freezerPrep != null && !isFreezerKit && !isFreezerWrapped;

  static const Map<String, String> applianceLabels = {
    'none': 'Ninguno',
    'oven': 'Horno',
    'stovetop': 'Sartén',
    'pot': 'Olla',
    'airfryer': 'Airfryer',
    'microwave': 'Microondas',
    'blender': 'Batidora',
  };

  static const Map<String, String> mealTypeLabels = {
    'breakfast': 'Desayuno',
    'lunch': 'Comida',
    'dinner': 'Cena',
    'snack': 'Merienda',
    'dessert': 'Postre',
    'drink': 'Bebida',
  };

  String get applianceLabel => applianceLabels[appliance] ?? 'Ninguno';

  /// Etiquetas legibles de los tipos de comida (ej. "Comida, Cena").
  List<String> get mealTypeLabelsList =>
      mealTypes.map((t) => mealTypeLabels[t] ?? t).toList();

  /// Icono representativo según el tipo de comida (para el placeholder visual).
  ///
  /// Devuelve un [IconData] constante de [Icons] para que los widgets puedan
  /// construir el icono sin crear un [IconData] con un code point calculado en
  /// tiempo de ejecución (lo cual rompería el uso de constructores const).
  IconData get placeholderIcon {
    if (mealTypes.contains('breakfast')) return Icons.free_breakfast;
    if (mealTypes.contains('dessert')) return Icons.cake;
    if (mealTypes.contains('drink')) return Icons.local_drink;
    if (mealTypes.contains('snack')) return Icons.fastfood;
    return Icons.restaurant;
  }

  /// Densidad calórica: kcal por 100 g del plato preparado.
  double? get kcalPer100g {
    if (calories == null || gramsPerServing == null || gramsPerServing! <= 0) {
      return null;
    }
    return calories! / gramsPerServing! * 100;
  }

  /// Gramos necesarios para alcanzar [targetKcal] de este plato.
  double? gramsForCalories(int targetKcal) {
    final density = kcalPer100g; // kcal / 100 g
    if (density == null || density <= 0) return null;
    return targetKcal / density * 100;
  }

  bool get hasComponents => components.isNotEmpty;
}

/// Parte de un plato combinado (ej. "Arroz") con su % del peso total.
class RecipeComponent {
  final String name;
  final double proportion; // % del peso total del plato (0-100)

  /// Dónde va en la cocina en lote, si alguien lo eligió; null = lo decide
  /// la app.
  final Keep? keep;

  RecipeComponent({required this.name, required this.proportion, this.keep});

  factory RecipeComponent.fromMap(Map<String, dynamic> m) {
    return RecipeComponent(
      name: (m['name'] ?? '').toString(),
      proportion: (m['proportion'] as num?)?.toDouble() ?? 0,
      keep: Keep.parse(m['keep']),
    );
  }

  Map<String, dynamic> toMap() => {
    'name': name,
    'proportion': proportion,
    if (keep != null) 'keep': keep!.name,
  };

  /// Gramos de este componente dado el peso total en gramos.
  double gramsFromTotal(double totalGrams) => totalGrams * proportion / 100;
}
