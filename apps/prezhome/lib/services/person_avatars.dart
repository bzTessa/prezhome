import 'package:supabase_flutter/supabase_flutter.dart';

/// Dibujo de perfil de cada persona de casa (con cuenta en profiles, sin
/// cuenta en home_people). Se guarda solo la clave; el dibujo es
/// `assets/images/av_<clave>.png`. Sin dibujo elegido se ve la inicial.
class PersonAvatars {
  PersonAvatars._();

  /// Dibujos que se pueden elegir, en el orden del selector.
  static const catalog = <String>[
    'zorro',
    'oso',
    'conejo',
    'perro',
    'buho',
    'rana',
    'panda',
    'pollito',
    'erizo',
    'mapache',
    'oveja',
    'cerdito',
    'koala',
    'ardilla',
    'tortuga',
    'pinguino',
  ];

  static String asset(String key) => 'assets/images/av_$key.png';

  /// id de persona -> clave del dibujo, del último hogar cargado. Lo leen
  /// los círculos de Tareas, Hoy y Mi hogar sin otra consulta.
  static final Map<String, String> _byId = {};

  static String? keyFor(String? id) {
    final k = id == null ? null : _byId[id];
    return k != null && catalog.contains(k) ? k : null;
  }

  /// Carga los dibujos del hogar. Si falla (sin red o sin la migración 0114)
  /// se queda lo que había y se ven las iniciales.
  static Future<void> load(SupabaseClient client, String homeId) async {
    try {
      final res = await Future.wait([
        client.from('profiles').select('id, avatar').eq('home_id', homeId),
        client.from('home_people').select('id, avatar').eq('home_id', homeId),
      ]);
      for (final rows in res) {
        for (final r in rows as List) {
          final id = r['id'] as String;
          final a = r['avatar'] as String?;
          if (a == null || a.isEmpty) {
            _byId.remove(id);
          } else {
            _byId[id] = a;
          }
        }
      }
    } catch (_) {}
  }

  /// Guarda el dibujo de alguien. [hasAccount] dice en qué tabla vive.
  /// [key] null vuelve a la inicial.
  static Future<void> save(
    SupabaseClient client, {
    required String id,
    required bool hasAccount,
    required String? key,
  }) async {
    await client
        .from(hasAccount ? 'profiles' : 'home_people')
        .update({'avatar': key})
        .eq('id', id);
    if (key == null) {
      _byId.remove(id);
    } else {
      _byId[id] = key;
    }
  }
}
