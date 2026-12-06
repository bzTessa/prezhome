import '../models/recipe.dart';
import 'shopping_categories.dart' show normalizeCategoryText;

/// Secciones del recetario (Recetas): las colecciones propias del hogar
/// ("Recetas de la abuela"), las que la app agrupa sola (por ingrediente
/// principal, temporada o tipo de plato) y las de siempre por momento del día.
/// Todo es lógica pura para poder probarla; los textos los pone la pantalla.

/// Tipo de sección, para la etiqueta y lo que se puede hacer con ella.
enum RecipeSectionKind { own, auto, meal, usual }

/// Colección propia guardada en `recipe_collections`.
class RecipeCollection {
  const RecipeCollection({
    required this.id,
    required this.name,
    this.recipeIds = const [],
    this.createdAt,
  });

  final String id;
  final String name;

  /// Recetas de la colección, las añadidas más recientemente primero.
  final List<String> recipeIds;
  final DateTime? createdAt;

  String get sectionKey => 'col:$id';
}

/// Lo que el hogar decidió de una sección en "Organizar" (`recipe_sections`).
class RecipeSectionPref {
  const RecipeSectionPref({required this.position, this.hidden = false});
  final int position;
  final bool hidden;
}

/// Una agrupación automática: clave estable, palabras que la delatan en el
/// nombre de la receta y, si hace falta, en los ingredientes.
class AutoGroup {
  const AutoGroup(
    this.key, {
    this.titleWords = const [],
    this.ingredientWords = const [],
    this.appliance,
    this.months,
  });

  /// Clave estable ('beef', 'spoon'…): la guarda `recipe_sections` como
  /// `auto:<key>` y la traduce la pantalla.
  final String key;
  final List<String> titleWords;

  /// Palabras que cuentan también en la lista de ingredientes (un ingrediente
  /// principal de verdad; "caldo de pollo" no hace la receta "con pollo").
  final List<String> ingredientWords;

  /// Aparato de la receta ('oven', 'airfryer') que la mete en el grupo.
  final String? appliance;

  /// Meses (1-12) de temporada: fuera de ellos la sección no sale sola.
  final Set<int>? months;

  bool get seasonal => months != null;
  bool inSeason(DateTime now) => months?.contains(now.month) ?? true;
}

const _spoonWords = [
  'sopa', 'crema de', 'caldo', 'cocido', 'guiso', 'guisad', 'estofad', //
  'potaje', 'puchero', 'lenteja', 'garbanzo', 'alubia', 'judion', 'fabada',
  'pote', 'olla', 'marmitako', 'ramen', 'menestra', 'consome', 'porrusalda',
];

/// Agrupaciones automáticas, en el orden en que salen por defecto.
const autoGroups = [
  AutoGroup(
    'winter',
    titleWords: [
      ..._spoonWords, 'calabaza', 'castana', 'boniato', 'seta', //
      'chocolate caliente', 'asado', 'canelon', 'lasana', 'gratinad',
    ],
    months: {10, 11, 12, 1, 2, 3},
  ),
  AutoGroup(
    'summer',
    titleWords: [
      'ensalada', 'gazpacho', 'salmorejo', 'ajoblanco', 'frio', 'fria', //
      'poke', 'ceviche', 'tartar', 'helado', 'granizad', 'sandia', 'melon',
      'tabule', 'carpaccio', 'vichyssoise', 'pipirrana', 'empedrado', 'polo',
    ],
    months: {5, 6, 7, 8, 9},
  ),
  AutoGroup('spoon', titleWords: _spoonWords),
  AutoGroup(
    'beef',
    titleWords: [
      'ternera', 'vaca', 'buey', 'entrecot', 'chuleton', 'rabo de toro', //
      'carrillada', 'carrillera', 'roast beef', 'bistec', 'filete ruso',
    ],
    ingredientWords: ['ternera', 'vaca', 'buey', 'entrecot', 'chuleton'],
  ),
  AutoGroup(
    'chicken',
    titleWords: ['pollo', 'pechuga', 'contramuslo', 'alitas', 'muslo'],
    ingredientWords: ['pollo', 'pechuga', 'contramuslo'],
  ),
  AutoGroup(
    'pork',
    titleWords: [
      'cerdo', 'lomo', 'secreto', 'presa', 'costilla', 'cochinillo', //
      'panceta', 'pluma iberica', 'magro',
    ],
    ingredientWords: ['cerdo', 'lomo', 'secreto iberico', 'costilla'],
  ),
  AutoGroup(
    'fish',
    titleWords: [
      'pescado', 'merluza', 'salmon', 'atun', 'bacalao', 'sardina', 'gamba', //
      'langostino', 'calamar', 'sepia', 'pulpo', 'dorada', 'lubina',
      'mejillon', 'marisco', 'boqueron', 'caballa', 'rape', 'almeja',
    ],
    ingredientWords: [
      'merluza', 'salmon', 'bacalao', 'gamba', 'langostino', 'calamar', //
      'sepia', 'pulpo', 'dorada', 'lubina', 'mejillon', 'rape', 'almeja',
    ],
  ),
  AutoGroup(
    'legumes',
    titleWords: [
      'lenteja', 'garbanzo', 'alubia', 'judion', 'fabada', 'frijol', //
      'hummus', 'habas',
    ],
    ingredientWords: ['lenteja', 'garbanzo', 'alubia', 'judion'],
  ),
  AutoGroup(
    'pasta',
    titleWords: [
      'pasta', 'espagueti', 'macarron', 'tallarin', 'lasana', 'canelon', //
      'fideo', 'raviol', 'tortellini', 'noqui', 'gnocchi', 'penne',
      'fusilli', 'carbonara', 'bolonesa',
    ],
  ),
  AutoGroup(
    'rice',
    titleWords: ['arroz', 'paella', 'risotto', 'rissoto', 'sushi'],
  ),
  AutoGroup(
    'oven',
    titleWords: ['al horno', 'asado', 'gratinad'],
    appliance: 'oven',
  ),
  AutoGroup(
    'airfryer',
    titleWords: ['freidora de aire', 'airfryer'],
    appliance: 'airfryer',
  ),
];

