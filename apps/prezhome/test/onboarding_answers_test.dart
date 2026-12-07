import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/models/dashboard_prefs.dart';
import 'package:prezhome/models/home_person.dart';
import 'package:prezhome/models/onboarding_answers.dart';

void main() {
  group('perfil de hogar', () {
    test('dos personas = El dúo', () {
      expect(const OnboardingAnswers(people: 2).profile.kind, 'duo');
    });
    test('dos con un bebé ya son La familia, no El dúo', () {
      final a = OnboardingAnswers(
        people: 2,
        members: [
          const HomePerson(name: 'Marta'),
          HomePerson(
            name: 'Lucía',
            group: AgeGroup.baby,
            birthDate: DateTime.now().subtract(const Duration(days: 200)),
          ),
        ],
      );
      expect(a.people, 2);
      expect(a.profile.kind, 'familia');
    });
    test('una persona = En solitario', () {
      expect(const OnboardingAnswers(people: 1).profile.kind, 'solo');
    });
    test('familia grande', () {
      expect(const OnboardingAnswers(people: 4).profile.kind, 'familia');
      expect(const OnboardingAnswers(people: 6).profile.kind, 'tribu');
    });
    test('la carga con la app es menor y ambas entre 1 y 10', () {
      const a = OnboardingAnswers(
        people: 3,
        goals: {HomeGoal.comidas, HomeGoal.compra, HomeGoal.tareas},
      );
      final p = a.profile;
      expect(p.loadToday, inInclusiveRange(1, 10));
      expect(p.loadWithApp, inInclusiveRange(1, 10));
      expect(p.loadWithApp, lessThan(p.loadToday));
    });
  });

  group('aplicar a las preferencias', () {
    final base = DashboardPrefs.defaults();

    test('sin objetivos deja todo visible', () {
      final p = const OnboardingAnswers().applyTo(base);
      expect(p.enabledModules, base.enabledModules);
      expect(p.hidden, isEmpty);
    });

    test('solo compra y despensa: sin tareas ni cocina en lote', () {
      final p = const OnboardingAnswers(
        goals: {HomeGoal.compra, HomeGoal.despensa},
        cooking: CookingHabit.diario,
      ).applyTo(base);
      expect(p.enabledModules, isEmpty);
      expect(p.hidden, contains(DashboardCard.tasks));
      expect(p.hidden, contains(DashboardCard.spending));
      expect(p.quick.first, QuickAction.shopping);
      expect(p.cookingStyle, CookingStyle.daily);
    });

    test(
      'tareas en pareja activa puntos; cocinar en lote activa el módulo',
      () {
        final p = const OnboardingAnswers(
          people: 2,
          goals: {HomeGoal.tareas},
          cooking: CookingHabit.lote,
        ).applyTo(base);
        expect(p.enabledModules, {
          HomeModule.tasks,
          HomeModule.points,
          HomeModule.batchCooking,
        });
        expect(p.cookingStyle, CookingStyle.batch);
      },
    );

    test('tareas viviendo solo no activa puntos', () {
      final p = const OnboardingAnswers(
        people: 1,
        goals: {HomeGoal.tareas},
      ).applyTo(base);
      expect(p.enabledModules, {HomeModule.tasks});
    });
  });

  group('guardado', () {
    test('ida y vuelta', () {
      const a = OnboardingAnswers(
        people: 3,
        goals: {HomeGoal.comidas, HomeGoal.gastos},
        cooking: CookingHabit.mixto,
        supermarkets: ['mercadona', 'lidl'],
        countryCode: 'DE',
        pets: true,
      );
      final b = OnboardingAnswers.decode(a.encode())!;
      expect(b.pets, isTrue);
      expect(OnboardingAnswers.decode('{"people":1}')!.pets, isFalse);
      expect(b.people, 3);
      expect(b.goals, {HomeGoal.comidas, HomeGoal.gastos});
      expect(b.cooking, CookingHabit.mixto);
      expect(b.supermarkets, ['mercadona', 'lidl']);
      expect(b.countryCode, 'DE');
    });

    test('datos corruptos o vacíos devuelven null', () {
      expect(OnboardingAnswers.decode(null), isNull);
      expect(OnboardingAnswers.decode(''), isNull);
      expect(OnboardingAnswers.decode('xx'), isNull);
    });
  });
}
