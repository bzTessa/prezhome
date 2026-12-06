/// Catálogo de supermercados que el hogar puede seleccionar. La selección es
/// OPCIONAL y puede incluir VARIOS (el hogar compra en distintos sitios). Se
/// guarda en homes.supermarkets como una lista de CLAVES canónicas en
/// minúsculas; esta clase mapea cada clave a su etiqueta visible.
class Supermarket {
  final String key; // clave canónica almacenada (p. ej. 'mercadona')
  final String label; // etiqueta visible (p. ej. 'Mercadona')
  final int brandColor; // color de marca (ARGB) para su insignia
  // Logo en assets/supermarkets/ (icono de su app). Sin logo se pintan las
  // iniciales sobre [brandColor].
  final String? logo;

  const Supermarket(
    this.key,
    this.label, [
    this.brandColor = 0xFF8D6E63,
    this.logo,
  ]);

  static const _logos = 'assets/supermarkets/';

  /// Supermercados españoles, de más a menos usados (cuota de mercado). Es el
  /// orden en que se muestran.
  static const List<Supermarket> all = [
    Supermarket('mercadona', 'Mercadona', 0xFF00843D, '${_logos}mercadona.png'),
    _carrefour,
    _lidl,
    Supermarket('dia', 'Dia', 0xFFE30613, '${_logos}dia.png'),
    Supermarket('eroski', 'Eroski', 0xFFD5001C, '${_logos}eroski.png'),
    Supermarket('consum', 'Consum', 0xFFF39200, '${_logos}consum.png'),
    Supermarket('alcampo', 'Alcampo', 0xFFE2001A, '${_logos}alcampo.png'),
    _aldi,
    Supermarket('ahorramas', 'Ahorramás', 0xFF00A04A, '${_logos}ahorramas.png'),
    Supermarket('bonarea', 'bonÀrea', 0xFF1E1E1E, '${_logos}bonarea.png'),
    Supermarket(
      'elcorteingles',
      'El Corte Inglés / Hipercor',
      0xFF00843D,
      '${_logos}elcorteingles.png',
    ),
    Supermarket('gadis', 'Gadis', 0xFFFFD100, '${_logos}gadis.png'),
    Supermarket('bm', 'BM', 0xFFFFE000, '${_logos}bm.png'),
    Supermarket('condis', 'Condis', 0xFF1D5C7A, '${_logos}condis.png'),
    Supermarket('caprabo', 'Caprabo', 0xFF29ABE2, '${_logos}caprabo.png'),
    Supermarket('hiperdino', 'HiperDino', 0xFF009640, '${_logos}hiperdino.png'),
    Supermarket(
      'bonpreu',
      'Bonpreu / Esclat',
      0xFFEA5B0C,
      '${_logos}bonpreu.png',
    ),
  ];

  static const _carrefour = Supermarket(
    'carrefour',
    'Carrefour',
    0xFF1E5BC6,
    '${_logos}carrefour.png',
  );
  static const _lidl = Supermarket(
    'lidl',
    'Lidl',
    0xFF0050AA,
    '${_logos}lidl.png',
  );
  static const _aldi = Supermarket(
    'aldi',
    'Aldi',
    0xFF00205B,
    '${_logos}aldi.png',
  );

