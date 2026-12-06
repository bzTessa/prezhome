/// Qué se hace con cada parte de un plato al cocinar en lote: se congela, va a
/// la nevera o se hace al momento el día que se come.
///
/// Lo sabe por el nombre de cada parte (las partes del plato que ya guarda la
/// receta, o las que salen del título: "Pollo al curry con arroz" = curry +
/// arroz) y por sus ingredientes. Lo que la persona elige a mano manda.
///
/// Puro: sin Flutter ni Supabase, para poder probarlo con datos fijos.
library;

/// Dónde va una parte cuando se cocina por adelantado.
enum Keep {
  /// Aguanta congelada: nevera si se come pronto, congelador si no.
  freezer,

  /// Se cocina en la tanda pero solo aguanta en la nevera.
  fridge,

  /// No se cocina en la tanda: se hace el día que se come.
  fresh;

  static Keep? parse(Object? v) => switch (v) {
    'freezer' => Keep.freezer,
    'fridge' => Keep.fridge,
    'fresh' => Keep.fresh,
    _ => null,
  };
}

/// Qué tal queda una parte tras congelarla.
enum FreezeQuality { better, good, worse, bad }

/// Consejo de conservación que la pantalla traduce.
enum KeepTip {
  potato,
  boiledEgg,
  creamSauce,
  mayo,
  crispy,
  rawVeg,
  pasta,
  rice,
}

/// Una parte del plato y dónde va.
class KeepPart {
  final String name;
  final Keep keep;

  /// Lo eligió la persona (en la receta o al valorar un táper).
  final bool manual;
  final FreezeQuality quality;

  /// Días que aguanta cocinada en la nevera.
  final int fridgeDays;

  /// Días que aguanta en el congelador.
  final int freezerDays;

  /// Minutos para hacerla al momento.
  final int freshMinutes;

  /// Palabras con las que se reconoce en ingredientes y pasos ("arroz").
  final List<String> words;

  const KeepPart({
    required this.name,
    required this.keep,
    this.manual = false,
    this.quality = FreezeQuality.good,
    this.fridgeDays = 3,
    this.freezerDays = 90,
    this.freshMinutes = 15,
    this.words = const [],
  });

  bool get ahead => keep != Keep.fresh;

  KeepPart copyWith({
    Keep? keep,
    bool? manual,
    FreezeQuality? quality,
    int? freezerDays,
  }) => KeepPart(
    name: name,
    keep: keep ?? this.keep,
    manual: manual ?? this.manual,
    quality: quality ?? this.quality,
    fridgeDays: fridgeDays,
    freezerDays: freezerDays ?? this.freezerDays,
    freshMinutes: freshMinutes,
    words: words,
  );
}

/// Cómo se cocina en lote un plato entero.
class KeepPlan {
  final List<KeepPart> parts;
  final List<KeepTip> tips;

  const KeepPlan({required this.parts, this.tips = const []});

  /// Lo que se cocina en la tanda.
  List<KeepPart> get ahead => [
    for (final p in parts)
      if (p.ahead) p,
  ];

  /// Lo que se hace el día que se come.
  List<KeepPart> get fresh => [
    for (final p in parts)
      if (!p.ahead) p,
  ];

  /// Lo de la tanda se puede congelar entero.
  bool get freezes =>
      ahead.isNotEmpty && ahead.every((p) => p.keep == Keep.freezer);

  /// Días que aguanta en la nevera lo de la tanda (lo que menos).
  int get fridgeDays => ahead.isEmpty
      ? 0
      : ahead.map((p) => p.fridgeDays).reduce((a, b) => a < b ? a : b);

  /// Días que aguanta congelado lo de la tanda (lo que menos).
  int get freezerDays => ahead.isEmpty
      ? 0
      : ahead.map((p) => p.freezerDays).reduce((a, b) => a < b ? a : b);

  /// Nada se puede hacer antes: se cocina el mismo día.
  bool get allFresh => ahead.isEmpty;

