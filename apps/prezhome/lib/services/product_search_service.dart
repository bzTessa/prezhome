import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:supabase_flutter/supabase_flutter.dart';

import 'home_country.dart';
import 'home_supermarkets.dart';

/// Producto real de supermercado: del catálogo de la tienda online (con foto
/// oficial y precio) o de Open Food Facts.
class SupermarketProduct {
  const SupermarketProduct({
    required this.code,
    required this.name,
    this.brand,
    this.quantity,
    this.imageUrl,
    this.price,
    this.unitPrice,
    this.unit,
    this.ean,
    this.memberPrice,
    this.priceStartsAt,
    this.updatedAt,
  });

  final String code;
  final String name;
  final String? brand;

  /// Formato de venta tal cual lo da OFF ("1 l", "500 g"…).
  final String? quantity;
  final String? imageUrl;

  /// Precio orientativo en la tienda online (solo productos de catálogo).
  final double? price;

  /// Precio por unidad de medida (€/kg, €/l, €/ud) cuando el catálogo lo trae.
  final double? unitPrice;

  /// Unidad de [unitPrice] ('kg', 'l', 'ud').
  final String? unit;

  /// Código de barras (EAN-13 / GTIN), si está en catálogo.
  final String? ean;

  /// Precio con la tarjeta del súper (Lidl Plus), si es más barato.
  final double? memberPrice;

  /// Desde cuándo vale [price], si el producto aún no está a la venta.
  final DateTime? priceStartsAt;

  /// Última vez que el catálogo del súper trajo este producto.
  final DateTime? updatedAt;

  /// [priceStartsAt] solo si todavía no ha llegado.
  DateTime? upcomingPriceFrom(DateTime now) {
    final from = priceStartsAt;
    return from != null && from.isAfter(now) ? from : null;
  }

  /// Nombre con la marca, para la lista ("Leche semidesnatada · Hacendado").
  String get displayName {
    final b = brand;
    if (b == null || name.toLowerCase().contains(b.toLowerCase())) return name;
    return '$name · $b';
  }

  /// Súper del catálogo oficial ("mercadona"…); null si viene de OFF.
  String? get store {
    final i = code.indexOf(':');
    return i > 0 ? code.substring(0, i) : null;
  }
}

/// Resultado de una búsqueda. [throttled] indica que se ha pedido demasiado
/// en poco tiempo y no se ha llamado a OFF. [failed] es que OFF no ha
/// respondido bien y [offline], que ni siquiera se ha podido conectar.
class ProductSearchResult {
  const ProductSearchResult(
    this.products, {
    this.throttled = false,
    this.failed = false,
    this.offline = false,
    this.filteredByStore = false,
  });

  final List<SupermarketProduct> products;
  final bool throttled;
  final bool failed;
  final bool offline;

  /// Los resultados son solo del súper pedido (si no había, se repite sin él).
  final bool filteredByStore;
}

/// Etiqueta de tienda en Open Food Facts para cada clave de súper del hogar.
String? offStoreTag(String? supermarketKey) => switch (supermarketKey) {
  'mercadona' => 'mercadona',
  'lidl' => 'lidl',
  'carrefour' => 'carrefour',
  'dia' => 'dia',
  'alcampo' => 'alcampo',
  'eroski' => 'eroski',
  'aldi' => 'aldi',
  'consum' => 'consum',
  'elcorteingles' => 'el-corte-ingles',
  'ahorramas' => 'ahorramas',
  'bonarea' => 'bonarea',
  'gadis' => 'gadis',
  'bm' => 'bm',
  'condis' => 'condis',
  'caprabo' => 'caprabo',
  'hiperdino' => 'hiperdino',
  'bonpreu' => 'bonpreu',
  // Alemania
  'edeka' => 'edeka',
  'rewe' => 'rewe',
  'kaufland' => 'kaufland',
  'netto' => 'netto',
  'penny' => 'penny',
  'globus' => 'globus',
  'dm' => 'dm',
  // Francia
  'leclerc' => 'e-leclerc',
  'intermarche' => 'intermarche',
  'superu' => 'super-u',
  'auchan' => 'auchan',
  'casino' => 'casino',
  'monoprix' => 'monoprix',
  'franprix' => 'franprix',
  // Italia
  'conad' => 'conad',
  'coop' => 'coop',
  'esselunga' => 'esselunga',
  'eurospin' => 'eurospin',
  'despar' => 'despar',
  'pam' => 'pam',
  'md' => 'md',
  // Portugal
  'continente' => 'continente',
  'pingodoce' => 'pingo-doce',
  'minipreco' => 'minipreco',
  // Austria
  'billa' => 'billa',
  'spar' => 'spar',
  'hofer' => 'hofer',
  'mpreis' => 'mpreis',
  // Balcanes (BA / HR / RS)
  'bingo' => 'bingo',
  'konzum' => 'konzum',
  'amko' => 'amko',
  'robot' => 'robot',
  'mercator' => 'mercator',
  'hose' => 'hose',
  'plodine' => 'plodine',
  'tommy' => 'tommy',
  'studenac' => 'studenac',
  'maxi' => 'maxi',
  'idea' => 'idea',
  'univerexport' => 'univerexport',
  'aman' => 'aman',
  'roda' => 'roda',
  // Reino Unido
  'tesco' => 'tesco',
  'sainsburys' => 'sainsburys',
  'asda' => 'asda',
  'morrisons' => 'morrisons',
  'waitrose' => 'waitrose',
  'iceland' => 'iceland',
  'mands' => 'marks-spencer',
  // Estados Unidos y México
  'walmart' => 'walmart',
  'kroger' => 'kroger',
  'costco' => 'costco',
  'target' => 'target',
  'publix' => 'publix',
  'safeway' => 'safeway',
  'wholefoods' => 'whole-foods',
  'traderjoes' => 'trader-joes',
  'heb' => 'h-e-b',
  'bodegaaurrera' => 'bodega-aurrera',
  'soriana' => 'soriana',
  'chedraui' => 'chedraui',
  'lacomer' => 'la-comer',
  'oxxo' => 'oxxo',
  _ => null,
};