  // Súper de otros países, de más a menos usados. Sin logo: iniciales.
  static const Map<String, List<Supermarket>> _abroad = {
    'DE': [
      Supermarket('edeka', 'Edeka', 0xFFFFD400, '${_logos}edeka.png'),
      Supermarket('rewe', 'REWE', 0xFFCC071E, '${_logos}rewe.png'),
      _lidl,
      _aldi,
      Supermarket('kaufland', 'Kaufland', 0xFFE10915, '${_logos}kaufland.png'),
      Supermarket('netto', 'Netto', 0xFFFFD500, '${_logos}netto.png'),
      Supermarket('penny', 'Penny', 0xFFCD1414, '${_logos}penny.png'),
      Supermarket('globus', 'Globus', 0xFF00653A, '${_logos}globus.png'),
      Supermarket('dm', 'dm', 0xFF004F9F),
    ],
    'FR': [
      Supermarket('leclerc', 'E.Leclerc', 0xFF0066B3),
      _carrefour,
      Supermarket(
        'intermarche',
        'Intermarché',
        0xFFE2001A,
        '${_logos}intermarche.png',
      ),
      Supermarket('superu', 'Super U', 0xFFE3001B),
      Supermarket('auchan', 'Auchan', 0xFFE2001A, '${_logos}auchan.png'),
      _lidl,
      Supermarket('casino', 'Casino', 0xFF00A650),
      _aldi,
      Supermarket('monoprix', 'Monoprix', 0xFFE2001A, '${_logos}monoprix.png'),
      Supermarket('franprix', 'Franprix', 0xFFE5007D, '${_logos}franprix.png'),
    ],
    'IT': [
      Supermarket('conad', 'Conad', 0xFFE30613),
      Supermarket('coop', 'Coop', 0xFFE30613),
      Supermarket('esselunga', 'Esselunga', 0xFF00539F),
      _lidl,
      Supermarket('eurospin', 'Eurospin', 0xFF00539F),
      _carrefour,
      Supermarket('despar', 'Despar', 0xFF00843D),
      Supermarket('pam', 'Pam', 0xFFE30613),
      Supermarket('md', 'MD', 0xFFFFD500),
      _aldi,
    ],
    'PT': [
      Supermarket(
        'continente',
        'Continente',
        0xFFE30613,
        '${_logos}continente.png',
      ),
      Supermarket('pingodoce', 'Pingo Doce', 0xFF00843D),
      _lidl,
      Supermarket(
        'intermarche',
        'Intermarché',
        0xFFE2001A,
        '${_logos}intermarche.png',
      ),
      Supermarket('auchan', 'Auchan', 0xFFE2001A, '${_logos}auchan.png'),
      Supermarket('minipreco', 'Minipreço', 0xFFE30613),
      _aldi,
      Supermarket(
        'mercadona',
        'Mercadona',
        0xFF00843D,
        '${_logos}mercadona.png',
      ),
    ],
    'AT': [
      Supermarket('billa', 'Billa', 0xFFFFE500),
      Supermarket('spar', 'Spar', 0xFF00843D),
      Supermarket('hofer', 'Hofer', 0xFF00205B),
      _lidl,
      Supermarket('penny', 'Penny', 0xFFCD1414, '${_logos}penny.png'),
      Supermarket('mpreis', 'MPreis', 0xFFE30613),
    ],
    'BA': [
      Supermarket('bingo', 'Bingo', 0xFFE30613),
      Supermarket('konzum', 'Konzum', 0xFFE30613),
      Supermarket('amko', 'Amko', 0xFF00539F),
      Supermarket('robot', 'Robot', 0xFFE30613),
      Supermarket('mercator', 'Mercator', 0xFFE30613),
      Supermarket('hose', 'Hoše', 0xFF00843D),
      Supermarket('dm', 'dm', 0xFF004F9F),
    ],
    'HR': [
      Supermarket('konzum', 'Konzum', 0xFFE30613),
      _lidl,
      Supermarket('kaufland', 'Kaufland', 0xFFE10915, '${_logos}kaufland.png'),
      Supermarket('spar', 'Spar', 0xFF00843D),
      Supermarket('plodine', 'Plodine', 0xFF00843D),
      Supermarket('tommy', 'Tommy', 0xFFE30613),
      Supermarket('studenac', 'Studenac', 0xFF00539F),
    ],
    'RS': [
      Supermarket('maxi', 'Maxi', 0xFFE30613),
      Supermarket('idea', 'Idea', 0xFFE30613),
      _lidl,
      Supermarket('univerexport', 'Univerexport', 0xFF00539F),
      Supermarket('aman', 'Aman', 0xFF00843D),
      Supermarket('roda', 'Roda', 0xFFE30613),
    ],
    'GB': [
      Supermarket('tesco', 'Tesco', 0xFF00539F, '${_logos}tesco.png'),
      Supermarket('sainsburys', "Sainsbury's", 0xFFF06C00),
      Supermarket('asda', 'Asda', 0xFF78BE20, '${_logos}asda.png'),
      _aldi,
      Supermarket(
        'morrisons',
        'Morrisons',
        0xFF00563F,
        '${_logos}morrisons.png',
      ),
      _lidl,
      Supermarket('coop', 'Co-op', 0xFF00B1E7, '${_logos}coop.png'),
      Supermarket('waitrose', 'Waitrose', 0xFF5C8727),
      Supermarket('iceland', 'Iceland', 0xFFD2232A, '${_logos}iceland.png'),
      Supermarket('mands', 'M&S', 0xFF1E1E1E),
    ],
    'US': [
      Supermarket('walmart', 'Walmart', 0xFF0071CE),
      Supermarket('kroger', 'Kroger', 0xFF134B97),
      Supermarket('costco', 'Costco', 0xFFE31837),
      Supermarket('target', 'Target', 0xFFCC0000, '${_logos}target.png'),
      Supermarket('publix', 'Publix', 0xFF3F8F29),
      Supermarket('safeway', 'Safeway', 0xFFE31837),
      _aldi,
      Supermarket('wholefoods', 'Whole Foods', 0xFF00674B),
      Supermarket('traderjoes', "Trader Joe's", 0xFFD21F26),
      Supermarket('heb', 'H-E-B', 0xFFE31837),
    ],
    'MX': [
      Supermarket('walmart', 'Walmart', 0xFF0071CE),
      Supermarket('bodegaaurrera', 'Bodega Aurrera', 0xFF00843D),
      Supermarket('soriana', 'Soriana', 0xFFE30613, '${_logos}soriana.png'),
      Supermarket('chedraui', 'Chedraui', 0xFFFF6600, '${_logos}chedraui.png'),
      Supermarket('lacomer', 'La Comer', 0xFFE30613),
      Supermarket('heb', 'HEB', 0xFFE31837),
      Supermarket('costco', 'Costco', 0xFFE31837),
      Supermarket('oxxo', 'OXXO', 0xFFE30613),
    ],
  };

