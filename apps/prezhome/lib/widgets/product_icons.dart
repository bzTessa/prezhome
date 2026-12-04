import 'food_category_icon.dart';

/// Icono propio de cada producto genérico (cebolla, patata, pollo...): en la
/// compra se ve siempre el mismo dibujo, en vez de una foto de Open Food Facts
/// que a veces es otro producto ("tortilla de cebolla" por cebolla).
///
/// Los dibujos van en `assets/icons/products/<nombre>.png` (el nombre es el
/// valor del mapa). Lo que no está en el mapa sale con su dibujo estilo Miau
/// compartido (`DrawnIcons`).
class ProductIcons {
  ProductIcons._();

  /// Palabra clave (minúsculas, sin acentos, en singular) -> icono. Las de
  /// varias palabras se miran antes; entre iguales, gana la que va primero
  /// ("zumo de naranja" es zumo; "tarta de manzana", tarta).
  static const Map<String, String> _icons = {
    // Platos, envasados y casa con dibujo propio (antes que sus ingredientes).
    'tortilla de patata': 'tortilla_patata',
    'crema de verdura': 'soup_bowl',
    'pastilla de caldo': 'stock_cube',
    'plato preparado': 'ready_meal',
    'san jacobo': 'nuggets',
    'jamon serrano': 'ham_leg',
    'jamon iberico': 'ham_leg',
    'jamon cocido': 'cold_cuts',
    'jamon york': 'cold_cuts',
    'pavo en loncha': 'cold_cuts',
    'salchicha fresca': 'sausage_raw',
    'carne picada': 'minced_meat',
    'pollo entero': 'whole_chicken',
    'pollo asado': 'whole_chicken',
    'lomo de salmon': 'salmon_fillet',
    'lomo de pescado': 'salmon_fillet',
    'atun en lata': 'canned_fish',
    'lata de atun': 'canned_fish',
    'bebida vegetal': 'plant_milk',
    'bebida de avena': 'plant_milk',
    'bebida de soja': 'plant_milk',
    'bebida de almendra': 'plant_milk',
    'bebida de arroz': 'plant_milk',
    'leche de avena': 'plant_milk',
    'leche de soja': 'plant_milk',
    'leche de almendra': 'plant_milk',
    'queso rallado': 'grated_cheese',
    'pasta corta': 'pasta_short',
    'garbanzo cocido': 'lentils_jar',
    'lenteja cocida': 'lentils_jar',
    'alubia cocida': 'lentils_jar',
    'pan tostado': 'toast_pack',
    'tarta de chocolate': 'chocolate_cake',
    'tarta de queso': 'cheesecake',
    'helado de palo': 'ice_pop',
    'salsa de soja': 'soy_sauce',
    'botella de agua': 'water_bottle',
    'refresco en lata': 'soda_can',
    'lata de refresco': 'soda_can',
    'capsula de cafe': 'coffee_capsules',
    'cafe molido': 'ground_coffee',
    'cafe en grano': 'ground_coffee',
    'bebida isotonica': 'sports_drink',
    'pastilla de lavavajillas': 'dishwasher_tabs',
    'pastilla lavavajillas': 'dishwasher_tabs',
    'crema hidratante': 'body_cream',
    'crema de mano': 'body_cream',
    'crema corporal': 'body_cream',
    'protector solar': 'sunscreen',
    'crema solar': 'sunscreen',
    'disco desmaquillante': 'cotton_buds',
    'enjuague bucal': 'mouthwash',
    'hilo dental': 'mouthwash',
    'cepillo del pelo': 'hairbrush',
    'bolsa de plastico': 'plastic_bag',
    'bolsa de congelacion': 'plastic_bag',
    'bolsa zip': 'plastic_bag',
    'film transparente': 'cling_film',
    'papel film': 'cling_film',
    'papel de horno': 'cling_film',
    'papel vegetal': 'cling_film',
    // Preparados y envasados (antes que sus ingredientes).
    'tomate frito': 'canned_food',
    'tomate triturado': 'canned_food',
    'patata frita': 'chips_bag',
    'aceite de oliva': 'oil_bottle',
    'judia verde': 'pea_pod',
    'barra de pan': 'baguette_bread',
    'pan de molde': 'bread',
    'pan rallado': 'bread',
    'tortilla de trigo': 'flatbread',
    'fruto seco': 'peanuts',
    'bolsa de basura': 'wastebasket',
    'papel higienico': 'roll_of_paper',
    'papel de cocina': 'roll_of_paper',
    'papel de aluminio': 'cling_film',
    'pasta de dientes': 'toothbrush',
    'cepillo de dientes': 'toothbrush',
    'comida de perro': 'dog_food',
    'comida de gato': 'cat_food',
    'arena de gato': 'cat_food',
    'crema de cacao': 'jar',
    'zumo': 'beverage_box',
    'batido': 'beverage_box',
    'helado': 'ice_cream',
    'tarta': 'shortcake',
    'pastel': 'shortcake',
    'bizcocho': 'shortcake',
    'galleta': 'cookie',
    'magdalena': 'cupcake',
    'muffin': 'cupcake',
    'donut': 'doughnut',
    'croissant': 'croissant',
    'cruasan': 'croissant',
    'bolleria': 'croissant',
    'tortita': 'pancakes',
    'crepe': 'pancakes',
    'gofre': 'waffle',
    'yogur': 'yogurt_cup',
    'cereal': 'bowl_with_spoon',
    'muesli': 'oats',
    'copo': 'oats',
    'flan': 'custard',
    'natilla': 'custard',
    'mermelada': 'jar',
    'mayonesa': 'jar',
    'mostaza': 'mustard',
    'ketchup': 'ketchup',
    'salsa': 'jar',
    'hummus': 'jar',
    'tarro': 'jar',
    'conserva': 'canned_food',
    'lata': 'canned_food',
    'pizza': 'pizza',
    'sandwich': 'sandwich',
    'ensalada': 'green_salad',
    'hamburguesa': 'hamburger',
    'salchicha': 'hot_dog',
    'frankfurt': 'hot_dog',
    'croqueta': 'falafel',
    'empanadilla': 'dumpling',
    'gyoza': 'dumpling',
    'empanada': 'pie',
    'quiche': 'pie',
    'paella': 'shallow_pan_of_food',
    'palomita': 'popcorn',
    'snack': 'chips_bag',
    'chocolate': 'chocolate_bar',
    'cacao': 'chocolate_bar',
    'caramelo': 'candy',
    'gominola': 'candy',
    'chuche': 'candy',
    'miel': 'honey_pot',
    // Lácteos y huevos.
    'leche': 'glass_of_milk',
    'nata': 'cream_carton',
    'kefir': 'yogurt_cup',
    'queso': 'cheese_wedge',
    'mozzarella': 'cheese_wedge',
    'mantequilla': 'butter',
    'margarina': 'butter',
    'huevo': 'egg',
    // Panadería, pasta y legumbres.
    'pan': 'bread',
    'baguette': 'baguette_bread',
    'wrap': 'flatbread',
    'arroz': 'cooked_rice',
    'pasta': 'spaghetti',
    'espagueti': 'spaghetti',
    'macarron': 'pasta_short',
    'fideo': 'noodles',
    'tallarin': 'spaghetti',
    'lasana': 'lasagna',
    'garbanzo': 'beans',
    'lenteja': 'beans',
    'alubia': 'beans',
    'judia': 'beans',
    'frijol': 'beans',
    'legumbre': 'beans',
    'guisante': 'peas',
    'haba': 'pea_pod',
    // Carne y pescado.
    'pollo': 'poultry_leg',
    'pavo': 'poultry_leg',
    'pechuga': 'poultry_leg',
    'muslo': 'poultry_leg',
    'alita': 'poultry_leg',
    'costilla': 'meat_on_bone',
    'chuleta': 'meat_on_bone',
    'cordero': 'meat_on_bone',
    'carne': 'cut_of_meat',
    'ternera': 'cut_of_meat',
    'cerdo': 'cut_of_meat',
    'filete': 'cut_of_meat',
    'solomillo': 'cut_of_meat',
    'lomo': 'cut_of_meat',
    'entrecot': 'cut_of_meat',
    'bacon': 'bacon',
    'beicon': 'bacon',
    'panceta': 'bacon',
    'jamon': 'ham_leg',
    'chorizo': 'cured_sausage',
    'salchichon': 'cured_sausage',
    'fuet': 'cured_sausage',
    'embutido': 'cured_sausage',
    'pescado': 'fish',
    'merluza': 'fish',
    'salmon': 'salmon_fillet',
    'bacalao': 'fish',
    'atun': 'fish',
    'dorada': 'fish',
    'lubina': 'fish',
    'sardina': 'fish',
    'boqueron': 'fish',
    'trucha': 'fish',
    'lenguado': 'fish',
    'rape': 'fish',
    'gamba': 'shrimp',
    'langostino': 'shrimp',
    'bogavante': 'lobster',
    'langosta': 'lobster',
    'cigala': 'lobster',
    'cangrejo': 'crab',
    'calamar': 'squid',
    'pulpo': 'squid',
    'sepia': 'squid',
    'chipiron': 'squid',
    'mejillon': 'oyster',
    'almeja': 'oyster',
    'berberecho': 'canned_fish',
    'ostra': 'oyster',
    // Verdura.
    'cebolla': 'onion',
    'cebolleta': 'leek',
    'chalota': 'onion',
    'puerro': 'leek',
    'patata': 'potato',
    'boniato': 'roasted_sweet_potato',
    'batata': 'roasted_sweet_potato',
    'ajo': 'garlic',
    'zanahoria': 'carrot',
    'brocoli': 'broccoli',
    'coliflor': 'cauliflower',
    'tomate': 'tomato',
    'pepino': 'cucumber',
    'calabacin': 'cucumber',
    'guindilla': 'hot_pepper',
    'cayena': 'hot_pepper',
    'jalapeno': 'hot_pepper',
    'pimiento': 'bell_pepper',
    'maiz': 'ear_of_corn',
    'lechuga': 'leafy_green',
    'espinaca': 'leafy_green',
    'acelga': 'leafy_green',
    'canonigo': 'leafy_green',
    'rucula': 'leafy_green',
    'escarola': 'leafy_green',
    'col': 'leafy_green',
    'repollo': 'red_cabbage',
    'kale': 'leafy_green',
    'berenjena': 'eggplant',
    'champinon': 'mushroom',
    'seta': 'mushroom',
    'jengibre': 'ginger_root',
    'aceituna': 'olive',
    'perejil': 'herb',
    'cilantro': 'herb',
    'albahaca': 'herb',
    'hierbabuena': 'herb',
    'menta': 'herb',
    'romero': 'herb',
    'tomillo': 'herb',
    'oregano': 'herb',
    'laurel': 'herb',
    'eneldo': 'herb',
    // Fruta.
    'manzana': 'red_apple',
    'pera': 'pear',
    'platano': 'banana',
    'banana': 'banana',
    'naranja': 'tangerine',
    'mandarina': 'tangerine',
    'clementina': 'tangerine',
    'limon': 'lemon',
    'lima': 'lemon',
    'uva': 'grapes',
    'fresa': 'strawberry',
    'sandia': 'watermelon',
    'melon': 'melon',
    'cereza': 'cherries',
    'melocoton': 'peach',
    'nectarina': 'peach',
    'albaricoque': 'peach',
    'pina': 'pineapple',
    'kiwi': 'kiwi_fruit',
    'mango': 'mango',
    'coco': 'coconut',
    'arandano': 'blueberries',
    'mora': 'raspberry',
    'aguacate': 'avocado',
    'cacahuete': 'peanuts',
    'nuez': 'peanuts',
    'almendra': 'peanuts',
    'avellana': 'peanuts',
    'pistacho': 'peanuts',
    'castana': 'chestnut',
    'sal': 'salt',
    'pimienta': 'pepper_grinder',
    // Bebidas.
    'agua': 'droplet',
    'cafe': 'hot_beverage',
    'te': 'teacup_without_handle',
    'infusion': 'teacup_without_handle',
    'manzanilla': 'teacup_without_handle',
    'refresco': 'cup_with_straw',
    'cola': 'soda_can',
    'tonica': 'soda_can',
    'gaseosa': 'cup_with_straw',
    'cerveza': 'beer_mug',
    'vino': 'wine_glass',
    'cava': 'bottle_with_popping_cork',
    'champan': 'bottle_with_popping_cork',
    'sidra': 'bottle_with_popping_cork',
    'hielo': 'ice',
    'biberon': 'baby_bottle',
    // Limpieza y hogar.
    'papel': 'roll_of_paper',
    'servilleta': 'roll_of_paper',
    'panuelo': 'tissues',
    'detergente': 'bubbles',
    'suavizante': 'softener',
    'jabon': 'soap',
    'lavavajillas': 'soap',
    'friegaplatos': 'soap',
    'gel': 'shower_gel',
    'champu': 'shampoo',
    'lejia': 'bleach',
    'limpiador': 'spray_cleaner',
    'friegasuelos': 'floor_cleaner',
    'estropajo': 'sponge',
    'bayeta': 'sponge',
    'esponja': 'sponge',
    'escoba': 'broom',
    'fregona': 'broom',
    'cubo': 'bucket',
    'basura': 'wastebasket',
    'bombilla': 'light_bulb',
    'pila': 'battery',
    'bateria': 'battery',
    'vela': 'candle',
    'tirita': 'adhesive_bandage',
    'ibuprofeno': 'pill',
    'paracetamol': 'pill',
    'vitamina': 'pill',
    'cuchilla': 'razor',
    'maquinilla': 'razor',
    'pienso': 'paw_prints',
    // Dibujos nuevos: al final, para no quitarle el sitio a los de arriba
    // ("yogur de avena" sigue siendo yogur).
    'truita': 'tortilla_patata',
    'canelon': 'lasagna',
    'sopa': 'soup_bowl',
    'pure': 'soup_bowl',
    'caldo': 'soup_bowl',
    'gazpacho': 'gazpacho_brick',
    'salmorejo': 'gazpacho_brick',
    'ensaladilla': 'russian_salad',
    'sushi': 'sushi',
    'burrito': 'burrito',
    'fajita': 'burrito',
    'nugget': 'nuggets',
    'empanado': 'nuggets',
    'precocinado': 'ready_meal',
    'sobrasada': 'cured_sausage',
    'butifarra': 'sausage_raw',
    'longaniza': 'sausage_raw',
    'fiambre': 'cold_cuts',
    'mortadela': 'cold_cuts',
    'albondiga': 'minced_meat',
    'anchoa': 'canned_fish',
    'skyr': 'yogurt_cup',
    'tofu': 'tofu',
    'tempeh': 'tofu',
    'avena': 'oats',
    'civada': 'oats',
    'harina': 'flour_bag',
    'maicena': 'flour_bag',
    'azucar': 'sugar_bag',
    'edulcorante': 'sugar_bag',
    'espiral': 'pasta_short',
    'ramen': 'noodles',
    'noodle': 'noodles',
    'tostada': 'toast_pack',
    'biscote': 'toast_pack',
    'pico': 'toast_pack',
    'churro': 'churros',
    'porra': 'churros',
    'coulant': 'chocolate_cake',
    'brownie': 'chocolate_cake',
    'polo': 'ice_pop',
    'bombon': 'bonbons',
    'turron': 'turron',
    'nacho': 'chips_bag',
    'pretzel': 'pretzel',
    'pipa': 'sunflower_seeds',
    'barrita': 'cereal_bar',
    'aceite': 'oil_bottle',
    'vinagre': 'vinegar',
    'pimenton': 'paprika',
    'especia': 'paprika',
    'comino': 'paprika',
    'curry': 'paprika',
    'avecrem': 'stock_cube',
    'levadura': 'yeast',
    'bicarbonato': 'yeast',
    'calabaza': 'pumpkin',
    'apio': 'celery',
    'alcachofa': 'artichoke',
    'esparrago': 'asparagus',
    'remolacha': 'beetroot',
    'rabano': 'radish',
    'lombarda': 'red_cabbage',
    'edamame': 'peas',
    'granada': 'pomegranate',
    'higo': 'fig',
    'frambuesa': 'raspberry',
    'ciruela': 'plum',
    'datil': 'dates',
    'pasa': 'dates',
    'pomelo': 'grapefruit',
    'garrafa': 'water_bottle',
    'capsula': 'coffee_capsules',
    'isotonica': 'sports_drink',
    'kombucha': 'sports_drink',
    'limpiacristales': 'spray_cleaner',
    'multiusos': 'spray_cleaner',
    'quitagrasas': 'spray_cleaner',
    'guante': 'rubber_gloves',
    'ambientador': 'air_freshener',
    'insecticida': 'insect_spray',
    'acondicionador': 'shampoo',
    'desodorante': 'deodorant',
    'compresa': 'sanitary_pads',
    'tampon': 'sanitary_pads',
    'salvaslip': 'sanitary_pads',
    'panal': 'diapers',
    'toallita': 'wet_wipes',
    'bastoncillo': 'cotton_buds',
    'algodon': 'cotton_buds',
    'colutorio': 'mouthwash',
    'colonia': 'perfume',
    'perfume': 'perfume',
    'peine': 'hairbrush',
    'taper': 'food_container',
    'fiambrera': 'food_container',
    'cerilla': 'matches',
    'mechero': 'matches',
  };

