import 'package:supabase_flutter/supabase_flutter.dart';

/// Quién tiene cuenta en el hogar: `id`, `full_name` y `avatar` de cada uno.
///
/// Los perfiles de los demás son privados (solo se ven con is_public), así
/// que leer `profiles` por home_id solo devolvía el propio: la pareja salía
/// como «Miembro», no contaba en las raciones ni en el reparto de tareas.
/// La función `home_member_names` (0127) da solo nombre y dibujo. Si aún no
/// existe en el servidor, se cae a lo que `profiles` deje ver.
Future<List<Map<String, dynamic>>> homeMemberRows(
  SupabaseClient client,
  String homeId,
) async {
  try {
    final rows = await client.rpc('home_member_names');
    return [for (final r in rows as List) Map<String, dynamic>.from(r as Map)];
  } catch (_) {
    final rows = await client
        .from('profiles')
        .select('id, full_name, avatar')
        .eq('home_id', homeId);
    return [for (final r in rows as List) Map<String, dynamic>.from(r as Map)];
  }
}