/// URL de búsqueda de OFF (search-a-licious; la antigua cgi/search.pl ya no
/// responde a apps sin cuenta): productos vendidos en el país del hogar y, si
/// se indica, en la tienda [storeTag], pidiendo el idioma del país.
Uri buildProductSearchUri(String query, {String? storeTag}) {
  final country = HomeCountry.current.value;
  // Fuera la sintaxis de búsqueda (comillas, dos puntos…): solo palabras.
  final words = query.replaceAll(RegExp(r'[^\p{L}\p{N}]+', unicode: true), ' ');
  // El índice llama a los campos countries/stores/brands: countries_tags da
  // 400 (y la búsqueda de OFF entera fallaba).
  final q = StringBuffer('${words.trim()} countries:"en:${country.off}"');
  if (storeTag != null) q.write(' stores:"$storeTag"');
  final fields = [
    'code',
    'product_name_${country.lang}',
    'product_name',
    if (country.lang != 'en') 'product_name_en',
    if (country.lang != 'es') 'product_name_es',
    'brands',
    'quantity',
    'image_front_small_url',
    'image_front_url',
  ].join(',');
  return Uri.https('search.openfoodfacts.org', '/search', {
    'q': q.toString(),
    'langs': country.lang,
    'page_size': '24',
    'fields': fields,
  });
}

/// Convierte la respuesta JSON de OFF (`hits` de la búsqueda o `products`)
/// en productos. Prioriza el idioma [lang] (o el del hogar) y deduplica por
/// nombre y marca.
List<SupermarketProduct> parseProductSearch(
  Map<String, dynamic> json, {
  String? lang,
}) {
  final raw = json['hits'] ?? json['products'];
  if (raw is! List) return const [];
  final effectiveLang = lang ?? HomeCountry.current.value.lang;
  String? clean(Object? v) {
    final s = v?.toString().trim();
    return (s == null || s.isEmpty) ? null : s;
  }

  final seen = <String>{};
  final out = <SupermarketProduct>[];
  for (final p in raw) {
    if (p is! Map) continue;
    final name =
        clean(p['product_name_$effectiveLang']) ??
        clean(p['product_name']) ??
        clean(p['product_name_en']) ??
        clean(p['product_name_es']);
    if (name == null) continue;
    // OFF da las marcas en lista o separadas por comas: la primera.
    final brands = p['brands'];
    final brand = offBrandLabel(
      clean(
        brands is List
            ? (brands.isEmpty ? null : brands.first)
            : brands?.toString().split(',').first,
      ),
    );
    final key = '${name.toLowerCase()}|${brand?.toLowerCase()}';
    if (!seen.add(key)) continue;
    out.add(
      SupermarketProduct(
        code: clean(p['code']) ?? key,
        name: name,
        brand: brand,
        quantity: clean(p['quantity']),
        imageUrl:
            clean(p['image_front_small_url']) ?? clean(p['image_front_url']),
      ),
    );
  }
  return out;
}

/// La búsqueda de OFF da las marcas como etiqueta ("xx:chef-select"): se
/// enseña "Chef Select". Una marca escrita normal se deja tal cual.
String? offBrandLabel(String? brand) {
  if (brand == null || !brand.startsWith('xx:')) return brand;
  final words = brand.substring(3).split('-').where((w) => w.isNotEmpty);
  final label = words
      .map((w) => '${w[0].toUpperCase()}${w.substring(1)}')
      .join(' ');
  return label.isEmpty ? null : label;
}

// Palabras que no dicen qué producto es ("de", "pack"…).
const _filler = {
  'de',
  'del',
  'la',
  'las',
  'el',
  'los',
  'con',
  'y',
  'e',
  'en',
  'al',
  'a',
  'para',
  'sin',
  'pack',
  'paquete',
  'malla',
  'botella',
  'brick',
  'lata',
  'bote',
  'tarro',
  'bandeja',
  'granel',
  'unidad',
  'unidades',
  'kg',
  'gr',
  'ml',
  'cl',
  'oz',
  'lb',
  'lbs',
  'fl',
  'gal',
  'qt',
  'pt',
  // Inglés, francés, alemán, italiano y portugués
  'of',
  'the',
  'with',
  'and',
  'in',
  'for',
  'without',
  'du',
  'des',
  'les',
  'avec',
  'sans',
  'von',
  'mit',
  'und',
  'der',
  'die',
  'das',
  'di',
  'senza',
  'com',
  'sem',
};

// Si el producto las lleva y la búsqueda no, es otra cosa: "arroz blanco
// cocido" no es arroz, "vinagre de vino blanco" no es vino.
/// Lo que detrás de "con" convierte el ingrediente en otro plato.
const _dishWith = {
  'leche',
  'verduras',
  'tomate',
  'pollo',
  'carne',
  'queso',
  'jamon',
  'atun',
  'setas',
  'champinones',
  'gambas',
  'marisco',
  'chorizo',
  'fruta',
  'frutas',
  'fresas',
  'nata',
  'miel',
  'salsa',
  'chocolate',
  'cacao',
};

