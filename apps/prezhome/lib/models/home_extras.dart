import '../utils/calendar_days.dart';

/// Apartados opcionales del hogar (homes.extras). Cada casa enciende solo
/// los que tiene; apagados no se ven en ningún sitio.
enum HomeExtra {
  pets('pets'),
  bills('bills'),
  trips('trips'),
  guests('guests'),
  plants('plants'),
  car('car'),
  meds('meds');

  const HomeExtra(this.id);
  final String id;

  static Set<HomeExtra> parse(Object? raw) => {
    if (raw is List)
      for (final v in raw)
        for (final e in HomeExtra.values)
          if (e.id == v.toString()) e,
  };
}

DateTime _day(DateTime d) => DateTime(d.year, d.month, d.day);

String? _date(DateTime? d) => d?.toIso8601String().split('T').first;

DateTime? _parse(Object? v) => v == null ? null : DateTime.tryParse('$v');

String? _blank(String? s) => s == null || s.trim().isEmpty ? null : s.trim();

/// Suma meses de calendario sin pasarse de fin de mes (31 ene + 1 = 28 feb).
DateTime addMonthsClamped(DateTime d, int months) {
  final y = d.year + (d.month - 1 + months) ~/ 12;
  final m = (d.month - 1 + months) % 12 + 1;
  final last = DateTime(y, m + 1, 0).day;
  return DateTime(y, m, d.day > last ? last : d.day);
}

class Pet {
  const Pet({
    this.id,
    required this.homeId,
    required this.name,
    this.kind = 'dog',
    this.birthDate,
    this.foodName,
    this.foodDays,
    this.foodBoughtOn,
    this.vetName,
    this.vetPhone,
    this.notes,
  });

  final String? id;
  final String homeId;
  final String name;

  /// dog, cat, bird, fish, rodent u other.
  final String kind;
  final DateTime? birthDate;
  final String? foodName;

  /// Cuántos días dura un saco/paquete de su comida.
  final int? foodDays;
  final DateTime? foodBoughtOn;
  final String? vetName;
  final String? vetPhone;
  final String? notes;

  static const kinds = ['dog', 'cat', 'bird', 'fish', 'rodent', 'other'];

  factory Pet.fromMap(Map<String, dynamic> m) => Pet(
    id: m['id'] as String?,
    homeId: m['home_id'] as String,
    name: m['name'] as String? ?? '',
    kind: m['kind'] as String? ?? 'other',
    birthDate: _parse(m['birth_date']),
    foodName: m['food_name'] as String?,
    foodDays: (m['food_days'] as num?)?.toInt(),
    foodBoughtOn: _parse(m['food_bought_on']),
    vetName: m['vet_name'] as String?,
    vetPhone: m['vet_phone'] as String?,
    notes: m['notes'] as String?,
  );

  Map<String, dynamic> toMap() => {
    'home_id': homeId,
    'name': name.trim(),
    'kind': kind,
    'birth_date': _date(birthDate),
    'food_name': _blank(foodName),
    'food_days': foodDays,
    'food_bought_on': _date(foodBoughtOn),
    'vet_name': _blank(vetName),
    'vet_phone': _blank(vetPhone),
    'notes': _blank(notes),
  };

  /// Día en que se acaba la comida (null si no se sabe).
  DateTime? get foodRunsOut {
    final b = foodBoughtOn, d = foodDays;
    if (b == null || d == null || (foodName ?? '').isEmpty) return null;
    return _day(b).add(Duration(days: d));
  }
}

class PetCare {
  const PetCare({
    this.id,
    required this.petId,
    required this.homeId,
    required this.title,
    this.kind = 'other',
    this.everyMonths,
    this.nextDue,
    this.lastDone,
  });

  final String? id;
  final String petId;
  final String homeId;
  final String title;

  /// vaccine, deworm_in, deworm_out, checkup, grooming u other.
  final String kind;
  final int? everyMonths;
  final DateTime? nextDue;
  final DateTime? lastDone;

