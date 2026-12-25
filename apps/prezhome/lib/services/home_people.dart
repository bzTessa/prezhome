import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/home_person.dart';
import '../models/kid_school.dart';

/// Personas de casa sin cuenta (tabla home_people): se pueden asignar a
/// tareas, marcar como quien la hizo y sumar puntos, como un miembro más.
/// Tienen edad (grupo y, si son peques, fecha de nacimiento).
class HomePeople {
  HomePeople(this._client);

  final SupabaseClient _client;

  /// id -> nombre. Vacío si falla, para que Tareas y Hogar funcionen igual.
  Future<Map<String, String>> load(String homeId) async => {
    for (final p in await loadPeople(homeId)) p.id!: p.name,
  };

  /// Con edad. Vacío si falla.
  Future<List<HomePerson>> loadPeople(String homeId) async {
    try {
      final rows = await _client
          .from('home_people')
          .select('id, name, kind, birth_date')
          .eq('home_id', homeId)
          .order('created_at', ascending: true);
      return [
        for (final r in rows as List)
          HomePerson.fromMap(Map<String, dynamic>.from(r as Map)),
      ];
    } catch (_) {
      return [];
    }
  }

  Future<void> add(String homeId, String name, {HomePerson? person}) => _client
      .from('home_people')
      .insert({...?person?.toJson(), 'home_id': homeId, 'name': name.trim()});

  Future<void> update(HomePerson person) => _client
      .from('home_people')
      .update(person.toJson()..remove('id'))
      .eq('id', person.id!);

  /// Alimentos que un peque ya ha probado: id -> 'YYYY-MM-DD'. Aparte de
  /// [loadPeople] para que Tareas y Hogar no dependan de esta columna.
  Future<Map<String, String>> triedFoods(String id) async {
    final row = await _client
        .from('home_people')
        .select('tried_foods')
        .eq('id', id)
        .maybeSingle();
    final raw = row?['tried_foods'];
    return raw is Map
        ? {for (final e in raw.entries) '${e.key}': '${e.value}'}
        : {};
  }

  Future<void> setTriedFoods(String id, Map<String, String> tried) =>
      _client.from('home_people').update({'tried_foods': tried}).eq('id', id);

  /// Semana de cole de cada peque (id -> semana). Aparte de [loadPeople]
  /// para que nada más dependa de esta columna. Vacío si falla.
  Future<Map<String, KidSchool>> schools(String homeId) async {
    try {
      final rows = await _client
          .from('home_people')
          .select('id, school')
          .eq('home_id', homeId);
      return {
        for (final r in rows as List)
          r['id'] as String: KidSchool.fromJson(r['school']),
      };
    } catch (_) {
      return {};
    }
  }

  Future<void> setSchool(String id, KidSchool school) => _client
      .from('home_people')
      .update({'school': school.toJson()})
      .eq('id', id);

  /// Al borrarla, la base de datos le quita sus tareas y sus puntos.
  Future<void> remove(String id) =>
      _client.from('home_people').delete().eq('id', id);

  /// Quien se une con código suele estar ya apuntado «sin cuenta» con su
  /// nombre (Laura apunta a Marc al crear la casa). Sin esto, Marc salía dos
  /// veces y el plan contaba una ración de más. Se queda su dibujo y sus
  /// tareas pasan a su cuenta. Nunca lanza.
  Future<void> claimOnJoin(String homeId, String userId, String name) async {
    try {
      final people = await loadPeople(homeId);
      final same = [
        for (final p in people)
          if (p.id != null &&
              p.group != AgeGroup.baby &&
              p.group != AgeGroup.child &&
              sameFirstName(p.name, name))
            p,
      ];
      if (same.length != 1) return;
      final person = same.single;
      final row = await _client
          .from('home_people')
          .select('avatar')
          .eq('id', person.id!)
          .maybeSingle();
      final avatar = row?['avatar'] as String?;
      await _client
          .from('tasks')
          .update({'assigned_to': userId})
          .eq('home_id', homeId)
          .eq('assigned_to', person.id!);
      if (avatar != null) {
        await _client
            .from('profiles')
            .update({'avatar': avatar})
            .eq('id', userId)
            .isFilter('avatar', null);
      }
      await remove(person.id!);
    } catch (_) {
      // Si falla, queda como antes: la persona se puede quitar en Mi hogar.
    }
  }
}

/// ¿Es la misma persona por el nombre? Sin mayúsculas ni acentos y por el
/// primer nombre («Marc» y «marc garcía» sí; «Marc» y «Marta» no).
bool sameFirstName(String a, String b) {
  String first(String s) {
    const from = 'áàäâéèëêíìïîóòöôúùüûñç';
    const to = 'aaaaeeeeiiiioooouuuunc';
    var t = s.trim().toLowerCase();
    for (var i = 0; i < from.length; i++) {
      t = t.replaceAll(from[i], to[i]);
    }
    return t.split(RegExp(r'\s+')).first;
  }

  final x = first(a), y = first(b);
  return x.isNotEmpty && x == y;
}