String _plainName(String s) {
  const from = 'áàäâéèëêíìïîóòöôúùüûñç';
  const to = 'aaaaeeeeiiiioooouuuunc';
  final b = StringBuffer();
  for (final ch in s.toLowerCase().split('')) {
    final i = from.indexOf(ch);
    b.write(i >= 0 ? to[i] : ch);
  }
  return b.toString();
}

/// Pieza o formato al principio del nombre que no es el producto.
const _leadingPiece = {'hoja', 'hojas', 'rama', 'ramas', 'manojo'};

const _transformed = {
  // "Limón exprimido" es zumo, no limones.
  'exprimido',
  'exprimida',
  // "Pimientos asados", "Cebolla troceada" (congelada), "Patatas corte
  // fino" (fritas): no es la pieza fresca.
  'asados',
  'asadas',
  'troceada',
  'troceadas',
  'corte',
  // Otra verdura que se llama parecido: "Cebolla Echalotte" es chalota.
  'echalote',
  'echalotte',
  'chalota',
  'chalotas',
  'escalonia',
  // Platos o cortes de bolsa: "Arroz 3 delicias", "Patatas gajo".
  'delicias',
  'gajo',
  'gajos',
  'cocido',
  'cocida',
  'cocidos',
  'cocidas',
  'preparado',
  'preparada',
  'precocinado',
  'precocinada',
  'tiras',
  'vinagre',
  'chocolate',
  'sabor',
  'tortitas',
  'tortita',
  'galletas',
  'galleta',
  'crackers',
  'snack',
  'chips',
  'empanado',
  'empanada',
  'empanadas',
  'rebozado',
  'rebozada',
  'salsa',
  'crema',
  'sopa',
  'caldo',
  'ensalada',
  'pizza',
  'relleno',
  'rellena',
  'frito',
  'frita',
  'fritos',
  'fritas',
  'asado',
  'asada',
  'ahumado',
  'ahumada',
  'zumo',
  'bebida',
  'yogur',
  'helado',
  'turron',
  'barrita',
  'barritas',
  'cereales',
  'harina',
  'pure',
  'nuggets',
  'hamburguesa',
  'croquetas',
  'lasana',
  'tortilla',
  'bizcocho',
  'mermelada',
  'aroma',
  'condimento',
  'sazonador',
  'concentrado',
  'polvo',
  'deshidratado',
  'liofilizado',
  'congelado',
  'congelada',
  'congelados',
  'congeladas',
  'ultracongelado',
  'ultracongelada',
  'ultracongelados',
  'ultracongeladas',
  'microondas',
  'kebab',
  'burger',
  'mix',
  // Transformados multilingües (EN/DE/FR/IT/PT)
  'cooked',
  'fried',
  'sauce',
  'soup',
  'broth',
  'cookies',
  'biscuit',
  'cake',
  'flour',
  'jam',
  'juice',
  'vinegar',
  'breaded',
  'smoked',
  'roasted',
  'gekochte',
  'gebraten',
  'sosse',
  'suppe',
  'mehl',
  'essig',
  'saft',
  'marmelade',
  'cuit',
  'frit',
  'soupe',
  'farine',
  'vinaigre',
  'confiture',
  'jus',
  'cotto',
  'fritto',
  'zuppa',
  'aceto',
  'succo',
  'cozido',
  'farinha',
};

List<String> _words(String s) {
  const from = 'áàäâéèëêíìïîóòöôúùüûñç';
  const to = 'aaaaeeeeiiiioooouuuunc';
  final b = StringBuffer();
  for (final ch in s.toLowerCase().split('')) {
    final i = from.indexOf(ch);
    b.write(i >= 0 ? to[i] : ch);
  }
  return b
      .toString()
      .split(RegExp(r'[^a-z0-9]+'))
      .where(
        (w) =>
            w.length > 1 &&
            !_filler.contains(w) &&
            // Números y tamaños ("30l", "33cl", "500g", "16oz") no cuentan como palabra.
            !RegExp(
              r'^\d+(?:l|ml|cl|g|gr|kg|oz|lb|lbs|gal|qt|pt)?$',
            ).hasMatch(w),
      )
      .toList();
}

// Singular y plural cuentan igual ("patata" = "patatas", "limon" = "limones").
bool _sameWord(String a, String b) =>
    a == b || '${a}s' == b || '${b}s' == a || '${a}es' == b || '${b}es' == a;

/// Cuánto se aleja [product] de lo buscado: 0 es exacto, cada palabra de más
/// suma 1. Null si no es lo buscado: le falta alguna palabra, empieza por
/// otra cosa ("harina de arroz") o está transformado ("arroz cocido").
int? productMatchScore(String query, SupermarketProduct product) {
  final q = _words(query);
  if (q.isEmpty) return null;
  final brand = _words(product.brand ?? '').toSet();
  var name = _words(product.name).where((w) => !brand.contains(w)).toList();
  // "Hoja de laurel", "Rama de canela": el producto es lo que va detrás.
  if (name.length > 1 &&
      _leadingPiece.contains(name.first) &&
      !q.any((w) => _sameWord(w, name.first))) {
    name = name.sublist(1);
  }
  if (name.isEmpty || !q.any((w) => _sameWord(w, name.first))) return null;
  for (final w in q) {
    if (!name.any((n) => _sameWord(w, n))) return null;
  }
  final extra = name.where((n) => !q.any((w) => _sameWord(w, n))).toList();
  if (extra.any(_transformed.contains)) return null;
  // La marca también delata un elaborado: "Patatas gourmet" de Snack Day son
  // patatas fritas de bolsa, no patatas.
  if (brand.any((b) => _transformed.contains(b) && !q.contains(b))) {
    return null;
  }
  // "Arroz con leche", "Atún con tomate": otro plato, no el ingrediente.
  final withWhat = RegExp(
    r'\bcon ([a-z]+)',
  ).allMatches(_plainName(product.name));
  for (final m in withWhat) {
    final w = m.group(1)!;
    if (_dishWith.contains(w) && !q.any((x) => _sameWord(x, w))) return null;
  }
  return extra.length;
}

