/// Botiquín: medicamentos de casa (caducidad, lo que queda, para quién) y
/// los avisos de toma, que son privados de quien los pone. Lógica PURA.
///
/// La app no da consejos médicos: guarda lo que la persona apunta.
library;

import '../utils/calendar_days.dart';
import '../utils/shopping_categories.dart' show normalizeCategoryText;
import 'shopping_list_item.dart';

/// Pasillo de la compra para lo de la farmacia.
const String kPharmacyAisle = 'Farmacia';

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

String? _date(DateTime? d) => d?.toIso8601String().split('T').first;

DateTime? _parse(Object? v) => v == null ? null : DateTime.tryParse('$v');

String? _blank(String? s) => s == null || s.trim().isEmpty ? null : s.trim();

double? _num(Object? v) =>
    v is num ? v.toDouble() : double.tryParse('${v ?? ''}');

/// Cómo está de fecha: caducado, caduca en ≤30 días, bien o sin fecha.
enum MedExpiry { expired, soon, ok, unknown }

class Medicine {
  const Medicine({
    this.id,
    required this.homeId,
    required this.name,
    this.form = 'pills',
    this.unitsLeft,
    this.packUnits,
    this.lowAt,
    this.expiresOn,
    this.forUser,
    this.forPerson,
    this.notes,
  });

  final String? id;
  final String homeId;
  final String name;

  /// pills, syrup, sachets, drops, cream, spray, inhaler, firstaid u other.
  final String form;

  /// Lo que queda; null = no se cuenta.
  final double? unitsLeft;

  /// Unidades de una caja (al comprar una, se suman).
  final double? packUnits;

  /// Avisa de que se acaba cuando quedan estas o menos.
  final double? lowAt;
  final DateTime? expiresOn;

  /// Para quién: persona con cuenta o sin cuenta. Las dos null = de todos.
  final String? forUser;
  final String? forPerson;
  final String? notes;

  static const forms = [
    'pills',
    'syrup',
    'sachets',
    'drops',
    'cream',
    'spray',
    'inhaler',
    'firstaid',
    'other',
  ];

  /// Días que se avisa antes de que caduque.
  static const soonDays = 30;

  String? get forId => forUser ?? forPerson;

  factory Medicine.fromMap(Map<String, dynamic> m) => Medicine(
    id: m['id'] as String?,
    homeId: m['home_id'] as String,
    name: m['name'] as String? ?? '',
    form: m['form'] as String? ?? 'other',
    unitsLeft: _num(m['units_left']),
    packUnits: _num(m['pack_units']),
    lowAt: _num(m['low_at']),
    expiresOn: _parse(m['expires_on']),
    forUser: m['for_user'] as String?,
    forPerson: m['for_person'] as String?,
    notes: m['notes'] as String?,
  );

  Map<String, dynamic> toMap() => {
    'home_id': homeId,
    'name': name.trim(),
    'form': form,
    'units_left': unitsLeft,
    'pack_units': packUnits,
    'low_at': lowAt,
    'expires_on': _date(expiresOn),
    'for_user': forUser,
    'for_person': forPerson,
    'notes': _blank(notes),
  };

  Medicine copyWith({double? unitsLeft, DateTime? expiresOn}) => Medicine(
    id: id,
    homeId: homeId,
    name: name,
    form: form,
    unitsLeft: unitsLeft ?? this.unitsLeft,
    packUnits: packUnits,
    lowAt: lowAt,
    expiresOn: expiresOn ?? this.expiresOn,
    forUser: forUser,
    forPerson: forPerson,
    notes: notes,
  );

  MedExpiry expiry(DateTime today) {
    final e = expiresOn;
    if (e == null) return MedExpiry.unknown;
    final days = calendarDays(_day(today), _day(e));
    if (days < 0) return MedExpiry.expired;
    if (days <= soonDays) return MedExpiry.soon;
    return MedExpiry.ok;
  }

  /// Se acaba: no queda nada o quedan [lowAt] o menos.
  bool get isLow {
    final u = unitsLeft;
    if (u == null) return false;
    return u <= 0 || (lowAt != null && u <= lowAt!);
  }

  /// Una toma menos (sin bajar de 0). Sin contar, igual.
  Medicine takeOne() {
    final u = unitsLeft;
    if (u == null) return this;
    return copyWith(unitsLeft: u <= 1 ? 0 : u - 1);
  }