  factory PetCare.fromMap(Map<String, dynamic> m) => PetCare(
    id: m['id'] as String?,
    petId: m['pet_id'] as String,
    homeId: m['home_id'] as String,
    title: m['title'] as String? ?? '',
    kind: m['kind'] as String? ?? 'other',
    everyMonths: (m['every_months'] as num?)?.toInt(),
    nextDue: _parse(m['next_due']),
    lastDone: _parse(m['last_done']),
  );

  Map<String, dynamic> toMap() => {
    'pet_id': petId,
    'home_id': homeId,
    'title': title.trim(),
    'kind': kind,
    'every_months': everyMonths,
    'next_due': _date(nextDue),
    'last_done': _date(lastDone),
  };

  /// Lo que queda tras marcarlo hecho [on]: la próxima vez, si se repite.
  PetCare doneOn(DateTime on) => PetCare(
    id: id,
    petId: petId,
    homeId: homeId,
    title: title,
    kind: kind,
    everyMonths: everyMonths,
    lastDone: _day(on),
    nextDue: everyMonths == null
        ? null
        : addMonthsClamped(_day(on), everyMonths!),
  );
}

class HomeBill {
  const HomeBill({
    this.id,
    required this.homeId,
    this.kind = 'other',
    this.company,
    this.amount,
    this.everyMonths = 1,
    this.renewsOn,
    this.noticeDays = 30,
    this.phone,
    this.reference,
    this.notes,
    this.payDay,
  });

  final String? id;
  final String homeId;
  final String kind;
  final String? company;

  /// Día del mes en que se cobra (1-31); null sin día fijo.
  final int? payDay;

  /// Lo que se paga cada [everyMonths] meses.
  final double? amount;
  final int everyMonths;
  final DateTime? renewsOn;

  /// Cuántos días antes de renovar avisar (para revisar o cambiar).
  final int noticeDays;
  final String? phone;
  final String? reference;
  final String? notes;

  static const kinds = [
    'power',
    'water',
    'gas',
    'internet',
    'mobile',
    'home_insurance',
    'car_insurance',
    'health_insurance',
    'life_insurance',
    'rent',
    'mortgage',
    'subscription',
    'other',
  ];

  factory HomeBill.fromMap(Map<String, dynamic> m) => HomeBill(
    id: m['id'] as String?,
    homeId: m['home_id'] as String,
    kind: m['kind'] as String? ?? 'other',
    company: m['company'] as String?,
    amount: (m['amount'] as num?)?.toDouble(),
    everyMonths: (m['every_months'] as num?)?.toInt() ?? 1,
    renewsOn: _parse(m['renews_on']),
    noticeDays: (m['notice_days'] as num?)?.toInt() ?? 30,
    phone: m['phone'] as String?,
    reference: m['reference'] as String?,
    notes: m['notes'] as String?,
    payDay: (m['pay_day'] as num?)?.toInt(),
  );

  Map<String, dynamic> toMap() => {
    'home_id': homeId,
    'kind': kind,
    'pay_day': payDay,
    'company': _blank(company),
    'amount': amount,
    'every_months': everyMonths,
    'renews_on': _date(renewsOn),
    'notice_days': noticeDays,
    'phone': _blank(phone),
    'reference': _blank(reference),
    'notes': _blank(notes),
  };

  /// Lo que supone al mes (null sin importe).
  double? get monthly => amount == null ? null : amount! / everyMonths;

  /// La próxima renovación, contando que se renueva cada año: si la fecha
  /// guardada ya pasó, la del año siguiente.
  DateTime? nextRenewal(DateTime today) {
    final r = renewsOn;
    if (r == null) return null;
    var d = _day(r);
    final t = _day(today);
    while (d.isBefore(t)) {
      d = addMonthsClamped(d, 12);
    }
    return d;
  }
}