  /// Súper del país del hogar (España si no hay lista para ese país).
  static List<Supermarket> forCountry(String code) => _abroad[code] ?? all;

  /// ¿Encaja con lo escrito en el buscador? Compara con la etiqueta y con la
  /// clave (sin tildes ni espacios: "bonarea", "corte ingles").
  bool matches(String query) {
    final q = query.trim().toLowerCase();
    return label.toLowerCase().contains(q) ||
        key.contains(q.replaceAll(' ', ''));
  }

  /// Todos los súper conocidos, de España y de fuera.
  static Iterable<Supermarket> get known => [
    ...all,
    ..._abroad.values.expand((l) => l),
  ];

  /// Súper que nombra lo que pone un ticket ("MERCADONA, S.A." es
  /// Mercadona), o null si no es ninguno conocido.
  static Supermarket? fromMerchant(String merchant) {
    final words = _plain(
      merchant,
    ).split(RegExp(r'[^a-z0-9]+')).where((w) => w.isNotEmpty).toList();
    // Palabras enteras o seguidas ("bon area" es bonarea, "el corte ingles"
    // elcorteingles), nunca un trozo: "Frutas Valdivia" no es Aldi.
    final runs = <String>{};
    for (var i = 0; i < words.length; i++) {
      var run = '';
      for (var j = i; j < words.length && j < i + 4; j++) {
        run += words[j];
        runs.add(run);
      }
    }
    for (final s in known) {
      if (runs.contains(s.key.split('_').first)) return s;
    }
    if (runs.contains('hipercor') || runs.contains('supercor')) {
      return byKey('elcorteingles');
    }
    return null;
  }

  static String _plain(String s) {
    const from = 'áàäâéèëêíìïîóòöôúùüûñç';
    const to = 'aaaaeeeeiiiioooouuuunc';
    final b = StringBuffer();
    for (final ch in s.toLowerCase().split('')) {
      final i = from.indexOf(ch);
      b.write(i < 0 ? ch : to[i]);
    }
    return b.toString();
  }

  /// Súper de una lista de la compra por su nombre ("Lidl", "Compra del
  /// Mercadona", "Frutería Mari"), o null si el nombre no nombra ninguno.
  /// Primero las tiendas propias del hogar ([homeKeys]).
  static String? keyForListName(String name, Iterable<String> homeKeys) {
    for (final k in homeKeys) {
      if (isOwnKey(k) &&
          ownSlug(name).contains(ownSlug(ownName(k))) &&
          ownSlug(ownName(k)).isNotEmpty) {
        return k;
      }
    }
    return fromMerchant(name)?.key;
  }

  // ── Tiendas propias (verdulería, carnicería, mercado…) ──────────────────
  // Se guardan en homes.supermarkets como `tienda:<Nombre>` y su ficha
  // (dirección, mapa) en la tabla local_stores.

  static const ownPrefix = 'tienda:';

  /// ¿Es una tienda propia del hogar (no una cadena)?
  static bool isOwnKey(String key) => key.startsWith(ownPrefix);

  /// Clave de la tienda propia llamada [name].
  static String ownKey(String name) => '$ownPrefix${name.trim()}';