  /// Comprada [boxes] cajas: suma sus unidades si se sabe cuántas trae.
  Medicine restocked(double boxes) {
    final p = packUnits;
    if (p == null || boxes <= 0) return this;
    return copyWith(unitsLeft: (unitsLeft ?? 0) + boxes * p);
  }
}

/// Resumen para la fila del Botiquín en En casa.
typedef CabinetSummary = ({int count, int expired, int soon, int low});

CabinetSummary summarizeCabinet(List<Medicine> meds, DateTime today) {
  var expired = 0, soon = 0, low = 0;
  for (final m in meds) {
    switch (m.expiry(today)) {
      case MedExpiry.expired:
        expired++;
      case MedExpiry.soon:
        soon++;
      case MedExpiry.ok || MedExpiry.unknown:
        break;
    }
    if (m.isLow) low++;
  }
  return (count: meds.length, expired: expired, soon: soon, low: low);
}

/// Orden del botiquín: primero lo caducado, luego lo que se acaba o caduca
/// pronto, y el resto por nombre.
List<Medicine> sortCabinet(List<Medicine> meds, DateTime today) {
  int rank(Medicine m) => switch (m.expiry(today)) {
    MedExpiry.expired => 0,
    MedExpiry.soon => 1,
    _ when m.isLow => 1,
    _ => 2,
  };
  return [...meds]..sort((a, b) {
    final r = rank(a).compareTo(rank(b));
    if (r != 0) return r;
    return a.name.toLowerCase().compareTo(b.name.toLowerCase());
  });
}

/// Aviso de toma: solo lo ve quien lo pone.
class MedReminder {
  const MedReminder({
    this.id,
    required this.homeId,
    required this.medicineId,
    required this.times,
    this.dose,
    this.untilOn,
  });

  final String? id;
  final String homeId;
  final String medicineId;

  /// Horas 'HH:MM', ordenadas.
  final List<String> times;
  final String? dose;

  /// Último día de toma (incluido); null = sin fin.
  final DateTime? untilOn;

  factory MedReminder.fromMap(Map<String, dynamic> m) => MedReminder(
    id: m['id'] as String?,
    homeId: m['home_id'] as String,
    medicineId: m['medicine_id'] as String,
    times: [for (final t in (m['times'] as List? ?? const [])) '$t']..sort(),
    dose: m['dose'] as String?,
    untilOn: _parse(m['until_on']),
  );

  /// Sin user_id: la base de datos pone el de quien lo guarda.
  Map<String, dynamic> toMap() => {
    'home_id': homeId,
    'medicine_id': medicineId,
    'times': times,
    'dose': _blank(dose),
    'until_on': _date(untilOn),
  };
}

/// 'HH:MM' -> (hora, minuto), o null si no es una hora.
(int, int)? parseTime(String t) {
  final m = RegExp(r'^(\d{1,2}):(\d{2})$').firstMatch(t.trim());
  if (m == null) return null;
  final h = int.parse(m.group(1)!), min = int.parse(m.group(2)!);
  if (h > 23 || min > 59) return null;
  return (h, min);
}

/// (hora, minuto) -> 'HH:MM'.
String formatTime(int h, int m) =>
    '${h.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')}';

/// Tomas de los próximos [days] días, desde [now], de los avisos cuyo
/// medicamento sigue en el botiquín. Ordenadas.
List<({DateTime at, String name, String? dose})> doseSchedule(
  List<MedReminder> reminders,
  List<Medicine> meds, {
  required DateTime now,
  int days = 7,
}) {
  final byId = {for (final m in meds) m.id: m};
  final today = _day(now);
  final out = <({DateTime at, String name, String? dose})>[];
  for (final r in reminders) {
    final med = byId[r.medicineId];
    if (med == null) continue;
    for (var d = 0; d < days; d++) {
      final day = today.add(Duration(days: d));
      if (r.untilOn != null && day.isAfter(_day(r.untilOn!))) break;
      for (final t in r.times) {
        final hm = parseTime(t);
        if (hm == null) continue;
        final at = DateTime(day.year, day.month, day.day, hm.$1, hm.$2);
        if (at.isAfter(now)) out.add((at: at, name: med.name, dose: r.dose));
      }
    }
  }
  out.sort((a, b) => a.at.compareTo(b.at));
  return out;
}

