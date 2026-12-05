import '../widgets/food_category_icon.dart';

/// Estima una VIDA ÚTIL aproximada (en días) de un alimento según su nombre y
/// la ubicación donde se guarda (Despensa, Nevera, Congelador). Sirve para
/// autocompletar una fecha de caducidad orientativa cuando la usuaria añade un
/// producto o escanea un ticket, de modo que no tenga que pensar en fechas:
/// la app la propone y ella puede ajustarla.
///
/// Filosofía (como el resto de PrezHome): "que quede bien en general". No busca
/// precisión de laboratorio, sino un valor razonable y seguro por defecto.
/// Siempre tira a la baja (mejor avisar un poco antes que tarde).
///
/// Estrategia en dos niveles:
///   1. Coincidencia por ALIMENTO concreto (mapa [_byFood]): palabras clave muy
///      habituales con su vida útil típica por ubicación (ej. leche abierta en
///      nevera ~5 días, pollo fresco ~2, pan ~4). Es lo más fino.
///   2. Si no hay match concreto, caemos a la CATEGORÍA del alimento
///      (reutilizando [CategoryIcons.categoryFor]) con una vida útil típica por
///      categoría y ubicación (ej. verdura en nevera ~6 días).
///
/// Para el CONGELADOR usamos una ventana por tipo (carnes/pescados/platos
/// cocinados aguantan distinto), con un valor por defecto de 90 días alineado
/// con [InventoryItem.defaultFreezerDays]. Las ESPECIAS no caducan de forma
/// relevante y devuelven null (sin fecha).
class ShelfLife {
  ShelfLife._();

  /// Ventana por defecto del congelador (días), alineada con
  /// InventoryItem.defaultFreezerDays.
  static const int defaultFreezerDays = 90;

  /// Productos envasados de larga vida que, cerrados, aguantan mucho más que
  /// el alimento fresco del que salen ("tomate frito" no es tomate; la nata
  /// y la leche de brik son UHT). Se miran ANTES que [_byFood], por frase en
  /// el nombre y en este orden. Cada entrada: (frase, (despensa, nevera,
  /// congelador), zona natural). Los días de la despensa son con el envase
  /// cerrado; los de la nevera, una vez abierto (moverlo a la nevera al
  /// abrirlo acorta la fecha).
  static const List<(String, (int?, int?, int?), String)> _packaged = [
    // Lo fresco de verdad va antes que su versión de brik.
    ('leche fresca', (null, 7, null), 'Nevera'),
    ('nata fresca', (null, 7, null), 'Nevera'),
    ('zumo exprimido', (null, 5, null), 'Nevera'),
    ('zumo refrigerado', (null, 10, null), 'Nevera'),
    ('gazpacho', (null, 30, null), 'Nevera'),
    // Salsas y tomate envasado.
    ('tomate frito', (365, 5, null), 'Despensa'),
    ('tomate triturado', (540, 5, null), 'Despensa'),
    ('tomate natural', (540, 5, null), 'Despensa'),
    ('tomate entero', (540, 5, null), 'Despensa'),
    ('tomate concentrado', (540, 7, null), 'Despensa'),
    ('salsa de tomate', (365, 5, null), 'Despensa'),
    ('bechamel', (240, 4, null), 'Despensa'),
    ('pesto', (365, 7, null), 'Despensa'),
    ('caldo', (365, 4, 90), 'Despensa'),
    ('pure de patata', (365, null, null), 'Despensa'),
    // Lácteos UHT y bebidas vegetales.
    ('leche condensada', (365, 7, null), 'Despensa'),
    ('leche evaporada', (365, 4, null), 'Despensa'),
    ('leche de coco', (540, 4, null), 'Despensa'),
    ('leche en polvo', (365, null, null), 'Despensa'),
    ('leche', (150, 5, null), 'Despensa'),
    ('nata', (150, 5, null), 'Despensa'),
    ('bebida de', (240, 5, null), 'Despensa'),
    ('bebida vegetal', (240, 5, null), 'Despensa'),
    ('zumo', (240, 5, null), 'Despensa'),
    ('nectar', (240, 5, null), 'Despensa'),
    // Conservas: atún en lata no es atún fresco.
    ('en lata', (1095, 3, null), 'Despensa'),
    ('conserva', (1095, 3, null), 'Despensa'),
    ('en aceite', (1095, 3, null), 'Despensa'),
    ('al natural', (1095, 3, null), 'Despensa'),
    ('escabeche', (1095, 3, null), 'Despensa'),
    ('atun claro', (1095, 3, null), 'Despensa'),
    ('maiz dulce', (1095, 3, null), 'Despensa'),
    ('cocidos', (730, 4, null), 'Despensa'),
    ('cocidas', (730, 4, null), 'Despensa'),
    ('pan rallado', (180, null, null), 'Despensa'),
    ('pan tostado', (120, null, null), 'Despensa'),
  ];