/// Grupos que tiene sentido ofrecer como colección propia cuando hay muchas
/// recetas ("Tienes 6 recetas de cuchara: ¿las juntamos?").
const suggestableAutoGroups = {
  'spoon',
  'beef',
  'chicken',
  'fish',
  'legumes',
  'pasta',
  'rice',
};

/// Una sección automática solo sale con al menos estas recetas.
const autoSectionMin = 3;

/// Con menos recetas que esto, las secciones por ingrediente o tipo de plato
/// salen ocultas por defecto (se verían las mismas tarjetas varias veces).
/// Las de temporada salen siempre en su temporada.
const autoSectionsVisibleFrom = 12;

/// Una sugerencia de colección necesita al menos estas recetas.
const suggestionMin = 5;

final _letter = RegExp(r'[a-z0-9]');

/// [w] sale en [text] empezando palabra: "rape" no está en "grapes" y "polo"
/// no está en "pollo".
bool _hasWord(String text, String w) {
  var from = 0;
  while (true) {
    final i = text.indexOf(w, from);
    if (i < 0) return false;
    final startsWord = i == 0 || !_letter.hasMatch(text[i - 1]);
    final isPollo = w == 'polo' && text.startsWith('pollo', i);
    if (startsWord && !isPollo) return true;
    from = i + 1;
  }
}

bool _isWeakIngredient(String name) =>
    name.contains('caldo') ||
    name.contains('pastilla') ||
    name.contains('concentrado') ||
    name.contains('sazonador') ||
    name.contains('fondo de');

/// `true` si la receta cae en el grupo automático [g].
bool recipeInAutoGroup(Recipe r, AutoGroup g) {
  if (g.appliance != null && r.appliance == g.appliance) return true;
  final title = normalizeCategoryText(r.title);
  if (g.titleWords.any((w) => _hasWord(title, w))) return true;
  if (g.ingredientWords.isEmpty) return false;
  for (final raw in r.ingredientNames) {
    final name = normalizeCategoryText(raw);
    if (_isWeakIngredient(name)) continue;
    if (g.ingredientWords.any((w) => _hasWord(name, w))) return true;
  }
  return false;
}

/// Recetas de cada grupo automático con al menos [autoSectionMin] recetas.
/// Un grupo con todas las recetas del hogar no agrupa nada y no sale.
Map<String, List<Recipe>> autoGroupRecipes(List<Recipe> recipes) {
  final out = <String, List<Recipe>>{};
  for (final g in autoGroups) {
    final found = [
      for (final r in recipes)
        if (recipeInAutoGroup(r, g)) r,
    ];
    if (found.length >= autoSectionMin && found.length < recipes.length) {
      out[g.key] = found;
    }
  }
  return out;
}

AutoGroup? autoGroupByKey(String key) =>
    autoGroups.where((g) => g.key == key).firstOrNull;

/// Una sección ya resuelta: qué es, qué recetas tiene y si está oculta.
class RecipeSection {
  const RecipeSection({
    required this.key,
    required this.kind,
    required this.recipes,
    this.hidden = false,
    this.collection,
  });

  /// `col:<id>`, `auto:<clave>`, `meal:<tipo>` o `usual`.
  final String key;
  final RecipeSectionKind kind;
  final List<Recipe> recipes;
  final bool hidden;
  final RecipeCollection? collection;

  /// Clave sin prefijo: 'beef', 'lunch', el id de la colección…
  String get id =>
      key.contains(':') ? key.substring(key.indexOf(':') + 1) : key;