/// Total al mes de los fijos con importe.
double monthlyTotal(Iterable<HomeBill> bills) =>
    bills.fold(0, (t, b) => t + (b.monthly ?? 0));

/// Algo de la casa que toca pronto (o ya), para Hoy y los avisos.
class HouseDue {
  const HouseDue({
    required this.kind,
    required this.on,
    required this.title,
    this.pet,
    this.care,
    this.bill,
    this.car,
    this.carCare,
    this.event,
  });

  /// 'care' (cuidado de una mascota), 'food' (se acaba su comida),
  /// 'renewal' (renueva un contrato), 'car' (revisión del coche) o
  /// 'guests' (vienen invitados) o 'document' (caduca un papel).
  final String kind;
  final DateTime on;
  final String title;
  final Pet? pet;
  final PetCare? care;
  final HomeBill? bill;
  final Car? car;
  final CarCare? carCare;
  final GuestEvent? event;

  bool overdue(DateTime today) => on.isBefore(_day(today));
}

/// Lo que toca en los próximos [days] días (y lo atrasado), del más cercano
/// al más lejano. La comida sale 3 días antes de acabarse y los contratos
/// desde su día de aviso hasta que renuevan.
List<HouseDue> houseDue({
  required List<Pet> pets,
  required List<PetCare> care,
  required List<HomeBill> bills,
  required DateTime today,
  List<Car> cars = const [],
  List<CarCare> carCare = const [],
  List<GuestEvent> events = const [],
  List<({String title, DateTime until})> documents = const [],
  int days = 7,
}) {
  final t = _day(today);
  final until = t.add(Duration(days: days));
  final byId = {for (final p in pets) p.id: p};
  final out = <HouseDue>[];
  for (final c in care) {
    final d = c.nextDue;
    final pet = byId[c.petId];
    if (d == null || pet == null || _day(d).isAfter(until)) continue;
    out.add(
      HouseDue(kind: 'care', on: _day(d), title: c.title, pet: pet, care: c),
    );
  }
  for (final p in pets) {
    final d = p.foodRunsOut;
    if (d == null || d.subtract(const Duration(days: 3)).isAfter(t)) continue;
    out.add(HouseDue(kind: 'food', on: d, title: p.foodName!, pet: p));
  }
  for (final b in bills) {
    final r = b.nextRenewal(t);
    if (r == null) continue;
    if (r.subtract(Duration(days: b.noticeDays)).isAfter(t)) continue;
    out.add(HouseDue(kind: 'renewal', on: r, title: b.company ?? '', bill: b));
  }
  final carById = {for (final c in cars) c.id: c};
  for (final c in carCare) {
    final d = c.nextDue;
    final car = carById[c.carId];
    if (d == null || car == null || _day(d).isAfter(until)) continue;
    out.add(
      HouseDue(kind: 'car', on: _day(d), title: c.title, car: car, carCare: c),
    );
  }
  // Los invitados salen 3 días antes y hasta el mismo día.
  for (final e in events) {
    final d = _day(e.onDate);
    if (d.isBefore(t) || d.subtract(const Duration(days: 3)).isAfter(t)) {
      continue;
    }
    out.add(HouseDue(kind: 'guests', on: d, title: e.title, event: e));
  }
  // Los papeles salen 60 días antes de caducar y hasta 30 días después.
  for (final doc in documents) {
    final d = _day(doc.until);
    if (d.subtract(const Duration(days: 60)).isAfter(t) ||
        d.add(const Duration(days: 30)).isBefore(t)) {
      continue;
    }
    out.add(HouseDue(kind: 'document', on: d, title: doc.title));
  }
  out.sort((a, b) => a.on.compareTo(b.on));
  return out;
}

/// Un viaje del hogar (modo «nos vamos»): del día que se va al día que se
/// vuelve, ambos incluidos, y la lista para cerrar la casa.
class AwayTrip {
  const AwayTrip({
    required this.from,
    required this.until,
    this.done = const {},
    this.custom = const [],
    this.paused = const [],
  });