  /// ¿Aparece [phrase] como palabras enteras (o en plural) en [normalized]?
  static bool _hasPhrase(String normalized, String phrase) => RegExp(
    '(^|[^a-z0-9])${RegExp.escape(phrase)}(s|es)?(\$|[^a-z0-9])',
  ).hasMatch(normalized);

  /// Palabras genéricas que solo cuentan como envasado si el nombre empieza
  /// por ellas: "Leche entera" es de brik, "Yogur de leche de cabra" no.
  static const _startOnly = {
    'leche',
    'nata',
    'zumo',
    'nectar',
    'bebida de',
    'bebida vegetal',
    'caldo',
  };

  static (String, (int?, int?, int?), String)? _packagedFor(String name) {
    final n = CategoryIcons.normalize(name.trim());
    for (final e in _packaged) {
      if (!_hasPhrase(n, e.$1)) continue;
      if (_startOnly.contains(e.$1) && !n.startsWith(e.$1)) continue;
      return e;
    }
    return null;
  }

  /// Vida útil típica (días) de alimentos concretos por ubicación.
  /// Las claves son palabras tal cual las normaliza [CategoryIcons.normalize]
  /// (minúsculas, sin acentos). Se comparan como prefijo de palabra, igual que
  /// la categorización, para que "pollos"/"pollo troceado" casen con "pollo".
  ///
  /// Cada entrada: (días en despensa, días en nevera, días en congelador).
  /// Un valor null significa "no aplica" en esa ubicación (p.ej. no tiene
  /// sentido tener leche en despensa, o congelar lechuga).
  static const Map<String, (int?, int?, int?)> _byFood = {
    // Lácteos y huevos
    'leche': (null, 5, null),
    'yogur': (null, 20, null),
    'queso': (null, 15, 120),
    // Queso fresco o de Burgos dura una semana; el curado, más de un mes.
    'queso fresco': (null, 7, null),
    'queso de burgos': (null, 7, null),
    'mozzarella': (null, 5, null),
    'queso curado': (null, 45, 120),
    'queso semicurado': (null, 30, 120),
    'mantequilla': (null, 40, 180),
    'nata': (null, 5, null),
    'huevo': (null, 25, null),
    'huevos': (null, 25, null),
    // Carnes
    'pollo': (null, 2, 180),
    'pavo': (null, 2, 180),
    'ternera': (null, 3, 240),
    'cerdo': (null, 3, 180),
    'carne': (null, 3, 180),
    'filete': (null, 3, 180),
    'filetes': (null, 3, 180),
    'hamburguesa': (null, 2, 120),
    'salchicha': (null, 7, 60),
    'bacon': (null, 10, 60),
    'jamon': (null, 10, 60),
    'chorizo': (30, 30, 90),
    'embutido': (null, 10, 60),
    // Pescados
    'pescado': (null, 2, 120),
    'salmon': (null, 2, 120),
    'merluza': (null, 2, 120),
    'atun': (null, 2, 120),
    'gamba': (null, 2, 90),
    'gambas': (null, 2, 90),
    'marisco': (null, 1, 90),
    // Verduras
    'lechuga': (null, 5, null),
    'tomate': (7, 7, null),
    'cebolla': (30, 30, null),
    'ajo': (60, 60, null),
    'patata': (30, 30, null),
    'patatas': (30, 30, null),
    'zanahoria': (null, 15, 120),
    'pimiento': (null, 7, 120),
    'calabacin': (null, 7, 120),
    'brocoli': (null, 5, 120),
    'espinaca': (null, 4, 120),
    'espinacas': (null, 4, 120),
    'champinon': (null, 5, 90),
    'champinones': (null, 5, 90),
    'seta': (null, 5, 90),
    'setas': (null, 5, 90),
    // Frutas
    'manzana': (15, 25, null),
    'platano': (6, null, null),
    'banana': (6, null, null),
    'naranja': (15, 20, null),
    'pera': (10, 15, null),
    'fresa': (null, 4, 180),
    'fresas': (null, 4, 180),
    'uva': (null, 7, null),
    'uvas': (null, 7, null),
    'limon': (20, 30, null),
    'aguacate': (5, 7, null),
    'arandano': (null, 7, 180),
    'arandanos': (null, 7, 180),
    // Panadería / cereales / legumbres secas o en bote
    'pan': (4, 7, 60),
    'pan de molde': (10, null, 60),
    'harina': (240, null, null),
    'arroz': (365, null, null),
    'pasta': (365, null, null),
    'macarrones': (365, null, null),
    'espaguetis': (365, null, null),
    'avena': (240, null, null),
    'galleta': (120, null, null),
    'galletas': (120, null, null),
    'cereales': (120, null, null),
    'lenteja': (365, null, null),
    'lentejas': (365, null, null),
    'garbanzo': (365, null, null),
    'garbanzos': (365, null, null),
    'legumbres': (365, null, null),
    // Bebidas / conservas
    'zumo': (null, 5, null),
    'agua': (365, null, null),
    'refresco': (180, null, null),
    'conserva': (730, null, null),
    'lata': (730, null, null),
    'bote': (365, null, null),
  };

