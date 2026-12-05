import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;

import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/supermarket.dart';
import 'home_country.dart';
import 'local_stores.dart';
import 'product_search_service.dart';

/// Alcance del comparador de súpers: los de la zona actual ("Cerca de ti"),
/// los guardados del hogar ("Tus súpers") o todos los del país ("Todos").
enum CompareScope { nearby, mine, all }

/// Origen de los supermercados detectados para la zona.
enum NearbySource { overpass, regionFallback }

/// Tipos de fallo al resolver ubicación o lugar.
enum NearbyLocationErrorKind {
  servicesDisabled,
  permissionDenied,
  permissionDeniedForever,
  unavailable,
  placeNotFound,
  network,
}

class NearbyLocationException implements Exception {
  const NearbyLocationException(this.kind);
  final NearbyLocationErrorKind kind;

  @override
  String toString() => 'NearbyLocationException($kind)';
}

/// Cadena de supermercado detectada en una zona, con su distancia mínima.
class NearbyStore {
  const NearbyStore({
    required this.key,
    this.distanceMeters,
    this.branchCount = 0,
  });

  final String key;
  final int? distanceMeters;
  final int branchCount;

  Map<String, dynamic> toJson() => {
    'key': key,
    if (distanceMeters != null) 'distanceMeters': distanceMeters,
    'branchCount': branchCount,
  };

  factory NearbyStore.fromJson(Map<String, dynamic> json) => NearbyStore(
    key: json['key'] as String,
    distanceMeters: (json['distanceMeters'] as num?)?.toInt(),
    branchCount: (json['branchCount'] as num?)?.toInt() ?? 0,
  );
}

/// Resultado cacheable de los supermercados disponibles cerca de un punto o ciudad.
class NearbyStoresResult {
  const NearbyStoresResult({
    required this.placeLabel,
    required this.countryCode,
    required this.lat,
    required this.lon,
    required this.stores,
    required this.source,
    required this.fetchedAt,
    this.region,
  });

  final String placeLabel;
  final String countryCode;
  final String? region;
  final double lat;
  final double lon;
  final List<NearbyStore> stores;
  final NearbySource source;
  final DateTime fetchedAt;

  List<String> get storeKeys => [for (final s in stores) s.key];

  List<String> get catalogKeys =>
      catalogKeysForStores(storeKeys, countryCode: countryCode);

  Map<String, int> get distancesByStore => {
    for (final s in stores)
      if (s.distanceMeters != null) s.key: s.distanceMeters!,
  };

  Map<String, dynamic> toJson() => {
    'placeLabel': placeLabel,
    'countryCode': countryCode,
    if (region != null) 'region': region,
    'lat': lat,
    'lon': lon,
    'stores': [for (final s in stores) s.toJson()],
    'source': source.name,
    'fetchedAt': fetchedAt.toIso8601String(),
  };

  factory NearbyStoresResult.fromJson(Map<String, dynamic> json) {
    final sourceName = json['source'] as String? ?? 'overpass';
    final source = NearbySource.values.firstWhere(
      (s) => s.name == sourceName,
      orElse: () => NearbySource.overpass,
    );
    return NearbyStoresResult(
      placeLabel: json['placeLabel'] as String? ?? '',
      countryCode: (json['countryCode'] as String? ?? 'ES').toUpperCase(),
      region: json['region'] as String?,
      lat: (json['lat'] as num).toDouble(),
      lon: (json['lon'] as num).toDouble(),
      stores: [
        for (final raw in (json['stores'] as List? ?? const []))
          if (raw is Map<String, dynamic>)
            NearbyStore.fromJson(raw)
          else if (raw is Map)
            NearbyStore.fromJson(Map<String, dynamic>.from(raw)),
      ],
      source: source,
      fetchedAt:
          DateTime.tryParse(json['fetchedAt'] as String? ?? '') ??
          DateTime.now(),
    );
  }
}

