import 'home_members.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/kid_school.dart';
import '../models/meal_plan_entry.dart';
import '../models/nutrition_profile.dart';
import 'home_people.dart';
import 'household_servings.dart';

/// Al cambiar los días de comedor de un peque, las comidas ya planificadas
/// (de hoy en adelante) pasan a las raciones nuevas. Solo las que tenían
/// las raciones de antes: si alguien las cambió a mano, se respetan.
class KidPlanSync {
  KidPlanSync(this._client);

  final SupabaseClient _client;

  /// Devuelve cuántas comidas cambió. No lanza.
  Future<int> lunchServings({
    required String homeId,
    required String kidId,
    required KidSchool before,
    required KidSchool after,
    DateTime? now,
  }) async {
    try {
      final today = now ?? DateTime.now();
      String day(DateTime d) => d.toIso8601String().split('T').first;
      final rows = await _client
          .from('meal_plan_entries')
          .select()
          .eq('home_id', homeId)
          .eq('meal_type', 'lunch')
          .gte('plan_date', day(today));
      final entries = [
        for (final r in rows as List)
          MealPlanEntry.fromMap(Map<String, dynamic>.from(r as Map)),
      ];
      if (entries.isEmpty) return 0;
      final profiles = await _client
          .from('profiles')
          .select()
          .eq('home_id', homeId);
      final adults = [
        for (final m in profiles as List)
          NutritionProfile.fromMap(Map<String, dynamic>.from(m as Map)),
      ];
      // Los de perfil privado no salen en profiles, pero comen en casa.
      final seen = {for (final p in adults) p.id};
      final hidden = [
        for (final r in await homeMemberRows(_client, homeId))
          if (!seen.contains(r['id'])) r,
      ];
      final svc = HomePeople(_client);
      final people = await svc.loadPeople(homeId);
      final schools = await svc.schools(homeId);
      List<HouseholdMember> members(KidSchool kid, DateTime week) => [
        for (final p in adults)
          HouseholdMember(name: '', mealsAtHome: p.mealsAtHome),
        for (final _ in hidden) const HouseholdMember(name: ''),
        for (final p in people)
          HouseholdMember(
            name: '',
            portion: p.portionOn(today),
            mealsAtHome:
                (p.id == kidId ? kid : schools[p.id])?.mealsAtHome(week) ??
                const {},
          ),
      ];
      var changed = 0;
      for (final e in entries) {
        final old = servingsCountForMeal(
          members(before, e.date),
          'lunch',
          e.date.weekday,
        );
        final next = servingsCountForMeal(
          members(after, e.date),
          'lunch',
          e.date.weekday,
        );
        if (old == next || e.servings != old || e.id == null) continue;
        await _client
            .from('meal_plan_entries')
            .update({'servings': next})
            .eq('id', e.id!);
        changed++;
      }
      return changed;
    } catch (_) {
      return 0;
    }
  }
}