/// Ordena: primero lo que es justo lo buscado, luego lo que al menos lo
/// nombra ("tortilla de patatas" para "patata"). Lo que no tiene nada que ver
/// (crackers, copos de avena…) se quita: OFF devuelve mucho ruido.
List<SupermarketProduct> rankProducts(
  String query,
  List<SupermarketProduct> products,
) {
  final q = _words(query);
  bool mentions(SupermarketProduct p) =>
      _words(p.name).any((n) => q.any((w) => _sameWord(w, n)));
  final scored = [
    for (var i = 0; i < products.length; i++)
      if (mentions(products[i]))
        (p: products[i], s: productMatchScore(query, products[i]), i: i),
  ];
  scored.sort((a, b) {
    final sa = a.s ?? 1 << 20, sb = b.s ?? 1 << 20;
    return sa != sb ? sa.compareTo(sb) : a.i.compareTo(b.i);
  });
  return [for (final e in scored) e.p];
}

/// Si [product] es lo que dice [query] (como mucho 3 palabras de más).
bool isProductFor(String query, SupermarketProduct product) {
  final s = productMatchScore(query, product);
  return s != null && s <= 3;
}

/// Código de barras de una foto de OFF
/// (`.../images/products/843/000/000/1234/front_es.3.200.jpg` → 8430000001234).
String? offBarcodeFromUrl(String url) {
  final m = RegExp(
    r'^https://images\.openfoodfacts\.(?:org|net)/images/products/((?:\d+/)+)',
  ).firstMatch(url);
  if (m == null) return null;
  final code = m.group(1)!.replaceAll('/', '');
  return code.isEmpty ? null : code;
}

/// Producto más probable para [query] de entre [products]: el mismo que
/// enseña el buscador manual ("Productos de Mercadona"). Usa el MISMO orden
/// (rankProducts) y exige que el primero sea claramente lo buscado
/// (isProductFor, score<=3). Null si nada encaja. Entre los que empatan en
/// puntuación gana el que trae precio y foto reales del catálogo, para que el
/// precio "≈" y la foto automática salgan siempre que el catálogo los tenga.
/// Función PURA, sin efectos.
SupermarketProduct? bestCatalogMatch(
  String query,
  List<SupermarketProduct> products,
) {
  final ranked = rankProducts(query, products);
  if (ranked.isEmpty || !isProductFor(query, ranked.first)) return null;
  final topScore = productMatchScore(query, ranked.first);
  // Entre los empatados a la mejor puntuación, se prefiere uno con precio Y
  // foto; si no, uno con precio; si no, el primero del orden.
  bool priced(SupermarketProduct p) => p.price != null;
  bool photoed(SupermarketProduct p) => (p.imageUrl ?? '').isNotEmpty;
  final tied = [
    for (final p in ranked)
      if (isProductFor(query, p) && productMatchScore(query, p) == topScore) p,
  ];
  // Entre varios con precio y foto, el más barato: la lata suelta antes que
  // el pack, para que "Cerveza" no salga a 9,90 €.
  final full = [
    for (final p in tied)
      if (priced(p) && photoed(p)) p,
  ]..sort((a, b) => a.price!.compareTo(b.price!));
  if (full.isNotEmpty) return full.first;
  for (final p in tied) {
    if (priced(p)) return p;
  }
  return ranked.first;
}

/// Foto para [query] solo si hay un producto que es claramente eso (con foto
/// y, como mucho, 3 palabras de más). Mejor sin foto que con una que no es.
String? confidentProductPhoto(String query, List<SupermarketProduct> products) {
  final best = bestCatalogMatch(query, products);
  if (best != null && (best.imageUrl ?? '').isNotEmpty) return best.imageUrl;
  // El más probable puede no traer foto (p. ej. OFF sin imagen): se busca el
  // primer producto que es eso y sí tiene foto, respetando el orden.
  for (final p in rankProducts(query, products)) {
    if (!isProductFor(query, p)) return null;
    if ((p.imageUrl ?? '').isNotEmpty) return p.imageUrl;
  }
  return null;
}