/// Distancia en metros entre dos coordenadas geográficas (Haversine).
int haversineMeters(double lat1, double lon1, double lat2, double lon2) {
  const earthRadiusMeters = 6371000.0;
  final dLat = _degToRad(lat2 - lat1);
  final dLon = _degToRad(lon2 - lon1);
  final a =
      math.sin(dLat / 2) * math.sin(dLat / 2) +
      math.cos(_degToRad(lat1)) *
          math.cos(_degToRad(lat2)) *
          math.sin(dLon / 2) *
          math.sin(dLon / 2);
  final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
  return (earthRadiusMeters * c).round();
}

double _degToRad(double deg) => deg * (math.pi / 180.0);

/// Formatea una distancia en metros para UI ("350 m", "1,4 km", "2 km").
String formatDistance(int meters) {
  final safe = math.max(1, meters);
  if (safe < 995) {
    final rounded = safe >= 100 ? (safe / 10).round() * 10 : safe;
    return '$rounded m';
  }
  final tenths = (safe / 100).round();
  final whole = tenths ~/ 10;
  final frac = tenths % 10;
  return frac == 0 ? '$whole km' : '$whole,$frac km';
}

String _normalizePlain(String raw) {
  const from = 'áàäâéèëêíìïîóòöôúùüûñç';
  const to = 'aaaaeeeeiiiioooouuuunc';
  final b = StringBuffer();
  for (final code in raw.toLowerCase().runes) {
    final ch = String.fromCharCode(code);
    final i = from.indexOf(ch);
    final mapped = i >= 0 ? to[i] : ch;
    final c = mapped.codeUnitAt(0);
    final isAlphaNum = (c >= 97 && c <= 122) || (c >= 48 && c <= 57);
    b.write(isAlphaNum ? mapped : ' ');
  }
  return b.toString().replaceAll(RegExp(r'\s+'), ' ').trim();
}

bool _hasWord(String paddedText, String phrase) =>
    paddedText.contains(' $phrase ');