  /// Minutos el día que se come (lo que más tarda de lo de al momento).
  int get freshMinutes => fresh.isEmpty
      ? 0
      : fresh.map((p) => p.freshMinutes).reduce((a, b) => a > b ? a : b);

  /// Mejora congelado (guisos, legumbres…).
  bool get improves =>
      freezes && ahead.any((p) => p.quality == FreezeQuality.better);
}

/// Una parte guardada en la receta: nombre y, si la eligió alguien, su sitio.
typedef StoredPart = ({String name, Keep? keep});

/// Cómo cocinar en lote [title]. [stored] son las partes que guarda la
/// receta (vacío = se sacan del título). [freezable] es la marca "se congela"
/// de la receta y [freezerDays] su ventana de congelador.
KeepPlan keepPlanFor({
  required String title,
  List<StoredPart> stored = const [],
  List<String> ingredients = const [],
  bool freezable = false,
  int? freezerDays,
}) {
  final names = stored.length > 1
      ? [for (final s in stored) s.name]
      : splitTitle(title);
  final single = names.length == 1;
  final ing = [for (final i in ingredients) _fold(i)];
  final tips = <KeepTip>{};
  final parts = <KeepPart>[];
  for (var i = 0; i < names.length; i++) {
    final main = i == 0;
    var part = classifyPart(names[i], main: main);
    if (main) {
      // Los ingredientes de la receta son, sobre todo, del plato principal.
      part = _byIngredients(part, single ? ing : const [], tips);
      if (freezable && part.keep == Keep.fridge) {
        part = part.copyWith(keep: Keep.freezer);
      }
      if (freezerDays != null && freezerDays > 0) {
        part = part.copyWith(freezerDays: freezerDays);
      }
    }
    if (part.keep == Keep.fresh) {
      final f = _fold(part.name);
      if (part.words.contains('arroz')) tips.add(KeepTip.rice);
      if (_pasta.any(f.contains)) tips.add(KeepTip.pasta);
      if (_crispy.any(f.contains)) tips.add(KeepTip.crispy);
      if (_raw.any(f.contains)) tips.add(KeepTip.rawVeg);
    }
    final manual = _manualFor(stored, names[i], i, names.length);
    parts.add(
      manual == null ? part : part.copyWith(keep: manual, manual: true),
    );
  }
  return KeepPlan(parts: parts, tips: tips.toList());
}

/// Lo elegido a mano para la parte [i]: por posición si las partes son las
/// guardadas, o la de un plato de una parte.
Keep? _manualFor(List<StoredPart> stored, String name, int i, int n) {
  if (stored.isEmpty) return null;
  if (stored.length == n) return stored[i].keep;
  for (final s in stored) {
    if (_fold(s.name) == _fold(name)) return s.keep;
  }
  return null;
}

// --- Partir el título --------------------------------------------------------

/// Acompañamientos que se separan del plato ("… con arroz").
const _sideStarts = [
  'arroz',
  'pasta',
  'espagueti',
  'macarron',
  'tallarin',
  'fideo',
  'cuscus',
  'quinoa',
  'patata',
  'pure',
  'ensalada',
  'verdura',
  'pan ',
  'huevo frito',
  'huevos fritos',
  'tomate aliñado',
  'guarnicion',
];

const _pasta = [
  'pasta',
  'espagueti',
  'macarron',
  'tallarin',
  'fideo',
  'penne',
  'fusilli',
  'tortellini',
  'noqui',
  'ñoqui',
];

/// Salsas que, con pasta, se congelan aparte ("Espaguetis a la boloñesa").
const _sauceWords = [
  'boloñesa',
  'bolonesa',
  'ragu',
  'tomate',
  'carbonara',
  'pesto',
  'arrabbiata',
  'puttanesca',
  'setas',
  'atun',
  'bechamel',
  'salsa',
];

