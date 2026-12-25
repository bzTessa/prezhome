/// Lógica PURA del modo cocina: qué se hace en un paso (para su dibujo) y qué
/// ingredientes usa (para enseñarlos con su cantidad junto al paso).
library;

/// Lo que se hace en un paso, para darle un icono y un color.
enum StepAction {
  cut,
  fry,
  boil,
  oven,
  mix,
  blend,
  rest,
  wash,
  season,
  serve,
  other,
}

/// Comienzos de palabra que delatan cada acción. Va primero lo más
/// específico: "hornea" gana a "calienta".
const _actionWords = <StepAction, List<String>>{
  StepAction.oven: ['horn', 'gratin', 'oven', 'bake', 'roast', 'forno'],
  StepAction.blend: ['tritur', 'batidora', 'licu', 'blend'],
  StepAction.cut: [
    'pica', 'pique', 'cort', 'trocea', 'lamin', 'ralla', 'pela', 'desmenu', //
    'chop', 'slice', 'cut', 'peel', 'grate', 'mince', 'taglia', 'schneid',
  ],
  StepAction.boil: [
    'cuece', 'cocer', 'cuezc', 'hierv', 'herv', 'escald', 'blanque', 'olla', //
    'boil', 'simmer',
  ],
  StepAction.fry: [
    'sofri', 'frie', 'freir', 'frit', 'salte', 'dora', 'sarten', 'plancha', //
    'rehog', 'calient', 'fry', 'saute', 'sear', 'heat',
  ],
  StepAction.wash: [
    'lava',
    'enjuag',
    'escurr',
    'remoj',
    'wash',
    'rinse',
    'drain',
    'soak',
  ],
  StepAction.season: ['salpiment', 'sazon', 'aliñ', 'season'],
  StepAction.serve: [
    'sirv',
    'servir',
    'emplat',
    'decora',
    'serve',
    'plate',
    'garnish',
  ],
  StepAction.rest: [
    'repos', 'enfri', 'nevera', 'frigor', 'congel', 'espera', 'marin', //
    'chill', 'cool', 'fridge',
  ],
  StepAction.mix: [
    'mezcl', 'remuev', 'remov', 'bate', 'bati', 'incorpor', 'añad', 'agreg', //
    'mix', 'stir', 'whisk', 'add', 'combin',
  ],
};

/// La acción del paso. Manda el verbo del principio ("Pica la cebolla y
/// sofríela" es picar); si no lo hay, lo primero que se reconozca en el texto
/// ("Añade el arroz y cuece 18 min" es cocer: "añade" es demasiado genérico).
final _participle = RegExp(r'[ai]d[oa]s?$');

StepAction stepAction(String step) {
  final words = _words(step);
  for (final w in words.take(2)) {
    for (final e in _actionWords.entries) {
      if (e.key == StepAction.mix) continue;
      if (e.value.any(w.startsWith)) return e.key;
    }
  }
  for (final e in _actionWords.entries) {
    for (final w in words) {
      // "el perejil picado" dice cómo viene, no lo que hay que hacer.
      if (_participle.hasMatch(w)) continue;
      if (e.value.any(w.startsWith)) return e.key;
    }
  }
  return StepAction.other;
}

/// Unidades y medidas que van delante del nombre del ingrediente.
const _units = {
  'g', 'gr', 'grs', 'gramos', 'gramo', 'kg', 'kilo', 'kilos', 'mg', 'ml', //
  'cl', 'dl', 'l', 'litro', 'litros', 'ud', 'uds', 'unidad', 'unidades', //
  'cucharada', 'cucharadas', 'cda', 'cdas', 'cucharadita', 'cucharaditas', //
  'cdta', 'taza', 'tazas', 'vaso', 'vasos', 'pizca', 'pizcas', 'chorro', //
  'chorrito', 'puñado', 'diente', 'dientes', 'lata', 'latas', 'bote', //
  'botes', 'paquete', 'paquetes', 'sobre', 'sobres', 'rama', 'ramas', //
  'hoja', 'hojas', 'loncha', 'lonchas', 'rebanada', 'rebanadas', 'trozo', //
  'trozos', 'filete', 'filetes', 'pieza', 'piezas', 'envase', 'envases', //
  'tbsp', 'tsp', 'cup', 'cups', 'oz', 'lb', 'pinch', 'clove', 'cloves', //
  'x', 'de', 'del', 'of',
};

/// Palabras del nombre que no sirven para reconocerlo en el paso.
const _weak = {
  'fresco', 'fresca', 'frescos', 'frescas', 'picado', 'picada', 'grande', //
  'grandes', 'pequeño', 'pequeña', 'mediano', 'mediana', 'entero', 'entera', //
  'molido', 'molida', 'rallado', 'rallada', 'natural', 'virgen', 'extra', //
  'cocido', 'cocida', 'para', 'gusto', 'opcional', 'blanco', 'blanca', //
  'negro', 'negra', 'rojo', 'roja', 'verde', 'tierno', 'tierna', //
  'con', 'sin', 'por', 'los', 'las', 'una', 'uno', 'and', 'the', 'for', //
  'muy', 'mas', 'tipo',
};

/// Productos hechos de otra cosa: "caldo de pollo" se reconoce por "caldo";
/// un paso que dora el pollo no lo usa.
const _madeOf = {
  'aceite', 'caldo', 'concentrado', 'crema', 'fumet', 'harina', 'leche', //
  'pan', 'pasta', 'pastilla', 'pure', 'salsa', 'sopa', 'vinagre', 'vino', //
  'yogur', 'zumo', 'oil', 'stock', 'broth', 'sauce', 'flour',
};