/// Convierte [n] + [unitToken] en cantidad/unidad del inventario ('g', 'kg',
/// 'ml', 'litros'). Soporta medidas métricas e imperiales (`fl oz` antes que `oz`).
({double quantity, String unit})? _convertSingleMeasure(
  double n,
  String unitToken,
) {
  if (n <= 0) return null;
  final u = unitToken.toLowerCase().replaceAll(RegExp(r'[\s.]+'), '');
  double round3(double v) => (v * 1000).round() / 1000;
  return switch (u) {
    'kg' => (quantity: round3(n), unit: 'kg'),
    'g' || 'gr' => (quantity: round3(n), unit: 'g'),
    'ml' => (quantity: round3(n), unit: 'ml'),
    'cl' => (quantity: round3(n * 10), unit: 'ml'),
    'l' || 'litro' || 'litros' => (quantity: round3(n), unit: 'litros'),
    'floz' => (quantity: (n * 29.5735).roundToDouble(), unit: 'ml'),
    'oz' => (quantity: (n * 28.3495).roundToDouble(), unit: 'g'),
    'lb' || 'lbs' => (quantity: (n * 453.592).roundToDouble(), unit: 'g'),
    'gal' => (quantity: (n * 3785.41).roundToDouble(), unit: 'ml'),
    'qt' => (quantity: (n * 946.353).roundToDouble(), unit: 'ml'),
    'pt' => (quantity: (n * 473.176).roundToDouble(), unit: 'ml'),
    _ => null,
  };
}

/// Formato de venta normalizado a cantidad + unidad del inventario
/// ('g', 'kg', 'ml', 'litros'). Acepta multipacks (`6 x 125 g` → `750 g`) y
/// unidades imperiales (`oz`, `fl oz`, `lb`, `gal`, `qt`, `pt`). Null si no trae
/// medida real ("pack de 6").
({double quantity, String unit})? parsePackageQuantity(String? raw) {
  if (raw == null) return null;
  final lower = raw.toLowerCase();
  const unitGroup = r'(fl\.?\s*oz|kg|gr?|ml|cl|litros?|lbs?|oz|gal|qt|pt|l)\b';
  final multi = RegExp(
    r'(\d+)\s*[x×]\s*(\d+(?:[.,]\d+)?)\s*' + unitGroup,
  ).firstMatch(lower);
  if (multi != null) {
    final count = int.tryParse(multi.group(1)!);
    final perItem = double.tryParse(multi.group(2)!.replaceAll(',', '.'));
    if (count == null || count <= 0 || perItem == null || perItem <= 0) {
      return null;
    }
    return _convertSingleMeasure(count * perItem, multi.group(3)!);
  }
  final m = RegExp(r'(\d+(?:[.,]\d+)?)\s*' + unitGroup).firstMatch(lower);
  if (m == null) return null;
  final n = double.tryParse(m.group(1)!.replaceAll(',', '.'));
  if (n == null || n <= 0) return null;
  return _convertSingleMeasure(n, m.group(2)!);
}

/// Súpers con catálogo propio en supermarket_products (scripts/*_sync.py).
const catalogStores = {
  'mercadona',
  'dia',
  'consum',
  'bonarea',
  'lidl',
  'ahorramas',
  'bm',
  'aldi',
  'gadis',
  'condis',
  'hiperdino',
  'elcorteingles',
  'eroski',
  'caprabo',
  'carrefour',
  'alcampo',
  'bonpreu',
  'rewe',
  'dm_de',
  'dm_ba',
  'morrisons',
  'coop_it',
  'carrefour_it',
  'konzum',
  'pingodoce',
  'auchan',
  'lidl_fr',
  'lidl_it',
  'lidl_de',
  'lidl_pt',
};

/// Catálogos oficiales de cada país, en el orden en que se buscan.
const catalogStoresByCountry = {
  'ES': [
    'mercadona',
    'dia',
    'consum',
    'bonarea',
    'lidl',
    'ahorramas',
    'bm',
    'aldi',
    'gadis',
    'condis',
    'hiperdino',
    'elcorteingles',
    'eroski',
    'caprabo',
    'carrefour',
    'alcampo',
    'bonpreu',
  ],
  'DE': ['rewe', 'dm_de', 'lidl_de'],
  'GB': ['morrisons'],
  'BA': ['dm_ba', 'konzum'],
  'HR': ['konzum'],
  'PT': ['pingodoce', 'auchan', 'lidl_pt'],
  'FR': ['lidl_fr'],
  'IT': ['coop_it', 'carrefour_it', 'lidl_it'],
};

/// Catálogo del súper [supermarketKey] en [countryCode] (o el país del hogar),
/// o null. Las cadenas de varios países llevan el país detrás ("lidl" en
/// Francia es "lidl_fr").
String? catalogKeyFor(String? supermarketKey, {String? countryCode}) {
  final country = (countryCode ?? HomeCountry.current.value.code).toUpperCase();
  final stores = catalogStoresByCountry[country] ?? const [];
  for (final k in [
    supermarketKey,
    '${supermarketKey}_${country.toLowerCase()}',
  ]) {
    if (supermarketKey != null && stores.contains(k)) return k;
  }
  return null;
}

/// Catálogos oficiales disponibles en [countryCode] (o el país del hogar)
/// para las claves de súper [storeKeys] ("lidl" en PT -> "lidl_pt").
List<String> catalogKeysForStores(
  Iterable<String> storeKeys, {
  String? countryCode,
}) {
  final country = (countryCode ?? HomeCountry.current.value.code).toUpperCase();
  final out = <String>[];
  for (final k in storeKeys) {
    final c = catalogKeyFor(k, countryCode: country);
    if (c != null && !out.contains(c)) out.add(c);
  }
  return out;
}

/// Catálogos de los súper donde compra el hogar ([homeKeys], el principal
/// primero), sin repetir. Los súper sin catálogo (Carrefour…) no cuentan.
List<String> homeCatalogs(String? supermarketKey, List<String> homeKeys) {
  final out = <String>[];
  for (final k in [supermarketKey, ...homeKeys]) {
    final c = catalogKeyFor(k);
    if (c != null && !out.contains(c)) out.add(c);
  }
  return out;
}