/// Asocia las etiquetas OSM (`brand`, `name`, `operator`) a una clave conocida
/// de [Supermarket], o null si es un comercio independiente / no catalogado.
String? matchOsmSupermarket(Map<String, dynamic> tags, {String? countryCode}) {
  final country = countryCode?.trim().toUpperCase();
  final parts = <String>[
    for (final k in const ['brand', 'name', 'operator'])
      if (tags[k] != null && tags[k].toString().trim().isNotEmpty)
        _normalizePlain(tags[k].toString()),
  ];
  if (parts.isEmpty) return null;
  final combined = ' ${parts.join(' ')} ';

  // Multi-palabra y sub-marcas primero para evitar falsos positivos (p. ej.
  // "Continente Bom Dia" es Continente, nunca Dia).
  if (_hasWord(combined, 'mercadona')) return 'mercadona';
  if (_hasWord(combined, 'continente')) return 'continente';
  if (_hasWord(combined, 'pingo doce') || _hasWord(combined, 'pingodoce')) {
    return 'pingodoce';
  }
  if (_hasWord(combined, 'minipreco')) return 'minipreco';
  if (_hasWord(combined, 'carrefour')) return 'carrefour';
  if (_hasWord(combined, 'superdino') || _hasWord(combined, 'hiperdino')) {
    return 'hiperdino';
  }
  if (_hasWord(combined, 'consum') || _hasWord(combined, 'charter')) {
    return 'consum';
  }
  if (_hasWord(combined, 'el corte ingles') ||
      _hasWord(combined, 'corte ingles') ||
      _hasWord(combined, 'hipercor') ||
      _hasWord(combined, 'supercor') ||
      _hasWord(combined, 'sanchez romero')) {
    return 'elcorteingles';
  }
  if (_hasWord(combined, 'alcampo') || _hasWord(combined, 'simply')) {
    return (country == null || country.isEmpty || country == 'ES')
        ? 'alcampo'
        : 'auchan';
  }
  if (_hasWord(combined, 'auchan')) {
    return country == 'ES' ? 'alcampo' : 'auchan';
  }
  if (_hasWord(combined, 'bonarea') ||
      _hasWord(combined, 'bon area') ||
      _hasWord(combined, 'guissona')) {
    return 'bonarea';
  }
  if (_hasWord(combined, 'condis')) return 'condis';
  if (_hasWord(combined, 'gadis')) return 'gadis';
  if (_hasWord(combined, 'ahorramas')) return 'ahorramas';
  if (_hasWord(combined, 'caprabo')) return 'caprabo';
  if (_hasWord(combined, 'bonpreu') || _hasWord(combined, 'esclat')) {
    return 'bonpreu';
  }
  if (_hasWord(combined, 'eroski')) return 'eroski';
  if (_hasWord(combined, 'super amara') || _hasWord(combined, 'bm')) {
    return 'bm';
  }
  if (_hasWord(combined, 'lidl')) return 'lidl';
  if (_hasWord(combined, 'aldi')) return 'aldi';

  // Alemania
  if (_hasWord(combined, 'rewe')) return 'rewe';
  if (_hasWord(combined, 'edeka')) return 'edeka';
  if (_hasWord(combined, 'kaufland')) return 'kaufland';
  if (_hasWord(combined, 'netto')) return 'netto';
  if (_hasWord(combined, 'penny')) return 'penny';
  if (_hasWord(combined, 'globus')) return 'globus';

  // Francia
  if (_hasWord(combined, 'leclerc')) return 'leclerc';
  if (_hasWord(combined, 'intermarche')) return 'intermarche';
  if (_hasWord(combined, 'super u') ||
      _hasWord(combined, 'hyper u') ||
      _hasWord(combined, 'u express')) {
    return 'superu';
  }
  if (_hasWord(combined, 'casino')) return 'casino';
  if (_hasWord(combined, 'monoprix')) return 'monoprix';
  if (_hasWord(combined, 'franprix')) return 'franprix';

  // Italia / Austria
  if (_hasWord(combined, 'conad')) return 'conad';
  if (_hasWord(combined, 'esselunga')) return 'esselunga';
  if (_hasWord(combined, 'eurospin')) return 'eurospin';
  if (_hasWord(combined, 'despar')) return 'despar';
  if (_hasWord(combined, 'coop') || _hasWord(combined, 'co op')) return 'coop';
  if (_hasWord(combined, 'pam')) return 'pam';
  if (country == 'IT' && _hasWord(combined, 'md')) return 'md';
  if (_hasWord(combined, 'billa')) return 'billa';
  if (_hasWord(combined, 'hofer')) return 'hofer';
  if (_hasWord(combined, 'mpreis')) return 'mpreis';
  if (_hasWord(combined, 'spar')) return 'spar';

  // Balcanes
  if (_hasWord(combined, 'konzum')) return 'konzum';
  if (_hasWord(combined, 'plodine')) return 'plodine';
  if (_hasWord(combined, 'tommy')) return 'tommy';
  if (_hasWord(combined, 'studenac')) return 'studenac';
  if (_hasWord(combined, 'bingo')) return 'bingo';
  if (_hasWord(combined, 'mercator')) return 'mercator';
  if (_hasWord(combined, 'maxi')) return 'maxi';
  if (_hasWord(combined, 'idea')) return 'idea';

  // Reino Unido
  if (_hasWord(combined, 'tesco')) return 'tesco';
  if (_hasWord(combined, 'sainsbury') || _hasWord(combined, 'sainsburys')) {
    return 'sainsburys';
  }
  if (_hasWord(combined, 'asda')) return 'asda';
  if (_hasWord(combined, 'morrisons')) return 'morrisons';
  if (_hasWord(combined, 'waitrose')) return 'waitrose';
  if (_hasWord(combined, 'iceland')) return 'iceland';
  if (_hasWord(combined, 'marks spencer') ||
      _hasWord(combined, 'marks and spencer') ||
      _hasWord(combined, 'm s')) {
    return 'mands';
  }

  // Estados Unidos / México
  if (_hasWord(combined, 'walmart')) return 'walmart';
  if (_hasWord(combined, 'kroger')) return 'kroger';
  if (_hasWord(combined, 'costco')) return 'costco';
  if (_hasWord(combined, 'target')) return 'target';
  if (_hasWord(combined, 'publix')) return 'publix';
  if (_hasWord(combined, 'safeway')) return 'safeway';
  if (_hasWord(combined, 'whole foods')) return 'wholefoods';
  if (_hasWord(combined, 'trader joe') || _hasWord(combined, 'trader joes')) {
    return 'traderjoes';
  }
  if (_hasWord(combined, 'h e b') || _hasWord(combined, 'heb')) return 'heb';
  if (_hasWord(combined, 'bodega aurrera')) return 'bodegaaurrera';
  if (_hasWord(combined, 'soriana')) return 'soriana';
  if (_hasWord(combined, 'chedraui')) return 'chedraui';
  if (_hasWord(combined, 'la comer')) return 'lacomer';
  if (_hasWord(combined, 'oxxo')) return 'oxxo';

  // "Dia" al final y filtrando "bom dia" / "buen dia".
  final withoutGreeting = combined
      .replaceAll(' bom dia ', ' ')
      .replaceAll(' buen dia ', ' ');
  if (_hasWord(withoutGreeting, 'dia')) return 'dia';

  return null;
}