  /// Nombre de la tienda propia de [key] (sin el prefijo).
  static String ownName(String key) => key.substring(ownPrefix.length);

  static const _legalWords = {
    'sl', 'sa', 'slu', 'sll', 'cb', 'scp', 'sccl', 'slne', //
  };

  /// Clave estable del nombre: "CARNICERÍA PACO, S.L." → "carniceria-paco".
  /// Igual que own_store_slug() en SQL (migración 0103).
  static String ownSlug(String name) => _plain(name.replaceAll('.', ''))
      .split(RegExp(r'[^a-z0-9]+'))
      .where((w) => w.isNotEmpty && !_legalWords.contains(w))
      .join('-');

  /// Nombre presentable de lo que pone un ticket: sin "S.L." ni NIF y, si
  /// viene todo en mayúsculas, con mayúscula inicial ("CARNICERIA PACO S.L."
  /// → "Carniceria Paco"). Vacío si no queda nada útil.
  static String cleanMerchantName(String merchant) {
    final words = merchant
        .replaceAll(RegExp(r'[,;]'), ' ')
        .split(RegExp(r'\s+'))
        .where((w) {
          final plain = _plain(w.replaceAll('.', ''));
          if (plain.isEmpty || _legalWords.contains(plain)) return false;
          // NIF/CIF y números sueltos fuera.
          return !RegExp(r'^[a-z]?\d{5,}[a-z]?$').hasMatch(plain);
        })
        .toList();
    final text = words.join(' ').trim();
    if (text.length < 2) return '';
    final shouting = text == text.toUpperCase() && text != text.toLowerCase();
    if (!shouting) return text;
    const small = {'de', 'del', 'la', 'las', 'el', 'los', 'y', 'e'};
    var first = true;
    return text
        .split(' ')
        .map((w) {
          final lower = w.toLowerCase();
          final out = !first && small.contains(lower)
              ? lower
              : lower[0].toUpperCase() + lower.substring(1);
          first = false;
          return out;
        })
        .join(' ');
  }

  /// Tienda propia entre [homeKeys] que corresponde a [storeOrName] (una
  /// clave `tienda:<slug>` de los tickets o un nombre), o null.
  static String? matchOwnKey(String storeOrName, Iterable<String> homeKeys) {
    final raw = isOwnKey(storeOrName) ? ownName(storeOrName) : storeOrName;
    final slug = ownSlug(raw);
    if (slug.isEmpty) return null;
    for (final k in homeKeys) {
      if (isOwnKey(k) && ownSlug(ownName(k)) == slug) return k;
    }
    return null;
  }

  /// Súper de la clave [key] ("lidl_fr" es Lidl), o null si no se conoce.
  /// Una tienda propia devuelve su nombre con insignia de iniciales.
  static Supermarket? byKey(String key) {
    if (isOwnKey(key)) return Supermarket(key, labelFor(key), 0xFF7C8B5E);
    for (final s in [...all, ..._abroad.values.expand((l) => l)]) {
      if (s.key == key) return s;
    }
    final chain = RegExp(r'^(.+)_[a-z]{2}$').firstMatch(key)?.group(1);
    return chain == null ? null : byKey(chain);
  }

  /// Devuelve la etiqueta visible de una clave, o la propia clave capitalizada
  /// si no está en el catálogo (tolerante a datos antiguos o manuales).
  static String labelFor(String key) {
    if (isOwnKey(key)) {
      final name = ownName(key);
      // Clave de ticket ('tienda:carniceria-paco'): la ponemos bonita.
      if (!name.contains('-') || name.contains(' ')) return name;
      final words = name.split('-').where((w) => w.isNotEmpty);
      return words.map((w) => w[0].toUpperCase() + w.substring(1)).join(' ');
    }
    for (final s in [...all, ..._abroad.values.expand((l) => l)]) {
      if (s.key == key) return s.label;
    }
    // Catálogo de una cadena en otro país: "lidl_fr" es Lidl.
    final chain = RegExp(r'^(.+)_[a-z]{2}$').firstMatch(key)?.group(1);
    if (chain != null) return labelFor(chain);
    if (key.isEmpty) return key;
    return key[0].toUpperCase() + key.substring(1);
  }

  /// Convierte una lista de claves guardadas en sus etiquetas visibles,
  /// descartando claves vacías.
  static List<String> labelsFor(List<String> keys) =>
      keys.where((k) => k.trim().isNotEmpty).map(labelFor).toList();
}
