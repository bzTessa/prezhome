import 'package:flutter_test/flutter_test.dart';
import 'package:prezhome/models/medicine.dart';
import 'package:prezhome/models/shopping_list_item.dart';
import 'package:prezhome/services/medicines.dart' show guessForm;

Medicine med(
  String name, {
  String? id,
  double? left,
  double? pack,
  double? low,
  DateTime? expires,
}) => Medicine(
  id: id ?? name,
  homeId: 'h',
  name: name,
  unitsLeft: left,
  packUnits: pack,
  lowAt: low,
  expiresOn: expires,
);

void main() {
  final today = DateTime(2026, 12, 7, 15);

  test('caducado, pronto, bien y sin fecha', () {
    expect(
      med('a', expires: DateTime(2026, 11, 30)).expiry(today),
      MedExpiry.expired,
    );
    expect(
      med('a', expires: DateTime(2026, 12, 7)).expiry(today),
      MedExpiry.soon,
    );
    expect(
      med('a', expires: DateTime(2027, 1, 6)).expiry(today),
      MedExpiry.soon,
    );
    expect(
      med('a', expires: DateTime(2027, 3, 31)).expiry(today),
      MedExpiry.ok,
    );
    expect(med('a').expiry(today), MedExpiry.unknown);
  });

  group('lo que queda', () {
    test('se acaba al llegar al aviso o a 0; sin contar, nunca', () {
      expect(med('a', left: 3, low: 4).isLow, isTrue);
      expect(med('a', left: 5, low: 4).isLow, isFalse);
      expect(med('a', left: 0).isLow, isTrue);
      expect(med('a').isLow, isFalse);
    });

    test('gastar una no baja de 0', () {
      expect(med('a', left: 2).takeOne().unitsLeft, 1);
      expect(med('a', left: 0.5).takeOne().unitsLeft, 0);
      expect(med('a').takeOne().unitsLeft, isNull);
    });

    test('comprar suma cajas si se sabe lo que trae una', () {
      expect(med('a', left: 3, pack: 20).restocked(2).unitsLeft, 43);
      expect(med('a', pack: 20).restocked(1).unitsLeft, 20);
      expect(med('a', left: 3).restocked(1).unitsLeft, 3);
    });

    test('ida y vuelta por la base de datos', () {
      final m = Medicine(
        id: 'x',
        homeId: 'h',
        name: ' Dalsy ',
        form: 'syrup',
        unitsLeft: 120,
        lowAt: 20,
        expiresOn: DateTime(2027, 3, 31),
        forPerson: 'p1',
        notes: '',
      );
      final map = m.toMap();
      expect(map['name'], 'Dalsy');
      expect(map['expires_on'], '2027-03-31');
      expect(map['notes'], isNull);
      final back = Medicine.fromMap({...map, 'id': 'x'});
      expect(back.forId, 'p1');
      expect(back.unitsLeft, 120);
      expect(back.form, 'syrup');
    });
  });

  test('resumen y orden: caducado, luego lo urgente, luego por nombre', () {
    final meds = [
      med('Zinc', expires: DateTime(2028)),
      med('Almax', left: 1, low: 2, expires: DateTime(2028)),
      med('Tiritas'),
      med('Ibuprofeno', expires: DateTime(2026, 10, 31)),
      med('Dalsy', expires: DateTime(2026, 12, 20)),
    ];
    final s = summarizeCabinet(meds, today);
    expect((s.count, s.expired, s.soon, s.low), (5, 1, 1, 1));
    expect(
      [for (final m in sortCabinet(meds, today)) m.name],
      ['Ibuprofeno', 'Almax', 'Dalsy', 'Tiritas', 'Zinc'],
    );
  });

  group('avisos de toma', () {
    test('horas de los próximos días, sin las ya pasadas y hasta el fin', () {
      final r = MedReminder(
        homeId: 'h',
        medicineId: 'Amoxicilina',
        times: const ['08:00', '16:00', '23:59'],
        dose: '1 pastilla',
        untilOn: DateTime(2026, 12, 8),
      );
      final list = doseSchedule([r], [med('Amoxicilina')], now: today);
      expect(
        [for (final d in list) d.at],
        [
          DateTime(2026, 12, 7, 16),
          DateTime(2026, 12, 7, 23, 59),
          DateTime(2026, 12, 8, 8),
          DateTime(2026, 12, 8, 16),
          DateTime(2026, 12, 8, 23, 59),
        ],
      );
      expect(list.first.dose, '1 pastilla');
    });

    test('sin medicamento en el botiquín, no avisa', () {
      const r = MedReminder(
        homeId: 'h',
        medicineId: 'borrado',
        times: ['09:00'],
      );
      expect(doseSchedule([r], [med('Otro')], now: today), isEmpty);
    });

    test('horas válidas', () {
      expect(parseTime('8:05'), (8, 5));
      expect(parseTime('24:00'), isNull);
      expect(parseTime('hola'), isNull);
      expect(formatTime(7, 0), '07:00');
    });
  });

  group('farmacia', () {
    test('reconoce lo de farmacia por palabra entera', () {
      expect(isPharmacyName('Ibuprofeno 600'), isTrue);
      expect(isPharmacyName('Tiritas'), isTrue);
      expect(isPharmacyName('Suero fisiológico'), isTrue);
      expect(isPharmacyName('Termómetro'), isTrue);
      expect(isPharmacyName('Termómetro de cocina'), isFalse);
      expect(isPharmacyName('Pastillas lavavajillas'), isFalse);
      expect(isPharmacyName('Jarabe de arce'), isFalse);
      expect(isPharmacyName('Leche'), isFalse);
    });

    test('lo del pasillo Farmacia va al botiquín', () {
      expect(
        isPharmacyAisleItem(
          ShoppingListItem(homeId: 'h', name: 'x', category: 'farmacia'),
        ),
        isTrue,
      );
      expect(
        isPharmacyAisleItem(
          ShoppingListItem(homeId: 'h', name: 'x', category: 'Higiene'),
        ),
        isFalse,
      );
    });

    test('forma probable por el nombre', () {
      expect(guessForm('Dalsy jarabe'), 'syrup');
      expect(guessForm('Tiritas'), 'firstaid');
      expect(guessForm('Paracetamol 1 g'), 'pills');
      expect(guessForm('Colirio'), 'drops');
    });
  });
}