/// Catálogos donde buscar: primero el del súper pedido, luego los de los
/// demás súper del hogar y luego el resto del país. Solo los del país:
/// "auchan" es el catálogo de Portugal, no el de Francia.
List<String> catalogSearchOrder(
  String? supermarketKey, [
  List<String> homeKeys = const [],
]) {
  final stores =
      catalogStoresByCountry[HomeCountry.current.value.code] ?? const [];
  final home = homeCatalogs(supermarketKey, homeKeys);
  return [...home, ...stores.where((s) => !home.contains(s))];
}

/// Catálogo que pone la foto a lo genérico (fruta, verdura…) en cada país.
const catalogForCountry = {
  'ES': 'mercadona',
  'DE': 'rewe',
  'GB': 'morrisons',
  'BA': 'dm_ba',
  'HR': 'konzum',
  'PT': 'pingodoce',
  'FR': 'lidl_fr',
  'IT': 'coop_it',
};

/// Secciones de producto fresco y sin envase de marca: su foto sirve para
/// lo genérico ("cebolla", "plátano").
const freshCategories = [
  'Fruta y verdura',
  'Carne',
  'Marisco y pescado',
  'frutas',
  'verduras',
  'carnes',
  'pescados-y-mariscos',
  'Frescos',
  'Frutas',
  'Verduras y hortalizas',
  'Frutería',
  'Carnicería',
  'Pescadería',
  'Frutas y verduras',
  'Carne y aves',
  'Pescado y marisco',
  'Aves',
  'Aves y pollo',
  'Fruta',
  'Verdura',
  'Pescado',
  'Obst & Gemüse',
  'Fleisch, Wurst & Fisch',
  'Fruit & Veg',
  'Meat & Fish',
  'Fresh Foods',
  'Fruits et légumes',
  'Viandes',
  'Poissons et fruits de mer',
  'Frutta e verdura',
  'Carne e pesce',
  'Frutas e Legumes',
  'Carne e Peixe',
  'Peixaria e Marisco',
];

/// Palabras con las que se busca [query] en el catálogo: sin tildes, sin
/// relleno y sin plural ("tomates" → "tomat"), para que encaje con
/// `name_normalized` con un simple "contiene".
List<String> catalogSearchWords(String query) => [
  for (final w in _words(query))
    w.length > 4 && w.endsWith('es')
        ? w.substring(0, w.length - 2)
        : w.length > 3 && w.endsWith('s')
        ? w.substring(0, w.length - 1)
        : w,
];

const _catalogColumns =
    'product_id,name,brand,size,price,unit_price,unit,ean,image_url,member_price,price_starts_at,updated_at';

/// Producto de supermarket_products de [store] a partir de su fila.
SupermarketProduct catalogProductFromRow(
  String store,
  Map<String, dynamic> r,
) => SupermarketProduct(
  code: '$store:${r['product_id']}',
  name: r['name'] as String,
  brand: r['brand'] as String?,
  quantity: r['size'] as String?,
  imageUrl: r['image_url'] as String?,
  price: (r['price'] as num?)?.toDouble(),
  unitPrice: (r['unit_price'] as num?)?.toDouble(),
  unit: r['unit'] as String?,
  ean: r['ean'] as String?,
  memberPrice: (r['member_price'] as num?)?.toDouble(),
  priceStartsAt: DateTime.tryParse(r['price_starts_at'] as String? ?? ''),
  updatedAt: DateTime.tryParse(r['updated_at'] as String? ?? ''),
);

/// Días que vale el precio de un catálogo: se cargan cada semana, así que uno
/// que no se ha actualizado en 3 semanas ya no está a la venta o ha cambiado.
const catalogPriceMaxAgeDays = 21;

/// ¿El precio del catálogo tiene sentido para usarlo como "≈" de la lista?
/// Reciente, ni cero ni disparatado, y con precio por kilo/litro creíble.
bool plausibleCatalogPrice(SupermarketProduct p, {DateTime? now}) {
  final price = p.price;
  if (price == null || price <= 0 || price > 150) return false;
  final updated = p.updatedAt;
  if (updated != null &&
      (now ?? DateTime.now()).difference(updated).inDays >
          catalogPriceMaxAgeDays) {
    return false;
  }
  final unitPrice = p.unitPrice;
  if (unitPrice != null && (p.unit == 'kg' || p.unit == 'l')) {
    if (unitPrice < 0.05 || unitPrice > 400) return false;
  }
  return true;
}

/// Producto de algún catálogo con ese código de barras, o null (también si
/// falla la red).
Future<SupermarketProduct?> catalogProductByEan(String ean) async {
  try {
    final rows = await Supabase.instance.client
        .from('supermarket_products')
        .select('store,$_catalogColumns')
        .inFilter('ean', eanVariants(ean))
        .limit(1);
    if (rows.isEmpty) return null;
    return catalogProductFromRow(rows.first['store'] as String, rows.first);
  } catch (_) {
    return null;
  }
}

typedef CatalogSearch =
    Future<List<SupermarketProduct>> Function(
      String query,
      String store, {
      bool freshOnly,
    });