/// Parte el título en plato principal y acompañamientos. "Pollo al curry con
/// arroz" → [Pollo al curry, Arroz]. Lo que no parece acompañamiento se queda
/// en el plato ("Lentejas con chorizo").
List<String> splitTitle(String title) {
  final t = title.trim();
  if (t.isEmpty) return [t];
  final f = _fold(t);

  // Pasta con salsa: la salsa se congela y la pasta se hace al momento.
  if (_pasta.any(f.startsWith)) {
    final m = RegExp(
      r'^(\S+(?:\s+\S+)?)\s+(con|a la|al|en)\s+(.+)$',
      caseSensitive: false,
    ).firstMatch(t);
    if (m != null && _sauceWords.any(_fold(m.group(3)!).contains)) {
      final sauce = m.group(3)!.trim();
      final conn = m.group(2)!.toLowerCase();
      final sauceName = _fold(sauce).startsWith('salsa')
          ? sauce
          : conn == 'con' || conn == 'en'
          ? 'Salsa de $sauce'
          : 'Salsa $conn $sauce';
      return [_cap(sauceName), _cap(m.group(1)!)];
    }
    return [t];
  }
  if (_isWholeRiceDish(f)) return [t];

  final m = RegExp(
    r'^(.+?)\s+(?:con|y)\s+(.+)$',
    caseSensitive: false,
  ).firstMatch(t);
  if (m == null) return [t];
  final tail = m.group(2)!;
  if (!_sideStarts.any('${_fold(tail)} '.startsWith)) {
    // "Lentejas con chorizo y arroz": buscar un acompañamiento más adelante.
    final later = RegExp(
      r'^(.+)\s+(?:con|y)\s+(.+)$',
      caseSensitive: false,
    ).firstMatch(t);
    if (later == null ||
        later.group(1) == m.group(1) ||
        !_sideStarts.any('${_fold(later.group(2)!)} '.startsWith)) {
      return [t];
    }
    return [later.group(1)!, _cap(later.group(2)!.trim())];
  }
  return [
    m.group(1)!,
    for (final s in tail.split(RegExp(r'\s+y\s+', caseSensitive: false)))
      if (s.trim().isNotEmpty) _cap(s.trim()),
  ];
}

bool _isWholeRiceDish(String f) =>
    f.startsWith('arroz ') ||
    f.contains('paella') ||
    f.contains('risotto') ||
    f.contains('arroz con leche');

// --- Clasificar una parte ---------------------------------------------------

/// Mejoran tras congelar o reposar: guisos, legumbres, salsas…
const _better = [
  'guiso',
  'guisad',
  'estofad',
  'lenteja',
  'garbanzo',
  'alubia',
  'judias blancas',
  'fabada',
  'potaje',
  'cocido',
  'curry',
  'chili',
  'chile con carne',
  'ragu',
  'bolonesa',
  'boloñesa',
  'albondiga',
  'caldo',
  'sopa',
  'pisto',
  'salsa',
  'carrillada',
  'rabo',
  'osobuco',
  'ossobuco',
  'goulash',
  'gulash',
  'tajin',
  'fricando',
  'ropa vieja',
  ' dal ',
  'marmitako',
  'al vino',
  'a la cerveza',
  'menestra',
  'sofrito',
];

/// Platos que aguantan bien congelados.
const _goodDishes = [
  'lasaña',
  'lasana',
  'canelon',
  'croqueta',
  'hamburguesa',
  'empanadilla',
  'masa de pizza',
  'pizza',
  'bizcocho',
  'magdalena',
  'muffin',
  'galleta',
  'pure',
  'crema de',
  'musaka',
  'moussaka',
  'relleno',
  'rellena',
  'pastel de carne',
  'tortita',
  'crep',
  'hummus',
  'humus',
];

/// Carnes cocinadas: se congelan bien.
const _meats = [
  'pollo',
  'ternera',
  'cerdo',
  'pavo',
  'cordero',
  'carne',
  'conejo',
  'lomo',
  'costilla',
  'solomillo',
  'muslo',
  'pechuga',
  'contramuslo',
  'filete',
  'secreto',
  'chorizo',
  'salchicha',
  'seitan',
  'tofu',
];

const _fish = [
  'pescado',
  'merluza',
  'salmon',
  'bacalao',
  'dorada',
  'lubina',
  'atun',
  'gamba',
  'langostino',
  'calamar',
  'sepia',
  'pulpo',
  'mejillon',
  'marisco',
];