  /// Palabras que no cambian qué producto es: "2 cebollas moradas" sigue
  /// siendo cebolla genérica; "Cebolla Hacendado" ya es un producto concreto.
  static const Set<String> _neutral = {
    'de', 'del', 'la', 'el', 'los', 'las', 'en', 'con', 'para', 'y', //
    'kg', 'g', 'gr', 'l', 'ml', 'cl', 'ud', 'uds', 'unidad', 'unidades',
    'pack', 'malla', 'bolsa', 'bandeja', 'docena', 'manojo', 'racimo',
    'fresco', 'fresca', 'frescos', 'frescas', 'congelado', 'congelada',
    'congelados', 'congeladas', 'entero', 'entera', 'enteros', 'enteras',
    'semidesnatada', 'desnatada', 'natural', 'naturales', 'ecologico',
    'ecologica', 'ecologicos', 'ecologicas', 'bio', 'grande', 'grandes',
    'pequeno', 'pequena', 'pequenos', 'pequenas', 'rojo', 'roja', 'rojos',
    'rojas', 'verde', 'verdes', 'amarillo', 'amarilla', 'amarillos',
    'amarillas', 'blanco', 'blanca', 'blancos', 'blancas', 'morado',
    'morada', 'morados', 'moradas', 'negro', 'negra', 'negros', 'negras',
    'dulce', 'dulces', 'tierno', 'tierna', 'maduro', 'madura', 'nuevo',
    'nueva', 'nuevas', 'picado', 'picada', 'rallado', 'rallada', 'molido',
    'molida', 'cherry', 'pera', 'cocido', 'cocida', 'cocidos', 'cocidas',
    'integral', 'integrales', 'sin', 'lactosa', 'gluten',
  };