  final DateTime from;
  final DateTime until;

  /// Comidas del plan que el viaje dejó en pausa (saltadas). Si se cambian
  /// las fechas o ya no se va, vuelven.
  final List<String> paused;

  /// Claves de la lista ya hechas (las fijas por nombre y las propias con
  /// "c:" delante).
  final Set<String> done;

  /// Cosas que la casa añade a su lista.
  final List<String> custom;

  static AwayTrip? fromHome(Map<String, dynamic>? row) {
    final f = _parse(row?['away_from']), u = _parse(row?['away_until']);
    if (f == null || u == null) return null;
    final c = row?['away_checklist'];
    final m = c is Map ? c : const {};
    return AwayTrip(
      from: _day(f),
      until: _day(u),
      done: {for (final d in (m['done'] as List? ?? const [])) '$d'},
      custom: [for (final d in (m['custom'] as List? ?? const [])) '$d'],
      paused: [for (final d in (m['paused'] as List? ?? const [])) '$d'],
    );
  }

  Map<String, dynamic> toHome() => {
    'away_from': _date(from),
    'away_until': _date(until),
    'away_checklist': {
      'done': done.toList(),
      'custom': custom,
      if (paused.isNotEmpty) 'paused': paused,
    },
  };

  AwayTrip copyWith({
    Set<String>? done,
    List<String>? custom,
    List<String>? paused,
  }) => AwayTrip(
    from: from,
    until: until,
    done: done ?? this.done,
    custom: custom ?? this.custom,
    paused: paused ?? this.paused,
  );

  /// Ese día la casa está fuera.
  bool covers(DateTime d) {
    final x = _day(d);
    return !x.isBefore(from) && !x.isAfter(until);
  }

  bool isOver(DateTime today) => _day(today).isAfter(until);

  /// Días que faltan para irse (0 = hoy; negativo si ya se fue).
  int daysToGo(DateTime today) => calendarDays(_day(today), from);

  int get nights => calendarDays(from, until) + 1;
}

/// Las tareas que se repiten no se acumulan durante un viaje: lo que tocaba
/// mientras la casa estaba fuera pasa al día de vuelta. Las puntuales no se
/// mueven. Cambia solo cómo se ve (next_due de una copia de cada fila).
List<Map<String, dynamic>> pauseTasksForTrip(
  List<dynamic> rows,
  AwayTrip? trip,
) {
  final out = <Map<String, dynamic>>[];
  for (final r in rows) {
    final m = Map<String, dynamic>.from(r as Map);
    if (trip != null && (m['recurrence'] ?? 'once') != 'once') {
      final due = _parse(m['next_due']) ?? _parse(m['due_date']);
      if (due != null && trip.covers(due)) {
        m['next_due'] = _date(trip.until.add(const Duration(days: 1)));
      }
    }
    out.add(m);
  }
  return out;
}

/// Lo que caduca mientras la casa está fuera (o antes de irse): hasta el
/// día de vuelta, sin lo que ya está en el congelador.
bool expiresDuringTrip(
  DateTime? expiry,
  String? category,
  AwayTrip trip,
  DateTime today,
) {
  if (expiry == null || category == 'Congelador') return false;
  final e = _day(expiry);
  return !e.isBefore(_day(today)) && !e.isAfter(trip.until);
}

/// Una comida con invitados: sus platos van al plan ese día para [people]
/// personas y sus tareas de antes y después a Tareas.
class GuestEvent {
  const GuestEvent({
    this.id,
    required this.homeId,
    required this.title,
    required this.onDate,
    this.mealType = 'dinner',
    this.people = 4,
    this.recipeIds = const [],
    this.taskIds = const [],
    this.notes,
  });

  final String? id;
  final String homeId;
  final String title;
  final DateTime onDate;

  /// breakfast, lunch, dinner o snack (como el plan).
  final String mealType;

  /// Cuántos comen en total, contando a los de casa.
  final int people;
  final List<String> recipeIds;