/// Nombre del ingrediente sin la cantidad delante: "200 g de arroz" → "arroz".
String ingredientName(String line) {
  final tokens = line.trim().split(RegExp(r'\s+'));
  var i = 0;
  while (i < tokens.length - 1) {
    final t = tokens[i].toLowerCase().replaceAll(RegExp(r'[.,()]'), '');
    if (RegExp(r'^[\d½¼¾⅓⅔/.,×-]*$').hasMatch(t) || _units.contains(t)) {
      i++;
    } else {
      break;
    }
  }
  return tokens.skip(i).join(' ');
}

/// Índices de [lines] (ingredientes con su cantidad) que nombra el paso.
List<int> ingredientsInStep(String step, List<String> lines) {
  final stems = {for (final w in _words(step)) _stem(w)};
  if (stems.isEmpty) return const [];
  return [
    for (var i = 0; i < lines.length; i++)
      if (_keys(ingredientName(lines[i])).any((k) => stems.contains(_stem(k))))
        i,
  ];
}

/// Palabras del nombre que lo identifican: sin las débiles ni las cortas, y
/// sin lo que va entre paréntesis ("(en lata)").
List<String> _keys(String name) {
  final words = [
    for (final w in _words(name.replaceAll(RegExp(r'\(.*?\)'), ' ')))
      if (w.length >= 3 && !_weak.contains(w) && !_units.contains(w)) w,
  ];
  final made = words.where(_madeOf.contains).firstOrNull;
  return made == null ? words : [made];
}

/// Singular aproximado: "tomates" y "tomate", "limones" y "limón" casan.
String _stem(String w) {
  if (w.endsWith('es') && w.length > 5) return w.substring(0, w.length - 2);
  if (w.endsWith('s') && w.length > 3) return w.substring(0, w.length - 1);
  if (w.endsWith('e') && w.length > 4) return w.substring(0, w.length - 1);
  return w;
}

/// Qué resaltar en el texto de un paso.
enum StepMarkKind { ingredient, amount }

/// Un trozo del texto del paso, de [start] a [end], que se resalta.
typedef StepMark = ({int start, int end, StepMarkKind kind});

/// Trozos del paso que se resaltan, en orden y sin solaparse: los
/// ingredientes de [lines] que nombra y las cantidades, tiempos y
/// temperaturas ("200 °C", "18 min", "2 huevos" marca el "2").
List<StepMark> stepMarks(String step, List<String> lines) {
  final keys = {
    for (final i in ingredientsInStep(step, lines))
      for (final k in _keys(ingredientName(lines[i]))) _stem(k),
  };
  final marks = <StepMark>[
    for (final m in _wordRe.allMatches(_fold(step)))
      if (keys.contains(_stem(m[0]!)))
        (start: m.start, end: m.end, kind: StepMarkKind.ingredient),
    for (final m in _amountRe.allMatches(step))
      (start: m.start, end: m.end, kind: StepMarkKind.amount),
  ]..sort((a, b) => a.start.compareTo(b.start));
  final out = <StepMark>[];
  for (final m in marks) {
    if (out.isEmpty || m.start >= out.last.end) out.add(m);
  }
  return out;
}

final _amountRe = RegExp(
  r'\d+(?:[.,]\d+)?(?:\s*(?:-|a|o)\s*\d+)?'
  r'(?:\s*(?:°C|ºC|°|º|%|grados|minutos|minuto|min|horas|hora|h|segundos|seg|g|kg|ml|l)\b)?',
  caseSensitive: false,
);

final _wordRe = RegExp(r'[a-zñçß]+');

/// Palabras en minúscula y sin tildes.
List<String> _words(String text) => [
  for (final m in _wordRe.allMatches(_fold(text))) m[0]!,
];

/// Minúsculas sin tildes, letra a letra (mismo largo que [s], para que las
/// posiciones sirvan en el texto original).
String _fold(String s) {
  const from = 'áéíóúàèìòùâêîôûãõäëïöü';
  const to = 'aeiouaeiouaeiouaoaeiou';
  final b = StringBuffer();
  for (final c in s.split('')) {
    final low = c.toLowerCase();
    final l = low.length == 1 ? low : c;
    final i = from.indexOf(l);
    b.write(i >= 0 ? to[i] : l);
  }
  return b.toString();
}

/// Dibujo de lo que se hace en el paso, para el modo cocina en el estilo
/// cálido. Freír con [step] que no habla de huevos es la sartén con
/// verdura (el huevo frito solo para huevos).
String stepActionImage(StepAction a, [String step = '']) =>
    'assets/images/coc_${switch (a) {
      StepAction.cut => 'cortar',
      StepAction.fry when _isEggStep(step) => 'freir',
      StepAction.fry => 'sofreir',
      StepAction.boil => 'hervir',
      StepAction.oven => 'horno',
      StepAction.mix => 'mezclar',
      StepAction.blend => 'triturar',
      StepAction.rest => 'reposar',
      StepAction.wash => 'lavar',
      StepAction.season => 'alinar',
      StepAction.serve => 'servir',
      StepAction.other => 'paso',
    }}.png';

bool _isEggStep(String step) => _words(step).any(
  (w) =>
      w.startsWith('huevo') || w == 'ou' || w == 'ous' || w.startsWith('egg'),
);