/// Parsea el JSON de Overpass y agrupa tiendas por cadena con su distancia mínima.
List<NearbyStore> parseOverpassSupermarkets(
  String jsonBody,
  double lat,
  double lon, {
  String? countryCode,
}) {
  final decoded = jsonDecode(jsonBody);
  if (decoded is! Map<String, dynamic>) return const [];
  final elements = decoded['elements'];
  if (elements is! List) return const [];

  final minDist = <String, int>{};
  final counts = <String, int>{};

  for (final raw in elements) {
    if (raw is! Map) continue;
    final tagsRaw = raw['tags'];
    if (tagsRaw is! Map) continue;
    final tags = Map<String, dynamic>.from(tagsRaw);
    final key = matchOsmSupermarket(tags, countryCode: countryCode);
    if (key == null) continue;

    final center = raw['center'] is Map ? raw['center'] as Map : null;
    final elLat =
        (raw['lat'] as num?)?.toDouble() ??
        (center?['lat'] as num?)?.toDouble();
    final elLon =
        (raw['lon'] as num?)?.toDouble() ??
        (center?['lon'] as num?)?.toDouble();
    counts[key] = (counts[key] ?? 0) + 1;
    if (elLat != null && elLon != null) {
      final dist = haversineMeters(lat, lon, elLat, elLon);
      final prev = minDist[key];
      if (prev == null || dist < prev) minDist[key] = dist;
    }
  }

  final out = [
    for (final entry in counts.entries)
      NearbyStore(
        key: entry.key,
        distanceMeters: minDist[entry.key],
        branchCount: entry.value,
      ),
  ];
  out.sort((a, b) {
    final distCmp = (a.distanceMeters ?? 999999).compareTo(
      b.distanceMeters ?? 999999,
    );
    if (distCmp != 0) return distCmp;
    final cntCmp = b.branchCount.compareTo(a.branchCount);
    if (cntCmp != 0) return cntCmp;
    return a.key.compareTo(b.key);
  });
  return out;
}

const _peninsulaBase = [
  'mercadona',
  'lidl',
  'aldi',
  'dia',
  'carrefour',
  'alcampo',
  'elcorteingles',
];