  /// Vida útil típica (días) por CATEGORÍA cuando no hay match de alimento
  /// concreto. (despensa, nevera, congelador).
  static const Map<FoodCategory, (int?, int?, int?)> _byCategory = {
    FoodCategory.verdura: (7, 6, 120),
    FoodCategory.fruta: (8, 10, 180),
    FoodCategory.carne: (null, 3, 180),
    FoodCategory.pescado: (null, 2, 120),
    FoodCategory.lacteos: (null, 10, 90),
    FoodCategory.bebidas: (180, 7, null),
    FoodCategory.panaderia: (7, null, 60),
    FoodCategory.cereales: (365, null, null),
    FoodCategory.preparados: (null, 4, 90),
    FoodCategory.conservas: (730, null, null),
    FoodCategory.congelados: (null, null, 180),
    FoodCategory.dulces: (120, 20, 180),
    // Especias: no caducan de forma relevante -> sin fecha.
    FoodCategory.especias: (null, null, null),
    FoodCategory.otros: (30, 10, 90),
  };

  /// Índice de ubicación en las tuplas (despensa, nevera, congelador).
  static int _locationIndex(String category) {
    switch (category) {
      case 'Nevera':
        return 1;
      case 'Congelador':
        return 2;
      case 'Despensa':
      case 'Bebidas': // bebidas: ventana tipo despensa (agua, refrescos...)
      default:
        return 0;
    }
  }

  /// Devuelve la vida útil estimada en DÍAS para [name] en la ubicación
  /// [category] ('Despensa' | 'Nevera' | 'Congelador' | 'Especias'), o null si
  /// no se puede estimar (especias, o combinación sin valor típico).
  /// Lo que el hogar enseñó corrigiendo fechas a mano (ver
  /// ShelfLifeMemory), por [learnedKey]. Manda sobre las tablas.
  static Map<String, int> learned = const {};

  static String normalizedName(String name) =>
      CategoryIcons.normalize(name.trim()).replaceAll(RegExp(r'\s+'), ' ');

  static String learnedKey(String normalizedName, String zone) =>
      '$normalizedName|$zone';

  /// Dónde guarda el hogar cada producto cuando corrigió la zona (el helado
  /// que la app puso en la nevera y se pasó al congelador), por nombre
  /// normalizado. Manda sobre las reglas de [suggestLocation].
  static Map<String, String> learnedZones = const {};

  /// Zona aprendida para [name], o null.
  static String? learnedZoneFor(String name) {
    final zone = learnedZones[normalizedName(name)];
    return zone != null && pantryZones.contains(zone) ? zone : null;
  }