  /// Tareas que creó en Tareas (para quitarlas si se anula).
  final List<String> taskIds;
  final String? notes;

  /// En el orden del día, como en el plan.
  static const mealTypes = ['breakfast', 'lunch', 'snack', 'dinner'];

  factory GuestEvent.fromMap(Map<String, dynamic> m) => GuestEvent(
    id: m['id'] as String?,
    homeId: m['home_id'] as String,
    title: m['title'] as String? ?? '',
    onDate: _day(_parse(m['on_date']) ?? DateTime.now()),
    mealType: m['meal_type'] as String? ?? 'dinner',
    people: (m['people'] as num?)?.toInt() ?? 4,
    recipeIds: [for (final r in (m['recipe_ids'] as List? ?? const [])) '$r'],
    taskIds: [for (final r in (m['task_ids'] as List? ?? const [])) '$r'],
    notes: m['notes'] as String?,
  );

  Map<String, dynamic> toMap() => {
    'home_id': homeId,
    'title': title.trim(),
    'on_date': _date(onDate),
    'meal_type': mealType,
    'people': people,
    'recipe_ids': recipeIds,
    'task_ids': taskIds,
    'notes': _blank(notes),
  };

  GuestEvent copyWith({
    String? title,
    DateTime? onDate,
    String? mealType,
    int? people,
    List<String>? recipeIds,
    List<String>? taskIds,
  }) => GuestEvent(
    id: id,
    homeId: homeId,
    title: title ?? this.title,
    onDate: onDate ?? this.onDate,
    mealType: mealType ?? this.mealType,
    people: people ?? this.people,
    recipeIds: recipeIds ?? this.recipeIds,
    taskIds: taskIds ?? this.taskIds,
    notes: notes,
  );

  bool isPast(DateTime today) => onDate.isBefore(_day(today));

  /// Días que faltan (0 = hoy).
  int daysToGo(DateTime today) => calendarDays(_day(today), onDate);
}

/// Tareas que se pueden crear para unos invitados, y cuántos días antes
/// (negativo) o después del día van.
const guestTaskOffsets = {
  'clean': -1,
  'drinks': -1,
  'table': 0,
  'cook': 0,
  'dishes': 0,
  'leftovers': 1,
};

/// Fecha de la tarea [key] para unos invitados el día [on].
DateTime guestTaskDate(String key, DateTime on) =>
    _day(on).add(Duration(days: guestTaskOffsets[key] ?? 0));

class Plant {
  const Plant({
    this.id,
    required this.homeId,
    required this.name,
    this.room,
    this.waterEveryDays,
    this.feedEveryDays,
    this.waterTaskId,
    this.feedTaskId,
    this.notes,
  });

  final String? id;
  final String homeId;
  final String name;
  final String? room;
  final int? waterEveryDays;
  final int? feedEveryDays;
  final String? waterTaskId;
  final String? feedTaskId;
  final String? notes;

  factory Plant.fromMap(Map<String, dynamic> m) => Plant(
    id: m['id'] as String?,
    homeId: m['home_id'] as String,
    name: m['name'] as String? ?? '',
    room: m['room'] as String?,
    waterEveryDays: (m['water_every_days'] as num?)?.toInt(),
    feedEveryDays: (m['feed_every_days'] as num?)?.toInt(),
    waterTaskId: m['water_task_id'] as String?,
    feedTaskId: m['feed_task_id'] as String?,
    notes: m['notes'] as String?,
  );

  Map<String, dynamic> toMap() => {
    'home_id': homeId,
    'name': name.trim(),
    'room': _blank(room),
    'water_every_days': waterEveryDays,
    'feed_every_days': feedEveryDays,
    'water_task_id': waterTaskId,
    'feed_task_id': feedTaskId,
    'notes': _blank(notes),
  };
}