/// Cadenas con presencia real por comunidad o provincia en España cuando
/// Overpass no está disponible o no devuelve resultados.
List<String> spanishRegionalStores(String? regionOrProvince) {
  final norm = _normalizePlain(regionOrProvince ?? '');
  if (norm.isEmpty) {
    return [for (final s in Supermarket.all) s.key];
  }
  bool hasAny(List<String> tokens) => tokens.any(norm.contains);

  if (hasAny(const [
    'catalu',
    'barcelona',
    'girona',
    'gerona',
    'tarragona',
    'lleida',
    'lerida',
  ])) {
    return [
      ..._peninsulaBase,
      'condis',
      'bonarea',
      'consum',
      'caprabo',
      'bonpreu',
      'eroski',
    ];
  }
  if (hasAny(const ['valencia', 'alicante', 'alacant', 'castello'])) {
    return [..._peninsulaBase, 'consum', 'bonarea', 'eroski'];
  }
  if (hasAny(const ['murcia'])) {
    return [..._peninsulaBase, 'consum'];
  }
  if (hasAny(const ['aragon', 'zaragoza', 'huesca', 'teruel'])) {
    return [..._peninsulaBase, 'bonarea', 'consum', 'eroski'];
  }
  if (hasAny(const ['madrid'])) {
    return [
      ..._peninsulaBase,
      'ahorramas',
      'bm',
      'condis',
      'bonarea',
      'eroski',
    ];
  }
  if (hasAny(const [
    'mancha',
    'toledo',
    'guadalajara',
    'cuenca',
    'ciudad real',
    'albacete',
  ])) {
    return [..._peninsulaBase, 'ahorramas', 'consum', 'bm'];
  }
  if (hasAny(const [
    'andaluc',
    'sevilla',
    'malaga',
    'granada',
    'cadiz',
    'cordoba',
    'almeria',
    'huelva',
    'jaen',
  ])) {
    return [..._peninsulaBase, 'consum', 'eroski'];
  }
  if (hasAny(const [
    'galicia',
    'coruna',
    'pontevedra',
    'lugo',
    'ourense',
    'orense',
  ])) {
    return [..._peninsulaBase, 'gadis', 'eroski'];
  }
  if (hasAny(const [
    'castilla y leon',
    'valladolid',
    'leon',
    'salamanca',
    'burgos',
    'zamora',
    'palencia',
    'segovia',
    'avila',
    'soria',
  ])) {
    return [..._peninsulaBase, 'gadis', 'bm', 'eroski'];
  }
  if (hasAny(const [
    'pais vasco',
    'euskadi',
    'bizkaia',
    'vizcaya',
    'gipuzkoa',
    'guipuzcoa',
    'alava',
    'araba',
  ])) {
    return [..._peninsulaBase, 'bm', 'eroski'];
  }
  if (hasAny(const ['navarra', 'nafarroa', 'rioja'])) {
    return [..._peninsulaBase, 'bm', 'eroski', 'bonarea'];
  }
  if (hasAny(const ['cantabria', 'asturias'])) {
    return [..._peninsulaBase, 'bm', 'eroski'];
  }
  if (hasAny(const [
    'canarias',
    'las palmas',
    'tenerife',
    'lanzarote',
    'fuerteventura',
    'palma',
    'gomera',
    'hierro',
  ])) {
    return const [
      'hiperdino',
      'mercadona',
      'lidl',
      'aldi',
      'carrefour',
      'alcampo',
      'elcorteingles',
      'dia',
    ];
  }
  if (hasAny(const [
    'balear',
    'mallorca',
    'menorca',
    'ibiza',
    'eivissa',
    'formentera',
  ])) {
    return [..._peninsulaBase, 'eroski'];
  }
  if (hasAny(const ['extremadura', 'badajoz', 'caceres'])) {
    return [..._peninsulaBase];
  }
  return [for (final s in Supermarket.all) s.key];
}

List<NearbyStore> fallbackStoresForArea(String countryCode, String? region) {
  final code = countryCode.trim().toUpperCase();
  if (code == 'ES') {
    return [for (final k in spanishRegionalStores(region)) NearbyStore(key: k)];
  }
  return [
    for (final s in Supermarket.forCountry(code)) NearbyStore(key: s.key),
  ];
}

/// Tiendas propias compartidas cerca de un punto.
typedef LocalStoresNear =
    Future<List<NearbyStore>> Function(double lat, double lon);

typedef PositionFetcher = Future<({double lat, double lon})> Function();

/// Detecta los supermercados reales cerca de la ubicación del usuario o de una
/// ciudad/código postal de viaje usando OpenStreetMap (Overpass + Nominatim)
/// y respaldo regional.
class NearbyStoresService {
  NearbyStoresService({
    http.Client? client,
    PositionFetcher? fetchPosition,
    List<String>? overpassEndpoints,
    LocalStoresNear? localStoresNear,
  }) : _client = client ?? http.Client(),
       _fetchPosition = fetchPosition ?? _defaultFetchPosition,
       _overpassEndpoints = overpassEndpoints ?? defaultOverpassEndpoints,
       _localStoresNear = localStoresNear ?? LocalStoresService.nearDefault;