  static int? estimateDays(String name, String category) {
    // Las especias no tienen fecha de caducidad relevante.
    if (category == 'Especias') return null;

    final mine = learned[learnedKey(normalizedName(name), category)];
    if (mine != null) return mine;

    final tokens = CategoryIcons.normalize(
      name,
    ).split(RegExp(r'[^a-z0-9]+')).where((t) => t.isNotEmpty).toList();
    final idx = _locationIndex(category);

    // 0. Envasados de larga vida (tomate frito, nata UHT, conservas…).
    final packaged = _packagedFor(name);
    if (packaged != null) {
      final days = _pick(packaged.$2, idx);
      if (days != null) return days;
      if (category == 'Congelador') return defaultFreezerDays;
      // En la nevera sin dato: el de la despensa, que es de cerrado.
      return packaged.$2.$1 ?? packaged.$2.$2;
    }

    // 1. Match por alimento concreto (prefijo de palabra, >=4 letras para
    //    evitar falsos positivos de palabras muy cortas). Manda la palabra
    //    que sale antes en el nombre: "Yogur de leche" es yogur, no leche.
    final normalized = CategoryIcons.normalize(name);
    (int?, int?, int?)? food;
    var foodAt = 1 << 30;
    for (final entry in _byFood.entries) {
      final kw = entry.key;
      final at = kw.contains(' ')
          ? (normalized.contains(kw) ? -1 : null)
          : tokens.indexWhere(
              (t) => t == kw || (kw.length >= 4 && t.startsWith(kw)),
            );
      if (at == null || at < 0 && !kw.contains(' ')) continue;
      if (at < foodAt) {
        foodAt = at;
        food = entry.value;
      }
    }
    if (food != null) {
      // Si el alimento no tiene valor en esta ubicación, seguimos a la
      // categoría (p.ej. congelar algo que la tabla concreta marca null).
      final days = _pick(food, idx);
      if (days != null) return days;
    }

    // 2. Caer a la categoría del alimento.
    final cat = CategoryIcons.categoryFor(name);
    final byCat = _byCategory[cat];
    if (byCat != null) {
      final days = _pick(byCat, idx);
      if (days != null) return days;
    }

    // 3. Congelador sin dato específico: ventana por defecto.
    if (category == 'Congelador') return defaultFreezerDays;

    return null;
  }

  static int? _pick((int?, int?, int?) t, int idx) {
    switch (idx) {
      case 0:
        return t.$1;
      case 1:
        return t.$2;
      case 2:
        return t.$3;
      default:
        return null;
    }
  }

  /// Alimentos concretos cuya UBICACIÓN natural no es la de su categoría
  /// genérica. P. ej. muchas frutas/verduras aguantan en despensa, pero estas
  /// van mejor en la nevera. Mapea nombre normalizado -> ubicación sugerida.
  static const Map<String, String> _locationByFood = {
    // Van a la nevera aunque su categoría sea fruta/verdura genérica.
    'lechuga': 'Nevera',
    'espinaca': 'Nevera',
    'espinacas': 'Nevera',
    'zanahoria': 'Nevera',
    'brocoli': 'Nevera',
    'champinon': 'Nevera',
    'champinones': 'Nevera',
    'fresa': 'Nevera',
    'fresas': 'Nevera',
    'arandano': 'Nevera',
    'arandanos': 'Nevera',
    // Van a la despensa aunque sean "fruta".
    'platano': 'Despensa',
    'banana': 'Despensa',
    'manzana': 'Despensa',
    'naranja': 'Despensa',
    'cebolla': 'Despensa',
    'ajo': 'Despensa',
    'patata': 'Despensa',
    'patatas': 'Despensa',
  };

  /// Ubicación sugerida por CATEGORÍA cuando no hay regla por alimento.
  static const Map<FoodCategory, String> _locationByCategory = {
    FoodCategory.verdura: 'Nevera',
    FoodCategory.fruta: 'Despensa',
    FoodCategory.carne: 'Nevera',
    FoodCategory.pescado: 'Nevera',
    FoodCategory.lacteos: 'Nevera',
    FoodCategory.bebidas: 'Despensa',
    FoodCategory.panaderia: 'Despensa',
    FoodCategory.cereales: 'Despensa',
    FoodCategory.preparados: 'Nevera',
    FoodCategory.conservas: 'Despensa',
    FoodCategory.congelados: 'Congelador',
    FoodCategory.dulces: 'Despensa',
    FoodCategory.especias: 'Especias',
    FoodCategory.limpieza: 'Limpieza',
    FoodCategory.higiene: 'Hogar',
    FoodCategory.hogar: 'Hogar',
    FoodCategory.otros: 'Despensa',
  };

