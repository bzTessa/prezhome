import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/models/home_extras.dart';

void main() {
  final today = DateTime(2026, 12, 7);
  const home = 'h';

  test('sumar meses no se pasa de fin de mes', () {
    expect(addMonthsClamped(DateTime(2026, 1, 31), 1), DateTime(2026, 2, 28));
    expect(addMonthsClamped(DateTime(2026, 11, 15), 3), DateTime(2027, 2, 15));
  });

  test('marcar un cuidado hecho calcula la próxima vez', () {
    const c = PetCare(
      petId: 'p',
      homeId: home,
      title: 'Pipeta',
      everyMonths: 1,
    );
    final d = c.doneOn(today);
    expect(d.lastDone, today);
    expect(d.nextDue, DateTime(2027, 1, 7));
    const once = PetCare(petId: 'p', homeId: home, title: 'Chip');
    expect(once.doneOn(today).nextDue, isNull);
  });

  test('el contrato renueva cada año y el total al mes suma', () {
    final b = HomeBill(
      homeId: home,
      kind: 'home_insurance',
      amount: 240,
      everyMonths: 12,
      renewsOn: DateTime(2025, 12, 20),
    );
    expect(b.nextRenewal(today), DateTime(2026, 12, 20));
    expect(b.monthly, 20);
    expect(monthlyTotal([b, const HomeBill(homeId: home, amount: 40)]), 60);
  });

  test('lo que toca: cuidados de la semana, comida 3 días antes y '
      'contratos desde el aviso', () {
    const pet = Pet(
      id: 'p',
      homeId: home,
      name: 'Luna',
      foodName: 'Pienso',
      foodDays: 30,
    );
    final pets = [
      Pet(
        id: pet.id,
        homeId: home,
        name: pet.name,
        foodName: pet.foodName,
        foodDays: 30,
        foodBoughtOn: DateTime(2026, 11, 9), // se acaba el 9 dic
      ),
    ];
    final care = [
      PetCare(
        petId: 'p',
        homeId: home,
        title: 'Rabia',
        nextDue: DateTime(2026, 12, 10),
      ),
      PetCare(
        petId: 'p',
        homeId: home,
        title: 'Revisión',
        nextDue: DateTime(2027, 3, 1),
      ),
      PetCare(
        petId: 'p',
        homeId: home,
        title: 'Pipeta',
        nextDue: DateTime(2026, 12, 1),
      ),
    ];
    final bills = [
      HomeBill(homeId: home, company: 'A', renewsOn: DateTime(2027, 1, 2)),
      HomeBill(homeId: home, company: 'B', renewsOn: DateTime(2027, 3, 2)),
    ];
    final due = houseDue(pets: pets, care: care, bills: bills, today: today);
    expect(due.map((d) => d.title), ['Pipeta', 'Pienso', 'Rabia', 'A']);
    expect(due.first.overdue(today), isTrue);
  });

  test('el viaje cubre de ida a vuelta y se lee de la fila del hogar', () {
    final t = AwayTrip.fromHome({
      'away_from': '2026-12-12',
      'away_until': '2026-12-18',
      'away_checklist': {
        'done': ['trash'],
        'custom': ['Llevar el cargador'],
      },
    })!;
    expect(t.covers(DateTime(2026, 12, 12, 9)), isTrue);
    expect(t.covers(DateTime(2026, 12, 18, 23)), isTrue);
    expect(t.covers(DateTime(2026, 12, 19)), isFalse);
    expect(t.nights, 7);
    expect(t.daysToGo(today), 5);
    expect(t.done, {'trash'});
    expect(t.toHome()['away_checklist'], {
      'done': ['trash'],
      'custom': ['Llevar el cargador'],
    });
    expect(AwayTrip.fromHome({'away_from': null}), isNull);
  });

  test('lo que caduca antes de volver, sin lo congelado', () {
    final t = AwayTrip(
      from: DateTime(2026, 12, 12),
      until: DateTime(2026, 12, 18),
    );
    expect(
      expiresDuringTrip(DateTime(2026, 12, 15), 'Nevera', t, today),
      isTrue,
    );
    expect(
      expiresDuringTrip(DateTime(2026, 12, 20), 'Nevera', t, today),
      isFalse,
    );
    expect(
      expiresDuringTrip(DateTime(2026, 12, 15), 'Congelador', t, today),
      isFalse,
    );
    expect(
      expiresDuringTrip(DateTime(2026, 12, 1), 'Nevera', t, today),
      isFalse,
    );
  });
}
