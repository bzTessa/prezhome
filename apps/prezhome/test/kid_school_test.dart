import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/models/inventory_item.dart';
import 'package:prezhome/models/kid_school.dart';
import 'package:prezhome/services/household_servings.dart';
import 'package:prezhome/services/reminders.dart';
import 'package:prezhome/services/school_sandwiches.dart';
import 'package:prezhome/utils/day_brief.dart';

void main() {
  // 7 dic 2026 es lunes.
  final monday = DateTime(2026, 12, 7);
  const leo = KidSchool(
    canteenDays: {1, 2, 3, 4, 5},
    snackDays: {1, 2, 3, 4, 5},
    snack: {'bocadillo', 'fruta'},
    fillings: ['york', 'queso'],
    activities: [
      KidActivity(
        name: 'Natación',
        days: {2, 4},
        time: '17:30',
        bring: 'Bañador',
      ),
    ],
  );

  test('json de ida y vuelta', () {
    final back = KidSchool.fromJson(leo.toJson());
    expect(back.canteenDays, leo.canteenDays);
    expect(back.snack, leo.snack);
    expect(back.fillings, leo.fillings);
    expect(back.activities.single.name, 'Natación');
    expect(back.activities.single.minutes, 17 * 60 + 30);
    expect(KidSchool.fromJson(null).isEmpty, isTrue);
  });

  test('comedor: la comida no cuenta esos días en el plan', () {
    final members = [
      const HouseholdMember(name: 'Ana', isMe: true),
      const HouseholdMember(name: 'Pablo'),
      HouseholdMember(
        name: 'Leo',
        portion: 0.75,
        mealsAtHome: leo.mealsAtHome(monday),
      ),
    ];
    expect(servingsCountForMeal(members, 'lunch', 1), 2);
    expect(servingsCountForMeal(members, 'lunch', 6), 3);
    expect(servingsCountForMeal(members, 'dinner', 1), 3);
  });

  test('todos los días al comedor no es "siempre en casa"', () {
    const k = KidSchool(canteenDays: {1, 2, 3, 4, 5, 6, 7});
    final m = HouseholdMember(name: 'Leo', mealsAtHome: k.mealsAtHome(monday));
    expect(m.eatsAtHome('lunch', 3), isFalse);
  });

  test('vacaciones: come en casa', () {
    final k = leo.copyWith(holidaysUntil: DateTime(2026, 12, 9));
    // Lunes a miércoles en casa; jueves y viernes, comedor.
    expect(k.mealsAtHome(monday)['lunch'], [1, 2, 3, 6, 7]);
    expect(k.takesSnack(DateTime(2026, 12, 8)), isFalse);
    expect(k.activitiesOn(DateTime(2026, 12, 8)), isEmpty);
    expect(k.activitiesOn(DateTime(2026, 12, 10)), hasLength(1));
  });

  test('compra del almuerzo: los congelados cubren días', () {
    final week = schoolSnackNeeds(
      [leo],
      monday,
      monday.add(const Duration(days: 7)),
    );
    final byKey = {for (final n in week) n.key: n.qty};
    expect(byKey['bocadillo'], 5);
    expect(byKey['fruta'], 5);
    expect((byKey['york'] ?? 0) + (byKey['queso'] ?? 0) > 0, isTrue);

    final withFrozen = schoolSnackNeeds(
      [leo],
      monday,
      monday.add(const Duration(days: 7)),
      frozen: 3,
    );
    final f = {for (final n in withFrozen) n.key: n.qty};
    expect(f['bocadillo'], 2);
    expect(f['fruta'], 5);
  });

  test('Tu día: bocadillo por la mañana, extraescolar hasta que acaba', () {
    String label(KidSchool s, DateTime d) => 'fruta';
    final morning = kidDayLines(
      now: DateTime(2026, 12, 8, 7, 45),
      kids: {'Leo': leo},
      frozen: 4,
      evening: false,
      snackLabel: label,
    );
    expect(morning.map((l) => l.kind), [
      DayLineKind.sandwich,
      DayLineKind.activity,
    ]);
    expect(morning.last.names, ['Natación', 'Leo', '17:30', 'Bañador']);

    final night = kidDayLines(
      now: DateTime(2026, 12, 8, 21),
      kids: {'Leo': leo},
      frozen: 4,
      evening: true,
      snackLabel: label,
    );
    expect(night.map((l) => l.kind), [DayLineKind.sandwichTomorrow]);

    final noFrozen = kidDayLines(
      now: DateTime(2026, 12, 7, 8),
      kids: {'Leo': leo},
      frozen: 0,
      evening: false,
      snackLabel: label,
    );
    expect(noFrozen.single.kind, DayLineKind.kidSnack);

    // Ya sacado hoy: no se vuelve a pedir.
    final taken = kidDayLines(
      now: DateTime(2026, 12, 7, 8),
      kids: {'Leo': leo},
      frozen: 3,
      evening: false,
      snackLabel: label,
      takenFor: DateTime(2026, 12, 7),
    );
    expect(taken, isEmpty);

    // Dos peques y un solo bocadillo: al otro se le recuerda su almuerzo.
    final short = kidDayLines(
      now: DateTime(2026, 12, 7, 8),
      kids: {'Leo': leo, 'Ana': leo},
      frozen: 1,
      evening: false,
      snackLabel: label,
    );
    expect(short.map((l) => (l.kind, l.names.first)), [
      (DayLineKind.sandwich, 'Leo'),
      (DayLineKind.kidSnack, 'Ana'),
    ]);
  });

  test('avisos del móvil: bocadillos mientras queden', () {
    final list = Reminders.kidReminders(
      {'Leo': leo},
      frozen: 2,
      now: DateTime(2026, 12, 7, 6),
    );
    final sandwiches = list.where((r) => r.at.hour == 7).toList();
    expect(sandwiches, hasLength(2));
    final swim = list.where((r) => r.at.hour == 16).toList();
    expect(swim.first.at, DateTime(2026, 12, 8, 16, 30));
  });

  test('bocadillos del congelador por nombre', () {
    InventoryItem item(String name, double q, {String cat = 'Congelador'}) =>
        InventoryItem(
          id: name,
          homeId: 'h',
          name: name,
          category: cat,
          quantity: q,
          unit: 'unidades',
        );
    final items = [
      item('Bocadillos de jamón york', 6),
      item('Sándwich de queso', 2),
      item('Pan de bocadillo', 4, cat: 'Despensa'),
      item('Lentejas', 3),
    ];
    expect(SchoolSandwiches.count(items), 8);
  });

  test('almuerzo y relleno propios: se guardan y van a la compra', () {
    const k = KidSchool(
      snackDays: {1},
      snack: {'bocadillo', 'Tortitas de arroz'},
      fillings: ['Lomo'],
    );
    final back = KidSchool.fromJson(k.toJson());
    expect(back.snack, contains('Tortitas de arroz'));
    expect(back.fillings, ['Lomo']);
    final needs = {
      for (final n in schoolSnackNeeds(
        [back],
        monday,
        monday.add(const Duration(days: 1)),
      ))
        n.key: n,
    };
    expect(needs['Tortitas de arroz']!.unit, 'unidad');
    expect(needs['Lomo']!.qty, 30);
    expect(needs['Lomo']!.unit, 'g');
    expect(isCustomSnack('fruta'), isFalse);
  });

  test('sin responder, no se da por hecho dónde come', () {
    const fresh = KidSchool();
    expect(fresh.canteenAnswered, isFalse);
    final home = fresh.copyWith(canteenAnswered: true);
    expect(home.canteenAnswered, isTrue);
    expect(KidSchool.fromJson(home.toJson()).canteenAnswered, isTrue);
    expect(
      KidSchool.fromJson(const {
        'canteen': [1, 2],
      }).canteenAnswered,
      isTrue,
    );
    expect(
      KidSchool.fromJson(const <String, dynamic>{}).canteenAnswered,
      isFalse,
    );
  });
}