  static bool _same(String token, String word) =>
      token == word ||
      token == '${word}s' ||
      token == '${word}es' ||
      (word.endsWith('z') &&
          token == '${word.substring(0, word.length - 1)}ces');

  static List<String> _tokens(String name) => CategoryIcons.normalize(
    name,
  ).split(RegExp(r'[^a-z0-9]+')).where((t) => t.isNotEmpty).toList();

  static final List<MapEntry<String, String>> _ordered = [
    ..._icons.entries.where((e) => e.key.contains(' ')),
    ..._icons.entries.where((e) => !e.key.contains(' ')),
  ];

  /// Dónde aparece la primera palabra clave que casa: (inicio, fin, entrada).
  static (int, int, MapEntry<String, String>)? _find(List<String> tokens) {
    for (final e in _ordered) {
      final parts = e.key.split(' ');
      for (var i = 0; i + parts.length <= tokens.length; i++) {
        var all = true;
        for (var j = 0; j < parts.length && all; j++) {
          all = _same(tokens[i + j], parts[j]);
        }
        if (all) return (i, i + parts.length, e);
      }
    }
    return null;
  }

  /// Palabra clave de [name] ("cebollas moradas" -> "cebolla"), o null. Es
  /// también el nombre de su foto genérica (función `product-image`).
  static String? keyFor(String name) {
    return _find(_tokens(name))?.$3.key;
  }