/// Palabras sueltas de farmacia (se comparan por palabra entera, para que
/// "pastillas lavavajillas" no cuente).
const _pharmacyWords = {
  'paracetamol',
  'ibuprofeno',
  'aspirina',
  'gelocatil',
  'dalsy',
  'apiretal',
  'frenadol',
  'nolotil',
  'metamizol',
  'enantyum',
  'dexketoprofeno',
  'omeprazol',
  'almax',
  'antiacido',
  'loratadina',
  'cetirizina',
  'ebastina',
  'antihistaminico',
  'tiritas',
  'tirita',
  'apositos',
  'gasas',
  'esparadrapo',
  'termometro',
  'betadine',
  'povidona',
  'clorhexidina',
  'cristalmina',
  'mercromina',
  'colirio',
  'antibiotico',
  'medicamento',
  'medicina',
};

/// Expresiones de varias palabras.
const _pharmacyPhrases = [
  'suero fisiologico',
  'agua oxigenada',
  'alcohol de 96',
  'alcohol 96',
  'spray nasal',
  'gotas para los ojos',
  'venda elastica',
  'sales de rehidratacion',
  'suero oral',
  'jarabe para la tos',
];

/// ¿Se compra en la farmacia? (para ponerlo en su pasillo).
bool isPharmacyName(String name) {
  final n = normalizeCategoryText(name);
  if (n.contains('cocina')) return false;
  for (final p in _pharmacyPhrases) {
    if (n.contains(p)) return true;
  }
  for (final w in n.split(RegExp(r'[^a-z0-9]+'))) {
    if (_pharmacyWords.contains(w)) return true;
  }
  return false;
}

/// ¿Está en el pasillo Farmacia de la compra? (al terminar, va al botiquín).
bool isPharmacyAisleItem(ShoppingListItem i) =>
    i.category != null &&
    normalizeCategoryText(i.category!) == normalizeCategoryText(kPharmacyAisle);

/// Caducidad leída de la caja ("2027-03", "03/2027", "2027-03-15"): las cajas
/// caducan a fin de mes. Null si no se entiende.
DateTime? parseBoxExpiry(Object? raw) {
  final t = '${raw ?? ''}'.trim();
  if (t.isEmpty) return null;
  int? y, m;
  final iso = RegExp(r'^(\d{4})[-/.](\d{1,2})').firstMatch(t);
  final eu = RegExp(r'^(\d{1,2})[-/.](\d{2}|\d{4})$').firstMatch(t);
  if (iso != null) {
    y = int.parse(iso.group(1)!);
    m = int.parse(iso.group(2)!);
  } else if (eu != null) {
    m = int.parse(eu.group(1)!);
    y = int.parse(eu.group(2)!);
    if (y < 100) y += 2000;
  }
  if (y == null || m == null || m < 1 || m > 12 || y < 2000 || y > 2100) {
    return null;
  }
  return DateTime(y, m + 1, 0);
}

/// Lo que se lee en la foto de las cajas, listo para revisar. [guess] da la
/// forma cuando la foto no trae una conocida.
List<Medicine> medicinesFromPhoto(
  Map<String, dynamic> result, {
  required String homeId,
  required String Function(String name) guess,
}) {
  final raw = result['items'];
  if (raw is! List) return const [];
  final out = <Medicine>[];
  for (final it in raw) {
    if (it is! Map) continue;
    final name = '${it['name'] ?? ''}'.trim();
    if (name.isEmpty || name.length > 80) continue;
    final form = '${it['form'] ?? ''}';
    final units = _num(it['units_per_box']);
    final pack = units != null && units > 0 ? units : null;
    out.add(
      Medicine(
        homeId: homeId,
        name: name,
        form: Medicine.forms.contains(form) ? form : guess(name),
        unitsLeft: pack,
        packUnits: pack,
        expiresOn: parseBoxExpiry(it['expires']),
      ),
    );
    if (out.length >= 20) break;
  }
  return out;
}

/// Una caja nueva de algo que ya está en el botiquín: suma sus unidades y se
/// queda con la caducidad más cercana (la de lo que queda de antes).
Medicine mergeBox(Medicine have, Medicine box) {
  final e1 = have.expiresOn, e2 = box.expiresOn;
  final expires = e1 == null
      ? e2
      : e2 == null
      ? e1
      : (e1.isBefore(e2) ? e1 : e2);
  final units = box.unitsLeft == null
      ? have.unitsLeft
      : (have.unitsLeft ?? 0) + box.unitsLeft!;
  return Medicine(
    id: have.id,
    homeId: have.homeId,
    name: have.name,
    form: have.form,
    unitsLeft: units,
    packUnits: have.packUnits ?? box.packUnits,
    lowAt: have.lowAt,
    expiresOn: expires,
    forUser: have.forUser,
    forPerson: have.forPerson,
    notes: have.notes,
  );
}
