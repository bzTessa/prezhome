/// La semana de cole de un peque: qué días come en el comedor, qué se lleva
/// de almuerzo y sus extraescolares. Se guarda en `home_people.school`.
/// Lógica PURA, sin Flutter: la usan el plan (raciones), la compra, Hoy y
/// los avisos.
library;

import '../utils/calendar_days.dart';

/// Lo que puede llevar de almuerzo. El orden es el de la pantalla.
const kSnackItems = ['bocadillo', 'sandwich', 'fruta', 'yogur', 'galletas'];

/// Rellenos de bocadillo o sándwich que aguantan el congelador (sin
/// lechuga, tomate ni mayonesa).
const kSnackFillings = [
  'york',
  'pavo',
  'queso',
  'serrano',
  'tortilla',
  'chorizo',
];

/// Una extraescolar: qué, qué días (1=lun..7=dom), a qué hora y qué hay
/// que llevar.
class KidActivity {
  const KidActivity({
    required this.name,
    this.days = const {},
    this.time,
    this.bring,
  });

  final String name;
  final Set<int> days;

  /// 'HH:MM' o null.
  final String? time;
  final String? bring;

  /// Minutos desde medianoche de [time]; null sin hora.
  int? get minutes {
    final t = time;
    if (t == null) return null;
    final p = t.split(':');
    if (p.length != 2) return null;
    final h = int.tryParse(p[0]), m = int.tryParse(p[1]);
    if (h == null || m == null) return null;
    return h * 60 + m;
  }

  factory KidActivity.fromJson(Map<String, dynamic> m) => KidActivity(
    name: '${m['name'] ?? ''}'.trim(),
    days: _days(m['days']),
    time: _str(m['time']),
    bring: _str(m['bring']),
  );

  Map<String, dynamic> toJson() => {
    'name': name,
    'days': (days.toList()..sort()),
    if (time != null) 'time': time,
    if ((bring ?? '').trim().isNotEmpty) 'bring': bring!.trim(),
  };
}

class KidSchool {
  const KidSchool({
    this.canteenDays = const {},
    this.snackDays = const {},
    this.snack = const {},
    this.fillings = const [],
    this.activities = const [],
    this.holidaysUntil,
    bool canteenAnswered = false,
  }) : _canteenAnswered = canteenAnswered;

  final bool _canteenAnswered;

  /// Ya se dijo dónde come entre semana (aunque sea "en casa todos los
  /// días"). Sin responder, la pantalla pregunta en vez de dar por hecho
  /// "En casa".
  bool get canteenAnswered => _canteenAnswered || canteenDays.isNotEmpty;

  /// Días que come en el comedor del cole (o de la guarde).
  final Set<int> canteenDays;

  /// Días que se lleva almuerzo. Vacío = no se lleva.
  final Set<int> snackDays;

  /// Qué se lleva (claves de [kSnackItems]).
  final Set<String> snack;

  /// Rellenos que se van turnando (claves de [kSnackFillings]).
  final List<String> fillings;

  final List<KidActivity> activities;

  /// Sin cole hasta este día incluido (vacaciones): ni comedor, ni
  /// almuerzo, ni extraescolares.
  final DateTime? holidaysUntil;

  static const schoolDays = {1, 2, 3, 4, 5};

  bool get isEmpty =>
      canteenDays.isEmpty && snackDays.isEmpty && activities.isEmpty;

  bool onHoliday(DateTime day) {
    final h = holidaysUntil;
    if (h == null) return false;
    return !_d(day).isAfter(_d(h));
  }

  bool eatsAtCanteen(DateTime day) =>
      !onHoliday(day) && canteenDays.contains(day.weekday);

  bool takesSnack(DateTime day) =>
      !onHoliday(day) && snack.isNotEmpty && snackDays.contains(day.weekday);

  /// Lleva bocadillo o sándwich ese día (lo que puede salir del congelador).
  bool takesSandwich(DateTime day) =>
      takesSnack(day) &&
      (snack.contains('bocadillo') || snack.contains('sandwich'));

  List<KidActivity> activitiesOn(DateTime day) => onHoliday(day)
      ? const []
      : ([
          for (final a in activities)
            if (a.days.contains(day.weekday)) a,
        ]..sort((a, b) => (a.minutes ?? 0).compareTo(b.minutes ?? 0)));

  /// Para las raciones del plan (`HouseholdMember.mealsAtHome`): la comida
  /// solo cuenta los días de la semana de [weekStart] (lunes) que no va al
  /// comedor; en vacaciones come en casa.
  Map<String, List<int>> mealsAtHome(DateTime weekStart) {
    if (canteenDays.isEmpty) return const {};
    final monday = _d(
      weekStart,
    ).subtract(Duration(days: weekStart.weekday - 1));
    final home = [
      for (var i = 0; i < 7; i++)
        if (!eatsAtCanteen(DateTime(monday.year, monday.month, monday.day + i)))
          i + 1,
    ];
    if (home.length == 7) return const {};
    // Lista vacía significa "siempre en casa": 0 no es ningún día.
    return {
      'lunch': home.isEmpty ? const [0] : home,
    };
  }

  /// Relleno del bocadillo de [day], turnando los elegidos.
  String? fillingOn(DateTime day) {
    if (fillings.isEmpty) return null;
    final n = calendarDays(DateTime(2024), _d(day));
    return fillings[n % fillings.length];
  }