/// Plantas habituales con cada cuántos días se riegan y se abonan, para
/// rellenar la ficha con un toque.
const plantPresets = <String, (int water, int? feed)>{
  'pothos': (7, 30),
  'monstera': (7, 30),
  'ficus': (7, 30),
  'calathea': (5, 30),
  'orchid': (7, 21),
  'snake': (21, 60),
  'succulent': (14, 60),
  'cactus': (21, null),
  'herbs': (2, 30),
  'other': (7, null),
};

/// Una tarea de plantas: regar o abonar, cada [every] días, a [plants].
class PlantTaskGroup {
  const PlantTaskGroup(this.action, this.every, this.plants);

  /// 'water' o 'feed'.
  final String action;
  final int every;
  final List<Plant> plants;

  /// La tarea que ya tenía alguna de sus plantas, para reutilizarla.
  String? get taskId {
    for (final p in plants) {
      final id = action == 'water' ? p.waterTaskId : p.feedTaskId;
      if (id != null) return id;
    }
    return null;
  }
}

/// Las tareas que hacen falta: una por cada ritmo, con todas las plantas
/// que lo comparten (así diez plantas no son diez tareas).
List<PlantTaskGroup> plantTaskGroups(List<Plant> plants) {
  final out = <PlantTaskGroup>[];
  for (final action in ['water', 'feed']) {
    final by = <int, List<Plant>>{};
    for (final p in plants) {
      final e = action == 'water' ? p.waterEveryDays : p.feedEveryDays;
      if (e != null) by.putIfAbsent(e, () => []).add(p);
    }
    final keys = by.keys.toList()..sort();
    for (final k in keys) {
      out.add(PlantTaskGroup(action, k, by[k]!));
    }
  }
  return out;
}

class Car {
  const Car({this.id, required this.homeId, required this.name, this.plate});

  final String? id;
  final String homeId;
  final String name;
  final String? plate;

  factory Car.fromMap(Map<String, dynamic> m) => Car(
    id: m['id'] as String?,
    homeId: m['home_id'] as String,
    name: m['name'] as String? ?? '',
    plate: m['plate'] as String?,
  );

  Map<String, dynamic> toMap() => {
    'home_id': homeId,
    'name': name.trim(),
    'plate': _blank(plate)?.toUpperCase(),
  };
}

class CarCare {
  const CarCare({
    this.id,
    required this.carId,
    required this.homeId,
    required this.title,
    this.kind = 'other',
    this.everyMonths,
    this.nextDue,
    this.lastDone,
    this.amount,
  });

  final String? id;
  final String carId;
  final String homeId;
  final String title;

  /// itv, service, tyres, tax u other.
  final String kind;
  final int? everyMonths;
  final DateTime? nextDue;
  final DateTime? lastDone;
  final double? amount;

  static const kinds = ['itv', 'service', 'tyres', 'tax', 'other'];

  factory CarCare.fromMap(Map<String, dynamic> m) => CarCare(
    id: m['id'] as String?,
    carId: m['car_id'] as String,
    homeId: m['home_id'] as String,
    title: m['title'] as String? ?? '',
    kind: m['kind'] as String? ?? 'other',
    everyMonths: (m['every_months'] as num?)?.toInt(),
    nextDue: _parse(m['next_due']),
    lastDone: _parse(m['last_done']),
    amount: (m['amount'] as num?)?.toDouble(),
  );

  Map<String, dynamic> toMap() => {
    'car_id': carId,
    'home_id': homeId,
    'title': title.trim(),
    'kind': kind,
    'every_months': everyMonths,
    'next_due': _date(nextDue),
    'last_done': _date(lastDone),
    'amount': amount,
  };

  CarCare doneOn(DateTime on) => CarCare(
    id: id,
    carId: carId,
    homeId: homeId,
    title: title,
    kind: kind,
    everyMonths: everyMonths,
    amount: amount,
    lastDone: _day(on),
    nextDue: everyMonths == null
        ? null
        : addMonthsClamped(_day(on), everyMonths!),
  );
}