  static const List<String> defaultOverpassEndpoints = [
    'https://overpass.openstreetmap.fr/api/interpreter',
    'https://overpass-api.de/api/interpreter',
    'https://overpass.kumi.systems/api/interpreter',
  ];

  static const _headers = {
    'User-Agent': 'PrezHome/1.0 (prezhomeapp@gmail.com)',
    'Accept-Language': 'es',
  };

  static const _kNearbyKey = 'prezhome.nearby_stores.v1';
  static const _kScopeKey = 'prezhome.compare_scope.v1';

  final http.Client _client;
  final PositionFetcher _fetchPosition;
  final List<String> _overpassEndpoints;
  final LocalStoresNear _localStoresNear;

  /// Posición actual del móvil (pide permiso si hace falta).
  Future<({double lat, double lon})> currentPosition() => _fetchPosition();

  /// Punto de una dirección escrita ("Calle Mayor 3, Getafe"), o null.
  Future<({double lat, double lon, String label})?> geocodeAddress(
    String query,
  ) async {
    final q = query.trim();
    if (q.isEmpty) return null;
    final uri = Uri.https('nominatim.openstreetmap.org', '/search', {
      'q': q,
      'format': 'jsonv2',
      'limit': '1',
      'countrycodes': HomeCountry.current.value.code.toLowerCase(),
    });
    try {
      final resp = await _client
          .get(uri, headers: _headers)
          .timeout(const Duration(seconds: 8));
      if (resp.statusCode != 200) return null;
      final parsed = jsonDecode(resp.body);
      if (parsed is! List || parsed.isEmpty || parsed.first is! Map) {
        return null;
      }
      final hit = parsed.first as Map;
      final lat = double.tryParse(hit['lat']?.toString() ?? '');
      final lon = double.tryParse(hit['lon']?.toString() ?? '');
      if (lat == null || lon == null) return null;
      return (lat: lat, lon: lon, label: hit['display_name']?.toString() ?? q);
    } catch (_) {
      return null;
    }
  }

