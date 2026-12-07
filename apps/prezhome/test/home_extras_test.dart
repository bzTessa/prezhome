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
}
