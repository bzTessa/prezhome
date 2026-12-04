import 'package:supabase_flutter/supabase_flutter.dart';

/// Códigos de barras que el hogar ya apuntó: si un producto no está en
/// ninguna base abierta ni en los catálogos, lo que se guardó a mano con ese
/// código sale solo la próxima vez. Se guarda en product_aliases con la clave
/// `ean:CÓDIGO` (la lectura de tickets las salta). Nunca lanza.
class BarcodeMemory {
  BarcodeMemory(this._client);

  final SupabaseClient _client;

  static String keyFor(String code) =>
      'ean:${code.trim().replaceFirst(RegExp(r'^0+'), '')}';

  Future<String?> _homeId() async {
    final user = _client.auth.currentUser;
    if (user == null) return null;
    final row = await _client
        .from('profiles')
        .select('home_id')
        .eq('id', user.id)
        .maybeSingle();
    return row?['home_id'] as String?;
  }

  Future<String?> nameFor(String code) async {
    try {
      final homeId = await _homeId();
      if (homeId == null) return null;
      final row = await _client
          .from('product_aliases')
          .select('correct_name')
          .eq('home_id', homeId)
          .eq('raw_name', keyFor(code))
          .maybeSingle();
      final name = (row?['correct_name'] as String?)?.trim();
      return name == null || name.isEmpty ? null : name;
    } catch (_) {
      return null;
    }
  }

  Future<void> remember(String code, String name) async {
    try {
      final homeId = await _homeId();
      if (homeId == null) return;
      await _client.from('product_aliases').upsert({
        'home_id': homeId,
        'raw_name': keyFor(code),
        'correct_name': name,
        'updated_at': DateTime.now().toUtc().toIso8601String(),
      }, onConflict: 'home_id,raw_name');
    } catch (_) {
      // best-effort: sin red se vuelve a preguntar la próxima vez.
    }
  }
}