  static Future<({double lat, double lon})> _defaultFetchPosition() async {
    final enabled = await Geolocator.isLocationServiceEnabled();
    if (!enabled) {
      throw const NearbyLocationException(
        NearbyLocationErrorKind.servicesDisabled,
      );
    }
    var perm = await Geolocator.checkPermission();
    if (perm == LocationPermission.denied) {
      perm = await Geolocator.requestPermission();
    }
    if (perm == LocationPermission.denied) {
      throw const NearbyLocationException(
        NearbyLocationErrorKind.permissionDenied,
      );
    }
    if (perm == LocationPermission.deniedForever) {
      throw const NearbyLocationException(
        NearbyLocationErrorKind.permissionDeniedForever,
      );
    }
    try {
      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.low,
          timeLimit: Duration(seconds: 8),
        ),
      );
      return (lat: pos.latitude, lon: pos.longitude);
    } catch (_) {
      final last = await Geolocator.getLastKnownPosition();
      if (last != null) return (lat: last.latitude, lon: last.longitude);
      throw const NearbyLocationException(NearbyLocationErrorKind.unavailable);
    }
  }

  /// Detecta supermercados alrededor de la ubicación actual del dispositivo.
  Future<NearbyStoresResult> findNearCurrentLocation() async {
    final pos = await _fetchPosition();
    return findNearCoordinates(pos.lat, pos.lon);
  }

  /// Busca una ciudad, dirección o código postal con Nominatim y resuelve sus
  /// supermercados cercanos.
  Future<NearbyStoresResult> findNearQuery(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      throw const NearbyLocationException(
        NearbyLocationErrorKind.placeNotFound,
      );
    }
    final homeCode = HomeCountry.current.value.code.toUpperCase();
    final isFiveDigitPostal = RegExp(r'^\d{5}$').hasMatch(trimmed);
    final params = <String, String>{
      'q': trimmed,
      'format': 'jsonv2',
      'addressdetails': '1',
      'limit': '1',
      if (isFiveDigitPostal &&
          const {'ES', 'FR', 'DE', 'IT'}.contains(homeCode))
        'countrycodes': homeCode.toLowerCase(),
    };
    final uri = Uri.https('nominatim.openstreetmap.org', '/search', params);
    final http.Response resp;
    try {
      resp = await _client
          .get(uri, headers: _headers)
          .timeout(const Duration(seconds: 8));
    } catch (_) {
      throw const NearbyLocationException(NearbyLocationErrorKind.network);
    }
    if (resp.statusCode != 200) {
      throw const NearbyLocationException(NearbyLocationErrorKind.network);
    }
    final dynamic parsed;
    try {
      parsed = jsonDecode(resp.body);
    } catch (_) {
      throw const NearbyLocationException(NearbyLocationErrorKind.network);
    }
    if (parsed is! List || parsed.isEmpty || parsed.first is! Map) {
      throw const NearbyLocationException(
        NearbyLocationErrorKind.placeNotFound,
      );
    }
    final hit = Map<String, dynamic>.from(parsed.first as Map);
    final lat = double.tryParse(hit['lat']?.toString() ?? '');
    final lon = double.tryParse(hit['lon']?.toString() ?? '');
    if (lat == null || lon == null) {
      throw const NearbyLocationException(
        NearbyLocationErrorKind.placeNotFound,
      );
    }
    final addr = hit['address'] is Map
        ? Map<String, dynamic>.from(hit['address'] as Map)
        : const <String, dynamic>{};
    final country = (addr['country_code']?.toString() ?? homeCode)
        .toUpperCase();
    final placeLabel =
        _extractPlaceLabel(addr, hit['name']?.toString()) ?? trimmed;
    final region = _extractRegion(addr);
    return findNearCoordinates(
      lat,
      lon,
      placeLabel: placeLabel,
      countryCode: country,
      region: region,
    );
  }

  /// Detecta supermercados alrededor de ([lat], [lon]). Si faltan metadatos de
  /// lugar, consulta Nominatim `/reverse` en paralelo con Overpass.
  Future<NearbyStoresResult> findNearCoordinates(
    double lat,
    double lon, {
    String? placeLabel,
    String? countryCode,
    String? region,
  }) async {
    final needGeo = placeLabel == null || countryCode == null;
    final geoFuture = needGeo
        ? _reverseGeocode(lat, lon)
        : Future.value((
            place: placeLabel,
            country: countryCode,
            region: region,
          ));
    final rawOverpassFuture = _queryOverpass(lat, lon, 5000);
    final localFuture = _localStoresNear(
      lat,
      lon,
    ).then((v) => v, onError: (_) => const <NearbyStore>[]);

    final (geo, rawBody, local) = await (
      geoFuture,
      rawOverpassFuture,
      localFuture,
    ).wait;
    final resolvedCountry = (countryCode ?? geo.country).toUpperCase();
    final resolvedPlace = placeLabel ?? geo.place;
    final resolvedRegion = region ?? geo.region;

    var stores = rawBody != null
        ? parseOverpassSupermarkets(
            rawBody,
            lat,
            lon,
            countryCode: resolvedCountry,
          )
        : const <NearbyStore>[];

    // En pueblos o zonas rurales ampliamos el radio a 15 km si salieron pocos.
    if (rawBody != null && stores.length < 3) {
      final wideBody = await _queryOverpass(lat, lon, 15000);
      if (wideBody != null) {
        final wideStores = parseOverpassSupermarkets(
          wideBody,
          lat,
          lon,
          countryCode: resolvedCountry,
        );
        if (wideStores.length > stores.length) stores = wideStores;
      }
    }

    final source = stores.isNotEmpty
        ? NearbySource.overpass
        : NearbySource.regionFallback;
    if (stores.isEmpty) {
      stores = fallbackStoresForArea(resolvedCountry, resolvedRegion);
    }
    // Tiendas propias que la gente ha puesto en el mapa (verdulerías…).
    if (local.isNotEmpty) stores = [...stores, ...local];

    final result = NearbyStoresResult(
      placeLabel: resolvedPlace,
      countryCode: resolvedCountry,
      region: resolvedRegion,
      lat: lat,
      lon: lon,
      stores: stores,
      source: source,
      fetchedAt: DateTime.now(),
    );
    await saveCachedNearby(result);
    return result;
  }

  Future<({String place, String country, String? region})> _reverseGeocode(
    double lat,
    double lon,
  ) async {
    final fallbackCountry = HomeCountry.current.value.code.toUpperCase();
    try {
      final uri = Uri.https('nominatim.openstreetmap.org', '/reverse', {
        'lat': lat.toString(),
        'lon': lon.toString(),
        'format': 'jsonv2',
        'addressdetails': '1',
        'zoom': '10',
      });
      final resp = await _client
          .get(uri, headers: _headers)
          .timeout(const Duration(seconds: 8));
      if (resp.statusCode == 200) {
        final data = jsonDecode(resp.body);
        if (data is Map) {
          final addr = data['address'] is Map
              ? Map<String, dynamic>.from(data['address'] as Map)
              : const <String, dynamic>{};
          final country = (addr['country_code']?.toString() ?? fallbackCountry)
              .toUpperCase();
          final place =
              _extractPlaceLabel(addr, data['name']?.toString()) ??
              '${lat.toStringAsFixed(2)}, ${lon.toStringAsFixed(2)}';
          return (place: place, country: country, region: _extractRegion(addr));
        }
      }
    } catch (_) {}
    return (
      place: '${lat.toStringAsFixed(2)}, ${lon.toStringAsFixed(2)}',
      country: fallbackCountry,
      region: null,
    );
  }

  Future<String?> _queryOverpass(
    double lat,
    double lon,
    int radiusMeters,
  ) async {
    final query =
        '[out:json][timeout:10];'
        '(nwr["shop"="supermarket"](around:$radiusMeters,$lat,$lon););'
        'out center tags;';
    for (final endpoint in _overpassEndpoints) {
      try {
        final resp = await _client
            .post(Uri.parse(endpoint), headers: _headers, body: {'data': query})
            .timeout(const Duration(seconds: 8));
        if (resp.statusCode != 200) continue;
        final trimmed = resp.body.trimLeft();
        if (!trimmed.startsWith('{')) continue;
        final parsed = jsonDecode(trimmed);
        if (parsed is Map && parsed['elements'] is List) {
          return trimmed;
        }
      } catch (_) {
        continue;
      }
    }
    return null;
  }

  static String? _extractPlaceLabel(Map<String, dynamic> addr, String? name) {
    for (final k in const [
      'city',
      'town',
      'village',
      'municipality',
      'county',
      'state',
    ]) {
      final v = addr[k]?.toString().trim();
      if (v != null && v.isNotEmpty) return v;
    }
    final clean = name?.trim();
    return (clean != null && clean.isNotEmpty) ? clean : null;
  }

  static String? _extractRegion(Map<String, dynamic> addr) {
    for (final k in const ['state', 'province', 'county']) {
      final v = addr[k]?.toString().trim();
      if (v != null && v.isNotEmpty) return v;
    }
    return null;
  }

  Future<NearbyStoresResult?> loadCachedNearby() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_kNearbyKey);
      if (raw == null || raw.isEmpty) return null;
      final map = jsonDecode(raw);
      if (map is! Map<String, dynamic>) return null;
      return NearbyStoresResult.fromJson(map);
    } catch (_) {
      return null;
    }
  }

  Future<void> saveCachedNearby(NearbyStoresResult result) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_kNearbyKey, jsonEncode(result.toJson()));
    } catch (_) {}
  }

  Future<CompareScope?> loadSavedScope() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_kScopeKey);
      if (raw == null) return null;
      return CompareScope.values.firstWhere(
        (s) => s.name == raw,
        orElse: () => CompareScope.all,
      );
    } catch (_) {
      return null;
    }
  }

  Future<void> saveScope(CompareScope scope) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_kScopeKey, scope.name);
    } catch (_) {}
  }
}