/// Busca [query] en el catálogo de [store]: cada palabra (sin plural) tiene
/// que estar en el nombre. Con [freshOnly], solo en [freshCategories].
Future<List<SupermarketProduct>> searchCatalog(
  String query,
  String store, {
  bool freshOnly = false,
}) async {
  final words = catalogSearchWords(query);
  if (words.isEmpty) return const [];
  Future<List<Map<String, dynamic>>> fetch({required bool prefix}) {
    var q = Supabase.instance.client
        .from('supermarket_products')
        .select(_catalogColumns)
        .eq('store', store);
    if (freshOnly) q = q.inFilter('category', freshCategories);
    for (final w in words) {
      q = q.ilike('name_normalized', '%$w%');
    }
    if (prefix) q = q.ilike('name_normalized', '${words.first}%');
    // Por product_id: las fichas oficiales (códigos con cifras) van antes que
    // las de Open Food Facts ("off:…", ver scripts/lidl_off_sync.py), así el
    // límite no deja fuera las que tienen precio.
    return q.order('product_id').limit(40);
  }

  // Sin orden, los 40 primeros de "leche" eran chocolates con leche y la
  // leche de verdad no salía nunca. Primero lo que EMPIEZA por lo buscado.
  final both = await Future.wait([fetch(prefix: true), fetch(prefix: false)]);
  final seen = <Object?>{};
  final rows = [
    for (final r in [...both[0], ...both[1]])
      if (seen.add(r['product_id'])) r,
  ];
  // Las de Open Food Facts (sin precio) detrás de las oficiales.
  rows.sort(
    (a, b) => (isOffCatalogId(a['product_id']) ? 1 : 0).compareTo(
      isOffCatalogId(b['product_id']) ? 1 : 0,
    ),
  );
  return [for (final r in rows) catalogProductFromRow(store, r)];
}

/// Fila de catálogo que viene de Open Food Facts (scripts/lidl_off_sync.py).
bool isOffCatalogId(Object? productId) =>
    productId is String && productId.startsWith('off:');

/// Busca productos de súper: primero en los catálogos oficiales y luego en
/// Open Food Facts (gratis, sin clave).
///
/// Se llama directamente desde el móvil para que el límite de OFF (10
/// búsquedas/minuto por IP) cuente por persona y no para toda la app. Por eso
/// solo se busca cuando la persona lo pide (no al teclear) y además se frena
/// aquí por si acaso. Nunca lanza.
class ProductSearchService {
  ProductSearchService({
    http.Client? client,
    DateTime Function()? now,
    CatalogSearch? catalog,
  }) : _client = client ?? http.Client(),
       _now = now ?? DateTime.now,
       _catalog = catalog ?? searchCatalog;

  final http.Client _client;
  final CatalogSearch _catalog;
  final DateTime Function() _now;

  static const _userAgent = 'PrezHome/1.0 (app de hogar; openfoodfacts)';
  static const _maxPerMinute = 8;

  /// Las fotos que se buscan solas en segundo plano solo pueden gastar esta
  /// parte del límite: el resto queda libre para lo que busca la persona.
  static const _maxBackgroundPerMinute = 4;

  static final Map<String, ProductSearchResult> _cache = {};
  static final List<DateTime> _recent = [];

  bool _allowRequest({required bool background}) {
    final now = _now();
    _recent.removeWhere((t) => now.difference(t).inSeconds >= 60);
    final limit = background ? _maxBackgroundPerMinute : _maxPerMinute;
    if (_recent.length >= limit) return false;
    _recent.add(now);
    return true;
  }

  Future<List<SupermarketProduct>?> _fetch(
    Uri uri, {
    required bool background,
  }) async {
    if (!_allowRequest(background: background)) return null;
    final res = await _client
        .get(uri, headers: const {'User-Agent': _userAgent})
        .timeout(const Duration(seconds: 12));
    if (res.statusCode != 200) throw Exception('OFF ${res.statusCode}');
    final body = jsonDecode(utf8.decode(res.bodyBytes));
    return body is Map<String, dynamic> ? parseProductSearch(body) : const [];
  }

