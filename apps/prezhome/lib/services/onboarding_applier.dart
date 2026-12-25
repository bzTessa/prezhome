import 'home_members.dart';
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/country.dart';
import '../models/dashboard_prefs.dart';
import '../models/home_person.dart';
import '../models/home_extras.dart';
import '../models/onboarding_answers.dart';
import 'home_extras.dart';
import 'first_steps.dart';
import 'home_country.dart';
import 'home_people.dart';
import 'offline_provider.dart';
import 'starter_week.dart';

/// Aplica las respuestas del cuestionario inicial (guardadas en el
/// dispositivo antes de crear la cuenta) cuando el usuario ya tiene hogar:
/// - preferencias del perfil (módulos, estilo de cocina, tarjetas de Inicio);
/// - supermercados del hogar, solo si el hogar aún no tiene ninguno.
/// Si todo va bien se borran del dispositivo; si falla, se reintenta en el
/// siguiente arranque.
class OnboardingApplier {
  OnboardingApplier._();

  /// True si la última aplicación dejó la semana planificada (para avisar).
  static bool weekBuilt = false;

  /// Devuelve true si había respuestas pendientes y se aplicaron.
  static Future<bool> applyIfPending(SupabaseClient client) async {
    final store = OfflineProvider.instance.store;
    final OnboardingAnswers? answers;
    try {
      answers = OnboardingAnswers.decode(
        await store.read(OnboardingAnswers.storageKey),
      );
    } catch (_) {
      return false;
    }
    if (answers == null) return false;

    try {
      final user = client.auth.currentUser;
      if (user == null) return false;
      final row = await client
          .from('profiles')
          .select(
            'home_id, full_name, dashboard_prefs, diet, allergies, cook_time_pref',
          )
          .eq('id', user.id)
          .maybeSingle();
      final homeId = row?['home_id'] as String?;
      if (homeId == null) return false; // aún sin hogar: esperar

      final myName = answers.members.isEmpty
          ? ''
          : answers.members.first.name.trim();
      final raw = row?['dashboard_prefs'];
      final base = raw is Map
          ? DashboardPrefs.fromJson(Map<String, dynamic>.from(raw))
          : DashboardPrefs.defaults();
      await client
          .from('profiles')
          .update({
            'dashboard_prefs': answers.applyTo(base).toJson(),
            // Lo que no se puede comer, sin pisar lo que ya tuviera el perfil.
            if (answers.allergies.isNotEmpty)
              'allergies': {
                ...((row?['allergies'] as List?) ?? const []).map(
                  (e) => e.toString(),
                ),
                ...answers.allergies,
              }.toList(),
            if (answers.diet != null && row?['diet'] == null)
              'diet': answers.diet,
            if (answers.cookTime != null && row?['cook_time_pref'] == null)
              'cook_time_pref': answers.cookTime,
            'avatar': ?answers.members.firstOrNull?.avatar,
            if (myName.isNotEmpty &&
                ((row?['full_name'] as String?)?.trim().isEmpty ?? true))
              'full_name': myName,
          })
          .eq('id', user.id);

      await _addPeople(client, homeId, user.id, answers);

      if (answers.countryCode != null && answers.countryCode!.isNotEmpty) {
        await HomeCountry.set(client, homeId, Country.of(answers.countryCode));
      }

      if (answers.supermarkets.isNotEmpty) {
        final home = await client
            .from('homes')
            .select('supermarkets')
            .eq('id', homeId)
            .maybeSingle();
        final current = home?['supermarkets'];
        if (current is! List || current.isEmpty) {
          await client
              .from('homes')
              .update({'supermarkets': answers.supermarkets})
              .eq('id', homeId);
        }
      }

      if (answers.pets) {
        try {
          await HomeExtras(client).set(homeId, HomeExtra.pets, true);
        } catch (e) {
          debugPrint('HomeExtras pets error: $e');
        }
      }

      // Si falla, el cuestionario queda aplicado igual: el plan se puede
      // generar a mano desde Comida.
      final wantsMeals =
          answers.goals.isEmpty || answers.goals.contains(HomeGoal.comidas);
      if (wantsMeals) {
        try {
          weekBuilt = await StarterWeek.buildIfEmpty(
            client,
            homeId,
            answers.servingsOn(DateTime.now()),
          );
        } catch (e) {
          debugPrint('StarterWeek error: $e');
        }
      }

      // Guía corta de bienvenida en Hoy. Invitar solo si en casa hay otro
      // adulto o adolescente que pueda tener cuenta.
      await FirstSteps.start(
        withInvite: answers.members
            .skip(1)
            .any((p) => p.group == AgeGroup.adult || p.group == AgeGroup.teen),
        withPlan: wantsMeals,
        withTasks: answers.goals.contains(HomeGoal.tareas),
      );

      await store.remove(OnboardingAnswers.storageKey);
      return true;
    } catch (e) {
      debugPrint('OnboardingApplier error: $e');
      return false;
    }
  }

  /// Apunta como personas sin cuenta a los demás de casa (el primero eres
  /// tú). Solo en una casa recién creada: si ya hay más cuentas o personas,
  /// quien se une no duplica a nadie.
  static Future<void> _addPeople(
    SupabaseClient client,
    String homeId,
    String myId,
    OnboardingAnswers answers,
  ) async {
    final others = answers.members.skip(1).toList();
    if (others.isEmpty) return;
    final accounts = await homeMemberRows(client, homeId);
    if ((accounts as List).any((r) => r['id'] != myId)) return;
    final people = HomePeople(client);
    if ((await people.loadPeople(homeId)).isNotEmpty) return;
    for (final p in others) {
      if (p.name.trim().isEmpty) continue;
      await people.add(homeId, p.name, person: p);
    }
  }
}