/// Se estropean congelados pero aguantan en la nevera.
const _fridgeOnly = [
  'tortilla',
  'verdura',
  'brocoli',
  'coliflor',
  'judias verdes',
  'calabacin',
  'berenjena',
  'espinaca',
  'champiñon',
  'champinon',
  'setas',
  'quiche',
  'flan',
  'natillas',
  'arroz con leche',
  'gazpacho',
  'salmorejo',
  'cuscus',
  'quinoa',
  'patata',
  'huevo',
];

/// Crudo o aliñado: no se adelanta.
const _raw = [
  'ensalada',
  'lechuga',
  'tomate aliñado',
  'aguacate',
  'guacamole',
  'carpaccio',
  'tartar',
  'ceviche',
  'sushi',
  'bocadillo',
  'sandwich',
  'tostada',
  ' pan ',
];

/// Crujiente: pierde lo bueno si se adelanta.
const _crispy = [
  'frita',
  'frito',
  'rebozad',
  'empanado',
  'tempura',
  'crujient',
];

/// Cómo se conserva una parte por su nombre. [main] = es el plato principal:
/// lo que no se reconoce se adelanta a la nevera.
KeepPart classifyPart(String name, {bool main = true}) {
  final f = ' ${_fold(name)} ';
  bool has(List<String> words) => words.any((w) => f.contains(_fold(w)));
  final words = _wordsOf(name);
  final fish = has(_fish);
  final crispy = has(_crispy) && !f.contains('tomate frito');

  // Arroz y pasta de acompañamiento: recién hechos el día que se comen.
  final rice =
      (f.contains(' arroz') || f.contains('paella') || f.contains('risotto')) &&
      !f.contains('arroz con leche');
  final pasta = has(_pasta) && !has(const ['lasaña', 'lasana', 'canelon']);
  if ((rice || pasta) && !main) {
    return KeepPart(
      name: name,
      keep: Keep.fresh,
      quality: FreezeQuality.worse,
      fridgeDays: rice ? 1 : 2,
      freezerDays: 30,
      freshMinutes: rice ? 15 : 12,
      words: words,
    );
  }
  if (has(_raw)) {
    return KeepPart(
      name: name,
      keep: Keep.fresh,
      quality: FreezeQuality.bad,
      fridgeDays: 1,
      freshMinutes: 5,
      words: words,
    );
  }
  if (has(_better)) {
    return KeepPart(
      name: name,
      keep: Keep.freezer,
      quality: FreezeQuality.better,
      fridgeDays: fish ? 2 : 4,
      freezerDays: fish ? 60 : 90,
      words: words,
    );
  }
  if (f.contains(' huevo')) {
    // Huevos rellenos, revuelto…: el huevo cocinado no se congela.
    return KeepPart(
      name: name,
      keep: main ? Keep.fridge : Keep.fresh,
      quality: FreezeQuality.bad,
      fridgeDays: 2,
      freshMinutes: 10,
      words: words,
    );
  }
  if (has(_goodDishes)) {
    return KeepPart(
      name: name,
      keep: Keep.freezer,
      quality: FreezeQuality.good,
      fridgeDays: 3,
      freezerDays: 90,
      words: words,
    );
  }
  if (crispy) {
    // Frito o rebozado: se hace al momento (lo crudo sí se puede congelar).
    return KeepPart(
      name: name,
      keep: Keep.fresh,
      quality: FreezeQuality.bad,
      fridgeDays: 1,
      freshMinutes: 20,
      words: words,
    );
  }
  if (rice || pasta) {
    // Paella, arroz al horno, macarrones: mejor nevera y poco tiempo.
    return KeepPart(
      name: name,
      keep: Keep.fridge,
      quality: FreezeQuality.worse,
      fridgeDays: rice ? 1 : 2,
      freezerDays: 30,
      words: words,
    );
  }
  if (fish) {
    return KeepPart(
      name: name,
      keep: Keep.fridge,
      quality: FreezeQuality.worse,
      fridgeDays: 2,
      freezerDays: 60,
      words: words,
    );
  }
  if (has(_meats)) {
    return KeepPart(
      name: name,
      keep: Keep.freezer,
      quality: FreezeQuality.good,
      fridgeDays: 3,
      freezerDays: 90,
      words: words,
    );
  }
  if (has(_fridgeOnly)) {
    // Un acompañamiento de patata o verdura se hace mejor el mismo día.
    return KeepPart(
      name: name,
      keep: main ? Keep.fridge : Keep.fresh,
      quality: FreezeQuality.worse,
      fridgeDays: 2,
      freshMinutes: f.contains('patata') ? 25 : 10,
      words: words,
    );
  }
  return KeepPart(
    name: name,
    keep: main ? Keep.fridge : Keep.fresh,
    quality: FreezeQuality.good,
    fridgeDays: 3,
    freshMinutes: 10,
    words: words,
  );
}

