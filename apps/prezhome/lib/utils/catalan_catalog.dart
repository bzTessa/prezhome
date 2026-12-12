/// Catálogos que vienen en catalán (Bonpreu/Esclat: "NOMEN Arròs rodó",
/// "BONPREU Cigrons"). La lista está en castellano, así que para buscar en
/// ellos se traduce la consulta y, para comparar, el nombre del producto.
const Set<String> catalanCatalogs = {'bonpreu'};

/// Palabras de comida castellano → catalán, sin acentos (como name_normalized).
const Map<String, String> _esToCa = {
  'arroz': 'arros',
  'cebolla': 'ceba',
  'cebollas': 'cebes',
  'garbanzo': 'cigro',
  'garbanzos': 'cigrons',
  'espinacas': 'espinacs',
  'laurel': 'llorer',
  'oregano': 'orenga',
  'leche': 'llet',
  'patatas': 'patates',
  'zanahoria': 'pastanaga',
  'zanahorias': 'pastanagues',
  'ajo': 'all',
  'ajos': 'alls',
  'tomate': 'tomaquet',
  'tomates': 'tomaquets',
  'huevo': 'ou',
  'huevos': 'ous',
  'pollo': 'pollastre',
  'cerdo': 'porc',
  'ternera': 'vedella',
  'carne': 'carn',
  'pescado': 'peix',
  'merluza': 'lluc',
  'salmon': 'salmo',
  'atun': 'tonyina',
  'bacalao': 'bacalla',
  'gambas': 'gambes',
  'mejillones': 'musclos',
  'lentejas': 'llenties',
  'alubias': 'mongetes',
  'judias': 'mongetes',
  'aceite': 'oli',
  'azucar': 'sucre',
  'harina': 'farina',
  'pan': 'pa',
  'macarrones': 'macarrons',
  'fideos': 'fideus',
  'queso': 'formatge',
  'mantequilla': 'mantega',
  'yogur': 'iogurt',
  'yogures': 'iogurts',
  'manzana': 'poma',
  'manzanas': 'pomes',
  'platano': 'platan',
  'platanos': 'platans',
  'naranja': 'taronja',
  'naranjas': 'taronges',
  'limon': 'llimona',
  'limones': 'llimones',
  'fresas': 'maduixes',
  'uva': 'raim',
  'pimiento': 'pebrot',
  'pimientos': 'pebrots',
  'calabacin': 'carbasso',
  'calabaza': 'carbassa',
  'berenjena': 'alberginia',
  'lechuga': 'enciam',
  'pepino': 'cogombre',
  'puerro': 'porro',
  'puerros': 'porros',
  'champinones': 'xampinyons',
  'setas': 'bolets',
  'brocoli': 'broquil',
  'guisantes': 'pesols',
  'perejil': 'julivert',
  'pimienta': 'pebre',
  'comino': 'comi',
  'canela': 'canyella',
  'caldo': 'brou',
  'pechuga': 'pit',
  'muslos': 'cuixes',
  'jamon': 'pernil',
  'chorizo': 'xorico',
  'salchichas': 'salsitxes',
  'agua': 'aigua',
  'vino': 'vi',
  'miel': 'mel',
  'galletas': 'galetes',
  'chocolate': 'xocolata',
  'nueces': 'nous',
  'almendras': 'ametlles',
  'aguacate': 'alvocat',
  'cilantro': 'coriandre',
  'albahaca': 'alfabrega',
  'tomillo': 'farigola',
  'romero': 'romani',
  'levadura': 'llevat',
  'redondo': 'rodo',
  'largo': 'llarg',
  'cocido': 'cuit',
  'cocidos': 'cuits',
  'cocidas': 'cuites',
  'fresco': 'fresc',
  'frescas': 'fresques',
  'entera': 'sencera',
  'dulce': 'dolc',
  'dulces': 'dolces',
  'rallado': 'ratllat',
  'rallada': 'ratllada',
  'congelado': 'congelat',
  'congelados': 'congelats',
  'frito': 'fregit',
  'frita': 'fregida',
  'bote': 'pot',
  'lata': 'llauna',
  'con': 'amb',
};

final Map<String, String> _caToEs = {
  for (final e in _esToCa.entries) e.value: e.key,
  // Plurales catalanes que no salen del mapa anterior.
  'cigrons': 'garbanzos',
  'espinacs': 'espinacas',
  'mongeta': 'judia',
  'dolca': 'dulce',
  'tendra': 'verde',
};

String _plain(String s) {
  const from = 'àáèéíïòóúüç·';
  const to = 'aaeeiioouuc ';
  final b = StringBuffer();
  for (final ch in s.toLowerCase().split('')) {
    final i = from.indexOf(ch);
    b.write(i >= 0 ? to[i] : ch);
  }
  return b.toString();
}

/// Consulta en catalán para buscar en [catalanCatalogs], o null si ninguna
/// palabra cambia ("arroz redondo" → "arros rodo").
String? catalanQuery(String query) {
  var changed = false;
  final out = [
    for (final w in _plain(query).split(RegExp(r'\s+')))
      if (w.isNotEmpty)
        _esToCa[w] != null ? (changed = true, _esToCa[w]!).$2 : w,
  ];
  return changed ? out.join(' ') : null;
}

/// Nombre del producto con las palabras de comida en castellano, para
/// compararlo con la lista ("NOMEN Arròs rodó" → "NOMEN arroz redondo").
/// Lo que no se conoce se deja igual.
String spanishFromCatalan(String name) {
  final parts = name.split(RegExp(r"[\s']+"));
  return [
    for (final p in parts)
      if (p.isNotEmpty) _caToEs[_plain(p)] ?? p,
  ].join(' ');
}
