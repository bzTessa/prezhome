import 'dart:async';

import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/supermarket.dart';
import '../utils/pantry_ideas.dart';
import 'local_stores.dart';

/// Supermercados del hogar (`homes.supermarkets`). El PRIMERO de la lista es
/// el súper principal: el que usan la IA al generar recetas, "Descubrir" y
/// la lista de la compra.
class HomeSupermarkets {
  HomeSupermarkets(this._client);

  final SupabaseClient _client;

  /// Súper del hogar leídos la última vez (la primera, la principal). Las
  /// fotos y precios de la compra prefieren el catálogo de estos súper.
  static List<String> lastKeys = const [];

  /// Claves de los súper del hogar del usuario actual (vacío si no hay o si
  /// falla). La primera es la principal.
  Future<({String? homeId, List<String> keys})> load() async {
    try {
      final user = _client.auth.currentUser;
      if (user == null) return (homeId: null, keys: const <String>[]);
      final profile = await _client
          .from('profiles')
          .select('home_id')
          .eq('id', user.id)
          .maybeSingle();
      final homeId = profile?['home_id'] as String?;
      if (homeId == null) return (homeId: null, keys: const <String>[]);
      final home = await _client
          .from('homes')
          .select('supermarkets')
          .eq('id', homeId)
          .maybeSingle();
      final raw = home?['supermarkets'];
      final keys = raw is List
          ? raw.map((e) => e.toString()).where((k) => k.isNotEmpty).toList()
          : <String>[];
      lastKeys = keys;
      // Fotos de las tiendas propias para sus insignias, sin esperar.
      if (keys.any(Supermarket.isOwnKey)) {
        unawaited(LocalStoresService(_client).list(homeId));
      }
      return (homeId: homeId, keys: keys);
    } catch (_) {
      return (homeId: null, keys: const <String>[]);
    }
  }

  /// Marca [key] como súper principal (lo pone el primero). Devuelve la lista
  /// resultante.
  Future<List<String>> setPrimary(
    String homeId,
    List<String> current,
    String key,
  ) async {
    final next = withPrimarySupermarket(current, key);
    await _client.from('homes').update({'supermarkets': next}).eq('id', homeId);
    lastKeys = next;
    return next;
  }
}
