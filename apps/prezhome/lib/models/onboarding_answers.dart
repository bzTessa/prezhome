import 'dart:convert';

import 'dashboard_prefs.dart';
import 'home_person.dart';

/// Respuestas del cuestionario inicial (antes de crear la cuenta). Se guardan
/// en el dispositivo y, cuando el usuario ya tiene hogar, se aplican a sus
/// preferencias (módulos, estilo de cocina, tarjetas de Inicio) y al hogar
/// (supermercados). Lógica PURA para poder testearla.

/// Lo que la persona quiere quitarse de la cabeza. Cada objetivo activa
/// partes concretas de la app.
enum HomeGoal {
  comidas('comidas'),
  compra('compra'),
  despensa('despensa'),
  tareas('tareas'),
  lote('lote'),
  gastos('gastos');

  // Textos en lib/l10n (goalLabel, goalHint).
  const HomeGoal(this.id);
  final String id;
}

enum CookingHabit {
  diario('diario'),
  lote('lote'),
  mixto('mixto'),
  poco('poco');

  // Textos en lib/l10n (cookingLabel, cookingHint).
  const CookingHabit(this.id);
  final String id;
}

/// Resultado del cuestionario que se enseña al final.
class HouseholdProfile {
  const HouseholdProfile({
    required this.kind,
    required this.loadToday,
    required this.loadWithApp,
  });

  /// solo, duo, familia o tribu: nombre y texto en lib/l10n (onbProfile*).
  final String kind;

  /// Carga mental estimada hoy y con la app, de 1 a 10.
  final int loadToday;
  final int loadWithApp;
}

class OnboardingAnswers {
  const OnboardingAnswers({
    this.people = 2,
    this.goals = const {},
    this.cooking,
    this.supermarkets = const [],
    this.foodLimits = const {},
    this.countryCode,
    this.members = const [],
    this.cookTime,
    this.appliances,
    this.pets = false,
  });

  /// Cuántos sois. Si se apuntó a cada uno ([members]), es su número.
  final int people;

  /// Quién vive en casa, tú primero (nombre y edad). Vacío en respuestas
  /// guardadas por versiones anteriores, que solo tenían [people].
  final List<HomePerson> members;

  /// Tiempo para cocinar entre semana (claves de
  /// `NutritionProfile.cookTimeLabels`); null = sin contestar.
  final String? cookTime;

  /// Aparatos que hay (claves de `Recipe.applianceLabels`); null = sin
  /// contestar (el plan no filtra).
  final Set<String>? appliances;

  /// Raciones de adulto que suma la casa (un niño cuenta menos).
  int servingsOn(DateTime today) {
    if (members.isEmpty) return people;
    final sum = members.fold<double>(0, (t, m) => t + m.portionOn(today));
    return sum.ceil().clamp(1, 12);
  }

  /// ¿Hay bebés o niños en casa?
  bool hasKidsOn(DateTime today) => members.any((m) => m.isKidOn(today));
  final Set<HomeGoal> goals;
  final CookingHabit? cooking;

  /// Claves de `Supermarket` en el orden elegido (el primero es el principal).
  final List<String> supermarkets;

  /// Lo que no se puede comer en casa: alergias ([allergyOptions]) y, si
  /// acaso, 'vegetariana' o 'vegana'. Vacío = de todo.
  final Set<String> foodLimits;

  /// Código ISO del país elegido en el cuestionario (p. ej. 'ES', 'DE').
  final String? countryCode;

  /// Alergias que se ofrecen (mismas claves que el perfil).
  static const allergyOptions = [
    'gluten',
    'lactosa',
    'huevo',
    'frutos secos',
    'marisco',
    'pescado',
    'soja',
  ];

  /// Dietas que se ofrecen, de menos a más estricta.
  static const dietOptions = ['vegetariana', 'vegana'];

  /// Alergias elegidas.
  List<String> get allergies => [
    for (final a in allergyOptions)
      if (foodLimits.contains(a)) a,
  ];

  /// Dieta elegida (la más estricta) o null.
  String? get diet => foodLimits.contains('vegana')
      ? 'vegana'
      : foodLimits.contains('vegetariana')
      ? 'vegetariana'
      : null;

  /// Hay mascotas en casa: enciende el apartado Mascotas del hogar.
  final bool pets;

  static const String storageKey = 'onboarding_answers';

  OnboardingAnswers copyWith({
    int? people,
    Set<HomeGoal>? goals,
    CookingHabit? cooking,
    List<String>? supermarkets,
    Set<String>? foodLimits,
    String? countryCode,
    List<HomePerson>? members,
    String? cookTime,
    Set<String>? appliances,
    bool? pets,
  }) => OnboardingAnswers(
    people: members?.length ?? people ?? this.people,
    members: members ?? this.members,
    cookTime: cookTime ?? this.cookTime,
    appliances: appliances ?? this.appliances,
    goals: goals ?? this.goals,
    cooking: cooking ?? this.cooking,
    supermarkets: supermarkets ?? this.supermarkets,
    foodLimits: foodLimits ?? this.foodLimits,
    countryCode: countryCode ?? this.countryCode,
    pets: pets ?? this.pets,
  );