/// Ingredientes que empeoran al congelar el plato principal: unas lentejas
/// con patata se congelan igual, pero dejan un consejo y bajan la calidad.
KeepPart _byIngredients(KeepPart p, List<String> ing, Set<KeepTip> tips) {
  if (p.keep != Keep.freezer) return p;
  final f = ' ${_fold(p.name)} ';
  bool any(List<String> words) =>
      words.any((w) => f.contains(w) || ing.any((i) => i.contains(w)));
  var quality = p.quality;
  void worse() {
    quality = switch (quality) {
      FreezeQuality.better => FreezeQuality.good,
      FreezeQuality.good => FreezeQuality.worse,
      _ => quality,
    };
  }

  final potato =
      !f.contains('pure') &&
      (f.contains('patata') ||
          ing.any((i) => i.startsWith('patata') && !i.contains('fecula')));
  if (potato) {
    tips.add(KeepTip.potato);
    worse();
  }
  if (any(const ['huevo cocido', 'huevos cocidos', 'huevo duro'])) {
    tips.add(KeepTip.boiledEgg);
    worse();
  }
  if (any(const ['nata', 'yogur', 'queso crema', 'queso fresco'])) {
    tips.add(KeepTip.creamSauce);
  }
  var keep = p.keep;
  if (any(const ['mayonesa', 'alioli', 'ali oli', 'allioli'])) {
    tips.add(KeepTip.mayo);
    keep = Keep.fridge;
    quality = FreezeQuality.bad;
  }
  return p.copyWith(keep: keep, quality: quality);
}

// --- Utilidades -------------------------------------------------------------

const _stop = {
  'de',
  'del',
  'la',
  'el',
  'los',
  'las',
  'con',
  'al',
  'en',
  'salsa',
  'blanco',
  'casero',
  'casera',
};

/// Palabras con las que reconocer la parte en ingredientes y pasos.
List<String> _wordsOf(String name) => [
  for (final w in _fold(name).split(RegExp(r'[^a-zñ]+')))
    if (w.length > 2 && !_stop.contains(w)) _stem(w),
];

String _stem(String w) => w.length > 4 && w.endsWith('es')
    ? w.substring(0, w.length - 2)
    : w.length > 3 && w.endsWith('s')
    ? w.substring(0, w.length - 1)
    : w;

/// ¿Este ingrediente o paso habla de la parte [p]?
bool mentionsPart(String text, KeepPart p) {
  final f = _fold(text);
  // "arroz" también en "arroces".
  return p.words.any(
    (w) =>
        f.contains(w) ||
        (w.endsWith('z') && f.contains('${w.substring(0, w.length - 1)}c')),
  );
}

String _fold(String s) => s
    .toLowerCase()
    .replaceAll('á', 'a')
    .replaceAll('é', 'e')
    .replaceAll('í', 'i')
    .replaceAll('ó', 'o')
    .replaceAll('ú', 'u')
    .replaceAll('ü', 'u');

String _cap(String s) =>
    s.isEmpty ? s : '${s[0].toUpperCase()}${s.substring(1)}';