  /// Zonas válidas de la despensa (las mismas que admite la base de datos).
  static const Set<String> pantryZones = {
    'Despensa',
    'Nevera',
    'Congelador',
    'Especias',
    'Bebidas',
    'Limpieza',
    'Hogar',
  };

  /// Zona de algo de casa: 'Limpieza' solo para lo de limpiar; el resto
  /// (higiene, jabón, ropa, pilas o lo que no se reconoce) va a 'Hogar', que
  /// en pantalla se llama "Varios".
  static String householdZone(String name) {
    if (CategoryIcons.categoryFor(name) != FoodCategory.limpieza)
      return 'Hogar';
    final n = CategoryIcons.normalize(name);
    return _variosWords.any(n.contains) ? 'Hogar' : 'Limpieza';
  }

  static const _variosWords = ['jabon', 'sabo', 'ropa', 'lavadora'];

  /// Zona de la despensa donde guardar un producto comprado. [category] puede
  /// ser ya una zona o el pasillo de la lista de la compra ("Verduras",
  /// "Especias y condimentos"…): el pasillo se traduce a su zona y, si no
  /// dice nada, se deduce por el alimento.
  static String pantryZoneFor({
    required String name,
    String itemType = 'comida',
    String? category,
  }) {
    // 'Bebidas' ya no es zona: las bebidas van a la despensa (y a la nevera
    // si se mueven allí).
    if (category == 'Bebidas') return 'Despensa';
    if (category != null && pantryZones.contains(category)) return category;
    final mine = learnedZoneFor(name);
    if (mine != null) return mine;
    final cat = CategoryIcons.categoryFor(name, itemType: itemType);
    // Lo de casa nunca va con la comida, aunque se apuntara como comida.
    if (CategoryIcons.isHousehold(cat)) return householdZone(name);
    final aisle = CategoryIcons.normalize(category ?? '');
    if (aisle.contains('higiene')) return 'Hogar';
    if (aisle.contains('limpieza')) return 'Limpieza';
    if (aisle.contains('bebida')) return 'Despensa';
    if (aisle.contains('especia') || aisle.contains('condiment')) {
      return 'Especias';
    }
    if (aisle.contains('congelad')) return 'Congelador';
    if (aisle.contains('preparad')) return 'Nevera';
    return suggestLocation(name);
  }

  /// Sugiere la UBICACIÓN lógica para un producto recién comprado, según su
  /// nombre. Solo propone 'Congelador' para lo que se vende congelado
  /// (helados, "congelado"…). Por defecto 'Despensa'.
  static String suggestLocation(String name) {
    final mine = learnedZoneFor(name);
    if (mine == 'Despensa' || mine == 'Nevera' || mine == 'Congelador') {
      return mine!;
    }
    final normalized = CategoryIcons.normalize(name);
    final tokens = normalized
        .split(RegExp(r'[^a-z0-9]+'))
        .where((t) => t.isNotEmpty)
        .toList();

    // "congelad(o/a/os)" en el nombre -> congelador.
    if (tokens.any((t) => t.startsWith('congelad'))) return 'Congelador';

    // 0. Envasados: la leche y la nata de brik, el tomate frito o las
    //    conservas se guardan cerrados en la despensa.
    final packaged = _packagedFor(name);
    if (packaged != null) return packaged.$3;

    // 1. Regla por alimento concreto.
    for (final entry in _locationByFood.entries) {
      final kw = entry.key;
      final matches = tokens.any(
        (t) => t == kw || (kw.length >= 4 && t.startsWith(kw)),
      );
      if (matches) return entry.value;
    }

    // 2. Por categoría inferida.
    final cat = CategoryIcons.categoryFor(name);
    return _locationByCategory[cat] ?? 'Despensa';
  }

  /// Fecha de caducidad estimada a partir de HOY para [name] en [category],
  /// o null si no se puede estimar. La fecha se normaliza a medianoche.
  static DateTime? estimateDate(
    String name,
    String category, {
    DateTime? from,
  }) {
    final days = estimateDays(name, category);
    if (days == null) return null;
    final base = from ?? DateTime.now();
    return DateTime(base.year, base.month, base.day + days);
  }
}