  // ---- Perfil de hogar ------------------------------------------------------

  HouseholdProfile get profile {
    // Con peques ya es una familia, aunque sean dos: «El dúo» habla de dos
    // adultos que se reparten la casa.
    final kids = hasKidsOn(DateTime.now());
    final kind = people <= 1
        ? 'solo'
        : people >= 5
        ? 'tribu'
        : kids
        ? 'familia'
        : people == 2
        ? 'duo'
        : 'familia';
    final today = (3 + goals.length + (people - 1).clamp(0, 3)).clamp(3, 10);
    final withApp = (today - goals.length - 1).clamp(2, today);
    return HouseholdProfile(kind: kind, loadToday: today, loadWithApp: withApp);
  }

  // ---- Aplicar a la app -------------------------------------------------------

  /// Preferencias de la app según las respuestas, partiendo de [start]. Sin
  /// objetivos elegidos se deja [start] tal cual (todo visible).
  DashboardPrefs applyTo(DashboardPrefs start) {
    final base = appliances == null
        ? start
        : start.copyWith(appliances: appliances);
    final cookingStyle = switch (cooking) {
      CookingHabit.lote => CookingStyle.batch,
      CookingHabit.mixto => CookingStyle.mixed,
      _ => CookingStyle.daily,
    };
    if (goals.isEmpty) return base.copyWith(cookingStyle: cookingStyle);

    final modules = <HomeModule>{
      if (goals.contains(HomeGoal.tareas)) HomeModule.tasks,
      if (goals.contains(HomeGoal.tareas) && people >= 2) HomeModule.points,
      if (goals.contains(HomeGoal.lote) ||
          cooking == CookingHabit.lote ||
          cooking == CookingHabit.mixto)
        HomeModule.batchCooking,
    };

    final hidden = <DashboardCard>{
      if (!goals.contains(HomeGoal.comidas)) DashboardCard.meals,
      if (!goals.contains(HomeGoal.comidas)) DashboardCard.calories,
      if (!goals.contains(HomeGoal.tareas)) DashboardCard.tasks,
      if (!goals.contains(HomeGoal.gastos)) DashboardCard.spending,
    };

    final quick = <QuickAction>[
      if (goals.contains(HomeGoal.compra)) QuickAction.shopping,
      if (goals.contains(HomeGoal.despensa)) QuickAction.addInventory,
      if (goals.contains(HomeGoal.comidas)) QuickAction.mealPlan,
      if (goals.contains(HomeGoal.gastos)) QuickAction.scanTicket,
      if (goals.contains(HomeGoal.lote)) QuickAction.addRecipe,
    ];

    return base.copyWith(
      enabledModules: modules,
      hidden: hidden,
      quick: quick.isEmpty ? base.quick : quick.take(3).toList(),
      cookingStyle: cookingStyle,
    );
  }

  // ---- Guardado ----------------------------------------------------------------

  String encode() => jsonEncode({
    'people': people,
    'goals': goals.map((g) => g.id).toList(),
    'cooking': cooking?.id,
    'supermarkets': supermarkets,
    'food_limits': foodLimits.toList(),
    if (countryCode != null) 'country_code': countryCode,
    if (members.isNotEmpty) 'members': [for (final m in members) m.toJson()],
    'cook_time': ?cookTime,
    'appliances': ?appliances?.toList(),
    if (pets) 'pets': true,
  });

  /// Tolerante: null si no hay datos o están corruptos.
  static OnboardingAnswers? decode(String? raw) {
    if (raw == null || raw.isEmpty) return null;
    try {
      final m = jsonDecode(raw);
      if (m is! Map) return null;
      T? byId<T>(List<T> values, String Function(T) id, Object? v) {
        for (final x in values) {
          if (id(x) == v) return x;
        }
        return null;
      }

      return OnboardingAnswers(
        people: (m['people'] is int) ? (m['people'] as int).clamp(1, 12) : 2,
        goals: {
          for (final g in (m['goals'] is List ? m['goals'] as List : const []))
            ?byId(HomeGoal.values, (x) => x.id, g),
        },
        cooking: byId(CookingHabit.values, (c) => c.id, m['cooking']),
        supermarkets: (m['supermarkets'] is List)
            ? (m['supermarkets'] as List).map((e) => e.toString()).toList()
            : const [],
        foodLimits: {
          for (final f
              in (m['food_limits'] is List
                  ? m['food_limits'] as List
                  : const []))
            if (allergyOptions.contains(f) || dietOptions.contains(f))
              f as String,
        },
        countryCode: m['country_code'] as String?,
        members: [
          for (final x in (m['members'] is List ? m['members'] as List : []))
            if (x is Map) HomePerson.fromMap(Map<String, dynamic>.from(x)),
        ],
        cookTime: m['cook_time'] as String?,
        appliances: m['appliances'] is List
            ? {for (final a in m['appliances'] as List) a.toString()}
            : null,
        pets: m['pets'] == true,
      );
    } catch (_) {
      return null;
    }
  }
}