  /// Nombre de [name] para pedir su foto genérica: su palabra clave si la
  /// tiene; si no, el nombre limpio ("quinoa"). Null si es demasiado largo.
  static String? photoKeyFor(String name) {
    if (_photoKeys.containsKey(name)) return _photoKeys[name];
    if (_photoKeys.length >= 4000) _photoKeys.clear();
    return _photoKeys[name] = _photoKeyFor(name);
  }

  // Cada foto de producto los pide en cada repintado; se recuerdan por nombre.
  static final Map<String, String?> _photoKeys = {};
  static final Map<String, String?> _iconNames = {};

  static String? _photoKeyFor(String name) {
    final key = keyFor(name);
    if (key != null) return key;
    final tokens = _tokens(
      name,
    ).where((t) => !_neutral.contains(t) && int.tryParse(t) == null).toList();
    final clean = tokens.join(' ');
    return tokens.isEmpty || tokens.length > 4 || clean.length > 40
        ? null
        : clean;
  }

  /// Nombre del fichero del icono de [name] ("onion").
  static String? iconNameFor(String name) {
    if (_iconNames.containsKey(name)) return _iconNames[name];
    if (_iconNames.length >= 4000) _iconNames.clear();
    return _iconNames[name] = _find(_tokens(name))?.$3.value;
  }

  /// Ruta del icono propio de [name], o null si no es un producto conocido.
  /// Todo icono de [_icons] tiene su dibujo (lo comprueba un test).
  static String? assetFor(String name) {
    final icon = iconNameFor(name);
    return icon == null ? null : 'assets/icons/products/$icon.png';
  }

  /// Si [name] es un producto genérico ("cebollas", "leche entera"), sin
  /// marca ni nada más: se pinta su icono y no se busca foto de envase.
  static bool isGeneric(String name) {
    final tokens = _tokens(name);
    final hit = _find(tokens);
    if (hit == null) return false;
    for (var i = 0; i < tokens.length; i++) {
      if (i >= hit.$1 && i < hit.$2) continue;
      final t = tokens[i];
      if (!_neutral.contains(t) && int.tryParse(t) == null) return false;
    }
    return true;
  }
}