  KidSchool copyWith({
    Set<int>? canteenDays,
    Set<int>? snackDays,
    Set<String>? snack,
    List<String>? fillings,
    List<KidActivity>? activities,
    DateTime? holidaysUntil,
    bool clearHolidays = false,
    bool? canteenAnswered,
  }) => KidSchool(
    canteenAnswered: canteenAnswered ?? this.canteenAnswered,
    canteenDays: canteenDays ?? this.canteenDays,
    snackDays: snackDays ?? this.snackDays,
    snack: snack ?? this.snack,
    fillings: fillings ?? this.fillings,
    activities: activities ?? this.activities,
    holidaysUntil: clearHolidays ? null : (holidaysUntil ?? this.holidaysUntil),
  );

  factory KidSchool.fromJson(Object? raw) {
    if (raw is! Map) return const KidSchool();
    final m = Map<String, dynamic>.from(raw);
    return KidSchool(
      canteenDays: _days(m['canteen']),
      snackDays: _days(m['snack_days']),
      snack: {for (final s in (m['snack'] as List?) ?? const []) ?_custom(s)},
      fillings: [
        for (final s in (m['fillings'] as List?) ?? const []) ?_custom(s),
      ],
      activities: [
        for (final a in (m['activities'] as List?) ?? const [])
          if (a is Map) KidActivity.fromJson(Map<String, dynamic>.from(a)),
      ].where((a) => a.name.isNotEmpty).toList(),
      holidaysUntil: DateTime.tryParse('${m['holidays_until'] ?? ''}'),
      canteenAnswered: m['canteen_set'] == true,
    );
  }

  Map<String, dynamic> toJson() => {
    if (canteenDays.isNotEmpty) 'canteen': (canteenDays.toList()..sort()),
    if (canteenAnswered) 'canteen_set': true,
    if (snackDays.isNotEmpty) 'snack_days': (snackDays.toList()..sort()),
    if (snack.isNotEmpty)
      'snack': [
        for (final s in kSnackItems)
          if (snack.contains(s)) s,
        for (final s in snack)
          if (!kSnackItems.contains(s)) s,
      ],
    if (fillings.isNotEmpty) 'fillings': fillings,
    if (activities.isNotEmpty)
      'activities': [for (final a in activities) a.toJson()],
    if (holidaysUntil != null)
      'holidays_until':
          '${holidaysUntil!.year.toString().padLeft(4, '0')}-'
          '${holidaysUntil!.month.toString().padLeft(2, '0')}-'
          '${holidaysUntil!.day.toString().padLeft(2, '0')}',
  };
}

/// Una línea de la compra del almuerzo: clave (ver [snackPortion]),
/// cantidad y unidad.
typedef SnackNeed = ({String key, double qty, String unit});

/// Lo que hay que comprar para los almuerzos del cole entre [from] (incluido)
/// y [to] (excluido). [frozen] son los bocadillos que ya hay en el
/// congelador: cubren esos días sin comprar pan ni relleno.
List<SnackNeed> schoolSnackNeeds(
  Iterable<KidSchool> kids,
  DateTime from,
  DateTime to, {
  int frozen = 0,
}) {
  final qty = <String, double>{};
  final units = <String, String>{};
  void add(String key, {bool filling = false}) {
    final (q, u) = isCustomSnack(key) && !filling
        ? (1.0, 'unidad')
        : snackPortion(key);
    qty[key] = (qty[key] ?? 0) + q;
    units[key] = u;
  }

  var left = frozen;
  for (var d = _d(from); d.isBefore(_d(to)); d = _addDay(d)) {
    for (final k in kids) {
      if (!k.takesSnack(d)) continue;
      if (k.takesSandwich(d)) {
        if (left > 0) {
          left--;
        } else {
          add(k.snack.contains('bocadillo') ? 'bocadillo' : 'sandwich');
          final f = k.fillingOn(d);
          if (f != null) add(f, filling: true);
        }
      }
      for (final s in k.snack) {
        if (s != 'bocadillo' && s != 'sandwich') add(s);
      }
    }
  }
  return [
    for (final e in qty.entries)
      (key: e.key, qty: e.value, unit: units[e.key]!),
  ];
}

/// ¿Lo escribió la persona (no es de la lista)?
bool isCustomSnack(String key) =>
    !kSnackItems.contains(key) && !kSnackFillings.contains(key);

/// Cantidad de un almuerzo o un relleno, por día. Lo escrito a mano cuenta
/// como una unidad al día si es lo que se lleva y 30 g si es relleno.
(double, String) snackPortion(String key) => switch (key) {
  'bocadillo' || 'fruta' || 'yogur' || 'tortilla' => (1, 'unidad'),
  'sandwich' => (50, 'g'),
  'galletas' => (30, 'g'),
  'queso' || 'serrano' || 'chorizo' => (25, 'g'),
  _ => (30, 'g'),
};

/// ¿Es un bocadillo o sándwich (del congelador), por su nombre?
bool isSandwichName(String name) {
  final n = name.toLowerCase();
  return n.contains('bocadillo') ||
      n.contains('sandwich') ||
      n.contains('sándwich');
}

DateTime _d(DateTime d) => DateTime(d.year, d.month, d.day);
DateTime _addDay(DateTime d) => DateTime(d.year, d.month, d.day + 1);

Set<int> _days(Object? raw) => {
  for (final x in (raw as List?) ?? const [])
    if (x is num && x >= 1 && x <= 7) x.toInt(),
};

/// Lo de la lista o un texto propio corto; null si está vacío.
String? _custom(Object? raw) {
  final s = raw?.toString().trim() ?? '';
  if (s.isEmpty) return null;
  return s.length > 40 ? s.substring(0, 40) : s;
}

String? _str(Object? raw) {
  final s = raw?.toString().trim() ?? '';
  return s.isEmpty ? null : s;
}
