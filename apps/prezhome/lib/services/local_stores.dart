import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/supermarket.dart';
import 'home_supermarkets.dart';
import 'nearby_stores_service.dart';

/// Ficha de una tienda propia del hogar (verdulería, carnicería, mercado…):
/// tabla `local_stores` (migración 0103). La tienda en sí está en
/// homes.supermarkets como `tienda:<Nombre>`.
class LocalStore {
  const LocalStore({
    required this.name,
    this.id,
    this.address,
    this.lat,
    this.lon,
    this.shared = true,
    this.photoUrl,
  });

  final String? id;
  final String name;
  final String? address;
  final double? lat;
  final double? lon;

  /// Visible para otros al buscar súpers cerca (solo nombre y sitio).
  final bool shared;

  /// Foto opcional de la tienda (la sube el hogar) para su insignia.
  final String? photoUrl;

  String get key => Supermarket.ownKey(name);
  bool get hasPlace => lat != null && lon != null;

  factory LocalStore.fromMap(Map<String, dynamic> m) => LocalStore(
    id: m['id']?.toString(),
    name: (m['name'] ?? '').toString(),
    address: m['address'] as String?,
    lat: (m['lat'] as num?)?.toDouble(),
    lon: (m['lon'] as num?)?.toDouble(),
    shared: m['shared'] as bool? ?? true,
    photoUrl: m['photo_url'] as String?,
  );

  /// Enlace para abrir la tienda en el mapa del móvil.
  Uri get mapsUri => Uri.https('www.google.com', '/maps/search/', {
    'api': '1',
    'query': hasPlace
        ? '$lat,$lon'
        : [name, if (address != null) address].join(', '),
  });
}

class LocalStoresService {
  LocalStoresService(this._client);
  final SupabaseClient _client;

  static const _table = 'local_stores';

  /// Fotos de las tiendas propias del hogar por clave (`tienda:<Nombre>`),
  /// para que [SupermarketBadge] las enseñe. Se rellena con [list] y [save].
  static final photos = ValueNotifier<Map<String, String>>(const {});

  static void _rememberPhoto(LocalStore s) {
    final next = {...photos.value}..remove(s.key);
    final url = s.photoUrl;
    if (url != null && url.isNotEmpty) next[s.key] = url;
    photos.value = next;
  }

  /// Fichas de las tiendas propias del hogar.
  Future<List<LocalStore>> list(String homeId) async {
    try {
      final rows = await _client
          .from(_table)
          .select('id, name, address, lat, lon, shared, photo_url')
          .eq('home_id', homeId);
      final stores = [for (final r in rows) LocalStore.fromMap(r)];
      photos.value = {
        for (final st in stores)
          if (st.photoUrl != null && st.photoUrl!.isNotEmpty)
            st.key: st.photoUrl!,
      };
      return stores;
    } catch (_) {
      return const [];
    }
  }

  /// Guarda (crea o actualiza) la ficha de una tienda.
  Future<void> save(String homeId, LocalStore s) async {
    final address = s.address?.trim() ?? '';
    await _client.from(_table).upsert({
      'home_id': homeId,
      'name': s.name.trim(),
      'address': address.isEmpty ? null : address,
      'lat': s.lat,
      'lon': s.lon,
      'shared': s.shared,
      'photo_url': s.photoUrl,
    }, onConflict: 'home_id,name');
    _rememberPhoto(s);
  }

  Future<void> delete(String homeId, String name) async {
    try {
      await _client
          .from(_table)
          .delete()
          .eq('home_id', homeId)
          .eq('name', name);
    } catch (_) {}
  }

  /// Si un ticket es de una tienda que no es una cadena conocida ni está ya
  /// entre las del hogar, la añade como tienda propia ("Carnicería Paco").
  /// Devuelve su nombre si la ha añadido, o null. Nunca lanza.
  Future<String?> addFromTicket(String homeId, String merchant) async {
    try {
      if (merchant.trim().isEmpty) return null;
      if (Supermarket.fromMerchant(merchant) != null) return null;
      final name = Supermarket.cleanMerchantName(merchant);
      if (name.isEmpty || Supermarket.ownSlug(name).isEmpty) return null;
      final home = await _client
          .from('homes')
          .select('supermarkets')
          .eq('id', homeId)
          .maybeSingle();
      final raw = home?['supermarkets'];
      final keys = raw is List
          ? raw.map((e) => e.toString()).where((k) => k.isNotEmpty).toList()
          : <String>[];
      if (Supermarket.matchOwnKey(name, keys) != null) return null;
      final next = [...keys, Supermarket.ownKey(name)];
      await _client
          .from('homes')
          .update({'supermarkets': next})
          .eq('id', homeId);
      HomeSupermarkets.lastKeys = next;
      try {
        await save(homeId, LocalStore(name: name));
      } catch (_) {}
      return name;
    } catch (_) {
      return null;
    }
  }

  /// Tiendas propias compartidas a menos de [radiusM] metros.
  Future<List<NearbyStore>> near(
    double lat,
    double lon, {
    int radiusM = 3000,
  }) async {
    final rows = await _client.rpc(
      'local_stores_near',
      params: {'p_lat': lat, 'p_lon': lon, 'p_radius_m': radiusM},
    );
    final out = <NearbyStore>[];
    for (final r in (rows as List).cast<Map<String, dynamic>>()) {
      final name = Supermarket.cleanMerchantName(r['name'] as String);
      if (name.isEmpty) continue;
      out.add(
        NearbyStore(
          key: Supermarket.ownKey(name),
          distanceMeters: (r['distance_m'] as num?)?.toInt(),
          branchCount: 1,
        ),
      );
    }
    return out;
  }

  /// Versión por defecto para [NearbyStoresService] (vacía sin sesión).
  static Future<List<NearbyStore>> nearDefault(double lat, double lon) async {
    final client = Supabase.instance.client;
    if (client.auth.currentUser == null) return const [];
    return LocalStoresService(client).near(lat, lon);
  }
}