  /// Busca [query]: primero en los catálogos oficiales (el de
  /// [supermarketKey] delante) y, si no lo tienen, en Open Food Facts (ese
  /// súper y luego todos los del país), que va siempre detrás. [background] marca las búsquedas
  /// que nadie ha pedido (fotos de la lista), que no pueden agotar el límite.
  Future<ProductSearchResult> search(
    String query, {
    String? supermarketKey,
    bool background = false,
  }) async {
    final q = query.trim();
    if (q.length < 2) return const ProductSearchResult([]);
    final country = HomeCountry.current.value;
    final store = offStoreTag(supermarketKey);
    final key =
        '${country.code}|${q.toLowerCase()}|$store|'
        '${HomeSupermarkets.lastKeys.join(',')}';
    final cached = _cache[key];
    if (cached != null) return cached;
    // Primero los catálogos oficiales (foto y precio de la tienda), que
    // salen mucho mejor que OFF: si alguno tiene justo lo buscado, OFF ni se
    // consulta. Van antes los que son eso, cada uno en el orden de súper.
    final stores = catalogSearchOrder(
      supermarketKey,
      HomeSupermarkets.lastKeys,
    );
    final lists = await Future.wait([
      for (final s in stores) _catalogSafe(q, s),
    ]);
    final all = [for (final l in lists) ...l];
    final official = [
      ...all.where((p) => isProductFor(q, p)),
      ...all.where((p) => !isProductFor(q, p)),
    ];
    if (official.isNotEmpty && isProductFor(q, official.first)) {
      return _cache[key] = ProductSearchResult(
        official,
        filteredByStore: official.any(
          (p) => p.store == catalogKeyFor(supermarketKey),
        ),
      );
    }
    try {
      var inStore = <SupermarketProduct>[];
      if (store != null) {
        final r = await _fetch(
          buildProductSearchUri(q, storeTag: store),
          background: background,
        );
        if (r == null) return const ProductSearchResult([], throttled: true);
        inStore = rankProducts(q, r);
        // Solo se queda en el súper si allí está justo lo buscado.
        if (inStore.any((p) => isProductFor(q, p))) {
          return _cache[key] = ProductSearchResult([
            ...official,
            ...inStore,
          ], filteredByStore: true);
        }
      }
      final offAll = await _fetch(
        buildProductSearchUri(q),
        background: background,
      );
      if (offAll == null) {
        // Sin más búsquedas libres: lo que haya del súper.
        return inStore.isEmpty && official.isEmpty
            ? const ProductSearchResult([], throttled: true)
            : ProductSearchResult([
                ...official,
                ...inStore,
              ], filteredByStore: inStore.isNotEmpty);
      }
      final seen = {for (final p in inStore) p.code};
      // Open Food Facts siempre al final, detrás de los catálogos.
      return _cache[key] = ProductSearchResult(
        [
          ...official,
          ...rankProducts(q, [
            ...inStore,
            ...offAll.where((p) => seen.add(p.code)),
          ]),
        ],
        // Si hay algo del súper del hogar no se dice "son de otros súper".
        filteredByStore: official.any(
          (p) => p.store == catalogKeyFor(supermarketKey),
        ),
      );
    } on http.ClientException {
      // El móvil no llega a ningún servidor (sin datos, modo avión…).
      return official.isNotEmpty
          ? ProductSearchResult(official)
          : const ProductSearchResult([], failed: true, offline: true);
    } catch (_) {
      return official.isNotEmpty
          ? ProductSearchResult(official)
          : const ProductSearchResult([], failed: true);
    }
  }

  /// Solo los catálogos oficiales (sin Open Food Facts), en el orden de
  /// [catalogSearchOrder]: el súper pedido, los del hogar y el resto del país.
  Future<List<SupermarketProduct>> catalogsOnly(
    String query, {
    String? supermarketKey,
  }) async {
    final q = query.trim();
    if (q.length < 2) return const [];
    final stores = catalogSearchOrder(
      supermarketKey,
      HomeSupermarkets.lastKeys,
    );
    final lists = await Future.wait([
      for (final s in stores) _catalogSafe(q, s),
    ]);
    return [for (final l in lists) ...l];
  }

  /// Catálogo de un solo súper (sin OFF). Vacío si no tiene o falla.
  Future<List<SupermarketProduct>> catalogOf(String query, String store) =>
      _catalogSafe(query.trim(), store);

  /// El catálogo nunca tumba la búsqueda: si falla, se sigue con OFF.
  Future<List<SupermarketProduct>> _catalogSafe(
    String q,
    String store, {
    bool freshOnly = false,
  }) async {
    try {
      return rankProducts(q, await _catalog(q, store, freshOnly: freshOnly));
    } catch (_) {
      return const [];
    }
  }

  /// Foto oficial del súper para algo genérico ("cebolla"): la de la sección
  /// de frescos del catálogo de [store], si hay una que es claramente eso.
  Future<String?> freshPhoto(String name, String store) async =>
      confidentProductPhoto(
        name,
        await _catalogSafe(name, store, freshOnly: true),
      );

  static final Map<String, SupermarketProduct?> _byCode = {};

  /// Producto de OFF por código de barras (para comprobar fotos guardadas).
  /// Null si no existe o no se pudo leer; no gasta búsquedas.
  Future<SupermarketProduct?> productByCode(String code) async {
    final country = HomeCountry.current.value;
    final cacheKey = '${country.code}|$code';
    if (_byCode.containsKey(cacheKey)) return _byCode[cacheKey];
    try {
      final res = await _client
          .get(
            Uri.https('world.openfoodfacts.org', '/api/v2/product/$code.json', {
              'fields':
                  'code,product_name_${country.lang},product_name,product_name_en,product_name_es,brands',
            }),
            headers: const {'User-Agent': _userAgent},
          )
          .timeout(const Duration(seconds: 12));
      if (res.statusCode == 404) return _byCode[cacheKey] = null;
      if (res.statusCode != 200) return null;
      final body = jsonDecode(utf8.decode(res.bodyBytes));
      final p = body is Map ? body['product'] : null;
      final parsed = p is Map
          ? parseProductSearch({
              'products': [p],
            }, lang: country.lang)
          : const <SupermarketProduct>[];
      return _byCode[cacheKey] = parsed.isEmpty ? null : parsed.first;
    } catch (_) {
      return null;
    }
  }

  /// Solo para tests: olvida caché y límite.
  static void resetForTest() {
    _byCode.clear();
    _cache.clear();
    _recent.clear();
  }
}

/// El mismo código escrito de las formas que usan escáneres y catálogos: un
/// UPC-A de 12 cifras es el EAN-13 con un 0 delante, y algunos catálogos
/// guardan los ceros a la izquierda y otros no.
List<String> eanVariants(String raw) {
  final code = raw.trim();
  final bare = code.replaceFirst(RegExp(r'^0+'), '');
  return {
    code,
    if (bare.isNotEmpty) bare,
    if (bare.isNotEmpty && bare.length < 13) bare.padLeft(13, '0'),
    if (bare.isNotEmpty && bare.length < 14) bare.padLeft(14, '0'),
  }.toList();
}
