import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/home_extras.dart';

/// Lee y guarda los apartados opcionales del hogar (mascotas, facturas…)
/// y lo que toca de ellos.
class HomeExtras {
  HomeExtras(this._client);

  final SupabaseClient _client;

  /// Los apartados encendidos del hogar abierto; Mi hogar y Hoy lo escuchan.
  static final current = ValueNotifier<Set<HomeExtra>>({});

  Future<Set<HomeExtra>> load(String homeId) async {
    final row = await _client
        .from('homes')
        .select('extras')
        .eq('id', homeId)
        .maybeSingle();
    final set = HomeExtra.parse(row?['extras']);
    current.value = set;
    return set;
  }

  Future<void> set(String homeId, HomeExtra extra, bool on) async {
    final before = current.value;
    final next = on ? {...before, extra} : ({...before}..remove(extra));
    current.value = next;
    try {
      await _client
          .from('homes')
          .update({
            'extras': [
              for (final e in HomeExtra.values)
                if (next.contains(e)) e.id,
            ],
          })
          .eq('id', homeId);
    } catch (_) {
      current.value = before;
      rethrow;
    }
  }

  Future<List<Pet>> pets(String homeId) async {
    final rows = await _client
        .from('pets')
        .select()
        .eq('home_id', homeId)
        .order('created_at');
    return [for (final r in rows as List) Pet.fromMap(r)];
  }

  Future<List<PetCare>> care(String homeId) async {
    final rows = await _client
        .from('pet_care')
        .select()
        .eq('home_id', homeId)
        .order('created_at');
    return [for (final r in rows as List) PetCare.fromMap(r)];
  }

  Future<List<HomeBill>> bills(String homeId) async {
    final rows = await _client
        .from('home_bills')
        .select()
        .eq('home_id', homeId)
        .order('created_at');
    return [for (final r in rows as List) HomeBill.fromMap(r)];
  }

  /// Lo que toca en la casa esta semana, solo de los apartados encendidos.
  Future<List<HouseDue>> due(
    String homeId, {
    DateTime? today,
    int days = 7,
  }) async {
    final on = await load(homeId);
    if (on.isEmpty) return const [];
    final withPets = on.contains(HomeExtra.pets);
    final withBills = on.contains(HomeExtra.bills);
    final r = await Future.wait<List<Object>>([
      withPets ? pets(homeId) : Future.value(<Pet>[]),
      withPets ? care(homeId) : Future.value(<PetCare>[]),
      withBills ? bills(homeId) : Future.value(<HomeBill>[]),
    ]);
    return houseDue(
      pets: r[0].cast<Pet>(),
      care: r[1].cast<PetCare>(),
      bills: r[2].cast<HomeBill>(),
      today: today ?? DateTime.now(),
      days: days,
    );
  }

  Future<void> markCareDone(PetCare c, DateTime on) =>
      _client.from('pet_care').update(c.doneOn(on).toMap()).eq('id', c.id!);

  Future<void> undoCare(PetCare before) =>
      _client.from('pet_care').update(before.toMap()).eq('id', before.id!);

  /// Su comida va a la lista: cuenta los días desde [on].
  Future<void> foodBought(Pet p, DateTime? on) => _client
      .from('pets')
      .update({'food_bought_on': on?.toIso8601String().split('T').first})
      .eq('id', p.id!);

  /// El viaje del hogar, si hay uno sin acabar.
  Future<AwayTrip?> trip(String homeId) async {
    final row = await _client
        .from('homes')
        .select('away_from, away_until, away_checklist')
        .eq('id', homeId)
        .maybeSingle();
    final t = AwayTrip.fromHome(row);
    return t == null || t.isOver(DateTime.now()) ? null : t;
  }

  Future<void> saveTrip(String homeId, AwayTrip? t) => _client
      .from('homes')
      .update(
        t?.toHome() ??
            {'away_from': null, 'away_until': null, 'away_checklist': {}},
      )
      .eq('id', homeId);
}
