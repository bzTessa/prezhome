import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/models/home_person.dart';
import 'package:prezhome/models/onboarding_answers.dart';
import 'package:prezhome/services/household_servings.dart';

void main() {
  final today = DateTime(2026, 12, 6);

  group('HomePerson', () {
    test('la edad real manda sobre el grupo elegido', () {
      final lucia = HomePerson(
        name: 'Lucía',
        group: AgeGroup.baby,
        birthDate: DateTime(2026, 3),
      );
      expect(lucia.monthsOn(today), 9);
      expect(lucia.groupOn(today), AgeGroup.baby);
      expect(lucia.isKidOn(today), isTrue);
      // Con 3 años pasa a niño, y con 12 a adolescente.
      expect(lucia.groupOn(DateTime(2029, 3, 2)), AgeGroup.child);
      expect(lucia.groupOn(DateTime(2038, 3, 2)), AgeGroup.teen);
    });

    test('raciones: menos de 1 año no cuenta, niños cuentan menos', () {
      HomePerson born(DateTime d) =>
          HomePerson(name: 'x', group: AgeGroup.child, birthDate: d);
      expect(born(DateTime(2026, 3)).portionOn(today), 0);
      expect(born(DateTime(2024, 7)).portionOn(today), 0.5);
      expect(born(DateTime(2020, 7)).portionOn(today), 0.75);
      expect(const HomePerson(name: 'x').portionOn(today), 1);
    });

    test('se guarda y se lee igual', () {
      final p = HomePerson(
        name: 'Pablo',
        group: AgeGroup.child,
        birthDate: DateTime(2020, 7),
      );
      final back = HomePerson.fromMap(p.toJson());
      expect(back.name, 'Pablo');
      expect(back.group, AgeGroup.child);
      expect(back.birthDate, DateTime(2020, 7));
      expect(p.toJson()['birth_date'], '2020-07-01');
    });

    test('un adulto no guarda fecha', () {
      final p = HomePerson(
        name: 'x',
        group: AgeGroup.child,
        birthDate: DateTime(2020, 7),
      ).copyWith(group: AgeGroup.adult);
      expect(p.birthDate, isNull);
    });
  });

  group('OnboardingAnswers con personas', () {
    final family = const OnboardingAnswers().copyWith(
      members: [
        const HomePerson(name: 'Tessa'),
        const HomePerson(name: 'Javi'),
        HomePerson(
          name: 'Pablo',
          group: AgeGroup.child,
          birthDate: DateTime(2020, 7),
        ),
        HomePerson(
          name: 'Lucía',
          group: AgeGroup.baby,
          birthDate: DateTime(2026, 3),
        ),
      ],
    );

    test('cuenta personas, raciones y si hay peques', () {
      expect(family.people, 4);
      expect(family.servingsOn(today), 3);
      expect(family.hasKidsOn(today), isTrue);
      expect(const OnboardingAnswers(people: 3).servingsOn(today), 3);
    });

    test('sobrevive a guardar en el móvil', () {
      final back = OnboardingAnswers.decode(
        family.copyWith(cookTime: 'rapido', appliances: {'oven'}).encode(),
      )!;
      expect(back.members.map((m) => m.name), [
        'Tessa',
        'Javi',
        'Pablo',
        'Lucía',
      ]);
      expect(back.members[3].birthDate, DateTime(2026, 3));
      expect(back.cookTime, 'rapido');
      expect(back.appliances, {'oven'});
    });
  });

  test('las raciones del plan suman a los niños con su parte', () {
    final members = [
      const HouseholdMember(name: 'Tessa', isMe: true),
      const HouseholdMember(name: 'Javi'),
      const HouseholdMember(name: 'Pablo', portion: 0.75),
      const HouseholdMember(name: 'Lucía', portion: 0),
    ];
    expect(servingsCountForMeal(members, 'lunch', 1), 3);
    expect(servingsForMeal(members, 'lunch', 1).names, [
      'tú',
      'Javi',
      'Pablo',
      'Lucía',
    ]);
  });
}