  RecipeSection copyWith({bool? hidden}) => RecipeSection(
    key: key,
    kind: kind,
    recipes: recipes,
    collection: collection,
    hidden: hidden ?? this.hidden,
  );
}

/// Construye todas las secciones del recetario en el orden del hogar.
///
/// [mealSections] son las de momento del día ya agrupadas (clave 'usual',
/// 'breakfast'… como da `groupRecipesBySection`). Sin nada guardado en
/// [prefs], el orden es: las de siempre, tus colecciones (la más nueva
/// arriba), la de temporada, momentos del día y el resto de automáticas.
/// Con orden guardado, una colección sin posición (recién creada) va arriba
/// del todo y lo demás sin posición, al final.
/// Devuelve también las ocultas (para "Organizar"); la pantalla las salta.
List<RecipeSection> buildRecipeSections({
  required List<Recipe> recipes,
  required List<MapEntry<String, List<Recipe>>> mealSections,
  List<RecipeCollection> collections = const [],
  Map<String, RecipeSectionPref> prefs = const {},
  DateTime? now,
}) {
  final today = now ?? DateTime.now();
  final byId = {for (final r in recipes) r.id: r};
  final auto = autoGroupRecipes(recipes);
  final many = recipes.length >= autoSectionsVisibleFrom;

  final defaults = <RecipeSection>[];
  void add(
    String key,
    RecipeSectionKind kind,
    List<Recipe> list, {
    bool hiddenByDefault = false,
    RecipeCollection? collection,
  }) {
    defaults.add(
      RecipeSection(
        key: key,
        kind: kind,
        recipes: list,
        collection: collection,
        hidden: prefs[key]?.hidden ?? hiddenByDefault,
      ),
    );
  }

  for (final m in mealSections.where((e) => e.key == 'usual')) {
    add('usual', RecipeSectionKind.usual, m.value);
  }
  final own = [...collections]
    ..sort(
      (a, b) => (b.createdAt ?? DateTime(2000)).compareTo(
        a.createdAt ?? DateTime(2000),
      ),
    );
  for (final c in own) {
    add(c.sectionKey, RecipeSectionKind.own, [
      for (final id in c.recipeIds) ?byId[id],
    ], collection: c);
  }
  for (final g in autoGroups.where((g) => g.seasonal)) {
    final list = auto[g.key];
    if (list == null) continue;
    add(
      'auto:${g.key}',
      RecipeSectionKind.auto,
      list,
      hiddenByDefault: !g.inSeason(today),
    );
  }
  for (final m in mealSections.where((e) => e.key != 'usual')) {
    add('meal:${m.key}', RecipeSectionKind.meal, m.value);
  }
  for (final g in autoGroups.where((g) => !g.seasonal)) {
    final list = auto[g.key];
    if (list == null) continue;
    add('auto:${g.key}', RecipeSectionKind.auto, list, hiddenByDefault: !many);
  }

  // Las sugerencias descartadas no son un orden guardado.
  if (prefs.keys.every((k) => k.startsWith('suggest:'))) return defaults;
  final defaultRank = {
    for (var i = 0; i < defaults.length; i++) defaults[i].key: i,
  };
  int rank(RecipeSection s) {
    final p = prefs[s.key];
    if (p != null) return p.position;
    if (s.kind == RecipeSectionKind.own) return -100000 + defaultRank[s.key]!;
    return 100000 + defaultRank[s.key]!;
  }

  return [...defaults]..sort((a, b) {
    final c = rank(a).compareTo(rank(b));
    return c != 0 ? c : defaultRank[a.key]!.compareTo(defaultRank[b.key]!);
  });
}

/// Grupo automático que conviene proponer como colección propia: el que más
/// recetas tiene (al menos [suggestionMin]) entre los sugeribles, sin una
/// colección con el mismo nombre y que el hogar no haya descartado.
/// [names] traduce la clave al nombre que tendría la colección.
String? collectionSuggestion({
  required List<Recipe> recipes,
  required List<RecipeCollection> collections,
  required Map<String, RecipeSectionPref> prefs,
  required String Function(String key) names,
}) {
  final taken = {for (final c in collections) normalizeCategoryText(c.name)};
  final auto = autoGroupRecipes(recipes);
  String? best;
  var bestCount = suggestionMin - 1;
  for (final g in autoGroups) {
    if (!suggestableAutoGroups.contains(g.key)) continue;
    final n = auto[g.key]?.length ?? 0;
    if (n <= bestCount) continue;
    if (prefs['suggest:${g.key}']?.hidden ?? false) continue;
    if (taken.contains(normalizeCategoryText(names(g.key)))) continue;
    best = g.key;
    bestCount = n;
  }
  return best;
}

/// Grupos automáticos en los que ya sale una receta (para "Guardar en…").
List<String> autoGroupsOf(Recipe r) => [
  for (final g in autoGroups)
    if (recipeInAutoGroup(r, g)) g.key,
];
